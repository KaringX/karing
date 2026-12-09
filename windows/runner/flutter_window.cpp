#include "flutter_window.h"

#include <optional>
#include "flutter/generated_plugin_registrant.h"
#include <map>
#include <mutex>

#if defined(_WIN32)
#define FLUTTERWINDOW_EXPORT extern "C" __declspec(dllexport)
#else
#define FLUTTERWINDOW_EXPORT extern "C"
#endif

namespace {
using MessageCallback = void (*)(int, int, int);

std::map<int, MessageCallback> message_callbacks;
std::mutex message_callbacks_mutex;

MessageCallback GetMessageCallback(int message) {
  std::lock_guard<std::mutex> lock(message_callbacks_mutex);
  const auto callback = message_callbacks.find(message);
  return callback == message_callbacks.end() ? nullptr : callback->second;
}
}  // namespace

FlutterWindow::FlutterWindow(const flutter::DartProject& project)
    : project_(project) {}

FlutterWindow::~FlutterWindow() {}

bool FlutterWindow::OnCreate() {
  if (!Win32Window::OnCreate()) {
    return false;
  }

  RECT frame = GetClientArea();

  // The size here must match the window dimensions to avoid unnecessary surface
  // creation / destruction in the startup path.
  flutter_controller_ = std::make_unique<flutter::FlutterViewController>(
      frame.right - frame.left, frame.bottom - frame.top, project_);
  // Ensure that basic setup of the controller was successful.
  if (!flutter_controller_->engine() || !flutter_controller_->view()) {
    return false;
  }
  RegisterPlugins(flutter_controller_->engine());
  SetChildContent(flutter_controller_->view()->GetNativeWindow());

  /*flutter_controller_->engine()->SetNextFrameCallback([&]() {
    this->Show();
  });*/
  // Flutter can complete the first frame before the "show window" callback is
  // registered. The following call ensures a frame is pending to ensure the
  // window is shown. It is a no-op if the first frame hasn't completed yet.
  flutter_controller_->ForceRedraw();

  return true;
}

void FlutterWindow::OnDestroy() {
  if (flutter_controller_) {
    flutter_controller_ = nullptr;
  }

  Win32Window::OnDestroy();
}

LRESULT
FlutterWindow::MessageHandler(HWND hwnd,
                              UINT const message,
                              WPARAM const wparam,
                              LPARAM const lparam) noexcept {
  // Give Flutter, including plugins, an opportunity to handle window messages.
  if (flutter_controller_) {
    std::optional<LRESULT> result =
        flutter_controller_->HandleTopLevelWindowProc(hwnd, message, wparam,
                                                      lparam);
    if (result) {
      return *result;
    }
  }

  switch (message) {
    case WM_FONTCHANGE:
      flutter_controller_->engine()->ReloadSystemFonts();
      break;
  }

  if (const MessageCallback callback = GetMessageCallback(message)) {
    callback(message, static_cast<int>(wparam), static_cast<int>(lparam));
  }

  return Win32Window::MessageHandler(hwnd, message, wparam, lparam);
}

FLUTTERWINDOW_EXPORT void SetMessageEventCallback(int message,
                                                  void (*callback)(int,
                                                                   int,
                                                                   int)) {
  std::lock_guard<std::mutex> lock(message_callbacks_mutex);
  if (callback) {
    message_callbacks[message] = callback;
  } else {
    message_callbacks.erase(message);
  }
}

FLUTTERWINDOW_EXPORT void CancelMessageEventCallback(int message) {
  std::lock_guard<std::mutex> lock(message_callbacks_mutex);
  message_callbacks.erase(message);
}

FLUTTERWINDOW_EXPORT void CancelAllMessageEventCallback() {
  std::lock_guard<std::mutex> lock(message_callbacks_mutex);
  message_callbacks.clear();
}
