<%@ Page Title="" Language="C#" MasterPageFile="~/admin.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <div class="text-center mb-4">
                <h3 class="login-title">Admin Login</h3>
                <p class="text-muted">Welcome back 👋</p>
            </div>
 <div class="input-group mb-3">
                <span class="input-group-text">
                    <i class="fa fa-user"></i>
                </span>
                <asp:TextBox ID="TextBox1" runat="server"
                    CssClass="form-control"
                    placeholder="Username"></asp:TextBox>
            </div>

            <!-- Password -->
            <div class="input-group mb-4">
                <span class="input-group-text">
                    <i class="fa fa-lock"></i>
                </span>
                <asp:TextBox ID="TextBox2" runat="server"
                    TextMode="Password"
                    CssClass="form-control"
                    placeholder="Password"></asp:TextBox>
            </div>

            <!-- Button -->
            <asp:Button ID="Button1" runat="server"
                Text="LOGIN"
                CssClass="btn btn-login w-100 text-white"
                 />

            <div class="text-center mt-3">
                <a href="#" class="small-link">Forgot Password?</a>
            </div>
</asp:Content>

