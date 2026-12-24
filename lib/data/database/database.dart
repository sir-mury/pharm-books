import 'dart:io';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:drift/drift.dart';
import 'package:path_provider/path_provider.dart';

import 'package:sqlite3/sqlite3.dart';

import 'tables/customers_table.dart';
import 'tables/prescription_items_table.dart';
import 'tables/prescriptions_table.dart';
import 'tables/purchase_order_items_table.dart';
import 'tables/purchase_orders_table.dart';
import 'tables/product_table.dart';
import 'tables/devices_table.dart';
import 'tables/audit_logs_table.dart';
import 'tables/tenants_table.dart';
import 'tables/users_table.dart';
import 'tables/categories_table.dart';
import 'tables/batches_table.dart';
import 'tables/stock_ledger_table.dart';
import 'tables/permissions_table.dart';
import 'tables/tenant_membership.dart';
import 'tables/suppliers_table.dart';
import 'tables/goods_received_notes_table.dart';
import 'tables/grn_items_table.dart';
import 'tables/sales_table.dart';
import 'tables/sale_items_table.dart';
import 'tables/sync_outbox_table.dart';
import 'tables/sync_metadata_table.dart';
import 'tables/sync_conflicts_table.dart';
import 'daos/auth_and_tenant_dao.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    Customers,
    Prescriptions,
    PrescriptionItems,
    PurchaseOrders,
    PurchaseOrderItems,
    Products,
    Devices,
    AuditLogs,
    Tenants,
    Users,
    Categories,
    Batches,
    StockLedger,
    Permissions,
    TenantMemberships,
    Suppliers,
    GoodsReceivedNotes,
    GRNItems,
    Sales,
    SaleItems,
    SyncOutbox,
    SyncMetadata,
    SyncConflicts,
  ],
  daos: [AuthAndTenantDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());
  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) => m.createAll(),
    onUpgrade: (Migrator m, int from, int to) async {
      if (from == 1) {
        // Perform migration from version 1 to version 2
        // Example: await m.addColumn(products, products.newColumn);
      }
    },
  );

  static LazyDatabase _openConnection() {
    // the LazyDatabase util lets us find the right location for the file async.
    return LazyDatabase(() async {
      // put the database file, called db.sqlite here, into the documents folder
      // for your app.
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(p.join(dbFolder.path, 'db.sqlite'));

      // Make sqlite3 pick a more suitable location for temporary files - the
      // one from the system may be inaccessible due to sandboxing.
      final cachebase = (await getTemporaryDirectory()).path;
      // We can't access /tmp on Android, which sqlite3 would try by default.
      // Explicitly tell it about the correct temporary directory.
      sqlite3.tempDirectory = cachebase;

      return NativeDatabase.createInBackground(file);
    });
  }
}
