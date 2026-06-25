<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Userreg.aspx.cs" Inherits="Userreg" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
  	<meta charset="utf-8">
	<meta http-equiv="X-UA-Compatible" content="IE=edge">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>DTAMILNADU TRADERS</title>
	<link href="css/bootstrap.min.css" rel="stylesheet" >
	<link href="css/font-awesome.min.css" rel="stylesheet" >
	<link href="css/global.css" rel="stylesheet">
	<link href="css/blog.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400..900;1,400..900&display=swap" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
   <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
	<script src="js/bootstrap.bundle.min.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" rel="stylesheet" />

   <style>
/* ===== LOGIN BACKGROUND ===== */
.admin-login-bg{
    min-height:100vh;
    background:#ffffff;   /* FULL WHITE */
    display:flex;
    align-items:center;
    justify-content:center;
}

/* ===== LOGIN CARD ===== */
.glass-card{
    background:#f9fafb;
    border-radius:22px;
    box-shadow:0 20px 45px rgba(0,0,0,0.15);
    padding:45px 35px;
}

/* ===== TITLE ===== */
.login-title{
    font-weight:800;
    color:#1e293b;
    letter-spacing:0.5px;
}

/* ===== INPUT GROUP ===== */
.input-group-text{
    background:#f1f5f9;
    border:none;
    border-radius:12px 0 0 12px;
    color:#64748b;
}

.form-control{
    border:none;
    border-radius:0 12px 12px 0;
    padding:14px;
    background:#f8fafc;
}

.form-control:focus{
    box-shadow:0 0 0 3px rgba(99,102,241,.25);
}

/* ===== LOGIN BUTTON ===== */
.btn-login{
    height:52px;
    border-radius:14px;
    font-weight:700;
    letter-spacing:1px;
    background: linear-gradient(135deg,#2563eb,#9333ea);
    border:none;
    transition:0.3s;
}

.btn-login:hover{
    background: linear-gradient(135deg,#1d4ed8,#7e22ce);
    transform: translateY(-3px);
}

/* ===== FORGOT LINK ===== */
.small-link{
    color:#475569;
    font-size:14px;
}

.small-link:hover{
    color:#6366f1;
    text-decoration:none;
}
</style>

</head>
<body>
    <form id="form1" runat="server">
    <div>
    <div class="main_o">
 <div class="main_o1 bg_back">
   <section id="header">
<nav class="navbar navbar-expand-md navbar-light  p-0 px-3" id="navbar_sticky">
  <div class="container-fluid">
    <a class="text-white p-0 navbar-brand fw-bold me-0" href="index.aspx"><i class="fa fa-futbol-o me-1 col_light"></i>DTamilnadu Traders</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    
		
  </div>
</nav>
</section>
   <section id="center" class="centre_o  pt-5 pb-5">
 <div class="container-xl">
  <div class="row centre_o1">
    <h1 class="mb-0 text-white">
<span class="pull-right fs-6 fw-normal d-inline-block mt-3 col_light"><a class="text-white" href="index.aspx">HOME</a> <span class="mx-1 text-white-50">/</span> 
<a href="contact.html" class="text-white text-decoration-none">CONTACT</a>
</span></h1>
  </div>
 </div>
</section>
 </div>
</div>



<section class="admin-login-bg">
    
<div class="container-fluid bg-light py-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow-lg">
                <div class="card-header text-center bg-white">
                    <h4 class="text-primary font-weight-bold text-uppercase mb-0">
                        User Registration
                    </h4>
                </div>

                <div class="card-body px-4 py-4">

                    <!-- Name & Username -->
                    <div class="form-row">
                        <div class="form-group col-md-6">
                            <label class="font-weight-bold">Name</label>
                            <asp:TextBox ID="TextBox1" runat="server"
                                CssClass="form-control form-control-lg"
                                placeholder="Enter name" />
                        </div>

                        <div class="form-group col-md-6">
                            <label class="font-weight-bold">User Name</label>
                            <asp:TextBox ID="TextBox7" runat="server"
                                CssClass="form-control form-control-lg"
                                placeholder="Enter username" />
                        </div>
                    </div>

                    <!-- Password & Contact -->
                    <div class="form-row">
                        <div class="form-group col-md-6">
                            <label class="font-weight-bold">Password</label>
                            <asp:TextBox ID="TextBox8" runat="server"
                                CssClass="form-control form-control-lg"
                                TextMode="Password"
                                placeholder="Enter password" />
                        </div>

                        <div class="form-group col-md-6">
                            <label class="font-weight-bold">Contact No</label>
                            <asp:TextBox ID="TextBox5" runat="server"
                                CssClass="form-control form-control-lg"
                                placeholder="Enter contact number" />
                        </div>
                    </div>

                    <!-- Address -->
                    <div class="form-group">
                        <label class="font-weight-bold">Address</label>
                        <asp:TextBox ID="TextBox4" runat="server"
                            CssClass="form-control form-control-lg"
                            TextMode="MultiLine"
                            Rows="3"
                            placeholder="Enter address" />
                    </div>

                    <!-- Email -->
                    <div class="form-group">
                        <label class="font-weight-bold">Email ID</label>
                        <asp:TextBox ID="TextBox6" runat="server"
                            CssClass="form-control form-control-lg"
                            placeholder="Enter email address" />
                    </div>

                    <!-- Buttons -->
                    <div class="text-right mt-4">
                        <asp:Button ID="Button2" runat="server"
                            Text="Reset"
                            CssClass="btn btn-secondary btn-lg px-4" />

                        <asp:Button ID="Button1" runat="server"
                            Text="Register"
                            CssClass="btn btn-warning btn-lg px-4 ml-2 font-weight-bold"
                            OnClick="Button1_Click" />
                    </div>

                </div>
            </div>

      
</div>

</section>


<script src="js/common.js"></script>
    </div>
    </form>
</body>
</html>
