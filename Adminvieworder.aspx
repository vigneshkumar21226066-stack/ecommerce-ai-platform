<%@ Page Title="" Language="C#" MasterPageFile="~/admin.master" AutoEventWireup="true" CodeFile="Adminvieworder.aspx.cs" Inherits="Adminvieworder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700&display=swap" rel="stylesheet" />
<style>
    body, html { font-family: 'Sora', sans-serif !important; }

    .admin-login-bg {
        background-color: #f1f5f9 !important;
        background-image:
            linear-gradient(rgba(37,99,235,0.06) 1px, transparent 1px),
            linear-gradient(90deg, rgba(37,99,235,0.06) 1px, transparent 1px) !important;
        background-size: 40px 40px !important;
        min-height: 100vh;
        display: block !important;
        padding: 30px 0;
    }

    .page-header {
        background: linear-gradient(135deg, #1e3a5f, #2563eb);
        color: white; padding: 28px 30px;
        border-radius: 16px; margin-bottom: 24px;
        box-shadow: 0 8px 25px rgba(37,99,235,0.3);
        display: flex; justify-content: space-between;
        align-items: center; flex-wrap: wrap; gap: 12px;
    }
    .page-header h4 { font-weight: 700; font-size: 1.5rem; margin: 0; }
    .page-header p  { margin: 5px 0 0; opacity: 0.85; font-size: 0.88rem; }

    .total-badge {
        background: rgba(255,255,255,0.2);
        border-radius: 20px; padding: 6px 18px;
        font-size: 0.85rem; font-weight: 600;
    }

    /* STATS */
    .stats-row {
        display: flex; gap: 16px;
        margin-bottom: 24px; flex-wrap: wrap;
    }
    .stat-card {
        flex: 1; min-width: 130px; background: #fff;
        border-radius: 12px; padding: 16px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.06);
        text-align: center; border-top: 4px solid;
    }
    .stat-card.blue   { border-color: #2563eb; }
    .stat-card.green  { border-color: #059669; }
    .stat-card.orange { border-color: #ea580c; }
    .stat-num {
        font-size: 1.8rem; font-weight: 700; color: #1e293b;
    }
    .stat-label {
        font-size: 0.72rem; color: #64748b;
        font-weight: 700; text-transform: uppercase;
        letter-spacing: 0.05em; margin-top: 4px;
    }

    /* SEARCH */
    .search-bar {
        padding: 16px 20px;
        border-bottom: 1px solid #f1f5f9;
        display: flex; gap: 12px; flex-wrap: wrap;
        align-items: center;
    }
    .search-input {
        border: 1.5px solid #e2e8f0; border-radius: 8px;
        padding: 8px 14px; font-size: 0.88rem;
        outline: none; width: 260px;
        font-family: 'Sora', sans-serif;
    }
    .search-input:focus { border-color: #6366f1; }

    .main-card {
        background: #fff; border-radius: 16px;
        box-shadow: 0 10px 40px rgba(0,0,0,0.08);
        overflow: hidden;
    }

    .orders-table {
        width: 100%; border-collapse: collapse;
        min-width: 800px;
    }
    .orders-table thead {
        background: linear-gradient(90deg, #1e3a5f, #2563eb);
    }
    .orders-table thead th {
        color: #fff; padding: 14px 16px;
        font-size: 0.75rem; font-weight: 700;
        text-transform: uppercase; letter-spacing: 0.05em;
        text-align: center; white-space: nowrap;
    }
    .orders-table tbody tr {
        border-bottom: 1px solid #f1f5f9;
        transition: background 0.15s;
    }
    .orders-table tbody tr:hover { background: #f8faff; }
    .orders-table tbody tr:nth-child(even) { background: #fafbff; }
    .orders-table tbody tr:nth-child(even):hover { background: #f0f4ff; }
    .orders-table tbody td {
        padding: 13px 16px; font-size: 0.88rem;
        color: #334155; vertical-align: middle;
        text-align: center;
    }

    .id-badge {
        background: #eff6ff; color: #2563eb;
        border-radius: 20px; padding: 3px 12px;
        font-weight: 700; font-size: 0.8rem;
        display: inline-block;
    }
    .user-badge {
        background: #f5f3ff; color: #7c3aed;
        border-radius: 20px; padding: 4px 12px;
        font-size: 0.82rem; font-weight: 600;
        display: inline-block;
    }
    .payment-badge {
        background: #f0f9ff; color: #0891b2;
        border-radius: 20px; padding: 4px 12px;
        font-size: 0.78rem; font-weight: 600;
        display: inline-block;
    }
    .amount-text {
        font-weight: 700; color: #059669; font-size: 0.95rem;
    }
    .qty-badge {
        background: #fff7ed; color: #ea580c;
        border-radius: 20px; padding: 3px 12px;
        font-size: 0.82rem; font-weight: 600;
        display: inline-block;
    }

    /* STATUS */
    .status-confirmed {
        background: #f0fdf4; color: #16a34a;
        border-radius: 20px; padding: 5px 14px;
        font-size: 0.78rem; font-weight: 700;
        display: inline-block;
    }
    .status-pending {
        background: #fff7ed; color: #ea580c;
        border-radius: 20px; padding: 5px 14px;
        font-size: 0.78rem; font-weight: 700;
        display: inline-block;
    }

    /* CONFIRM BTN */
    .btn-confirm-order {
        background: linear-gradient(90deg, #059669, #0891b2);
        color: #fff; border: none;
        border-radius: 20px; padding: 6px 16px;
        font-size: 0.78rem; font-weight: 700;
        cursor: pointer; transition: opacity 0.2s;
        font-family: 'Sora', sans-serif;
    }
    .btn-confirm-order:hover { opacity: 0.85; }

    .table-wrapper { overflow-x: auto; }

    /* EMPTY */
    .empty-state {
        text-align: center; padding: 60px 20px; color: #94a3b8;
    }
</style>

<script type="text/javascript">
    function searchTable() {
        var input = document.getElementById('searchInput').value.toLowerCase();
        var rows = document.querySelectorAll('.orders-table tbody tr');
        rows.forEach(function (row) {
            row.style.display = row.innerText.toLowerCase().includes(input) ? '' : 'none';
        });
    }
</script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="container-fluid py-4">

    <!-- Header -->
    <div class="page-header">
        <div>
            <h4>&#128230; Manage User Orders</h4>
            <p>View and confirm all customer orders</p>
        </div>
        <div style="text-align:right;">
            <span class="total-badge">
                &#9679; Total:
                <asp:Label ID="lblTotal" runat="server">0</asp:Label> Orders
            </span>
        </div>
    </div>

    <!-- Stats -->
    <div class="stats-row">
        <div class="stat-card blue">
            <div class="stat-num">
                <asp:Label ID="lblAllOrders" runat="server">0</asp:Label>
            </div>
            <div class="stat-label">Total Orders</div>
        </div>
        <div class="stat-card green">
            <div class="stat-num">
                <asp:Label ID="lblConfirmed" runat="server">0</asp:Label>
            </div>
            <div class="stat-label">Confirmed</div>
        </div>
        <div class="stat-card orange">
            <div class="stat-num">
                <asp:Label ID="lblPending" runat="server">0</asp:Label>
            </div>
            <div class="stat-label">Pending</div>
        </div>
    </div>

    <!-- Main Card -->
    <div class="main-card">
        <div class="search-bar">
            <input type="text" id="searchInput"
                   class="search-input"
                   placeholder="Search orders by item, user..."
                   onkeyup="searchTable()" />
        </div>

        <div class="table-wrapper">
            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                CssClass="orders-table"
                OnRowCommand="GridView1_RowCommand"
                GridLines="None">
                <Columns>

                    <asp:TemplateField HeaderText="ID">
                        <ItemTemplate>
                            <span class="id-badge">#<%# Eval("id") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Item">
                        <ItemTemplate>
                            <span style="font-weight:600;"><%# Eval("Itemname") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="User">
                        <ItemTemplate>
                            <span class="user-badge">&#128100; <%# Eval("username") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Qty">
                        <ItemTemplate>
                            <span class="qty-badge"><%# Eval("Quantity") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Total">
                        <ItemTemplate>
                            <span class="amount-text">&#8377;<%# Eval("Totalcost") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Payment">
                        <ItemTemplate>
                            <span class="payment-badge"><%# Eval("Paymenttype") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <%# Eval("Status").ToString() == "Confirm"
                                ? "<span class='status-confirmed'>&#10003; Confirmed</span>"
                                : "<span class='status-pending'>&#9203; Pending</span>" %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:Button ID="btnConfirm" runat="server"
                                Text="✓ Confirm"
                                CommandName="confirm"
                                CommandArgument='<%# Eval("id") %>'
                                CssClass="btn-confirm-order"
                                Visible='<%# Eval("Status").ToString() != "Confirm" %>' />
                            <%# Eval("Status").ToString() == "Confirm"
                                ? "<span style='color:#94a3b8;font-size:0.82rem;'>Done</span>"
                                : "" %>
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>
                <EmptyDataTemplate>
                    <div class="empty-state">
                        <div style="font-size:3rem;">&#128230;</div>
                        <h5 class="mt-3">No orders yet!</h5>
                        <p>Customer orders will appear here.</p>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>

</div>
</asp:Content>