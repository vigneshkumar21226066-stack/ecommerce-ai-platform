<%@ Page Title="" Language="C#" MasterPageFile="~/user.master" AutoEventWireup="true" CodeFile="Cart.aspx.cs" Inherits="Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        .product-img { width:100px; height:80px; object-fit:cover; }
        .qty-btn { width:36px; }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<h2>🛒 My Cart (<asp:Label ID="lblCount" runat="server" />)</h2>

        <asp:Repeater ID="rptCart" runat="server">
            <HeaderTemplate><div class="card p-3"></HeaderTemplate>
            <ItemTemplate>
                <div class="row align-items-center border-bottom py-3">
                    <div class="col-md-2">
                        <img src='<%# "./images/"+Eval("Photo") %>' class="product-img" />
                    </div>
                    <div class="col-md-4">
                        <h5><%# Eval("Categoryname")%></h5>
                        <div class="text-muted">₹ <%# Eval("Amount")%></div>
                    </div>
                    <div class="col-md-3 text-center">
                        <asp:Button ID="btnMinus" runat="server" CssClass="btn btn-outline-primary qty-btn" Text="-" CommandArgument='<%# Eval("id") %>' OnClick="btnMinus_Click" />
                        <asp:Label ID="lblQty" runat="server" Text='<%# Eval("Quantity") %>' CssClass="mx-2" />
                        <asp:Button ID="btnPlus" runat="server" CssClass="btn btn-outline-primary qty-btn" Text="+" CommandArgument='<%# Eval("id") %>' OnClick="btnPlus_Click" />
                        <asp:Button ID="btnRemove" runat="server" CssClass="btn btn-danger btn-sm ms-2" Text="Remove" CommandArgument='<%# Eval("id") %>' OnClick="btnRemove_Click" />
                    </div>
                    <div class="col-md-3 text-end">
                        <strong> <%# Eval("SubTotal", "{0:C}")%></strong>
                    </div>
                </div>
            </ItemTemplate>
            <FooterTemplate>
                <div class="row mt-3">
                    <div class="col-md-6"></div>
                    <div class="col-md-6 text-end">
                                 <asp:Button ID="btnCheckout" runat="server" CssClass="btn btn-success btn-lg" Text="Checkout" OnClick="btnCheckout_Click" />
                    </div>
                </div>
                </div>
            </FooterTemplate>
        </asp:Repeater>
          <h4>Grand Total: ₹ <asp:Label ID="lblTotal" runat="server" Text="0.00"></asp:Label></h4>
             
</asp:Content>

