<%@ Page Title="" Language="C#" MasterPageFile="~/admin.master" AutoEventWireup="true" CodeFile="Viewuser.aspx.cs" Inherits="Viewuser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700&display=swap" rel="stylesheet" />
<style>
    body { font-family: 'Sora', sans-serif; background: #f1f5f9; }

    .page-header {
        background: linear-gradient(135deg, #1e3a5f, #2563eb);
        color: white; padding: 30px; border-radius: 16px;
        margin-bottom: 24px;
        box-shadow: 0 8px 25px rgba(37,99,235,0.3);
    }
    .page-header h3 { font-weight: 700; font-size: 1.6rem; margin: 0; }
    .page-header p  { margin: 6px 0 0; opacity: 0.85; font-size: 0.9rem; }

    .total-badge {
        background: rgba(255,255,255,0.2);
        border-radius: 20px; padding: 6px 18px;
        font-size: 0.85rem; font-weight: 600;
        display: inline-block; margin-top: 10px;
    }

    .users-card {
        background: #fff; border-radius: 16px;
        box-shadow: 0 10px 40px rgba(0,0,0,0.08);
        overflow: hidden;
    }

    /* SEARCH BAR */
    .search-bar {
        padding: 16px 20px;
        border-bottom: 1px solid #f1f5f9;
        display: flex; gap: 12px;
        align-items: center; flex-wrap: wrap;
    }
    .search-input {
        border: 1.5px solid #e2e8f0;
        border-radius: 8px; padding: 8px 14px;
        font-size: 0.88rem; outline: none;
        width: 260px; font-family: 'Sora', sans-serif;
    }
    .search-input:focus { border-color: #6366f1; }

    .table-wrapper { overflow-x: auto; }

    /* TABLE */
    .users-table {
        width: 100%;
        border-collapse: collapse;
        min-width: 700px;
    }
    .users-table thead {
        background: linear-gradient(90deg, #1e3a5f, #2563eb);
    }
    .users-table thead th {
        color: #fff; padding: 14px 16px;
        font-size: 0.75rem; font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.05em; text-align: left;
        white-space: nowrap;
    }
    .users-table thead th:first-child { text-align: center; }
    .users-table tbody tr {
        border-bottom: 1px solid #f1f5f9;
        transition: background 0.15s;
    }
    .users-table tbody tr:hover { background: #f8faff; }
    .users-table tbody tr:nth-child(even) { background: #fafbff; }
    .users-table tbody tr:nth-child(even):hover { background: #f0f4ff; }
    .users-table tbody td {
        padding: 14px 16px;
        font-size: 0.88rem;
        color: #334155;
        vertical-align: middle;
    }
    .users-table tbody td:first-child { text-align: center; }

    /* ID BADGE */
    .id-badge {
        background: #eff6ff; color: #2563eb;
        border-radius: 20px; padding: 3px 12px;
        font-weight: 700; font-size: 0.8rem;
        display: inline-block;
    }

    /* AVATAR */
    .user-avatar {
        width: 36px; height: 36px;
        border-radius: 50%;
        background: linear-gradient(135deg, #6366f1, #8b5cf6);
        color: #fff; font-weight: 700; font-size: 0.9rem;
        display: inline-flex; align-items: center;
        justify-content: center; margin-right: 8px;
        flex-shrink: 0;
    }
    .user-name-cell {
        display: flex; align-items: center;
    }
    .user-name { font-weight: 600; color: #1e293b; }
    .user-username {
        font-size: 0.78rem; color: #94a3b8;
        margin-top: 2px;
    }

    /* EMAIL */
    .email-text {
        color: #2563eb; font-size: 0.85rem;
    }

    /* CONTACT */
    .contact-badge {
        background: #f0fdf4; color: #059669;
        border-radius: 20px; padding: 3px 12px;
        font-size: 0.82rem; font-weight: 600;
        display: inline-block;
    }

    /* ADDRESS */
    .address-text {
        color: #64748b; font-size: 0.83rem;
        max-width: 200px; white-space: nowrap;
        overflow: hidden; text-overflow: ellipsis;
    }

    /* EMPTY */
    .empty-state {
        text-align: center; padding: 60px 20px; color: #94a3b8;
    }
</style>

<script type="text/javascript">
    function searchTable() {
        var input = document.getElementById('searchInput').value.toLowerCase();
        var rows = document.querySelectorAll('.users-table tbody tr');
        rows.forEach(function (row) {
            var text = row.innerText.toLowerCase();
            row.style.display = text.includes(input) ? '' : 'none';
        });
    }
</script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="container-fluid mt-4 mb-5">

    <!-- Header -->
    <div class="page-header">
        <div class="d-flex justify-content-between align-items-start flex-wrap gap-2">
            <div>
                <h3>&#128101; Registered Users</h3>
                <p>Manage all registered customers on the platform</p>
                <span class="total-badge">
                    &#9679; Total: <asp:Label ID="lblTotal" runat="server">0</asp:Label> Users
                </span>
            </div>
        </div>
    </div>

    <!-- Users Table Card -->
    <div class="users-card">

        <!-- Search Bar -->
        <div class="search-bar">
            <input type="text" id="searchInput"
                   class="search-input"
                   placeholder="&#128269; Search by name, email, contact..."
                   onkeyup="searchTable()" />
        </div>

        <div class="table-wrapper">
            <table class="users-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>User</th>
                        <th>Email</th>
                        <th>Contact</th>
                        <th>Address</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="Repeater1" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <span class="id-badge">#<%# Eval("id") %></span>
                                </td>
                                <td>
                                    <div class="user-name-cell">
                                        <div class="user-avatar">
                                            <%# Eval("Name") != null && Eval("Name").ToString().Length > 0
                                                ? Eval("Name").ToString().Substring(0,1).ToUpper()
                                                : "U" %>
                                        </div>
                                        <div>
                                            <div class="user-name"><%# Eval("Name") %></div>
                                            <div class="user-username">@<%# Eval("Username") %></div>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <span class="email-text"><%# Eval("Emailid") %></span>
                                </td>
                                <td>
                                    <span class="contact-badge">&#128222; <%# Eval("Contactno") %></span>
                                </td>
                                <td>
                                    <div class="address-text" title='<%# Eval("Address") %>'>
                                        <%# Eval("Address") %>
                                    </div>
                                </td>
                            </tr>
                        </ItemTemplate>
                        <AlternatingItemTemplate>
                            <tr>
                                <td>
                                    <span class="id-badge">#<%# Eval("id") %></span>
                                </td>
                                <td>
                                    <div class="user-name-cell">
                                        <div class="user-avatar">
                                            <%# Eval("Name") != null && Eval("Name").ToString().Length > 0
                                                ? Eval("Name").ToString().Substring(0,1).ToUpper()
                                                : "U" %>
                                        </div>
                                        <div>
                                            <div class="user-name"><%# Eval("Name") %></div>
                                            <div class="user-username">@<%# Eval("Username") %></div>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <span class="email-text"><%# Eval("Emailid") %></span>
                                </td>
                                <td>
                                    <span class="contact-badge">&#128222; <%# Eval("Contactno") %></span>
                                </td>
                                <td>
                                    <div class="address-text" title='<%# Eval("Address") %>'>
                                        <%# Eval("Address") %>
                                    </div>
                                </td>
                            </tr>
                        </AlternatingItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>

            <!-- Empty State -->
            <asp:Panel ID="PanelEmpty" runat="server" Visible="false">
                <div class="empty-state">
                    <div style="font-size:3rem;">&#128101;</div>
                    <h5 class="mt-3">No users registered yet!</h5>
                    <p>Users will appear here once they register.</p>
                </div>
            </asp:Panel>
        </div>
    </div>

</div>
</asp:Content>