#include "my_application.h"

#include <flutter_linux/flutter_linux.h>

#include "flutter/generated_plugin_registrant.h"

struct _MyApplication {
  GtkApplication parent_instance;
  char** dart_entrypoint_arguments;
};

G_DEFINE_TYPE(MyApplication, my_application, GTK_TYPE_APPLICATION)
// #define ICON_PATH "./karing.png"

bool is_environment_variable_true(const gchar* name) {
  const gchar* enable_impeller = g_getenv(name);
  const gboolean impeller_enabled =
      enable_impeller != nullptr &&
      (g_ascii_strcasecmp(enable_impeller, "1") == 0 ||
       g_ascii_strcasecmp(enable_impeller, "true") == 0 ||
       g_ascii_strcasecmp(enable_impeller, "yes") == 0);

  return impeller_enabled;
}
static gboolean desktop_uses_gtk_header_bar() {
  const gchar* desktops = g_getenv("XDG_CURRENT_DESKTOP");
  if (desktops == nullptr || *desktops == '\0') {
    desktops = g_getenv("DESKTOP_SESSION");
  }

  if (desktops == nullptr) {
    return FALSE;
  }

  g_auto(GStrv) values = g_strsplit(desktops, ":", -1);
  for (gchar** value = values; *value != nullptr; value++) {
    if (g_ascii_strcasecmp(*value, "unity") == 0 ||
        g_ascii_strcasecmp(*value, "gnome") == 0 ||
        g_ascii_strncasecmp(*value, "gnome-", 6) == 0) {
      return TRUE;
    }
  }

  return FALSE;
}

static gboolean desktop_is_cinnamon() {
  const gchar* desktops = g_getenv("XDG_CURRENT_DESKTOP");
  if (desktops == nullptr || *desktops == '\0') {
    desktops = g_getenv("DESKTOP_SESSION");
  }
  if (desktops == nullptr) {
    return FALSE;
  }

  g_auto(GStrv) values = g_strsplit(desktops, ":", -1);
  for (gchar** value = values; *value != nullptr; value++) {
    if (g_ascii_strcasecmp(*value, "x-cinnamon") == 0 ||
        g_ascii_strcasecmp(*value, "cinnamon") == 0 ||
        g_ascii_strncasecmp(*value, "cinnamon-", 9) == 0) {
      return TRUE;
    }
  }

  return FALSE;
}

void my_application_configure_windowing() {
  if (desktop_is_cinnamon() &&
      g_getenv("NO_AT_BRIDGE") == nullptr &&
      !is_environment_variable_true("KARING_ENABLE_ACCESSIBILITY")) {
    // Work around Flutter GTK text-input stalls on Cinnamon/LMDE when AT-SPI
    // D-Bus does not respond. Set KARING_ENABLE_ACCESSIBILITY=1 to restore
    // the accessibility bridge explicitly.
    g_setenv("NO_AT_BRIDGE", "1", TRUE);
  }

  // Avoid Flutter's Wayland subsurface failures when reopening a hidden window.
  const gchar* session_type = g_getenv("XDG_SESSION_TYPE");
  const gchar* wayland_display = g_getenv("WAYLAND_DISPLAY");
  if (g_getenv("GDK_BACKEND") == nullptr &&
      ((session_type != nullptr &&
        g_ascii_strcasecmp(session_type, "wayland") == 0) ||
       (session_type == nullptr && wayland_display != nullptr &&
        *wayland_display != '\0'))) {
    g_setenv("GDK_BACKEND", "x11,wayland", FALSE);
  }
  g_setenv("GTK_CSD", desktop_uses_gtk_header_bar() ? "1" : "0", TRUE);
}

// Implements GApplication::activate.
static void my_application_activate(GApplication* application) {
  MyApplication* self = MY_APPLICATION(application);
  GtkWindow* window =
      GTK_WINDOW(gtk_application_window_new(GTK_APPLICATION(application)));
  // gtk_window_set_icon_from_file(window, ICON_PATH, NULL);

  if (desktop_uses_gtk_header_bar()) {
    GtkHeaderBar* header_bar = GTK_HEADER_BAR(gtk_header_bar_new());
    gtk_widget_show(GTK_WIDGET(header_bar));
    gtk_header_bar_set_title(header_bar, "Karing");
    gtk_header_bar_set_show_close_button(header_bar, TRUE);
    gtk_window_set_titlebar(window, GTK_WIDGET(header_bar));
  } else {
    gtk_window_set_title(window, "Karing");
  }

  gtk_window_set_default_size(window, 400, 740);

  g_autoptr(FlDartProject) project = fl_dart_project_new();
  fl_dart_project_set_dart_entrypoint_arguments(
      project, self->dart_entrypoint_arguments);
  fl_dart_project_set_enable_impeller(
      project, is_environment_variable_true("KARING_ENABLE_IMPELLER"));

  FlView* view = fl_view_new(project);
  gtk_widget_show(GTK_WIDGET(view));
  gtk_container_add(GTK_CONTAINER(window), GTK_WIDGET(view));

  // Start Flutter without showing a second instance's window.
  gtk_widget_realize(GTK_WIDGET(view));

  // A hidden second instance will never map a window to complete startup.
  gdk_notify_startup_complete();

  fl_register_plugins(FL_PLUGIN_REGISTRY(view));

  gtk_widget_grab_focus(GTK_WIDGET(view));
}

// Implements GApplication::local_command_line.
static gboolean my_application_local_command_line(GApplication* application,
                                                  gchar*** arguments,
                                                  int* exit_status) {
  MyApplication* self = MY_APPLICATION(application);
  // Strip out the first argument as it is the binary name.
  self->dart_entrypoint_arguments = g_strdupv(*arguments + 1);

  g_autoptr(GError) error = nullptr;
  if (!g_application_register(application, nullptr, &error)) {
    g_warning("Failed to register: %s", error->message);
    *exit_status = 1;
    return TRUE;
  }

  g_application_activate(application);
  *exit_status = 0;

  return TRUE;
}

// Implements GApplication::startup.
static void my_application_startup(GApplication* application) {
  // MyApplication* self = MY_APPLICATION(object);

  // Perform any actions required at application startup.

  G_APPLICATION_CLASS(my_application_parent_class)->startup(application);
}

// Implements GApplication::shutdown.
static void my_application_shutdown(GApplication* application) {
  // MyApplication* self = MY_APPLICATION(object);

  // Perform any actions required at application shutdown.

  G_APPLICATION_CLASS(my_application_parent_class)->shutdown(application);
}

// Implements GObject::dispose.
static void my_application_dispose(GObject* object) {
  MyApplication* self = MY_APPLICATION(object);
  g_clear_pointer(&self->dart_entrypoint_arguments, g_strfreev);
  G_OBJECT_CLASS(my_application_parent_class)->dispose(object);
}

static void my_application_class_init(MyApplicationClass* klass) {
  G_APPLICATION_CLASS(klass)->activate = my_application_activate;
  G_APPLICATION_CLASS(klass)->local_command_line =
      my_application_local_command_line;
  G_APPLICATION_CLASS(klass)->startup = my_application_startup;
  G_APPLICATION_CLASS(klass)->shutdown = my_application_shutdown;
  G_OBJECT_CLASS(klass)->dispose = my_application_dispose;
}

static void my_application_init(MyApplication* self) {}

MyApplication* my_application_new() {
  return MY_APPLICATION(
      g_object_new(my_application_get_type(), "application-id", APPLICATION_ID,
                   // Let xdg-open spawn a new process; Dart-side
                   // FlutterSingleInstance will forward focus/args and exit.
                   "flags", G_APPLICATION_NON_UNIQUE, nullptr));
}
