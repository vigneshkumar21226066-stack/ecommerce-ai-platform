<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Userlogin.aspx.cs" Inherits="Userlogin" %>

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
    <div class="collapse navbar-collapse" id="navbarSupportedContent">
	   <ul class="navbar-nav mb-0 ms-auto">
        <li class="nav-item">
          <a class="nav-link" aria-current="page" href="index.aspx">Home</a>
        </li>
		 
		
          
        </li>
		<li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Login
          </a>
          <ul class="dropdown-menu drop_1" aria-labelledby="navbarDropdown">
            <li><a class="dropdown-item" href="Adminlogin.aspx"> Admin Login</a></li>
            <li><a class="dropdown-item border-0" href="#"> User Login</a></li>
          </ul>
        </li>
		
		<li class="nav-item">
          <a class="nav-link " href="contact.html">Contact </a>
        </li>
      </ul>
    </div>
  </div>
</nav>
</section>
  
 </div>
</div>



<section class="admin-login-bg">
    <div class="col-md-6 col-lg-4">
        <div class="glass-card">

            <div class="text-center mb-4">
                <h3 class="login-title">User Login</h3>
                <p class="text-muted">Welcome back 👋</p>
            </div>

            <!-- Username -->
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
                OnClick="Button1_Click" />

            <div class="text-center mt-3">
                <a href="Userreg.aspx" class="small-link">New User Signup Here</a>
            </div>

        </div>
    </div>
</section>



	

<script src="js/common.js"></script>
    </div>
    </form>
</body>
</html>
