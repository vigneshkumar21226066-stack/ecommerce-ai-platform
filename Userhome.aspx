<%@ Page Title="" Language="C#" MasterPageFile="~/user.master" AutoEventWireup="true" CodeFile="Userhome.aspx.cs" Inherits="Userhome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700;800&display=swap" rel="stylesheet" />
<style>
    body, html { font-family: 'Sora', sans-serif !important; }

    /* ✅ Override user.master white background */
    .admin-login-bg {
        background-color: #f1f5f9 !important;
        background-image:
            linear-gradient(rgba(37,99,235,0.05) 1px, transparent 1px),
            linear-gradient(90deg, rgba(37,99,235,0.05) 1px, transparent 1px) !important;
        background-size: 40px 40px !important;
        min-height: 100vh;
        display: block !important;
        padding: 0;
    }

    /* HERO SECTION */
    .hero-section {
        background: linear-gradient(135deg, #1e3a5f 0%, #2563eb 50%, #6366f1 100%);
        color: white;
        padding: 80px 40px;
        text-align: center;
        position: relative;
        overflow: hidden;
    }
    .hero-section::before {
        content: '';
        position: absolute;
        top: -50%; left: -50%;
        width: 200%; height: 200%;
        background-image:
            linear-gradient(rgba(255,255,255,0.03) 1px, transparent 1px),
            linear-gradient(90deg, rgba(255,255,255,0.03) 1px, transparent 1px);
        background-size: 40px 40px;
        pointer-events: none;
    }
    .hero-section::after {
        content: '';
        position: absolute;
        bottom: -60px; right: -60px;
        width: 300px; height: 300px;
        background: radial-gradient(circle, rgba(255,255,255,0.08), transparent 70%);
        border-radius: 50%;
        pointer-events: none;
    }
    .hero-badge {
        background: rgba(255,255,255,0.15);
        border: 1px solid rgba(255,255,255,0.3);
        border-radius: 20px; padding: 6px 20px;
        font-size: 0.82rem; font-weight: 600;
        display: inline-block; margin-bottom: 20px;
        backdrop-filter: blur(10px);
    }
    .hero-title {
        font-size: 3rem; font-weight: 800;
        margin-bottom: 16px; line-height: 1.2;
        position: relative; z-index: 1;
    }
    .hero-title span { color: #fbbf24; }
    .hero-subtitle {
        font-size: 1.1rem; opacity: 0.85;
        max-width: 600px; margin: 0 auto 32px;
        line-height: 1.7; position: relative; z-index: 1;
    }
    .hero-buttons {
        display: flex; gap: 14px;
        justify-content: center; flex-wrap: wrap;
        position: relative; z-index: 1;
    }
    .btn-hero-primary {
        background: #fbbf24; color: #1e293b;
        border: none; border-radius: 10px;
        padding: 13px 28px; font-weight: 700;
        font-size: 0.95rem; cursor: pointer;
        transition: all 0.2s; text-decoration: none;
        font-family: 'Sora', sans-serif;
        display: inline-block;
    }
    .btn-hero-primary:hover {
        background: #f59e0b; color: #1e293b;
        transform: translateY(-2px);
        box-shadow: 0 8px 20px rgba(251,191,36,0.4);
        text-decoration: none;
    }
    .btn-hero-secondary {
        background: rgba(255,255,255,0.15);
        color: #fff; border: 1.5px solid rgba(255,255,255,0.4);
        border-radius: 10px; padding: 13px 28px;
        font-weight: 600; font-size: 0.95rem;
        cursor: pointer; transition: all 0.2s;
        text-decoration: none; display: inline-block;
        font-family: 'Sora', sans-serif;
        backdrop-filter: blur(10px);
    }
    .btn-hero-secondary:hover {
        background: rgba(255,255,255,0.25);
        color: #fff; text-decoration: none;
        transform: translateY(-2px);
    }

    /* STATS BAR */
    .stats-bar {
        background: #fff;
        box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        padding: 24px 40px;
        display: flex; justify-content: center;
        gap: 60px; flex-wrap: wrap;
    }
    .stat-item { text-align: center; }
    .stat-number {
        font-size: 1.8rem; font-weight: 800;
        color: #2563eb; line-height: 1;
    }
    .stat-text {
        font-size: 0.78rem; color: #64748b;
        font-weight: 600; text-transform: uppercase;
        letter-spacing: 0.05em; margin-top: 4px;
    }

    /* FEATURES */
    .features-section {
        padding: 60px 40px;
        max-width: 1100px; margin: 0 auto;
    }
    .section-title {
        text-align: center; margin-bottom: 40px;
    }
    .section-title h3 {
        font-weight: 800; font-size: 1.8rem;
        color: #1e293b; margin-bottom: 8px;
    }
    .section-title p {
        color: #64748b; font-size: 0.95rem;
    }

    .feature-card {
        background: #fff; border-radius: 16px;
        padding: 28px 24px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.07);
        text-align: center; height: 100%;
        border: 1.5px solid #f1f5f9;
        transition: all 0.2s; cursor: default;
    }
    .feature-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 12px 35px rgba(0,0,0,0.1);
        border-color: #e0e7ff;
    }
    .feature-icon {
        font-size: 2.5rem; margin-bottom: 16px;
        display: block;
    }
    .feature-title {
        font-weight: 700; font-size: 1rem;
        color: #1e293b; margin-bottom: 10px;
    }
    .feature-desc {
        font-size: 0.85rem; color: #64748b;
        line-height: 1.7;
    }
    .feature-badge {
        display: inline-block; margin-top: 14px;
        background: #eff6ff; color: #2563eb;
        border-radius: 20px; padding: 4px 14px;
        font-size: 0.75rem; font-weight: 700;
    }

    /* QUICK ACTIONS */
    .actions-section {
        background: #fff;
        padding: 50px 40px;
        box-shadow: 0 -4px 20px rgba(0,0,0,0.04);
    }
    .action-card {
        background: #f8fafc; border-radius: 14px;
        padding: 24px 20px; text-align: center;
        border: 1.5px solid #e2e8f0;
        transition: all 0.2s; text-decoration: none;
        display: block; height: 100%;
        color: #1e293b;
    }
    .action-card:hover {
        background: #eff6ff; border-color: #6366f1;
        transform: translateY(-4px);
        box-shadow: 0 8px 25px rgba(99,102,241,0.12);
        text-decoration: none; color: #4f46e5;
    }
    .action-icon {
        font-size: 2rem; margin-bottom: 10px;
        display: block;
    }
    .action-title {
        font-weight: 700; font-size: 0.9rem;
        margin-bottom: 4px;
    }
    .action-desc {
        font-size: 0.78rem; color: #94a3b8;
    }

    /* WELCOME BANNER */
    .welcome-banner {
        background: linear-gradient(90deg, #f0fdf4, #eff6ff);
        border: 1px solid #d1fae5;
        border-radius: 12px; padding: 16px 24px;
        display: flex; align-items: center;
        gap: 12px; margin-bottom: 30px;
        max-width: 1100px; margin: 0 auto 30px;
    }
    .welcome-banner-text {
        font-weight: 600; color: #059669; font-size: 0.95rem;
    }
    .welcome-banner-sub {
        font-size: 0.82rem; color: #64748b; margin-top: 2px;
    }

    /* AI HIGHLIGHT */
    .ai-section {
        background: linear-gradient(135deg, #1e3a5f, #4f46e5);
        color: white; padding: 50px 40px;
        text-align: center;
    }
    .ai-section h3 {
        font-weight: 800; font-size: 1.6rem; margin-bottom: 12px;
    }
    .ai-section p {
        opacity: 0.85; font-size: 0.95rem;
        max-width: 550px; margin: 0 auto 24px;
        line-height: 1.7;
    }
    .ai-features {
        display: flex; gap: 16px;
        justify-content: center; flex-wrap: wrap;
        margin-bottom: 28px;
    }
    .ai-feature-chip {
        background: rgba(255,255,255,0.15);
        border: 1px solid rgba(255,255,255,0.25);
        border-radius: 20px; padding: 8px 18px;
        font-size: 0.82rem; font-weight: 600;
        backdrop-filter: blur(10px);
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <!-- HERO -->
    <div class="hero-section">
        <div class="hero-badge">&#10024; AI-Powered Tile Design Platform</div>
        <h1 class="hero-title">
            Welcome to<br/>
            <span>DTamilnadu Traders</span>
        </h1>
        <p class="hero-subtitle">
            Discover premium ceramic, marble, granite and glass tiles.
            Design your dream tiles with AI assistance and visualize
            them in your space before ordering.
        </p>
        <div class="hero-buttons">
            <a href="Product.aspx" class="btn-hero-primary">
                &#128247; Browse Products
            </a>
            <a href="Newrequest.aspx" class="btn-hero-secondary">
                &#127912; Design Custom Tile
            </a>
        </div>
    </div>

    <!-- STATS BAR -->
    <div class="stats-bar">
        <div class="stat-item">
            <div class="stat-number">500+</div>
            <div class="stat-text">Tile Designs</div>
        </div>
        <div class="stat-item">
            <div class="stat-number">1000+</div>
            <div class="stat-text">Happy Customers</div>
        </div>
        <div class="stat-item">
            <div class="stat-number">5+</div>
            <div class="stat-text">Tile Categories</div>
        </div>
        <div class="stat-item">
            <div class="stat-number">AI</div>
            <div class="stat-text">Powered Design</div>
        </div>
    </div>

    <!-- FEATURES -->
    <div class="features-section">

        <!-- Welcome Banner -->
        <div class="welcome-banner">
            <span style="font-size:1.5rem;">&#128075;</span>
            <div>
                <div class="welcome-banner-text">
                    Welcome back, <%= Session["Username"] %>!
                </div>
                <div class="welcome-banner-sub">
                    What would you like to do today?
                </div>
            </div>
        </div>

        <div class="section-title">
            <h3>Everything You Need</h3>
            <p>Browse, design, and order premium tiles all in one place</p>
        </div>

        <div class="row g-4">
            <div class="col-md-3 col-sm-6">
                <div class="feature-card">
                    <span class="feature-icon">&#129695;</span>
                    <div class="feature-title">Premium Tiles</div>
                    <div class="feature-desc">
                        Browse our wide catalog of ceramic, marble,
                        granite, glass and cement tiles for every space.
                    </div>
                    <span class="feature-badge">500+ Designs</span>
                </div>
            </div>
            <div class="col-md-3 col-sm-6">
                <div class="feature-card">
                    <span class="feature-icon">&#127912;</span>
                    <div class="feature-title">Custom Design</div>
                    <div class="feature-desc">
                        Draw your own tile pattern on our canvas and
                        submit it as a custom design request to admin.
                    </div>
                    <span class="feature-badge">Freehand Canvas</span>
                </div>
            </div>
            <div class="col-md-3 col-sm-6">
                <div class="feature-card">
                    <span class="feature-icon">&#10024;</span>
                    <div class="feature-title">AI Analysis</div>
                    <div class="feature-desc">
                        Get instant AI-powered design recognition,
                        enhancement suggestions and color palette recommendations.
                    </div>
                    <span class="feature-badge">Gemini AI</span>
                </div>
            </div>
            <div class="col-md-3 col-sm-6">
                <div class="feature-card">
                    <span class="feature-icon">&#128230;</span>
                    <div class="feature-title">Easy Ordering</div>
                    <div class="feature-desc">
                        Place orders with OTP-verified payments via
                        UPI, PhonePe, Google Pay or Debit Card.
                    </div>
                    <span class="feature-badge">Secure Payment</span>
                </div>
            </div>
        </div>
    </div>

    <!-- AI HIGHLIGHT -->
    <div class="ai-section">
        <h3>&#127775; Powered by Artificial Intelligence</h3>
        <p>
            Our AI Design Studio helps you create, analyze and
            generate professional tile designs instantly.
        </p>
        <div class="ai-features">
            <span class="ai-feature-chip">&#9999; Drawing Canvas</span>
            <span class="ai-feature-chip">&#128065; AI Recognition</span>
            <span class="ai-feature-chip">&#127775; Image Generation</span>
            <span class="ai-feature-chip">&#127912; Color Palette</span>
            <span class="ai-feature-chip">&#128247; Realistic Preview</span>
        </div>
        <a href="Newrequest.aspx" class="btn-hero-primary">
            Try AI Design Studio &#8594;
        </a>
    </div>

    <!-- QUICK ACTIONS -->
    <div class="actions-section">
        <div style="max-width:1100px;margin:0 auto;">
            <div class="section-title">
                <h3>Quick Actions</h3>
                <p>Jump straight to what you need</p>
            </div>
            <div class="row g-3">
                <div class="col-md-2 col-sm-4 col-6">
                    <a href="Product.aspx" class="action-card">
                        <span class="action-icon">&#129695;</span>
                        <div class="action-title">Products</div>
                        <div class="action-desc">Browse catalog</div>
                    </a>
                </div>
                <div class="col-md-2 col-sm-4 col-6">
                    <a href="Newrequest.aspx" class="action-card">
                        <span class="action-icon">&#127912;</span>
                        <div class="action-title">New Request</div>
                        <div class="action-desc">Design a tile</div>
                    </a>
                </div>
                <div class="col-md-2 col-sm-4 col-6">
                    <a href="Uservieworder.aspx" class="action-card">
                        <span class="action-icon">&#128230;</span>
                        <div class="action-title">My Orders</div>
                        <div class="action-desc">View history</div>
                    </a>
                </div>
                <div class="col-md-2 col-sm-4 col-6">
                    <a href="viewreqstatus.aspx" class="action-card">
                        <span class="action-icon">&#128203;</span>
                        <div class="action-title">View Status</div>
                        <div class="action-desc">Track requests</div>
                    </a>
                </div>
                <div class="col-md-2 col-sm-4 col-6">
                    <a href="RoomVisualizer.aspx" class="action-card">
                        <span class="action-icon">&#127968;</span>
                        <div class="action-title">Room View</div>
                        <div class="action-desc">Visualize tiles</div>
                    </a>
                </div>
                <div class="col-md-2 col-sm-4 col-6">
                    <a href="Userlogin.aspx" class="action-card">
                        <span class="action-icon">&#128275;</span>
                        <div class="action-title">Logout</div>
                        <div class="action-desc">Sign out</div>
                    </a>
                </div>
            </div>
        </div>
    </div>

</asp:Content>