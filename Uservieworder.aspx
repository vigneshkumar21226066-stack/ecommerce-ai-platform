<%@ Page Title="" Language="C#" MasterPageFile="~/user.master" AutoEventWireup="true" CodeFile="Uservieworder.aspx.cs" Inherits="Uservieworder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700&display=swap" rel="stylesheet" />
<style>
    body { font-family: 'Sora', sans-serif; }

    .page-header {
        background: linear-gradient(135deg, #1e3a5f, #2563eb);
        color: white; padding: 30px; border-radius: 16px;
        margin-bottom: 24px; text-align: center;
        box-shadow: 0 8px 25px rgba(37,99,235,0.3);
    }
    .page-header h3 { font-weight: 700; font-size: 1.8rem; margin: 0; }
    .page-header p  { margin: 5px 0 0; opacity: 0.85; font-size: 0.9rem; }

    /* STATS */
    .stats-row { display: flex; gap: 16px; margin-bottom: 24px; flex-wrap: wrap; }
    .stat-card {
        flex: 1; min-width: 130px; background: #fff;
        border-radius: 12px; padding: 16px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.06);
        text-align: center; border-top: 4px solid;
    }
    .stat-card.blue   { border-color: #2563eb; }
    .stat-card.green  { border-color: #059669; }
    .stat-card.orange { border-color: #ea580c; }
    .stat-card.purple { border-color: #7c3aed; }
    .stat-num   { font-size: 1.8rem; font-weight: 700; color: #1e293b; }
    .stat-label {
        font-size: 0.72rem; color: #64748b;
        font-weight: 700; text-transform: uppercase;
        letter-spacing: 0.05em; margin-top: 4px;
    }

    /* CARD */
    .orders-card {
        background: #fff; border-radius: 16px;
        box-shadow: 0 10px 40px rgba(0,0,0,0.08);
        overflow: hidden;
    }
    .table-wrapper { overflow-x: auto; }

    /* ✅ CLEAN TABLE - no nested table issues */
    .orders-table {
        width: 100%;
        border-collapse: collapse;
        min-width: 700px;
    }
    .orders-table thead {
        background: linear-gradient(90deg, #1e3a5f, #2563eb);
    }
    .orders-table thead th {
        color: #fff;
        padding: 14px 16px 14px 30px;
        font-size: 0.75rem;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        text-align: center;
        white-space: nowrap;
    }
    .orders-table tbody tr {
        border-bottom: 1px solid #f1f5f9;
        transition: background 0.15s;
    }
    .orders-table tbody tr:hover { background: #f8faff; }
    .orders-table tbody tr.alt-row { background: #fafbff; }
    .orders-table tbody tr.alt-row:hover { background: #f0f4ff; }
    .orders-table tbody td {
        padding: 13px 16px;
        font-size: 0.88rem;
        color: #334155;
        text-align: center;
        vertical-align: middle;
        white-space: nowrap;
    }

    /* BADGES */
    .id-badge {
        background: #eff6ff; color: #2563eb;
        border-radius: 20px; padding: 3px 12px;
        font-weight: 700; font-size: 0.8rem;
    }
    .amount-text { font-weight: 700; color: #059669; }
    .payment-badge {
        background: #f5f3ff; color: #7c3aed;
        border-radius: 20px; padding: 4px 12px;
        font-size: 0.78rem; font-weight: 600;
    }
    .status-badge {
        padding: 5px 14px; border-radius: 20px;
        font-size: 0.75rem; font-weight: 700;
    }
    .status-request   { background: #fff7ed; color: #ea580c; }
    .status-confirmed { background: #f0fdf4; color: #16a34a; }
    .status-paid      { background: #eff6ff; color: #2563eb; }
    .status-rejected  { background: #fef2f2; color: #dc2626; }
    .status-default   { background: #f1f5f9; color: #64748b; }

    /* EMPTY */
    .empty-state { text-align: center; padding: 60px 20px; color: #94a3b8; }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="container mt-4 mb-5">

    <!-- Header -->
    <div class="page-header">
        <h3>&#128666; My Orders</h3>
        <p>Track all your purchases and payment status</p>
    </div>

    <!-- Stats Row -->
    <div class="stats-row">
        <div class="stat-card blue">
            <div class="stat-num">
                <asp:Label ID="lblTotal" runat="server">0</asp:Label>
            </div>
            <div class="stat-label">Total Orders</div>
        </div>
        <div class="stat-card green">
            <div class="stat-num">
                <asp:Label ID="lblPaid" runat="server">0</asp:Label>
            </div>
            <div class="stat-label">Paid</div>
        </div>
        <div class="stat-card orange">
            <div class="stat-num">
                <asp:Label ID="lblPending" runat="server">0</asp:Label>
            </div>
            <div class="stat-label">Pending</div>
        </div>
        <div class="stat-card purple">
            <div class="stat-num">
                ₹<asp:Label ID="lblSpent" runat="server">0</asp:Label>
            </div>
            <div class="stat-label">Total Spent</div>
        </div>
    </div>

    <!-- Orders Table -->
    <div class="orders-card">
        <div class="table-wrapper">
            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                CssClass="orders-table"
                AllowPaging="True"
                PageSize="8"
                PagerStyle-CssClass="pager"
                OnPageIndexChanging="GridView1_PageIndexChanging"
                OnSelectedIndexChanged="GridView1_SelectedIndexChanged"
                GridLines="None">
                <Columns>

                    <asp:TemplateField HeaderText="ID">
                        <ItemTemplate>
                            <span class="id-badge">#<%# Eval("id") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="Itemname"    HeaderText="Item" />
                    <asp:BoundField DataField="Categories"  HeaderText="Category" />
                    <asp:BoundField DataField="Quantity"    HeaderText="Qty" />

                    <asp:TemplateField HeaderText="Price">
                        <ItemTemplate>
                            <span class="amount-text">₹<%# Eval("Cost") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Total">
                        <ItemTemplate>
                            <span class="amount-text">₹<%# Eval("Totalcost") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="Purchasedate" HeaderText="Date" />

                    <asp:TemplateField HeaderText="Payment">
                        <ItemTemplate>
                            <span class="payment-badge"><%# Eval("Paymenttype") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <%#
                                Eval("Status").ToString() == "Paid"      ? "<span class='status-badge status-paid'>✓ Paid</span>" :
                                Eval("Status").ToString() == "Request"   ? "<span class='status-badge status-request'>⏳ Pending</span>" :
                                Eval("Status").ToString() == "Confirmed" ? "<span class='status-badge status-confirmed'>✓ Confirmed</span>" :
                                Eval("Status").ToString() == "Rejected"  ? "<span class='status-badge status-rejected'>✗ Rejected</span>" :
                                "<span class='status-badge status-default'>" + Eval("Status") + "</span>"
                            %>
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

                <HeaderStyle CssClass="orders-header" />
                <RowStyle CssClass="orders-row" />
                <EmptyDataTemplate>
                    <div class="empty-state">
                        <span>&#128666;</span>
                        <h5>No orders yet!</h5>
                        <p>Start shopping to see your orders here.</p>
                        <a href="Product.aspx" class="btn btn-primary btn-sm mt-2">
                            Browse Products
                        </a>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>

</div>
</asp:Content>