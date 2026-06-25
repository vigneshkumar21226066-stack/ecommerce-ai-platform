<%@ Page Title="" Language="C#" MasterPageFile="~/admin.master" AutoEventWireup="true" CodeFile="Viewdesign.aspx.cs" Inherits="Viewdesign" %>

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

    .design-table {
        width: 100%; border-collapse: collapse;
        min-width: 800px;
    }
    .design-table thead {
        background: linear-gradient(90deg, #1e3a5f, #2563eb);
    }
    .design-table thead th {
        color: #fff; padding: 14px 16px;
        font-size: 0.75rem; font-weight: 700;
        text-transform: uppercase; letter-spacing: 0.05em;
        text-align: center; white-space: nowrap;
    }
    .design-table tbody tr {
        border-bottom: 1px solid #f1f5f9;
        transition: background 0.15s;
    }
    .design-table tbody tr:hover { background: #f8faff; }
    .design-table tbody tr:nth-child(even) { background: #fafbff; }
    .design-table tbody tr:nth-child(even):hover { background: #f0f4ff; }
    .design-table tbody td {
        padding: 12px 16px; font-size: 0.88rem;
        color: #334155; vertical-align: middle;
        text-align: center;
    }

    .id-badge {
        background: #eff6ff; color: #2563eb;
        border-radius: 20px; padding: 3px 12px;
        font-weight: 700; font-size: 0.8rem;
        display: inline-block;
    }
    .category-badge {
        background: #f5f3ff; color: #7c3aed;
        border-radius: 20px; padding: 4px 12px;
        font-size: 0.78rem; font-weight: 600;
    }
    .amount-text {
        font-weight: 700; color: #059669; font-size: 0.95rem;
    }
    .product-img {
        width: 65px; height: 65px;
        border-radius: 10px; object-fit: cover;
        border: 2px solid #e2e8f0;
        box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        transition: transform 0.2s;
        cursor: pointer;
    }
    .product-img:hover {
        transform: scale(1.5);
        z-index: 10; position: relative;
    }

    .btn-view {
        background: #eff6ff; color: #2563eb;
        border: 1.5px solid #bfdbfe;
        border-radius: 8px; padding: 5px 12px;
        font-size: 0.78rem; font-weight: 600;
        cursor: pointer; text-decoration: none;
        transition: all 0.15s; display: inline-block;
        font-family: 'Sora', sans-serif;
    }
    .btn-view:hover {
        background: #2563eb; color: #fff;
        text-decoration: none;
    }
    .btn-delete {
        background: #fef2f2; color: #dc2626;
        border: 1.5px solid #fecaca;
        border-radius: 8px; padding: 5px 12px;
        font-size: 0.78rem; font-weight: 600;
        cursor: pointer; text-decoration: none;
        transition: all 0.15s; display: inline-block;
        font-family: 'Sora', sans-serif;
    }
    .btn-delete:hover {
        background: #dc2626; color: #fff;
        text-decoration: none;
    }

    .modal-overlay {
        position: fixed; top: 0; left: 0;
        width: 100%; height: 100%;
        background: rgba(0,0,0,0.5);
        display: none; align-items: center;
        justify-content: center; z-index: 9999;
    }
    .modal-overlay.active { display: flex; }
    .modal-card {
        background: #fff; border-radius: 20px;
        box-shadow: 0 20px 60px rgba(0,0,0,0.2);
        padding: 30px; max-width: 420px;
        width: 90%; position: relative;
    }
    .modal-title {
        font-weight: 700; font-size: 1.1rem;
        color: #1e293b; margin-bottom: 20px;
        padding-bottom: 12px;
        border-bottom: 2px solid #f1f5f9;
    }
    .modal-img {
        width: 100%; height: 180px;
        object-fit: cover; border-radius: 12px;
        margin-bottom: 16px;
        border: 2px solid #e2e8f0;
    }
    .modal-label {
        font-size: 0.78rem; font-weight: 700;
        color: #64748b; text-transform: uppercase;
        letter-spacing: 0.04em; margin-bottom: 6px;
        display: block;
    }
    .modal-input {
        width: 100%; border: 1.5px solid #e2e8f0;
        border-radius: 10px; padding: 10px 14px;
        font-size: 0.9rem; font-family: 'Sora', sans-serif;
        margin-bottom: 16px; outline: none; box-sizing: border-box;
    }
    .modal-input:focus { border-color: #6366f1; }
    .btn-update {
        background: linear-gradient(90deg, #2563eb, #6366f1);
        color: #fff; border: none; border-radius: 10px;
        padding: 12px; font-weight: 700;
        width: 100%; cursor: pointer;
        font-family: 'Sora', sans-serif;
        font-size: 0.95rem; transition: opacity 0.2s;
    }
    .btn-update:hover { opacity: 0.9; }
    .btn-close-modal {
        position: absolute; top: 16px; right: 16px;
        background: #f1f5f9; border: none;
        border-radius: 50%; width: 32px; height: 32px;
        font-size: 1rem; cursor: pointer; color: #64748b;
    }
    .btn-close-modal:hover { background: #e2e8f0; }

    .preview-panel {
        background: #fff; border-radius: 16px;
        box-shadow: 0 10px 40px rgba(0,0,0,0.08);
        padding: 24px; margin-top: 20px;
        text-align: center; display: none;
    }
    .preview-panel h5 {
        font-weight: 700; color: #059669; margin-bottom: 16px;
    }
    .preview-panel img {
        max-width: 300px; border-radius: 12px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.12);
        border: 2px solid #e2e8f0;
    }
    .table-wrapper { overflow-x: auto; }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<%-- Hidden fields — ClientID injected into JS below --%>
<asp:HiddenField ID="hfUpdateId" runat="server" />
<asp:HiddenField ID="hfNewPrice" runat="server" />
<asp:Button ID="btnUpdatePrice" runat="server"
    Text="Update" OnClick="btnUpdatePrice_Click"
    Style="display:none;" UseSubmitBehavior="false" />

<script type="text/javascript">
    // IDs resolved server-side so master page naming container is never a problem
    var _hfUpdateId = '<%= hfUpdateId.ClientID %>';
    var _hfNewPrice = '<%= hfNewPrice.ClientID %>';
    var _btnUpdatePrice = '<%= btnUpdatePrice.ClientID %>';

    function dele(id1) {
        if (confirm('Are you sure you want to delete this product?'))
            location.href = 'Viewdesign.aspx?id1=' + id1;
    }

    function openUpdate(id, name, amount, imgPath) {
        document.getElementById('modalProductId').value = id;
        document.getElementById('modalProductName').textContent = name;
        document.getElementById('modalCurrentPrice').textContent = '₹' + amount;
        document.getElementById('modalNewPrice').value = amount;
        document.getElementById('modalImg').src = imgPath;
        document.getElementById('updateModal').classList.add('active');
    }

    function closeModal() {
        document.getElementById('updateModal').classList.remove('active');
    }

    function submitUpdate() {
        var id = document.getElementById('modalProductId').value;
        var price = document.getElementById('modalNewPrice').value;

        if (!price || isNaN(price) || parseFloat(price) <= 0) {
            alert('Please enter a valid price!');
            return;
        }

        document.getElementById(_hfUpdateId).value = id;
        document.getElementById(_hfNewPrice).value = price;
        document.getElementById(_btnUpdatePrice).click();
    }

    function searchTable() {
        var input = document.getElementById('searchInput').value.toLowerCase();
        var rows = document.querySelectorAll('.design-table tbody tr');
        rows.forEach(function (row) {
            row.style.display = row.innerText.toLowerCase().includes(input) ? '' : 'none';
        });
    }

    function showPreview(src, name) {
        document.getElementById('previewImg').src = src;
        document.getElementById('previewName').textContent = name;
        document.getElementById('previewPanel').style.display = 'block';
        document.getElementById('previewPanel').scrollIntoView({ behavior: 'smooth' });
    }
</script>

<div class="container-fluid py-4">

    <!-- Header -->
    <div class="page-header">
        <div>
            <h4>&#129695; Product Catalog</h4>
            <p>Manage all tile products in your catalog</p>
        </div>
        <div style="text-align:right;">
            <span class="total-badge">
                &#9679; Total:
                <asp:Label ID="lblTotal" runat="server">0</asp:Label> Products
            </span>
            <div style="margin-top:8px;">
                <a href="Adddesign.aspx"
                   style="background:rgba(255,255,255,0.2);color:#fff;
                          border-radius:20px;padding:6px 18px;
                          font-size:0.85rem;font-weight:600;
                          text-decoration:none;
                          border:1px solid rgba(255,255,255,0.3);">
                    &#43; Add New Product
                </a>
            </div>
        </div>
    </div>

    <!-- Main Card -->
    <div class="main-card">
        <div class="search-bar">
            <input type="text" id="searchInput"
                   class="search-input"
                   placeholder="Search products..."
                   onkeyup="searchTable()" />
        </div>

        <div class="table-wrapper">
            <table class="design-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Photo</th>
                        <th>Category</th>
                        <th>Sub Category</th>
                        <th>Name</th>
                        <th>Amount</th>
                        <th>Actions</th>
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
                                    <img src='<%# "images/" + Eval("Photo") %>'
                                         class="product-img" alt="Tile"
                                         onclick="showPreview('<%# "images/" + Eval("Photo") %>','<%# Eval("design") %>')" />
                                </td>
                                <td>
                                    <span class="category-badge"><%# Eval("Categoryname") %></span>
                                </td>
                                <td><%# Eval("subcategory") %></td>
                                <td style="font-weight:600;"><%# Eval("design") %></td>
                                <td>
                                    <span class="amount-text">&#8377;<%# Eval("Amount") %></span>
                                </td>
                                <td>
                                    <div style="display:flex;gap:6px;justify-content:center;flex-wrap:wrap;">
                                        <a href="javascript:void(0)" class="btn-view"
                                           onclick="openUpdate('<%# Eval("id") %>','<%# Eval("design") %>','<%# Eval("Amount") %>','<%# "images/" + Eval("Photo") %>')">
                                            &#9998; Update Price
                                        </a>
                                        <a href="javascript:dele('<%# Eval("id") %>')"
                                           class="btn-delete">
                                            &#128465; Delete
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Image Preview Panel -->
    <div class="preview-panel" id="previewPanel">
        <h5>&#128247; Product Preview</h5>
        <img id="previewImg" src="" alt="Preview" />
        <div style="margin-top:12px;font-weight:600;color:#334155;"
             id="previewName"></div>
        <button onclick="document.getElementById('previewPanel').style.display='none'"
                style="margin-top:12px;background:#f1f5f9;border:none;
                       border-radius:8px;padding:6px 18px;
                       font-size:0.85rem;cursor:pointer;">
            Close Preview
        </button>
    </div>

</div>

<!-- Update Price Modal -->
<div class="modal-overlay" id="updateModal"
     onclick="if(event.target===this)closeModal()">
    <div class="modal-card">
        <button class="btn-close-modal" onclick="closeModal()">&#10005;</button>
        <div class="modal-title">&#9998; Update Product Price</div>
        <img id="modalImg" src="" alt="Product" class="modal-img" />
        <div style="font-weight:700;color:#1e293b;margin-bottom:4px;"
             id="modalProductName"></div>
        <div style="font-size:0.85rem;color:#059669;
                    font-weight:600;margin-bottom:16px;">
            Current Price: <span id="modalCurrentPrice"></span>
        </div>
        <label class="modal-label">New Price (&#8377;)</label>
        <input type="number" id="modalNewPrice"
               class="modal-input" placeholder="Enter new price" min="0" />
        <input type="hidden" id="modalProductId" />
        <button class="btn-update" onclick="submitUpdate()">
            &#10003; Update Price
        </button>
    </div>
</div>

</asp:Content>