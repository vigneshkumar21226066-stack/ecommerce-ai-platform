<%@ Page Title="" Language="C#" MasterPageFile="~/admin.master" AutoEventWireup="true" CodeFile="Adminhome.aspx.cs" Inherits="Adminhome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700&display=swap" rel="stylesheet" />
<style>
    body { font-family: 'Sora', sans-serif; background: #f1f5f9; }

    .welcome-header {
        background: linear-gradient(135deg, #1e3a5f, #2563eb);
        color: white;
        padding: 40px;
        border-radius: 16px;
        margin-bottom: 30px;
        box-shadow: 0 8px 25px rgba(37,99,235,0.3);
    }
    .welcome-header h2 {
        font-weight: 700;
        font-size: 2rem;
        margin: 0;
    }
    .welcome-header p {
        margin: 8px 0 0;
        opacity: 0.85;
        font-size: 0.95rem;
    }

    /* STAT CARDS */
    .stat-card {
        background: #fff;
        border-radius: 14px;
        padding: 24px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.07);
        border-left: 5px solid;
        display: flex;
        align-items: center;
        gap: 18px;
        transition: transform 0.2s;
    }
    .stat-card:hover { transform: translateY(-4px); }
    .stat-card.blue   { border-color: #2563eb; }
    .stat-card.green  { border-color: #059669; }
    .stat-card.orange { border-color: #ea580c; }
    .stat-card.purple { border-color: #7c3aed; }

    .stat-icon {
        width: 55px; height: 55px;
        border-radius: 12px;
        display: flex; align-items: center;
        justify-content: center;
        font-size: 1.6rem;
        flex-shrink: 0;
    }
    .stat-icon.blue   { background: #eff6ff; }
    .stat-icon.green  { background: #f0fdf4; }
    .stat-icon.orange { background: #fff7ed; }
    .stat-icon.purple { background: #f5f3ff; }

    .stat-info { flex: 1; }
    .stat-num {
        font-size: 2rem;
        font-weight: 700;
        color: #1e293b;
        line-height: 1;
    }
    .stat-label {
        font-size: 0.78rem;
        color: #64748b;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        margin-top: 4px;
    }

    /* QUICK LINKS */
    .quick-card {
        background: #fff;
        border-radius: 14px;
        padding: 24px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.07);
        text-align: center;
        text-decoration: none;
        color: #1e293b;
        display: block;
        transition: all 0.2s;
        border: 1.5px solid #e2e8f0;
    }
    .quick-card:hover {
        border-color: #6366f1;
        box-shadow: 0 8px 25px rgba(99,102,241,0.15);
        transform: translateY(-4px);
        color: #4f46e5;
        text-decoration: none;
    }
    .quick-icon {
        font-size: 2.2rem;
        margin-bottom: 10px;
        display: block;
    }
    .quick-label {
        font-weight: 700;
        font-size: 0.9rem;
    }
    .quick-desc {
        font-size: 0.78rem;
        color: #94a3b8;
        margin-top: 4px;
    }

    /* RECENT SECTION */
    .section-card {
        background: #fff;
        border-radius: 14px;
        padding: 24px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.07);
        margin-bottom: 20px;
    }
    .section-title {
        font-weight: 700;
        font-size: 1rem;
        color: #1e293b;
        margin-bottom: 16px;
        padding-bottom: 10px;
        border-bottom: 2px solid #f1f5f9;
        display: flex;
        align-items: center;
        gap: 8px;
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="container-fluid mt-4 mb-5">

    <!-- Welcome Header -->
    <div class="welcome-header">
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3">
            <div>
                <h2>&#128075; Welcome, Admin!</h2>
                <p>Here's what's happening with DTamilnadu Traders today.</p>
            </div>
            <div style="text-align:right;">
                <div style="font-size:0.85rem;opacity:0.8;">Today</div>
                <div style="font-size:1.1rem;font-weight:700;">
                    <%= DateTime.Now.ToString("dd MMM yyyy") %>
                </div>
            </div>
        </div>
    </div>

    <!-- Stats Row -->
    <div class="row g-3 mb-4">
        <div class="col-md-3 col-sm-6">
            <div class="stat-card blue">
                <div class="stat-icon blue">&#128101;</div>
                <div class="stat-info">
                    <div class="stat-num">
                        <asp:Label ID="lblUsers" runat="server">0</asp:Label>
                    </div>
                    <div class="stat-label">Total Users</div>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-sm-6">
            <div class="stat-card green">
                <div class="stat-icon green">&#128230;</div>
                <div class="stat-info">
                    <div class="stat-num">
                        <asp:Label ID="lblOrders" runat="server">0</asp:Label>
                    </div>
                    <div class="stat-label">Total Orders</div>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-sm-6">
            <div class="stat-card orange">
                <div class="stat-icon orange">&#127912;</div>
                <div class="stat-info">
                    <div class="stat-num">
                        <asp:Label ID="lblRequests" runat="server">0</asp:Label>
                    </div>
                    <div class="stat-label">Design Requests</div>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-sm-6">
            <div class="stat-card purple">
                <div class="stat-icon purple">&#128218;</div>
                <div class="stat-info">
                    <div class="stat-num">
                        <asp:Label ID="lblProducts" runat="server">0</asp:Label>
                    </div>
                    <div class="stat-label">Products</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Links -->
    <div class="section-card">
        <div class="section-title">&#9889; Quick Actions</div>
        <div class="row g-3">
            <div class="col-md-2 col-sm-4 col-6">
                <a href="Adddesign.aspx" class="quick-card">
                    <span class="quick-icon">&#10133;</span>
                    <div class="quick-label">Add Product</div>
                    <div class="quick-desc">Add new tile</div>
                </a>
            </div>
            <div class="col-md-2 col-sm-4 col-6">
                <a href="Viewdesign.aspx" class="quick-card">
                    <span class="quick-icon">&#128247;</span>
                    <div class="quick-label">View Products</div>
                    <div class="quick-desc">Manage catalog</div>
                </a>
            </div>
            <div class="col-md-2 col-sm-4 col-6">
                <a href="Adminviewnewrequest.aspx" class="quick-card">
                    <span class="quick-icon">&#127912;</span>
                    <div class="quick-label">Design Requests</div>
                    <div class="quick-desc">Review requests</div>
                </a>
            </div>
            <div class="col-md-2 col-sm-4 col-6">
                <a href="Adminvieworder.aspx" class="quick-card">
                    <span class="quick-icon">&#128230;</span>
                    <div class="quick-label">View Orders</div>
                    <div class="quick-desc">Manage orders</div>
                </a>
            </div>
            <div class="col-md-2 col-sm-4 col-6">
                <a href="Adminviewuser.aspx" class="quick-card">
                    <span class="quick-icon">&#128101;</span>
                    <div class="quick-label">View Users</div>
                    <div class="quick-desc">Manage users</div>
                </a>
            </div>
            <div class="col-md-2 col-sm-4 col-6">
                <a href="Adminlogin.aspx" class="quick-card">
                    <span class="quick-icon">&#128275;</span>
                    <div class="quick-label">Logout</div>
                    <div class="quick-desc">Sign out</div>
                </a>
            </div>
        </div>
    </div>

</div>
</asp:Content>