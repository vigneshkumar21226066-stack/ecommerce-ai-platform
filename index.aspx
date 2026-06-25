<%@ Page Language="C#" AutoEventWireup="true" CodeFile="index.aspx.cs" Inherits="index" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    	<meta charset="utf-8">
	<meta http-equiv="X-UA-Compatible" content="IE=edge">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>DTAMILNADU TRADERS</title>
	<link href="css/bootstrap.min.css" rel="stylesheet" >
	<link href="css/font-awesome.min.css" rel="stylesheet" >
	<link href="css/global.css" rel="stylesheet">
	<link href="css/index.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400..900;1,400..900&display=swap" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
   <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
	<script src="js/bootstrap.bundle.min.js"></script>

</head>
<body>
    <form id="form1" runat="server">
    <div>
    <div class="main position-relative">
 <div class="main_1 position-absolute top-0 w-100">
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
		 
		
		
          <li class="nav-item">
          <a class="nav-link" href="Userlogin.aspx">Product </a>
        </li>
		<li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Login
          </a>
          <ul class="dropdown-menu drop_1" aria-labelledby="navbarDropdown">
            <li><a class="dropdown-item" href="Adminlogin.aspx"> Admin Login</a></li>
            <li><a class="dropdown-item border-0" href="Userlogin.aspx"> User Login</a></li>
          </ul>
        </li>
		
		<li class="nav-item">
          <a class="nav-link" href="contact.html">Contact </a>
        </li>
      </ul>
    </div>
  </div>
</nav>
</section>
 </div>
 <div class="main_2">
    <section id="center" class="center_home">
 <div id="carouselExampleCaptions" class="carousel slide" data-bs-ride="carousel">
  <div class="carousel-indicators">
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="0" class="active" aria-label="Slide 1" aria-current="true"></button>
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="1" aria-label="Slide 2" class=""></button>
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="2" aria-label="Slide 3" class=""></button>
  </div>
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img src="img/1.jpg" class="d-block w-100" alt="...">
      <div class="carousel-caption d-md-block">
       <h5 class="text-uppercase col_light">Welcome to DTAMILNADU TRADERS</h5>
	   <h1 class="mt-3 mb-3">Beautifully Crafted, <br> Designed to Last</h1>
	   <p>Transform your home and commercial spaces with our wide range of premium tiles, ceramics,<br> and sanitary products. At DTamilnadu Traders, we combine style, durability, <br>and quality to provide products that enhance every environment. Whether you are designing<br> a new home or renovating an existing space, our collection offers the perfect solution for every need.</p>
<h6 class="mb-0 mt-4"><a class="button" href="Userlogin.aspx">Find more</a></h6>
      </div>
    </div>
    <div class="carousel-item">
      <img src="img/2.jpg" class="d-block w-100" alt="...">
      <div class="carousel-caption d-md-block">
       <h5 class="text-uppercase col_light">Welcome to DTAMILNADU TRADERS</h5>
	   <h1 class="mt-3 mb-3"><br>Happy Customers</h1>
	   <p>Our customers trust us for quality tiles, reliable service, and excellent support. <br> We focus on delivering products that enhance homes and spaces while ensuring complete customer satisfaction with every purchase.</p>
<h6 class="mb-0 mt-4"><a class="button" href="Userlogin.aspx">Find more</a></h6>
      </div>
    </div>
    <div class="carousel-item">
      <img src="img/3.jpg" class="d-block w-100" alt="...">
      <div class="carousel-caption d-md-block">
       <h5 class="text-uppercase col_light">Welcome to DTAMILNADU TRADERS</h5>
	   <h1 class="mt-3 mb-3"><br> Design Customization</h1>
	   <p> <br>Create unique tile designs that match your style and interior needs. Choose patterns, colors, and textures to personalize your space with creative solutions that bring beauty and individuality to every room.</p>
<h6 class="mb-0 mt-4"><a class="button" href="Userlogin.aspx">Find more</a></h6>
      </div>
    </div>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>
</div>
</section>
 </div>
</div>

<section id="about_h" class="p_3">
 <div class="container-xl">
  <div class="row about_h1">
    <div class="col-md-6">
	  <div class="about_h1l">
	    <h1 class="font_50">Premium Flooring</h1>
		<p class="mt-3">We are committed to providing our customers with super exceptional service while offering our employees the best training and a working environment in which they can excel best of all place for more than a half century.</p>
		<p>This company focus has been in place for more than a half century. We are committed to providing our customers with exceptional service while offering our employees the best training best of all and a working environment.</p>
		
	  </div>
	</div>
	<div class="col-md-6">
	  <div class="about_h1r position-relative">
	     <div class="about_h1ri text-end">
		   <img alt="abc" src="img/4.jpg">
		 </div>
		 <div class="about_h1ri1 position-absolute">
		    <img alt="abc" src="img/5.jpg">
		 </div>
	  </div>
	</div>
  </div>
 </div>
</section>

<section id="proj" class="pb-4 bg-dark">
 <div class="container-fluid">
  <div class="row proj_1">
    <div class="col-md-4 p-0">
	  <div class="proj_1l position-relative">
	   <div class="proj_1l1">
	     <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<a href="#"><img src="img/6.jpg" class="w-100" alt="abc"></a>
				  </figure>
			  </div>
	  </div>
	  <div class="proj_1l2 bg_back px-4  position-absolute w-100 h-100 top-0">
	    <h3><a class="text-white" href="#">Bathroom Tiles</a></h3>
		<h6 class="text-uppercase mb-0 text-light"></h6>
	  </div>
	  <div class="proj_1l3 px-4 bg_back  position-absolute">
	     <h3><a class="text-white" href="#">Bathroom Tiles</a></h3>
		<h6 class="text-uppercase mb-0 text-light"></h6>
	  </div>
	  </div>
	</div>
	<div class="col-md-4 p-0">
	  <div class="proj_1l position-relative">
	   <div class="proj_1l1">
	     <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<a href="#"><img src="img/7.jpg" class="w-100" alt="abc"></a>
				  </figure>
			  </div>
	  </div>
	  <div class="proj_1l2 bg_back px-4  position-absolute w-100 h-100 top-0">
	    <h3><a class="text-white" href="#">House Tiles</a></h3>
		<h6 class="text-uppercase mb-0 text-light"></h6>
	  </div>
	  <div class="proj_1l3 px-4 bg_back  position-absolute">
	     <h3><a class="text-white" href="#">House Tiles</a></h3>
		<h6 class="text-uppercase mb-0 text-light"></h6>
	  </div>
	  </div>
	</div>
	<div class="col-md-4 p-0">
	  <div class="proj_1l position-relative">
	   <div class="proj_1l1">
	     <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<a href="#"><img src="img/8.jpg" class="w-100" alt="abc"></a>
				  </figure>
			  </div>
	  </div>
	  <div class="proj_1l2 bg_back px-4  position-absolute w-100 h-100 top-0">
	    <h3><a class="text-white" href="#">Kitchen Tiles</a></h3>
		<h6 class="text-uppercase mb-0 text-light"></h6>
	  </div>
	  <div class="proj_1l3 px-4 bg_back  position-absolute">
	     <h3><a class="text-white" href="#">Kitchen Tiles</a></h3>
		<h6 class="text-uppercase mb-0 text-light"></h6>
	  </div>
	  </div>
	</div>
  </div>
  
 </div>
</section>

<section id="serv_h" class="p_3">
 <div class="container-xl">
  <div class="row serv_h1 mb-4">
     <div class="col-md-12">
	  <h1 class="mb-0 font_50">Professional Services</h1>
	  <hr class="mb-0 line">
	 </div>
  </div>
  <div class="row about_pgo">
    <div class="col-md-4">
	 <div class="about_pgoi p-5 px-4 border_1">
	  <span class="font_60 col_brow lh-1"><i class="fa fa-edit"></i></span>
	  <h6 class="mt-3 fs-5 fw-bold">Interior Design</h6>
	  <p class="mb-0 mt-3">Enhance your interiors with stylish tiles that bring elegance and durability to your living spaces. Our wide collection of designs helps you create beautiful floors and walls that match modern interior styles.</p>
	 </div>
	</div>
	<div class="col-md-4">
	 <div class="about_pgoi p-5 px-4 border_1">
	  <span class="font_60 col_brow lh-1"><i class="fa fa-home"></i></span>
	  <h6 class="fs-5 mt-3 fw-bold">Kitchen</h6>
	  <p class="mb-0 mt-3">Choose from a variety of kitchen tiles that combine strength, hygiene, and modern appearance. Our tiles are designed to withstand daily kitchen activities while maintaining a clean and attractive look.</p>
	 </div>
	</div>
	<div class="col-md-4">
	 <div class="about_pgoi p-5 px-4 border_1">
	  <span class="font_60 col_brow lh-1"><i class="fa fa-user-plus"></i></span>
	  <h6 class="fs-5 mt-3 fw-bold">Skilled Team</h6>
	  <p class="mb-0 mt-3">Our experienced team works with dedication to help customers choose the right products for their needs. With industry knowledge and professional support, we ensure smooth service and customer satisfaction.</p>
	 </div>
	</div>
  </div>
  <div class="row about_pgo mt-4">
	<div class="col-md-4">
	 <div class="about_pgoi p-5 px-4 border_1">
	  <span class="font_60 col_brow lh-1"><i class="fa fa-warning"></i></span>
	  <h6 class="fs-5 mt-3 fw-bold">Trusted Work</h6>
	  <p class="mb-0 mt-3">We are committed to delivering products that meet high standards of quality and reliability. Our trusted service and strong dealer network help us provide dependable solutions for construction projects.</p>
	 </div>
	</div>
	<div class="col-md-4">
	 <div class="about_pgoi p-5 px-4 border_1">
	  <span class="font_60 col_brow lh-1"><i class="fa fa-money"></i></span>
	  <h6 class="fs-5 mt-3 fw-bold">Low Cost</h6>
	  <p class="mb-0 mt-3">We offer high-quality tiles and sanitary products at competitive prices. Our goal is to provide durable and stylish products that suit different budgets without compromising on quality.</p>
	 </div>
	</div>
	<div class="col-md-4">
	 <div class="about_pgoi p-5 px-4 border_1">
	  <span class="font_60 col_brow lh-1"><i class="fa fa-trophy"></i></span>
	  <h6 class="fs-5 mt-3 fw-bold">Custom Design</h6>
	  <p class="mb-0 mt-3">We provide custom tile design options that allow customers to choose patterns, colors, and styles according to their preferences. This feature helps create unique spaces that perfectly match individual interior designs.</p>
	 </div>
	</div>
  </div>
 </div>
</section>

<section id="fact">
<div class="fact_m bg_back1 pt-5 pb-5">
 <div class="container-xl">
 <div class="row fact_1 text-center mb-4">
   <div class="col-md-12">
    <h1 class="text-white font_50">Interesting facts</h1>
	<hr class="line mx-auto mb-40">
   </div>
 </div>
 <div class="row exep_2">
   <div class="col-md-3 col-sm-6">
    <div class="exep_2i text-center">
	  <span class="font_60 col_light lh-1"><i class="fa fa-user"></i></span>
	  <h1 class="text-white mt-3"> 1480 </h1>
	  <h6 class="mb-0 text-white">Happy Customers</h6>
	</div>
   </div>
   <div class="col-md-3 col-sm-6">
    <div class="exep_2i text-center">
	  <span class="font_60 col_light lh-1"><i class="fa fa-thumbs-o-up"></i></span>
	  <h1 class="text-white mt-3"> 1764 </h1>
	  <h6 class="mb-0 text-white">Peoples Likes</h6>
	</div>
   </div>
   <div class="col-md-3 col-sm-6">
    <div class="exep_2i  text-center">
	  <span class="font_60 col_light lh-1"><i class="fa fa-trophy"></i></span>
	  <h1 class="text-white mt-3"> 150 </h1>
	  <h6 class="mb-0 text-white">Tiles Design</h6>
	</div>
   </div>
   <div class="col-md-3 col-sm-6">
    <div class="exep_2i  text-center">
	  <span class="font_60 col_light lh-1"><i class="fa fa-briefcase"></i></span>
	  <h1 class="text-white mt-3"> 36 </h1>
	  <h6 class="mb-0 text-white">Experiences</h6>
	</div>
   </div>
  </div>
</div>
</div>
</section>

<section id="list" class="p_3">
 <div class="container-xl">
  <div class="row serv_h1 mb-4">
     <div class="col-md-12">
	  <h1 class="mb-0 font_50">Products</h1>
	  <hr class="mb-0 line">
	 </div>
  </div>
 <div class="shop_1r1 row">
	    <div class="col-md-3 col-sm-6">
		 <div class="shop_1r1l border_1">
		   <div class="shop_1r1l1 position-relative">
		     <div class="shop_1r1l1i">
			   <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<a href="detail.html"><img src="img/9.jpg" class="w-100" alt="abc"></a>
				  </figure>
			  </div>
			 </div>
			 <div class="shop_1r1l1i1 position-absolute top-0 text-end w-100 p-4 h-100">
			   <ul class="mb-0">
			   
			   </ul>
			 </div>
		   </div>
		   <div class="shop_1r1l2 text-center p-4">
		    <span class="col_brow font_14">
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			</span>
		    <h5 class="fw-bold mt-2">Designer Tiles</h5>
			<h2 class="col_brow">3000</h2>
			
		   </div>
		 </div>
		</div>
		<div class="col-md-3 col-sm-6">
		 <div class="shop_1r1l border_1">
		   <div class="shop_1r1l1 position-relative">
		     <div class="shop_1r1l1i">
			   <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<a href="detail.html"><img src="img/10.jpg" class="w-100" alt="abc"></a>
				  </figure>
			  </div>
			 </div>
			 <div class="shop_1r1l1i1 position-absolute top-0 text-end w-100 p-4 h-100">
			   <ul class="mb-0">
			    
			   </ul>
			 </div>
		   </div>
		   <div class="shop_1r1l2 text-center p-4">
		    <span class="col_brow font_14">
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			</span>
		    <h5 class="fw-bold mt-2">House Tiles</h5>
			<h2 class="col_brow">4000</h2>
			
		   </div>
		 </div>
		</div>
		<div class="col-md-3 col-sm-6">
		 <div class="shop_1r1l border_1">
		   <div class="shop_1r1l1 position-relative">
		     <div class="shop_1r1l1i">
			   <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<a href="detail.html"><img src="img/11.jpg" class="w-100" alt="abc"></a>
				  </figure>
			  </div>
			 </div>
			 <div class="shop_1r1l1i1 position-absolute top-0 text-end w-100 p-4 h-100">
			   <ul class="mb-0">
			    
			   </ul>
			 </div>
		   </div>
		   <div class="shop_1r1l2 text-center p-4">
		    <span class="col_brow font_14">
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			</span>
		    <h5 class="fw-bold mt-2">Vintage Tiles</h5>
			<h2 class="col_brow">4500</h2>
			
		   </div>
		 </div>
		</div>
		<div class="col-md-3 col-sm-6">
		 <div class="shop_1r1l border_1">
		   <div class="shop_1r1l1 position-relative">
		     <div class="shop_1r1l1i">
			   <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<a href="detail.html"><img src="img/12.jpg" class="w-100" alt="abc"></a>
				  </figure>
			  </div>
			 </div>
			 <div class="shop_1r1l1i1 position-absolute top-0 text-end w-100 p-4 h-100">
			   <ul class="mb-0">
			   
			   </ul>
			 </div>
		   </div>
		   <div class="shop_1r1l2 text-center p-4">
		    <span class="col_brow font_14">
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			</span>
		    <h5 class="fw-bold mt-2">Wooden Tiles</h5>
			<h2 class="col_brow">5500</h2>
			
		   </div>
		 </div>
		</div>
	   </div>
	   <div class="shop_1r1 row mt-4">
	    <div class="col-md-3 col-sm-6">
		 <div class="shop_1r1l border_1">
		   <div class="shop_1r1l1 position-relative">
		     <div class="shop_1r1l1i">
			   <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<a href="detail.html"><img src="img/13.jpg" class="w-100" alt="abc"></a>
				  </figure>
			  </div>
			 </div>
			 <div class="shop_1r1l1i1 position-absolute top-0 text-end w-100 p-4 h-100">
			   <ul class="mb-0">
			   
			   </ul>
			 </div>
		   </div>
		   <div class="shop_1r1l2 text-center p-4">
		    <span class="col_brow font_14">
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			</span>
		    <h5 class="fw-bold mt-2">Marble Tiles</h5>
			<h2 class="col_brow">5800</h2>
			
		   </div>
		 </div>
		</div>
		<div class="col-md-3 col-sm-6">
		 <div class="shop_1r1l border_1">
		   <div class="shop_1r1l1 position-relative">
		     <div class="shop_1r1l1i">
			   <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<a href="detail.html"><img src="img/14.jpg" class="w-100" alt="abc"></a>
				  </figure>
			  </div>
			 </div>
			 <div class="shop_1r1l1i1 position-absolute top-0 text-end w-100 p-4 h-100">
			   <ul class="mb-0">

			   </ul>
			 </div>
		   </div>
		   <div class="shop_1r1l2 text-center p-4">
		    <span class="col_brow font_14">
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			</span>
		    <h5 class="fw-bold mt-2">Kitchen Tiles</h5>
			<h2 class="col_brow">6000</h2>
			
		   </div>
		 </div>
		</div>
		<div class="col-md-3 col-sm-6">
		 <div class="shop_1r1l border_1">
		   <div class="shop_1r1l1 position-relative">
		     <div class="shop_1r1l1i">
			   <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<a href="detail.html"><img src="img/15.jpg" class="w-100" alt="abc"></a>
				  </figure>
			  </div>
			 </div>
			 <div class="shop_1r1l1i1 position-absolute top-0 text-end w-100 p-4 h-100">
			   <ul class="mb-0">
			   
			   </ul>
			 </div>
		   </div>
		   <div class="shop_1r1l2 text-center p-4">
		    <span class="col_brow font_14">
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			</span>
		    <h5 class="fw-bold mt-2">Granite Tiles<h5>
			<h2 class="col_brow">6500</h2>
			
		   </div>
		 </div>
		</div>
		<div class="col-md-3 col-sm-6">
		 <div class="shop_1r1l border_1">
		   <div class="shop_1r1l1 position-relative">
		     <div class="shop_1r1l1i">
			   <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<a href="detail.html"><img src="img/16.jpg" class="w-100" alt="abc"></a>
				  </figure>
			  </div>
			 </div>
			 <div class="shop_1r1l1i1 position-absolute top-0 text-end w-100 p-4 h-100">
			   <ul class="mb-0">
			    
			   </ul>
			 </div>
		   </div>
		   <div class="shop_1r1l2 text-center p-4">
		    <span class="col_brow font_14">
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			 <i class="fa fa-star"></i>
			</span>
		    <h5 class="fw-bold mt-2">Bathroom tiles<h5>
			<h2 class="col_brow">4000</h2>
			
		   </div>
		 </div>
		</div>
	   </div>
 </div>
</section>

<section id="find">
 <div class="container-fluid">
   <div class="find_m position-relative">
     <div class="find_m1">
	   <div class="row find_1">
     <div class="col-md-8 p-0">
	   <div class="find_1l">
	     <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<a href="#"><img src="img/18.jpg" class="w-100" alt="abc"></a>
				  </figure>
			  </div>
	   </div>
	 </div>
	 <div class="col-md-4 p-0">
	   <div class="find_1r"></div>
	 </div>
   </div>
	 </div>
	  <div class="find_m2 position-absolute w-100">
	    <div class="row find_2">
     <div class="col-md-8">
	   <div class="find_2l">
	     
	   </div>
	 </div>
	 <div class="col-md-4">
	   <div class="find_2r bg-dark">
	     <h1 class="text-white">Best Premium Flooring</h1>
		 <p class="text-light mt-3">Premium floor tiles bring a perfect blend of elegance and durability to your home. Their refined textures and modern finishes create a stylish atmosphere while maintaining strength and long-lasting performance. Available in a variety of patterns and surface finishes, they help transform any space into a beautiful and comfortable living environment.</p>
		 <h6 class="mb-0 mt-4"><a class="button" href="Userlogin.aspx">Find more</a></h6>
	   </div>
	 </div>
   </div>
	  </div>
   </div>
 </div>
</section>

<section id="blog_h" class="p_3">
 <div class="container-xl">
  <div class="row serv_h1 mb-4">
     <div class="col-md-12">
	  <h1 class="mb-0 font_50">Our Blog</h1>
	  <hr class="mb-0 line">
	 </div>
  </div>
  <div class="blog_1 row">
	 <div class="col-md-4">
	  <div class="blog_1im">
	   <div class="blog_1im1 position-relative">
	    <div class="blog_1im1i">
	     <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<a href="#"><img src="img/19.jpg" class="w-100" alt="abc"></a>
				  </figure>
			  </div>
	    </div>
		 <div class="blog_1im1i1 position-absolute top-0 p-4 text-end w-100 h-100">
	       <h6 class="mb-0 d-inline-block bg_brow text-white p-2  px-3">WALL</h6>
	    </div>
	   </div>
	   <div class="blog_1im2 shadow_box p-4">
	    
		<div class="blog_1im2i row">
		 <div class="col-md-6 col-6">
		  <div class="blog_1im2il">
		   
		  </div>
		 </div>
		 <div class="col-md-6 col-6">
		  <div class="blog_1im2ir text-end">

		  </div>
		 </div>
		</div>
	   </div> 
	  </div>
	 </div>
<div class="col-md-4">
	  <div class="blog_1im">
	   <div class="blog_1im1 position-relative">
	    <div class="blog_1im1i">
	     <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<img src="img/1.jpg" class="w-100" alt="abc">
				  </figure>
			  </div>
	    </div>
		 <div class="blog_1im1i1 position-absolute top-0 p-4 text-end w-100 h-100">
	       <h6 class="mb-0 d-inline-block bg_brow text-white p-2  px-3">BEDROOM</h6>
	    </div>
	   </div>
	   <div class="blog_1im2 shadow_box p-4">
	    
		
		<div class="blog_1im2i row">
		 <div class="col-md-6 col-6">
		  <div class="blog_1im2il">
		   
		  </div>
		 </div>
		 <div class="col-md-6 col-6">
		  <div class="blog_1im2ir text-end">
		   
		  </div>
		 </div>
		</div>
	   </div> 
	  </div>
	 </div>
	 <div class="col-md-4">
	  <div class="blog_1im">
	   <div class="blog_1im1 position-relative">
	    <div class="blog_1im1i">
	     <div class="grid clearfix">
				  <figure class="effect-jazz mb-0">
					<a href="#"><img src="img/21.jpg" class="w-100" alt="abc"></a>
				  </figure>
			  </div>
	    </div>
		 <div class="blog_1im1i1 position-absolute top-0 p-4 text-end w-100 h-100">
	       <h6 class="mb-0 d-inline-block bg_brow text-white p-2  px-3">FLOOR</h6>
	    </div>
	   </div>
	   <div class="blog_1im2 shadow_box p-4">
	    
		<div class="blog_1im2i row">
		 <div class="col-md-6 col-6">
		  <div class="blog_1im2il">
		  
		  </div>
		 </div>
		 <div class="col-md-6 col-6">
		  <div class="blog_1im2ir text-end">

		  </div>
		 </div>
		</div>
	   </div> 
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
