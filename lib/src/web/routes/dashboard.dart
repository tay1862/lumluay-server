import 'dart:async';
import 'dart:convert';
import 'dart:io' show Platform;

import 'package:serverpod/serverpod.dart';

/// Serves the admin dashboard as a single-page HTML application.
/// Protected by HTTP Basic Authentication.
class DashboardRoute extends WidgetRoute {
  static const _adminUser = 'admin';
  static String get _adminPassword {
    final pw = Platform.environment['DASHBOARD_PASSWORD'];
    if (pw == null || pw.isEmpty) {
      throw StateError('DASHBOARD_PASSWORD environment variable is required');
    }
    return pw;
  }

  @override
  FutureOr<Result> handleCall(Session session, Request req) async {
    // Check Basic Auth
    final authHeader = req.headers['authorization'];
    if (authHeader == null || authHeader.isEmpty || !authHeader.first.startsWith('Basic ')) {
      return _unauthorizedResponse();
    }

    try {
      final decoded = utf8.decode(base64Decode(authHeader.first.substring(6)));
      final parts = decoded.split(':');
      if (parts.length != 2 || parts[0] != _adminUser || parts[1] != _adminPassword) {
        return _unauthorizedResponse();
      }
    } catch (_) {
      return _unauthorizedResponse();
    }

    return super.handleCall(session, req);
  }

  @override
  Future<WebWidget> build(Session session, Request req) async {
    return RawHtmlWidget(_dashboardHtml);
  }

  Result _unauthorizedResponse() {
    return Response(
      401,
      body: Body.fromString(
        '<html><body><h1>401 Unauthorized</h1><p>Login required.</p></body></html>',
        mimeType: MimeType.html,
      ),
      headers: Headers.build((mh) {
        mh['WWW-Authenticate'] = ['Basic realm="Lumluay Admin"'];
      }),
    );
  }
}

/// A simple WebWidget that returns raw HTML content.
class RawHtmlWidget extends WebWidget {
  final String html;
  RawHtmlWidget(this.html);

  @override
  String toString() => html;
}

const _dashboardHtml = '''
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Lumluay POS — Admin Dashboard</title>
  <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.7/dist/chart.umd.min.js"></script>
  <style>
    :root {
      --bg: #0f1117;
      --surface: #1a1d27;
      --border: #2a2d3a;
      --text: #e4e4e7;
      --text-muted: #71717a;
      --primary: #6366f1;
      --primary-light: #818cf8;
      --success: #22c55e;
      --warning: #f59e0b;
      --danger: #ef4444;
    }
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body {
      font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
      background: var(--bg);
      color: var(--text);
      min-height: 100vh;
    }
    header {
      background: var(--surface);
      border-bottom: 1px solid var(--border);
      padding: 16px 24px;
      display: flex;
      align-items: center;
      justify-content: space-between;
    }
    header h1 { font-size: 20px; font-weight: 600; }
    header h1 span { color: var(--primary-light); }
    .header-right { display: flex; gap: 12px; align-items: center; }
    .header-right select {
      background: var(--bg);
      color: var(--text);
      border: 1px solid var(--border);
      padding: 6px 12px;
      border-radius: 6px;
      font-size: 13px;
    }
    .tabs {
      background: var(--surface);
      border-bottom: 1px solid var(--border);
      display: flex;
      gap: 0;
      padding: 0 24px;
    }
    .tab {
      padding: 12px 20px;
      cursor: pointer;
      color: var(--text-muted);
      border-bottom: 2px solid transparent;
      font-size: 14px;
      transition: all 0.2s;
    }
    .tab:hover { color: var(--text); }
    .tab.active { color: var(--primary-light); border-bottom-color: var(--primary); }
    main { padding: 24px; max-width: 1400px; margin: 0 auto; }
    .grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 16px;
      margin-bottom: 24px;
    }
    .card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 12px;
      padding: 20px;
    }
    .card-label { font-size: 13px; color: var(--text-muted); margin-bottom: 4px; }
    .card-value { font-size: 28px; font-weight: 700; }
    .card-sub { font-size: 12px; color: var(--text-muted); margin-top: 4px; }
    .chart-container {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 12px;
      padding: 20px;
      margin-bottom: 24px;
    }
    .chart-title { font-size: 16px; font-weight: 600; margin-bottom: 16px; }
    .row { display: grid; grid-template-columns: 2fr 1fr; gap: 16px; margin-bottom: 24px; }
    table { width: 100%; border-collapse: collapse; }
    th, td { text-align: left; padding: 10px 12px; border-bottom: 1px solid var(--border); font-size: 13px; }
    th { color: var(--text-muted); font-weight: 500; }
    .badge { display: inline-block; padding: 2px 8px; border-radius: 999px; font-size: 11px; font-weight: 600; }
    .badge-active { background: #22c55e22; color: var(--success); }
    .badge-inactive { background: #ef444422; color: var(--danger); }
    .badge-none { background: #71717a22; color: var(--text-muted); }
    .hidden { display: none; }
    @media (max-width: 768px) {
      .row { grid-template-columns: 1fr; }
      .grid { grid-template-columns: repeat(2, 1fr); }
    }
  </style>
</head>
<body>
  <header>
    <h1><span>Lumluay</span> POS Admin</h1>
    <div class="header-right">
      <select id="storeSelect" onchange="loadDashboard()">
        <option value="">Loading stores...</option>
      </select>
    </div>
  </header>
  <div class="tabs">
    <div class="tab active" onclick="showTab(this,&apos;overview&apos;)">Overview</div>
    <div class="tab" onclick="showTab(this,&apos;accounts&apos;)">Accounts</div>
    <div class="tab" onclick="showTab(this,&apos;inventory&apos;)">Inventory</div>
    <div class="tab" onclick="showTab(this,&apos;employees&apos;)">Employees</div>
  </div>
  <main>
    <div id="tab-overview">
      <div class="grid">
        <div class="card"><div class="card-label">Today Sales</div><div class="card-value" id="todaySales">&mdash;</div><div class="card-sub" id="todayCount">0 receipts</div></div>
        <div class="card"><div class="card-label">This Week</div><div class="card-value" id="weekSales">&mdash;</div><div class="card-sub" id="weekCount">0 receipts</div></div>
        <div class="card"><div class="card-label">Avg Ticket</div><div class="card-value" id="avgTicket">&mdash;</div></div>
        <div class="card"><div class="card-label">Customers</div><div class="card-value" id="customerCount">&mdash;</div></div>
        <div class="card"><div class="card-label">Active Items</div><div class="card-value" id="itemCount">&mdash;</div></div>
        <div class="card"><div class="card-label">Low Stock</div><div class="card-value" id="lowStockCount">&mdash;</div><div class="card-sub" style="color:var(--warning)">items below threshold</div></div>
      </div>
      <div class="row">
        <div class="chart-container"><div class="chart-title">Sales (Last 30 Days)</div><canvas id="salesChart" height="200"></canvas></div>
        <div class="chart-container"><div class="chart-title">Quick Stats</div><div id="quickStats" style="padding:20px;color:var(--text-muted);text-align:center">Select a store above</div></div>
      </div>
    </div>
    <div id="tab-accounts" class="hidden">
      <div class="card"><div class="chart-title">All Accounts &amp; Subscriptions</div>
        <table><thead><tr><th>Name</th><th>Email</th><th>Plan</th><th>Status</th><th>Expires</th><th>Stores</th></tr></thead>
        <tbody id="accountsTable"><tr><td colspan="6" style="text-align:center;color:var(--text-muted)">Loading...</td></tr></tbody></table>
      </div>
    </div>
    <div id="tab-inventory" class="hidden">
      <div class="card"><div class="chart-title">Low Stock Items</div>
        <table><thead><tr><th>Item</th><th>Current Qty</th><th>Threshold</th><th>Status</th></tr></thead>
        <tbody id="inventoryTable"><tr><td colspan="4" style="text-align:center;color:var(--text-muted)">Loading...</td></tr></tbody></table>
      </div>
    </div>
    <div id="tab-employees" class="hidden">
      <div class="card"><div class="chart-title">Employees</div>
        <table><thead><tr><th>Name</th><th>Role</th><th>Status</th></tr></thead>
        <tbody id="employeesTable"><tr><td colspan="3" style="text-align:center;color:var(--text-muted)">Loading...</td></tr></tbody></table>
      </div>
    </div>
  </main>
  <script>
    var salesChartInstance = null;
    function showTab(el, name) {
      document.querySelectorAll('[id^="tab-"]').forEach(function(e){e.classList.add('hidden')});
      document.querySelectorAll('.tab').forEach(function(e){e.classList.remove('active')});
      document.getElementById('tab-' + name).classList.remove('hidden');
      el.classList.add('active');
      if (name === 'accounts') loadAccounts();
      if (name === 'inventory') loadInventory();
      if (name === 'employees') loadEmployees();
    }
    function fmt(n) { return new Intl.NumberFormat('en-US',{minimumFractionDigits:0,maximumFractionDigits:0}).format(n) + ' LAK'; }
    function api(path, params) {
      var qs = new URLSearchParams(params || {}).toString();
      var url = '/dashboard/api/' + path + (qs ? '?' + qs : '');
      return fetch(url).then(function(r){return r.json()});
    }
    function loadDashboard() {
      var storeId = document.getElementById('storeSelect').value;
      if (!storeId) return;
      api('overview', {storeId: storeId}).then(function(d) {
        document.getElementById('todaySales').textContent = fmt(d.todaySales || 0);
        document.getElementById('todayCount').textContent = (d.todayReceiptCount || 0) + ' receipts';
        document.getElementById('weekSales').textContent = fmt(d.weekSales || 0);
        document.getElementById('weekCount').textContent = (d.weekReceiptCount || 0) + ' receipts';
        document.getElementById('avgTicket').textContent = fmt(d.avgTicket || 0);
        document.getElementById('customerCount').textContent = d.customerCount || 0;
        document.getElementById('itemCount').textContent = d.itemCount || 0;
        document.getElementById('lowStockCount').textContent = d.lowStockCount || 0;
        document.getElementById('quickStats').innerHTML = '<div style="text-align:left"><p style="margin-bottom:8px"><strong>' + d.employeeCount + '</strong> active employees</p><p style="margin-bottom:8px"><strong>' + d.customerCount + '</strong> customers</p><p><strong>' + d.lowStockCount + '</strong> low stock alerts</p></div>';
      }).catch(function(e){console.error(e)});
      loadSalesChart(storeId);
    }
    function loadSalesChart(storeId) {
      api('daily-sales', {storeId: storeId, days: 30}).then(function(data) {
        var labels = data.map(function(d){return d.date.substring(5)});
        var values = data.map(function(d){return d.total});
        if (salesChartInstance) salesChartInstance.destroy();
        salesChartInstance = new Chart(document.getElementById('salesChart'), {
          type: 'bar', data: {labels: labels, datasets: [{label:'Sales',data:values,backgroundColor:'#6366f166',borderColor:'#6366f1',borderWidth:1,borderRadius:4}]},
          options: {responsive:true,plugins:{legend:{display:false}},scales:{y:{grid:{color:'#2a2d3a'},ticks:{color:'#71717a'}},x:{grid:{display:false},ticks:{color:'#71717a',maxRotation:45}}}}
        });
      }).catch(function(e){console.error(e)});
    }
    function loadAccounts() {
      api('accounts').then(function(data) {
        var t = document.getElementById('accountsTable');
        if (!data.length) { t.innerHTML = '<tr><td colspan="6" style="text-align:center;color:var(--text-muted)">No accounts</td></tr>'; return; }
        t.innerHTML = data.map(function(a){return '<tr><td>'+(a.name||'')+'</td><td>'+a.email+'</td><td>'+a.plan+'</td><td><span class="badge badge-'+a.subscriptionStatus+'">'+a.subscriptionStatus+'</span></td><td>'+(a.expiresAt?new Date(a.expiresAt).toLocaleDateString():'')+'</td><td>'+a.storeCount+'</td></tr>'}).join('');
      }).catch(function(e){console.error(e)});
    }
    function loadInventory() {
      var storeId = document.getElementById('storeSelect').value;
      if (!storeId) return;
      api('low-stock', {storeId: storeId}).then(function(data) {
        var t = document.getElementById('inventoryTable');
        if (!data.length) { t.innerHTML = '<tr><td colspan="4" style="text-align:center;color:var(--text-muted)">All items in stock</td></tr>'; return; }
        t.innerHTML = data.map(function(i){return '<tr><td>Item #'+i.itemId+'</td><td>'+i.quantity+'</td><td>'+(i.threshold||'')+'</td><td><span class="badge badge-inactive">Low</span></td></tr>'}).join('');
      }).catch(function(e){console.error(e)});
    }
    function loadEmployees() {
      var storeId = document.getElementById('storeSelect').value;
      if (!storeId) return;
      api('employees', {storeId: storeId}).then(function(data) {
        var t = document.getElementById('employeesTable');
        if (!data.length) { t.innerHTML = '<tr><td colspan="3" style="text-align:center;color:var(--text-muted)">No employees</td></tr>'; return; }
        t.innerHTML = data.map(function(e){return '<tr><td>'+e.name+'</td><td>'+(e.roleId||'Unassigned')+'</td><td><span class="badge badge-'+(e.active?'active':'inactive')+'">'+(e.active?'Active':'Inactive')+'</span></td></tr>'}).join('');
      }).catch(function(e){console.error(e)});
    }
    (function init() {
      api('stores').then(function(stores) {
        var sel = document.getElementById('storeSelect');
        if (stores && stores.length) {
          sel.innerHTML = stores.map(function(s){return '<option value="'+s.id+'">'+s.name+'</option>'}).join('');
          loadDashboard();
        } else { sel.innerHTML = '<option>No stores found</option>'; }
      }).catch(function(e) {
        console.error(e);
        document.getElementById('storeSelect').innerHTML = '<option>Error loading</option>';
      });
    })();
  </script>
</body>
</html>
''';
