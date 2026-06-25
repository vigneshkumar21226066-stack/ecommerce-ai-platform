<%@ Page Title="" Language="C#" MasterPageFile="~/user.master" AutoEventWireup="true" CodeFile="OrderProduct.aspx.cs" Inherits="OrderProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style>
.order-container {
    display: flex;
    justify-content: center;
    margin-top: 20px;
}

.order-card {
    width: 450px;
    background: #ffffff;
    border-radius: 20px;
    padding: 25px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.15);
    text-align: center;
}

.order-title {
    color: red;
    font-family: Cascadia Code SemiBold;
    margin-bottom: 15px;
}

.order-img {
    width: 100%;
    height: 280px;
    object-fit: cover;
    border-radius: 12px;
    border: 1px solid #ccc;
    margin-bottom: 15px;
}

.order-row {
    display: flex;
    justify-content: space-between;
    margin: 8px 0;
    font-size: 16px;
}

.order-label {
    color: green;
    font-weight: bold;
}

.order-value {
    color: #336699;
    font-weight: bold;
}

.purchase-btn {
    margin-top: 20px;
    background: linear-gradient(to right, #3b5bfd, #8a3ffc);
    color: white;
    font-size: 20px;
    padding: 12px;
    border-radius: 25px;
    text-decoration: none;
    display: block;
}
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 

 <center>
    <h1 class="order-title">Order Here</h1>
</center>

<div class="order-container">
<asp:DataList ID="DataList1" runat="server" RepeatColumns="1">
    <ItemTemplate>

        <div class="order-card">

            <asp:Image ID="Image1" runat="server"
                CssClass="order-img"
                ImageUrl='<%# "./images/" + Eval("Photo") %>' />

            <div class="order-row">
                <span class="order-label">Category Name</span>
                <span class="order-value"><%# Eval("categoryname") %></span>
            </div>

            <div class="order-row">
                <span class="order-label">Sub Category</span>
                <span class="order-value"><%# Eval("subcategory") %></span>
            </div>

            <div class="order-row">
                <span class="order-label">Paint Design</span>
                <span class="order-value"><%# Eval("design") %></span>
            </div>

            <div class="order-row">
                <span class="order-label">Amount</span>
                <span class="order-value">₹ <%# Eval("Amount") %></span>
            </div>

            <asp:LinkButton ID="LinkButton6" runat="server"
                CssClass="purchase-btn"
                OnClick="LinkButton6_Click">
                Purchase
            </asp:LinkButton>

        </div>

    </ItemTemplate>
</asp:DataList>
</div>

 
</asp:Content>

