<%@ Page Title="" Language="C#" MasterPageFile="~/admin.master" AutoEventWireup="true" CodeFile="Adddesign.aspx.cs" Inherits="Adddesign" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700&display=swap" rel="stylesheet" />
<style>
    body, html {
        font-family: 'Sora', sans-serif !important;
    }

    /* ✅ Override admin.master white background */
    .admin-login-bg {
        background-color: #f1f5f9 !important;
        background-image:
            linear-gradient(rgba(37,99,235,0.06) 1px, transparent 1px),
            linear-gradient(90deg, rgba(37,99,235,0.06) 1px, transparent 1px) !important;
        background-size: 40px 40px !important;
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        position: relative;
    }

    /* Decorative circles */
    .bg-circle-1 {
        position: fixed;
        bottom: -80px; left: -80px;
        width: 300px; height: 300px;
        background: radial-gradient(circle, rgba(37,99,235,0.1), transparent 70%);
        border-radius: 50%;
        pointer-events: none;
        z-index: 0;
    }
    .bg-circle-2 {
        position: fixed;
        top: -100px; right: -100px;
        width: 400px; height: 400px;
        background: radial-gradient(circle, rgba(99,102,241,0.12), transparent 70%);
        border-radius: 50%;
        pointer-events: none;
        z-index: 0;
    }
    .bg-circle-3 {
        position: fixed;
        top: 50%; right: -60px;
        width: 200px; height: 200px;
        background: radial-gradient(circle, rgba(99,102,241,0.08), transparent 70%);
        border-radius: 50%;
        pointer-events: none;
        z-index: 0;
    }

    .page-wrapper {
        width: 100%;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 30px 15px;
        position: relative;
        z-index: 1;
    }

    .form-card {
        background: #fff;
        border-radius: 20px;
        box-shadow: 0 20px 60px rgba(0,0,0,0.1);
        overflow: hidden;
        width: 100%;
        max-width: 480px;
        position: relative;
        z-index: 2;
    }

    .form-header {
        background: linear-gradient(135deg, #1e3a5f, #2563eb);
        padding: 28px 30px;
        text-align: center;
        color: white;
    }
    .form-header h4 {
        font-weight: 700;
        font-size: 1.4rem;
        margin: 0;
    }
    .form-header p {
        margin: 6px 0 0;
        opacity: 0.85;
        font-size: 0.85rem;
    }
    .header-icon {
        font-size: 2.5rem;
        margin-bottom: 10px;
        display: block;
    }

    .form-body { padding: 30px; }

    .form-label {
        font-weight: 600;
        font-size: 0.82rem;
        color: #475569;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        margin-bottom: 6px;
        display: block;
    }

    .form-control {
        border: 1.5px solid #e2e8f0 !important;
        border-radius: 10px !important;
        padding: 10px 14px !important;
        font-size: 0.9rem !important;
        font-family: 'Sora', sans-serif !important;
        transition: border-color 0.2s, box-shadow 0.2s;
        width: 100% !important;
        background: #fff !important;
    }
    .form-control:focus {
        border-color: #6366f1 !important;
        box-shadow: 0 0 0 3px rgba(99,102,241,0.15) !important;
        outline: none !important;
    }

    /* File Upload */
    .file-upload-wrapper {
        position: relative;
        border: 2px dashed #e2e8f0;
        border-radius: 10px;
        padding: 20px;
        text-align: center;
        transition: border-color 0.2s, background 0.2s;
        cursor: pointer;
        background: #fafbff;
    }
    .file-upload-wrapper:hover {
        border-color: #6366f1;
        background: #f0f4ff;
    }
    .file-upload-wrapper input[type="file"] {
        position: absolute;
        top: 0; left: 0;
        width: 100%; height: 100%;
        opacity: 0; cursor: pointer;
    }
    .file-upload-icon {
        font-size: 1.8rem;
        display: block;
        margin-bottom: 6px;
    }
    .file-upload-text {
        font-size: 0.85rem;
        color: #64748b;
        font-weight: 600;
    }
    .file-upload-hint {
        font-size: 0.75rem;
        color: #94a3b8;
        margin-top: 4px;
    }
    #fileNameDisplay {
        font-size: 0.82rem;
        color: #6366f1;
        font-weight: 600;
        margin-top: 8px;
        display: none;
        text-align: center;
    }

    /* Amount */
    .amount-wrapper { position: relative; }
    .amount-prefix {
        position: absolute;
        left: 12px; top: 50%;
        transform: translateY(-50%);
        font-weight: 700;
        color: #059669;
        font-size: 0.95rem;
        pointer-events: none;
        z-index: 5;
    }
    .amount-input { padding-left: 28px !important; }

    /* Buttons */
    .btn-submit {
        background: linear-gradient(90deg, #2563eb, #6366f1);
        color: #fff; border: none;
        border-radius: 10px; padding: 12px;
        font-weight: 700; font-size: 0.95rem;
        width: 100%; cursor: pointer;
        transition: opacity 0.2s, transform 0.2s;
        font-family: 'Sora', sans-serif;
    }
    .btn-submit:hover {
        opacity: 0.9;
        transform: translateY(-1px);
    }

    .btn-reset {
        background: #f1f5f9;
        color: #64748b;
        border: 1.5px solid #e2e8f0;
        border-radius: 10px; padding: 11px;
        font-weight: 600; font-size: 0.9rem;
        width: 100%; cursor: pointer;
        transition: all 0.2s;
        font-family: 'Sora', sans-serif;
        margin-top: 10px;
        display: block;
    }
    .btn-reset:hover {
        background: #e2e8f0;
        color: #334155;
    }

    .form-group { margin-bottom: 18px; }
</style>

<script type="text/javascript">
    function showFileName(input) {
        var display = document.getElementById('fileNameDisplay');
        if (input.files && input.files[0]) {
            display.textContent = '✓ ' + input.files[0].name;
            display.style.display = 'block';
        }
    }
</script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div class="bg-circle-1"></div>
<div class="bg-circle-2"></div>
<div class="bg-circle-3"></div>

<div class="page-wrapper">
<div class="form-card">

    <!-- Header -->
    <div class="form-header">
        <span class="header-icon">&#129695;</span>
        <h4>Add New Product</h4>
        <p>Fill in the details to add a tile to the catalog</p>
    </div>

    <!-- Form Body -->
    <div class="form-body">

        <!-- Category -->
        <div class="form-group">
            <label class="form-label">&#127968; Category</label>
            <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control">
                <asp:ListItem>Select Category</asp:ListItem>
                <asp:ListItem>Houses</asp:ListItem>
                <asp:ListItem>Shops</asp:ListItem>
                <asp:ListItem>Industries</asp:ListItem>
            </asp:DropDownList>
        </div>

        <!-- Sub Category -->
        <div class="form-group">
            <label class="form-label">&#128196; Sub Category</label>
            <asp:DropDownList ID="DropDownList2" runat="server" CssClass="form-control">
                <asp:ListItem>Select Sub Category</asp:ListItem>
                <asp:ListItem>Ceramic tiles</asp:ListItem>
                <asp:ListItem>Marble tiles</asp:ListItem>
                <asp:ListItem>Glass tiles</asp:ListItem>
                <asp:ListItem>Granite tiles</asp:ListItem>
                <asp:ListItem>Cement tiles</asp:ListItem>
            </asp:DropDownList>
        </div>

        <!-- Product Name -->
        <div class="form-group">
            <label class="form-label">&#127991; Product Name</label>
            <asp:TextBox ID="TextBox1" runat="server"
                CssClass="form-control"
                placeholder="Enter product name"></asp:TextBox>
        </div>

        <!-- Photo Upload -->
        <div class="form-group">
            <label class="form-label">&#128247; Product Photo</label>
            <div class="file-upload-wrapper">
                <span class="file-upload-icon">&#128247;</span>
                <div class="file-upload-text">Click to upload photo</div>
                <div class="file-upload-hint">PNG, JPG, JPEG supported</div>
                <asp:FileUpload ID="FileUpload1" runat="server"
                    onchange="showFileName(this)" />
            </div>
            <div id="fileNameDisplay"></div>
        </div>

        <!-- Amount -->
        <div class="form-group">
            <label class="form-label">&#128176; Amount (&#8377;)</label>
            <div class="amount-wrapper">
                <span class="amount-prefix">&#8377;</span>
                <asp:TextBox ID="TextBox3" runat="server"
                    CssClass="form-control amount-input"
                    placeholder="0.00"></asp:TextBox>
            </div>
        </div>

        <!-- Buttons -->
        <asp:Button ID="Button1" runat="server"
            Text="✓ Add Product"
            CssClass="btn-submit"
            OnClick="Button1_Click1" />

        <asp:Button ID="Button2" runat="server"
            Text="↺ Reset"
            CssClass="btn-reset"
            OnClick="Button2_Click" />

    </div>
</div>
</div>
</asp:Content>