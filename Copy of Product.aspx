<%@ Page Title="" Language="C#" MasterPageFile="~/user.master" AutoEventWireup="true" CodeFile="Copy of Product.aspx.cs" Inherits="Product" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        .product-img { height:150px; object-fit:cover; }
    </style>
     <script language="javascript" type="text/javascript">
         function accept(id) {
             location.href = 'OrderProduct.aspx?id=' + id;
         }
    </script>
    <style>
        .product-container {
    margin-top: 5px;   /* mela space remove */
    padding-top: 0;
}

.product-heading {
    text-align: center;
    color: red;
    margin-top: 0;     /* TOP space remove */
    margin-bottom: 15px; /* products-ku mela little gap */
}
.product-card {
    border: 1px solid #dbe9f4;
    border-radius: 10px;
    padding: 15px;
    text-align: center;
    background: #fff;
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    transition: transform 0.3s;
}

.product-card:hover {
    transform: scale(1.05);
}

.product-img {
    width: 100%;
    max-width: 280px;
    height: 200px;
    object-fit: cover;
    border-radius: 8px;
}

.product-title {
    font-size: 20px;
    font-weight: bold;
    color: #336699;
    margin-top: 10px;
}

.product-link {
    display: inline-block;
    margin-top: 8px;
    color: BlueViolet;
    font-size: 18px;
    text-decoration: none;
}

.product-link:hover {
    text-decoration: underline;
}
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <div class="container mt-4">
    <center><h1 style="color:Red;">Products</h1></center>

    <asp:DataList ID="DataList1" runat="server"
        RepeatColumns="3"
        RepeatDirection="Horizontal"
        CellPadding="15"
        Width="100%"
        OnItemCommand="DataList1_ItemCommand">

        <ItemTemplate>
            <div class="product-card">

                <asp:Image ID="Image1" runat="server"
                    CssClass="product-img"
                    ImageUrl='<%# "./images/" + Eval("Photo") %>' />

                <div class="product-title">
                    <%# Eval("subcategory") %>
                </div>

                <a class="product-link"
                   href="javascript:accept('<%# Eval("id") %>')">
                   Details
                </a>

            </div>
        </ItemTemplate>

        <ItemStyle HorizontalAlign="Center" VerticalAlign="Top" />
    </asp:DataList>
</div>

</asp:Content>

