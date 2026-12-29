import 'package:flutter_test/flutter_test.dart';
import 'package:karing/app/modules/reload_all_reservations.dart';

void main() {
  late Set<String> active;
  late Map<String, Object> owners;
  late ReloadAllReservations batch;

  setUp(() {
    active = {};
    owners = {};
    batch = ReloadAllReservations(active, owners);
  });

  test('reserves only available groups and releases its own markers', () {
    active.add('single-update');
    batch.reserve('first');
    batch.reserve('single-update');
    batch.reserve('second');
    expect(batch.groupIds, ['first', 'second']);
    expect(active, {'first', 'second', 'single-update'});

    batch.release('first');
    batch.releaseAll();
    expect(active, {'single-update'});
    expect(owners, isEmpty);
  });

  test('a concurrent batch cannot claim or release an active marker', () {
    final other = ReloadAllReservations(active, owners);
    batch.reserve('first');
    other.reserve('first');
    other.reserve('second');
    other.releaseAll();
    expect(active, {'first'});
    expect(batch.owns('first'), isTrue);
    batch.releaseAll();
    expect(active, isEmpty);
  });

  test('old batch cannot release a deleted and re-reserved group', () {
    batch.reserve('profile');
    owners.remove('profile'); // removeGroup invalidates the reservation.
    active.remove('profile');
    final replacement = ReloadAllReservations(active, owners);
    replacement.reserve('profile');

    expect(batch.owns('profile'), isFalse);
    batch.releaseAll();
    expect(active, {'profile'});
    expect(replacement.owns('profile'), isTrue);
    replacement.releaseAll();
    expect(active, isEmpty);
  });

  test('old batch cannot release a replacement individual update', () {
    batch.reserve('profile');
    owners.remove('profile');
    active.remove('profile');
    active.add('profile');
    batch.releaseAll();
    expect(active, {'profile'});
  });

  test('an older non-batch update cannot clear a newer batch marker', () {
    active.add('profile');
    active.remove('profile'); // Profile removed while an update is active.
    batch.reserve('profile');
    ReloadAllReservations.releaseNonBatch('profile', active, owners);
    expect(active, {'profile'});
    expect(batch.owns('profile'), isTrue);
    batch.releaseAll();
    expect(active, isEmpty);
  });

  test('a non-batch marker is released when no batch owns it', () {
    active.add('profile');
    ReloadAllReservations.releaseNonBatch('profile', active, owners);
    expect(active, isEmpty);
  });

  test('releasing a group permits a later reservation', () {
    batch.reserve('profile');
    batch.release('profile');
    final later = ReloadAllReservations(active, owners);
    later.reserve('profile');
    batch.releaseAll();
    expect(later.owns('profile'), isTrue);
    expect(active, {'profile'});
  });
}
