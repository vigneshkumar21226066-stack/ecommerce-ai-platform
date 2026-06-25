<%@ Page Title="" Language="C#" MasterPageFile="~/user.master" AutoEventWireup="true" CodeFile="AddToCart.aspx.cs" Inherits="AddToCart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&display=swap" rel="stylesheet" />
<style>
    * { font-family: 'DM Sans', sans-serif; }

    .page-wrapper {
        min-height: 100vh;
        background: linear-gradient(135deg, #f0f4ff 0%, #faf5ff 100%);
        padding: 36px 16px 60px;
    }

    .page-header {
        text-align: center;
        margin-bottom: 32px;
    }
    .page-header h2 {
        font-size: 2rem;
        font-weight: 800;
        color: #1e1b4b;
        margin-bottom: 6px;
    }
    .page-header p { color: #6b7280; font-size: 0.95rem; }

    /* ── Layout ── */
    .checkout-layout {
        display: grid;
        grid-template-columns: 380px 1fr;
        gap: 28px;
        max-width: 1200px;
        margin: 0 auto;
        align-items: start;
    }

    /* ── Form Card ── */
    .form-card {
        background: #fff;
        border-radius: 20px;
        border: 1.5px solid #e8eaf6;
        box-shadow: 0 4px 32px rgba(99,102,241,0.10);
        padding: 28px 24px;
    }

    .form-card-title {
        font-size: 1.15rem;
        font-weight: 700;
        color: #1e1b4b;
        margin-bottom: 22px;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .field-group { margin-bottom: 14px; }

    .field-label {
        font-size: 0.8rem;
        font-weight: 600;
        color: #6366f1;
        text-transform: uppercase;
        letter-spacing: 0.06em;
        margin-bottom: 5px;
        display: block;
    }

    .field-input,
    .field-select {
        width: 100%;
        padding: 9px 14px;
        border: 1.5px solid #e0e7ff;
        border-radius: 10px;
        font-size: 0.9rem;
        color: #1e1b4b;
        background: #fafafe;
        transition: border-color 0.2s, box-shadow 0.2s;
        outline: none;
    }
    .field-input:focus,
    .field-select:focus {
        border-color: #6366f1;
        box-shadow: 0 0 0 3px rgba(99,102,241,0.12);
        background: #fff;
    }

    .field-readonly {
        background: #f1f5f9 !important;
        color: #64748b;
    }

    /* OTP row */
    .otp-row {
        display: flex;
        gap: 8px;
        align-items: center;
    }
    .otp-row .field-input { flex: 1; }
    .btn-otp {
        background: #eef2ff;
        color: #4f46e5;
        border: 1.5px solid #c7d2fe;
        border-radius: 10px;
        padding: 9px 14px;
        font-size: 0.82rem;
        font-weight: 600;
        cursor: pointer;
        white-space: nowrap;
        transition: background 0.2s;
    }
    .btn-otp:hover { background: #e0e7ff; }

    /* QR */
    .qr-wrap {
        background: #f8faff;
        border: 1.5px dashed #c7d2fe;
        border-radius: 14px;
        padding: 14px;
        text-align: center;
        margin-bottom: 16px;
    }
    .qr-wrap img {
        width: 320px;
        height: 320px;
        border-radius: 10px;
        object-fit: contain;
    }
    .qr-wrap p {
        font-size: 0.78rem;
        color: #9ca3af;
        margin-top: 8px;
        margin-bottom: 0;
    }

    /* Divider */
    .section-divider {
        font-size: 0.75rem;
        font-weight: 600;
        color: #a5b4fc;
        text-transform: uppercase;
        letter-spacing: 0.08em;
        margin: 18px 0 14px;
        display: flex;
        align-items: center;
        gap: 8px;
    }
    .section-divider::after {
        content: '';
        flex: 1;
        height: 1px;
        background: #e8eaf6;
    }

    /* Purchase button */
    .btn-purchase {
        width: 100%;
        padding: 13px;
        background: linear-gradient(135deg, #6366f1, #8b5cf6);
        color: #fff;
        border: none;
        border-radius: 12px;
        font-size: 1rem;
        font-weight: 700;
        cursor: pointer;
        transition: opacity 0.2s, transform 0.15s;
        margin-top: 6px;
    }
    .btn-purchase:hover { opacity: 0.88; transform: translateY(-1px); }

    /* ── Grid Card ── */
    .grid-card {
        background: #fff;
        border-radius: 20px;
        border: 1.5px solid #e8eaf6;
        box-shadow: 0 4px 32px rgba(99,102,241,0.10);
        overflow: hidden;
    }

    .grid-card-header {
        padding: 18px 22px;
        border-bottom: 1.5px solid #e8eaf6;
        font-size: 1rem;
        font-weight: 700;
        color: #1e1b4b;
        display: flex;
        align-items: center;
        gap: 8px;
        background: #fafafe;
    }

    /* GridView overrides */
    .styled-grid {
        width: 100% !important;
        border-collapse: collapse;
    }
    .styled-grid th {
        background: linear-gradient(90deg, #6366f1, #8b5cf6);
        color: #fff;
        font-size: 0.78rem;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.06em;
        padding: 12px 14px;
        text-align: center;
        border: none;
    }
    .styled-grid td {
        padding: 12px 14px;
        font-size: 0.88rem;
        color: #374151;
        text-align: center;
        border-bottom: 1px solid #f1f5f9;
        vertical-align: middle;
    }
    .styled-grid tr:last-child td { border-bottom: none; }
    .styled-grid tr:hover td { background: #f8f9fe; }

    .styled-grid img {
        width: 64px;
        height: 64px;
        object-fit: cover;
        border-radius: 8px;
        border: 2px solid #e0e7ff;
    }

    /* Amount badge */
    .amount-badge {
        display: inline-block;
        background: #d1fae5;
        color: #065f46;
        font-weight: 700;
        padding: 3px 10px;
        border-radius: 20px;
        font-size: 0.82rem;
    }

    /* ID badge */
    .id-badge {
        display: inline-block;
        background: #eef2ff;
        color: #4f46e5;
        font-weight: 700;
        padding: 3px 10px;
        border-radius: 20px;
        font-size: 0.82rem;
    }

    /* Pager */
    .styled-grid tr.pager td {
        padding: 10px;
        background: #fafafe;
    }
    .styled-grid tr.pager a,
    .styled-grid tr.pager span {
        display: inline-block;
        padding: 4px 12px;
        border-radius: 8px;
        font-size: 0.82rem;
        font-weight: 600;
        color: #4f46e5;
        text-decoration: none;
    }
    .styled-grid tr.pager span {
        background: #6366f1;
        color: #fff;
    }

    @media (max-width: 900px) {
        .checkout-layout { grid-template-columns: 1fr; }
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="page-wrapper">

    <div class="page-header">
        <h2>🛒 Add To Cart</h2>
        <p>Complete your order details and choose a payment method</p>
    </div>

    <div class="checkout-layout">

        <!-- ── LEFT: Form ── -->
        <div class="form-card">
            <div class="form-card-title">📋 Order Details</div>

            <!-- Category -->
            <div class="field-group">
                <label class="field-label">Category</label>
                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="field-select">
                    <asp:ListItem>Select</asp:ListItem>
                    <asp:ListItem>Houses</asp:ListItem>
                    <asp:ListItem>Shops</asp:ListItem>
                    <asp:ListItem>Industries</asp:ListItem>
                </asp:DropDownList>
            </div>

            <!-- Sub Category -->
            <div class="field-group">
                <label class="field-label">Sub Category</label>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="field-input" ReadOnly="true" />
            </div>

            <!-- Design -->
            <div class="field-group">
                <label class="field-label">Design</label>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="field-input" ReadOnly="true" />
            </div>

            <!-- Quantity -->
            <div class="field-group">
                <label class="field-label">Quantity</label>
                <asp:TextBox ID="TextBox3" runat="server" CssClass="field-input"
                    AutoPostBack="True" OnTextChanged="TextBox3_TextChanged"
                    placeholder="Enter quantity" />
            </div>

            <!-- Price -->
            <div class="field-group">
                <label class="field-label">Price per Unit (₹)</label>
                <asp:TextBox ID="TextBox11" runat="server" CssClass="field-input field-readonly"
                    AutoPostBack="True" OnTextChanged="TextBox11_TextChanged" ReadOnly="true" />
            </div>

            <!-- Total -->
            <div class="field-group">
                <label class="field-label">Total Cost (₹)</label>
                <asp:TextBox ID="TextBox6" runat="server" CssClass="field-input field-readonly" ReadOnly="true" />
            </div>

            <div class="section-divider">Payment</div>

            <!-- Payment Type -->
            <div class="field-group">
                <label class="field-label">Payment Method</label>
                <asp:DropDownList ID="DropDownList2" runat="server" CssClass="field-select"
                    AutoPostBack="True" OnSelectedIndexChanged="DropDownList2_SelectedIndexChanged">
                    <asp:ListItem>Cash On Delivery</asp:ListItem>
                    <asp:ListItem>PhonePe</asp:ListItem>
                    <asp:ListItem>Google Pay</asp:ListItem>
                    <asp:ListItem>Debit Card</asp:ListItem>
                </asp:DropDownList>
            </div>

            <!-- Card No + OTP button -->
            <div class="field-group">
                <label class="field-label">Card No</label>
                <div class="otp-row">
                    <asp:TextBox ID="TextBox5" runat="server" CssClass="field-input" placeholder="xxxx xxxx xxxx xxxx" />
                    <asp:Button ID="Button1" runat="server" Text="Get OTP"
                        CssClass="btn-otp" OnClick="Button3_Click" />
                </div>
            </div>

            <!-- CVV -->
            <div class="field-group">
                <label class="field-label">CVV</label>
                <asp:TextBox ID="TextBox7" runat="server" CssClass="field-input"
                    TextMode="Password" placeholder="•••" style="max-width:100px;" />
            </div>

            <!-- OTP -->
            <div class="field-group">
                <label class="field-label">Enter OTP</label>
                <asp:TextBox ID="TextBox4" runat="server" CssClass="field-input" placeholder="6-digit OTP" />
            </div>

            <!-- QR Code -->
            <div class="qr-wrap">
                <asp:Image ID="Image2" ImageUrl="~/qr.jpg" runat="server" />
                <p>Scan QR to pay via PhonePe / Google Pay</p>
            </div>

            <!-- Purchase -->
            <asp:Button ID="Button3" runat="server" Text="🛍️ Place Order"
                CssClass="btn-purchase" OnClick="Button1_Click" />
        </div>

        <!-- ── RIGHT: Grid ── -->
        <div class="grid-card">
            <div class="grid-card-header">🧾 Your Cart Items</div>
            <div style="overflow-x:auto;">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    AllowPaging="True"
                    PageSize="5"
                    CssClass="styled-grid"
                    GridLines="None"
                    PagerStyle-CssClass="pager">
                    <Columns>
                        <asp:TemplateField HeaderText="ID">
                            <ItemTemplate>
                                <span class="id-badge">#<%# Eval("id") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="Categoryname" HeaderText="Category" />
                        <asp:BoundField DataField="subcategory"  HeaderText="Sub Category" />
                        <asp:BoundField DataField="design"       HeaderText="Design" />

                        <asp:TemplateField HeaderText="Amount">
                            <ItemTemplate>
                                <span class="amount-badge">₹ <%# Eval("Amount") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Photo">
                            <ItemTemplate>
                                <asp:Image ID="Image1" runat="server"
                                    ImageUrl='<%# "./images/" + Eval("photo") %>'
                                    onerror="this.src='https://via.placeholder.com/64?text=No+Img'" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div style="text-align:center;padding:50px 20px;color:#9ca3af;">
                            <div style="font-size:2.5rem;margin-bottom:10px;">🛒</div>
                            <p style="font-size:0.95rem;">Your cart is empty.<br/>Add products to get started!</p>
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>
        </div>

    </div>
</div>
</asp:Content>