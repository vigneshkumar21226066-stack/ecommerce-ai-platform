<%@ Page Title="" Language="C#" MasterPageFile="~/admin.master" AutoEventWireup="true" CodeFile="Adminviewnewrequest.aspx.cs" Inherits="Adminviewnewrequest" %>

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
    .stat-card.red    { border-color: #dc2626; }
    .stat-card.orange { border-color: #ea580c; }
    .stat-num {
        font-size: 1.8rem; font-weight: 700; color: #1e293b;
    }
    .stat-label {
        font-size: 0.72rem; color: #64748b;
        font-weight: 700; text-transform: uppercase;
        letter-spacing: 0.05em; margin-top: 4px;
    }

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

    .requests-table {
        width: 100%; border-collapse: collapse;
        min-width: 900px;
    }
    .requests-table thead {
        background: linear-gradient(90deg, #1e3a5f, #2563eb);
    }
    .requests-table thead th {
        color: #fff; padding: 14px 16px;
        font-size: 0.75rem; font-weight: 700;
        text-transform: uppercase; letter-spacing: 0.05em;
        text-align: center; white-space: nowrap;
    }
    .requests-table tbody tr {
        border-bottom: 1px solid #f1f5f9;
        transition: background 0.15s;
    }
    .requests-table tbody tr:hover { background: #f8faff; }
    .requests-table tbody tr:nth-child(even) { background: #fafbff; }
    .requests-table tbody tr:nth-child(even):hover { background: #f0f4ff; }
    .requests-table tbody td {
        padding: 14px 16px; font-size: 0.88rem;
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

    .status-request {
        background: #fff7ed; color: #ea580c;
        border-radius: 20px; padding: 5px 14px;
        font-size: 0.78rem; font-weight: 700;
        display: inline-block;
    }
    .status-accepted {
        background: #f0fdf4; color: #16a34a;
        border-radius: 20px; padding: 5px 14px;
        font-size: 0.78rem; font-weight: 700;
        display: inline-block;
    }
    .status-rejected {
        background: #fef2f2; color: #dc2626;
        border-radius: 20px; padding: 5px 14px;
        font-size: 0.78rem; font-weight: 700;
        display: inline-block;
    }

    .design-img {
        width: 75px; height: 75px;
        border-radius: 10px; object-fit: cover;
        border: 2px solid #e2e8f0;
        box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        transition: transform 0.2s; cursor: pointer;
    }
    .design-img:hover {
        transform: scale(1.6);
        z-index: 10; position: relative;
    }
    .ai-img {
        width: 75px; height: 75px;
        border-radius: 10px; object-fit: cover;
        border: 2px solid #6366f1;
        box-shadow: 0 2px 8px rgba(99,102,241,0.2);
        transition: transform 0.2s; cursor: pointer;
    }
    .ai-img:hover {
        transform: scale(1.6);
        z-index: 10; position: relative;
    }
    .img-label {
        font-size: 0.68rem; color: #64748b;
        font-weight: 700; text-transform: uppercase;
        margin-top: 5px;
    }
    .ai-label {
        font-size: 0.68rem; color: #6366f1;
        font-weight: 700; text-transform: uppercase;
        margin-top: 5px;
    }

    .price-input {
        border: 1.5px solid #e2e8f0 !important;
        border-radius: 8px !important;
        padding: 7px 12px !important;
        font-size: 0.88rem !important;
        font-family: 'Sora', sans-serif !important;
        text-align: center; width: 110px;
        outline: none;
    }
    .price-input:focus {
        border-color: #6366f1 !important;
        box-shadow: 0 0 0 3px rgba(99,102,241,0.1) !important;
    }

    .btn-confirm-req {
        background: linear-gradient(90deg, #059669, #0891b2);
        color: #fff; border: none;
        border-radius: 20px; padding: 6px 16px;
        font-size: 0.78rem; font-weight: 700;
        cursor: pointer; transition: opacity 0.2s;
        font-family: 'Sora', sans-serif;
        margin-bottom: 6px; display: block; width: 100%;
    }
    .btn-confirm-req:hover { opacity: 0.85; }

    .btn-reject-req {
        background: linear-gradient(90deg, #dc2626, #ea580c);
        color: #fff; border: none;
        border-radius: 20px; padding: 6px 16px;
        font-size: 0.78rem; font-weight: 700;
        cursor: pointer; transition: opacity 0.2s;
        font-family: 'Sora', sans-serif;
        display: block; width: 100%;
    }
    .btn-reject-req:hover { opacity: 0.85; }

    .table-wrapper { overflow-x: auto; }
</style>

<script type="text/javascript">
    function searchTable() {
        var input = document.getElementById('searchInput').value.toLowerCase();
        var rows = document.querySelectorAll('.requests-table tbody tr');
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
            <h4>&#127912; Custom Design Requests</h4>
            <p>Review, price and confirm user tile design requests</p>
        </div>
        <div>
            <span class="total-badge">
                &#9679; Total:
                <asp:Label ID="lblTotal" runat="server">0</asp:Label> Requests
            </span>
        </div>
    </div>

    <!-- Stats -->
    <div class="stats-row">
        <div class="stat-card blue">
            <div class="stat-num">
                <asp:Label ID="lblAll" runat="server">0</asp:Label>
            </div>
            <div class="stat-label">Total</div>
        </div>
        <div class="stat-card orange">
            <div class="stat-num">
                <asp:Label ID="lblPending" runat="server">0</asp:Label>
            </div>
            <div class="stat-label">Pending</div>
        </div>
        <div class="stat-card green">
            <div class="stat-num">
                <asp:Label ID="lblAccepted" runat="server">0</asp:Label>
            </div>
            <div class="stat-label">Accepted</div>
        </div>
        <div class="stat-card red">
            <div class="stat-num">
                <asp:Label ID="lblRejected" runat="server">0</asp:Label>
            </div>
            <div class="stat-label">Rejected</div>
        </div>
    </div>

    <!-- Main Card -->
    <div class="main-card">
        <div class="search-bar">
            <input type="text" id="searchInput"
                   class="search-input"
                   placeholder="Search by username..."
                   onkeyup="searchTable()" />
        </div>

        <div class="table-wrapper">
            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                CssClass="requests-table"
                OnRowCommand="GridView1_RowCommand"
                GridLines="None">
                <Columns>

                    <asp:TemplateField HeaderText="ID">
                        <ItemTemplate>
                            <span class="id-badge">#<%# Eval("id") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="User">
                        <ItemTemplate>
                            <span class="user-badge">
                                &#128100; <%# Eval("username") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Drawing">
                        <ItemTemplate>
                            <img src='<%# ResolveUrl("~/request/" + Eval("drawingdesign")) %>'
                                 class="design-img" alt="Drawing" />
                            <div class="img-label">User Drawing</div>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="AI Image">
                        <ItemTemplate>
                            <%# !string.IsNullOrEmpty(Eval("aigeneratedimage") as string)
                                ? "<img src='" + ResolveUrl("~/generated/" + Eval("aigeneratedimage")) + "' class='ai-img' alt='AI' /><div class='ai-label'>AI Generated</div>"
                                : "<span style='color:#cbd5e1;font-size:0.8rem;font-style:italic;'>No AI Image</span>" %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Set Price (&#8377;)">
                        <ItemTemplate>
                            <asp:TextBox ID="txtPrice" runat="server"
                                Text='<%# Eval("price") %>'
                                CssClass="price-input"
                                placeholder="0.00"></asp:TextBox>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <%# Eval("status").ToString() == "Request"
                                ? "<span class='status-request'>&#9203; Pending</span>"
                                : Eval("status").ToString() == "Accepted"
                                ? "<span class='status-accepted'>&#10003; Accepted</span>"
                                : "<span class='status-rejected'>&#10007; Rejected</span>" %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <div style="min-width:100px;">
                                <asp:Button ID="btnConfirm" runat="server"
                                    Text="✓ Confirm"
                                    CssClass="btn-confirm-req"
                                    CommandName="confirm"
                                    CommandArgument='<%# Eval("id") %>'
                                    Visible='<%# Eval("status").ToString()=="Request" %>' />
                                <asp:Button ID="btnReject" runat="server"
                                    Text="✗ Reject"
                                    CssClass="btn-reject-req"
                                    CommandName="reject"
                                    CommandArgument='<%# Eval("id") %>'
                                    Visible='<%# Eval("status").ToString()=="Request" %>' />
                                <%# Eval("status").ToString() != "Request"
                                    ? "<span style='color:#94a3b8;font-size:0.82rem;'>Completed</span>"
                                    : "" %>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>
                <EmptyDataTemplate>
                    <div style="text-align:center;padding:60px 20px;color:#94a3b8;">
                        <div style="font-size:3rem;">&#127912;</div>
                        <h5 style="margin-top:12px;">No design requests yet!</h5>
                        <p>Customer requests will appear here.</p>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>

</div>
</asp:Content>