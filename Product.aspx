<%@ Page Title="" Language="C#" MasterPageFile="~/user.master" AutoEventWireup="true" CodeFile="Product.aspx.cs" Inherits="Product" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
<script type="text/javascript">
    function accept(id) { location.href = 'OrderProduct.aspx?id=' + id; }
</script>
<style>
    * { font-family: 'Outfit', sans-serif; }

    .shop-wrapper {
        min-height: 100vh;
        background: #f8f9fe;
        padding: 36px 16px 60px;
    }

    /* Hero header */
    .shop-header {
        text-align: center;
        margin-bottom: 40px;
    }
    .shop-header .eyebrow {
        display: inline-block;
        background: linear-gradient(90deg,#6366f1,#8b5cf6);
        color: #fff;
        font-size: 0.75rem;
        font-weight: 700;
        letter-spacing: 0.12em;
        text-transform: uppercase;
        padding: 4px 16px;
        border-radius: 20px;
        margin-bottom: 12px;
    }
    .shop-header h1 {
        font-size: 2.4rem;
        font-weight: 800;
        color: #1e1b4b;
        margin-bottom: 8px;
        line-height: 1.2;
    }
    .shop-header p {
        color: #6b7280;
        font-size: 1rem;
        max-width: 480px;
        margin: 0 auto;
    }

    /* Grid */
    .products-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
        gap: 24px;
        max-width: 1100px;
        margin: 0 auto;
    }

    /* Card */
    .product-card {
        background: #fff;
        border-radius: 18px;
        overflow: hidden;
        border: 1.5px solid #e8eaf6;
        box-shadow: 0 2px 16px rgba(99,102,241,0.07);
        transition: transform 0.25s, box-shadow 0.25s, border-color 0.25s;
        display: flex;
        flex-direction: column;
    }
    .product-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 12px 36px rgba(99,102,241,0.16);
        border-color: #a5b4fc;
    }

    /* Image wrapper */
    .card-img-wrap {
        position: relative;
        overflow: hidden;
        height: 200px;
        background: #eef2ff;
    }
    .card-img-wrap img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.4s;
    }
    .product-card:hover .card-img-wrap img {
        transform: scale(1.07);
    }
    .card-badge {
        position: absolute;
        top: 12px; left: 12px;
        background: rgba(99,102,241,0.88);
        color: #fff;
        font-size: 0.7rem;
        font-weight: 700;
        padding: 3px 10px;
        border-radius: 20px;
        letter-spacing: 0.06em;
        text-transform: uppercase;
    }

    /* Card body */
    .card-body-custom {
        padding: 16px 18px 20px;
        display: flex;
        flex-direction: column;
        flex: 1;
    }
    .product-title {
        font-size: 1.05rem;
        font-weight: 700;
        color: #1e1b4b;
        margin-bottom: 6px;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }
    .product-sub {
        font-size: 0.82rem;
        color: #9ca3af;
        margin-bottom: 14px;
        flex: 1;
    }
    .btn-details {
        display: block;
        width: 100%;
        padding: 10px 0;
        background: linear-gradient(135deg, #6366f1, #8b5cf6);
        color: #fff;
        border: none;
        border-radius: 10px;
        font-size: 0.9rem;
        font-weight: 600;
        text-align: center;
        cursor: pointer;
        transition: opacity 0.2s, transform 0.15s;
        text-decoration: none;
    }
    .btn-details:hover {
        opacity: 0.88;
        transform: translateY(-1px);
        color: #fff;
        text-decoration: none;
    }

    /* Empty state */
    .empty-state {
        text-align: center;
        padding: 80px 20px;
        color: #9ca3af;
        grid-column: 1 / -1;
    }
    .empty-state .icon { font-size: 3.5rem; margin-bottom: 14px; }
    .empty-state p { font-size: 1rem; }

    @media (max-width: 576px) {
        .shop-header h1 { font-size: 1.7rem; }
        .products-grid  { grid-template-columns: repeat(auto-fill, minmax(160px, 1fr)); gap: 14px; }
        .card-img-wrap  { height: 150px; }
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="shop-wrapper">

    <!-- Header -->
    <div class="shop-header">
        <div class="eyebrow">&#10024; Our Collection</div>
        <h1>Explore Our Tile Designs</h1>
        <p>Premium quality tiles for every space — floors, walls, kitchens & more.</p>
    </div>

    <!-- Grid -->
    <div class="products-grid">
        <asp:Repeater ID="Repeater1" runat="server">
            <ItemTemplate>
                <div class="product-card">
                    <div class="card-img-wrap">
                        <img src='<%# "./images/" + Eval("Photo") %>'
                             alt='<%# Eval("subcategory") %>'
                             onerror="this.src='https://via.placeholder.com/300x200?text=No+Image'" />
                        <span class="card-badge">Tile</span>
                    </div>
                    <div class="card-body-custom">
                        <div class="product-title"><%# Eval("subcategory") %></div>
                        <div class="product-sub">Click below to view details &amp; order</div>
                        <a class="btn-details" href="javascript:accept('<%# Eval("id") %>')">
                            &#128065; View Details
                        </a>
                    </div>
                </div>
            </ItemTemplate>
            <FooterTemplate>
                <%# Repeater1.Items.Count == 0 ?
                    "<div class='empty-state'><div class='icon'>🪣</div><p>No products available right now.<br/>Please check back later.</p></div>"
                    : "" %>
            </FooterTemplate>
        </asp:Repeater>
    </div>

</div>
</asp:Content>