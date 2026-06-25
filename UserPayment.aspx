<%@ Page Title="" Language="C#" MasterPageFile="~/user.master" AutoEventWireup="true" CodeFile="UserPayment.aspx.cs" Inherits="UserPayment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="container mt-5">
<div class="card p-4 text-center shadow">

<h3 class="text-primary mb-3">Scan & Pay</h3>

<asp:Label ID="LabelAmount" runat="server"
    CssClass="fw-bold fs-4 text-success"></asp:Label>



<div class="text-center my-4">
    <asp:Image ID="ImageQR" runat="server" Width="250" CssClass="img-fluid" />
</div>

<br />

<asp:Button ID="ButtonPaid" runat="server"
    Text="I Have Paid"
    CssClass="btn btn-success"
    OnClick="ButtonPaid_Click" />

</div>
</div>
</asp:Content>

