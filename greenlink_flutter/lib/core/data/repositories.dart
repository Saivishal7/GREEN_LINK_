import '../../features/collections/models/collection_models.dart';
import '../../features/collections/services/collections_controller.dart';
import '../../features/demo/demo_session_controller.dart';
import '../../features/marketplace/models/marketplace_models.dart';
import '../../features/marketplace/services/marketplace_controller.dart';
import '../../features/notifications/models/notification_models.dart';
import '../../features/notifications/services/notifications_controller.dart';
import '../../features/organisations/data/organisation_demo_data.dart';
import '../../features/organisations/models/organisation_models.dart';
import '../../features/profile/models/profile_models.dart';
import '../../features/profile/services/profile_controller.dart';
import '../app_mode/app_mode_controller.dart';
import '../network/serverpod_client_manager.dart';
import 'app_error.dart';
import 'data_result.dart';

// ---------------------------------------------------------------------------
// Repository Interfaces
// ---------------------------------------------------------------------------

abstract interface class OrganisationDataRepository {
  Future<DataResult<OrganisationProfileModel>> fetchActiveOrganisation();
}

abstract interface class MarketplaceDataRepository {
  Future<DataResult<List<MaterialListing>>> fetchListings();
}

abstract interface class CollectionDataRepository {
  Future<DataResult<List<CollectionRequest>>> fetchCollectionRequests();
}

abstract interface class ProfileNotificationDataRepository {
  Future<DataResult<UserProfileModel>> fetchUserProfile();
  Future<DataResult<List<AppNotificationItem>>> fetchNotifications();
}

// ---------------------------------------------------------------------------
// Demo Mode Implementations (deterministic local mock data)
// ---------------------------------------------------------------------------

class DemoOrganisationDataRepository implements OrganisationDataRepository {
  @override
  Future<DataResult<OrganisationProfileModel>> fetchActiveOrganisation() async {
    final org = OrganisationDemoData.profileFor(
      demoSessionController.activePerspective,
      demoSessionController.activeOrganisation,
    );
    return DataSuccess(org);
  }
}

class DemoMarketplaceDataRepository implements MarketplaceDataRepository {
  @override
  Future<DataResult<List<MaterialListing>>> fetchListings() async {
    return DataSuccess(marketplaceController.listings);
  }
}

class DemoCollectionDataRepository implements CollectionDataRepository {
  @override
  Future<DataResult<List<CollectionRequest>>> fetchCollectionRequests() async {
    return DataSuccess(collectionsController.requests);
  }
}

class DemoProfileNotificationDataRepository
    implements ProfileNotificationDataRepository {
  @override
  Future<DataResult<UserProfileModel>> fetchUserProfile() async {
    return DataSuccess(
      profileController.profileFor(demoSessionController.activePerspective),
    );
  }

  @override
  Future<DataResult<List<AppNotificationItem>>> fetchNotifications() async {
    return DataSuccess(
      notificationsController
          .notificationsFor(demoSessionController.activePerspective),
    );
  }
}

// ---------------------------------------------------------------------------
// Live Mode Serverpod Placeholders (Phase C–G will connect live endpoints)
// ---------------------------------------------------------------------------

class LiveOrganisationDataRepository implements OrganisationDataRepository {
  final ServerpodClientManager _clientManager;
  LiveOrganisationDataRepository(this._clientManager);

  @override
  Future<DataResult<OrganisationProfileModel>> fetchActiveOrganisation() async {
    final reachable = await _clientManager.checkHealth();
    if (!reachable) {
      return DataFailure(
        _clientManager.lastError ?? AppError.network(),
      );
    }
    return DataFailure(AppError.unimplemented('Live Organisation endpoints'));
  }
}

class LiveMarketplaceDataRepository implements MarketplaceDataRepository {
  final ServerpodClientManager _clientManager;
  LiveMarketplaceDataRepository(this._clientManager);

  @override
  Future<DataResult<List<MaterialListing>>> fetchListings() async {
    final reachable = await _clientManager.checkHealth();
    if (!reachable) {
      return DataFailure(
        _clientManager.lastError ?? AppError.network(),
      );
    }
    return DataFailure(AppError.unimplemented('Live Marketplace endpoints'));
  }
}

class LiveCollectionDataRepository implements CollectionDataRepository {
  final ServerpodClientManager _clientManager;
  LiveCollectionDataRepository(this._clientManager);

  @override
  Future<DataResult<List<CollectionRequest>>> fetchCollectionRequests() async {
    final reachable = await _clientManager.checkHealth();
    if (!reachable) {
      return DataFailure(
        _clientManager.lastError ?? AppError.network(),
      );
    }
    return DataFailure(AppError.unimplemented('Live Collection endpoints'));
  }
}

class LiveProfileNotificationDataRepository
    implements ProfileNotificationDataRepository {
  final ServerpodClientManager _clientManager;
  LiveProfileNotificationDataRepository(this._clientManager);

  @override
  Future<DataResult<UserProfileModel>> fetchUserProfile() async {
    final reachable = await _clientManager.checkHealth();
    if (!reachable) {
      return DataFailure(
        _clientManager.lastError ?? AppError.network(),
      );
    }
    return DataFailure(AppError.unimplemented('Live UserProfile endpoints'));
  }

  @override
  Future<DataResult<List<AppNotificationItem>>> fetchNotifications() async {
    final reachable = await _clientManager.checkHealth();
    if (!reachable) {
      return DataFailure(
        _clientManager.lastError ?? AppError.network(),
      );
    }
    return DataFailure(AppError.unimplemented('Live Notification endpoints'));
  }
}

// ---------------------------------------------------------------------------
// Central Repository Registry (strictly separates Demo Mode & Live Mode)
// ---------------------------------------------------------------------------

class RepositoryRegistry {
  final AppModeController _modeController;
  final ServerpodClientManager _clientManager;

  RepositoryRegistry({
    AppModeController? modeController,
    ServerpodClientManager? clientManager,
  })  : _modeController = modeController ?? appModeController,
        _clientManager = clientManager ?? serverpodClientManager;

  OrganisationDataRepository get organisations => _modeController.isDemoMode
      ? DemoOrganisationDataRepository()
      : LiveOrganisationDataRepository(_clientManager);

  MarketplaceDataRepository get marketplace => _modeController.isDemoMode
      ? DemoMarketplaceDataRepository()
      : LiveMarketplaceDataRepository(_clientManager);

  CollectionDataRepository get collections => _modeController.isDemoMode
      ? DemoCollectionDataRepository()
      : LiveCollectionDataRepository(_clientManager);

  ProfileNotificationDataRepository get profileAndNotifications =>
      _modeController.isDemoMode
          ? DemoProfileNotificationDataRepository()
          : LiveProfileNotificationDataRepository(_clientManager);
}

/// Shared application repository registry.
final RepositoryRegistry repositoryRegistry = RepositoryRegistry();
