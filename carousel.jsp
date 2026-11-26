
<link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Open+Sans">
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">

<style type="text/css">
body {
	font-family: "Open Sans", sans-serif;
}
h2 {
	color: #000;
	font-size: 26px;
	font-weight: 300;
	text-align: center;
	text-transform: uppercase;
	position: relative;
	margin: 60px 0 60px;
}
h2 b {
	color: #ffc000;
}
h2::after {
	content: "";
	width: 100px;
	position: absolute;
	margin: 0 auto;
	height: 4px;
	background: rgba(0, 0, 0, 0.2);
	left: 0;
	right: 0;
	bottom: -20px;
}
.carousel {
	/* margin: 50px auto; */
	/* padding: 0 70px; */
	box-shadow: 0 4px 8px 0 rgba(0, 0, 0, 0.2), 0 6px 20px 0 rgba(0, 0, 0, 0.19);
}
.carousel .item {
	min-height: 330px;
    text-align: center;
	overflow: hidden;
}
.carousel-caption{
	text-align: right;
}
.carousel .item .img-box {
	height: 160px;
	width: 100%;
	position: relative;
}
.carousel .item img {	
	max-width: 100%;
	max-height: 100%;
	display: inline-block;
	position: absolute;
	bottom: 0;
	margin: 0 auto;
	left: 0;
	right: 0;
}
.carousel .item h4 {
	font-size: 18px;
	margin: 10px 0;
}
.carousel .item .btn {
	color: #333;
    border-radius: 0;
    font-size: 11px;
    text-transform: uppercase;
    font-weight: bold;
    background: none;
    border: 1px solid #ccc;
    padding: 5px 10px;
    margin-top: 5px;
    line-height: 16px;
}
.carousel .item .btn:hover, .carousel .item .btn:focus {
	color: #fff;
	background: #000;
	border-color: #000;
	box-shadow: none;
}
.carousel .item .btn i {
	font-size: 14px;
    font-weight: bold;
    margin-left: 5px;
}
.carousel .thumb-wrapper {
	text-align: center;
}
.carousel .thumb-content {
	padding: 15px;
}
.carousel .carousel-control {
	height: 100px;
    width: 40px;
    background: none;
    margin: auto 0;
    background: rgba(0, 0, 0, 0.2);
}
.carousel .carousel-control i {
    font-size: 30px;
    position: absolute;
    top: 50%;
    display: inline-block;
    margin: -16px 0 0 0;
    z-index: 5;
    left: 0;
    right: 0;
    color: rgba(0, 0, 0, 0.8);
    text-shadow: none;
    font-weight: bold;
}
.carousel .item-price {
	font-size: 13px;
	padding: 2px 0;
}
.carousel .item-price strike {
	color: #999;
	margin-right: 5px;
}
.carousel .item-price span {
	color: #86bd57;
	font-size: 110%;
}
.carousel .carousel-control.left i {
	margin-left: -3px;
}
.carousel .carousel-control.left i {
	margin-right: -3px;
}
.carousel .carousel-indicators {
	bottom: -50px;
}
.carousel-indicators li, .carousel-indicators li.active {
	width: 10px;
	height: 10px;
	margin: 4px;
	top: -5px;
	border-radius: 50%;
	border-color: transparent;
}
.carousel-indicators li {	
	background: rgba(0, 0, 0, 0.2);
}
.carousel-indicators li.active {	
	background: rgba(0, 0, 0, 0.6);
}
.star-rating li {
	padding: 0;
}
.star-rating i {
	font-size: 14px;
	color: #ffc000;
}
</style>

<div class="container-fluid">
  
  <div id="myCarousel1" class="carousel slide" data-ride="carousel" data-interval="1500">
    <!-- Indicators -->
    <ol class="carousel-indicators">
      <li data-target="#myCarousel1" data-slide-to="0" class="active"></li>
      <li data-target="#myCarousel1" data-slide-to="1"></li>
      <li data-target="#myCarousel1" data-slide-to="2"></li>
    </ol>

    <!-- Wrapper for slides -->
    <div class="carousel-inner" style="background:#f4ff81">
      <div class="item active">
		  <a href="#" class="crop"><img class="card-img-top img-responsive img-fluid" src="images/pulses.png" alt="Card image" id="carousel<%= card%>" alt="" ></a>
		  <div class="carousel-caption">
			  <h3 class="commodity<%=card%>"></h3>
			  <p class="description<%=card%>"></p>
		  </div>
      </div>
		<%card++;%>
      <div class="item">
        <a href="#" class="crop"><img class="card-img-top img-responsive img-fluid" src="images/pulses.png" alt="Card image" id="carousel<%= card%>" alt="" ></a>
		<div class="carousel-caption">
			<h3 class="commodity<%=card%>"></h3>
			<p class="description<%=card%>"></p>
		</div>
      </div>
	  <%card++;%>
      <div class="item">
        <a href="#" class="crop"><img class="card-img-top img-responsive img-fluid" src="images/pulses.png" alt="Card image" id="carousel<%= card%>" alt="" ></a>
		<div class="carousel-caption">
			<h3 class="commodity<%=card%>"></h3>
			<p class="description<%=card%>"></p>
		</div>
      </div>
	  	  
    </div>

    <!-- Left and right controls -->
    <a class="left carousel-control" href="#myCarousel1" data-slide="prev">
      <span class="glyphicon glyphicon-chevron-left"></span>
      <span class="sr-only">Previous</span>
    </a>
    <a class="right carousel-control" href="#myCarousel1" data-slide="next">
      <span class="glyphicon glyphicon-chevron-right"></span>
      <span class="sr-only">Next</span>
    </a>
  </div>
</div>




<div class="container-fluid">
	<div class="row">
		<div class="col-md-12">
			<h2>Sale <b>Is-On</b></h2>
			<div id="myCarousel2" class="carousel slide" data-ride="carousel" data-interval="0">
			<!-- Carousel indicators -->
			 
				<!-- Wrapper for carousel items -->
				<div class="carousel-inner">
					<div class="item carousel-item active">
						<div class="row">
							<!--Start -->
							<%for(card=0;card<=5;card++){%>
							<a class="crop<%= card%>" href="" style="text-decoration:none;">
								<div class="col-sm-2">
									<div class="thumb-wrapper">
										<div class="img-box">
											<img class="card-img-top img-responsive img-fluid" src="images/pulses.png" style="width:200px;height:150px" alt="Card image" id="image<%= card%>" alt="" >
								
										</div>
								
										<div class="thumb-content">
											<h6 class="commodity<%= card %>" style="color:#1f2021;font-weight:bold;text-align:center;"></h6>
											<p class="item-price"><strike class="mrpcut<%= card%>"></strike> <span class="mrp<%= card %>"></span></p>
											<p><b>Seller: </b><a href="#" class="farmer<%= card%>" style="text-decoration:none;"></a></p>

											<div class="star-rating">
												<ul class="list-inline">
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star-o"></i></li>
												</ul>
											</div>
											<%if(user!=null){%>
											<a href="#" class="btn btn-primary cart<%= card%>" id="">Add to Cart</a>

											<a href="#" class="btn btn-primary buy<%= card%>">Buy</a>
											<%}else{%>
											
											<a href="#" class="btn btn-primary" id="" data-toggle="modal" data-target="#loginModal">Add to Cart</a>

											<a href="#" class="btn btn-primary" id="" data-toggle="modal" data-target="#loginModal">Buy</a>

											<%}%>
											
										</div>						
									</div>
								</div>
							</a>
							<%}%>
							<!--End -->
						</div>
					</div>
				
					<div class="item carousel-item">
						<div class="row">
							<!--Start -->
							<%for(card=6;card<=11;card++){%>
							<a class="crop<%= card%>" href="" style="text-decoration:none;">
								<div class="col-sm-2">
									<div class="thumb-wrapper">
										<div class="img-box">
											<img class="card-img-top img-responsive img-fluid" src="images/pulses.png" style="width:200px;height:150px" alt="Card image" id="image<%= card%>" alt="" />
										</div>
								
										<div class="thumb-content">
											<h6 class="commodity<%= card %>" style="color:#1f2021;font-weight:bold;text-align:center;"></h6>
											<p class="item-price"><strike class="mrpcut<%=card%>"></strike> <span class="mrp<%= card %>"></span></p>
											<p><b>Seller: </b><a href="#" class="farmer<%= card%>" style="text-decoration:none;"></a>
											</p>
											
											<div class="star-rating">
												<ul class="list-inline">
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star-o"></i></li>
												</ul>
											</div>
											
											<a href="#" class="btn btn-primary cart<%= card%>" id="">Add to Cart</a>
											<a href="#" class="btn btn-primary buy<%= card%>">Buy</a>
										</div>						
									</div>
								</div>
							</a>
							<%}%>
						</div>
					</div>
					
					<!-- Carousel controls -->
					<a class="carousel-control left carousel-control-prev" href="#myCarousel2" data-slide="prev">
						<i class="fa fa-angle-left"></i>
					</a>
					<a class="carousel-control right carousel-control-next" href="#myCarousel2" data-slide="next">
						<i class="fa fa-angle-right"></i>
					</a>
				</div>
			
			</div>
		</div>
	</div>
</div>








<div class="container-fluid">
	<div class="row">
		<div class="col-md-12">
			<h2>Heavy <b>Discounts</b></h2>
			<div id="myCarousel3" class="carousel slide" data-ride="carousel" data-interval="0">
			<!-- Carousel indicators -->
			 
				<!-- Wrapper for carousel items -->
				<div class="carousel-inner">
					<div class="item carousel-item active">
						<div class="row">
							<!--Start -->
							<%for(card=12;card<=17;card++){%>
							<a class="crop<%= card%>" href="" style="text-decoration:none;">
								<div class="col-sm-2">
									<div class="thumb-wrapper">
										<div class="img-box">
											<img class="card-img-top img-responsive img-fluid" src="images/pulses.png" style="width:200px;height:150px" alt="Card image" id="image<%= card%>" alt="" >
								
										</div>
								
										<div class="thumb-content">
											<h6 class="commodity<%= card %>" style="color:#1f2021;font-weight:bold;text-align:center;"></h6>
											<p class="item-price"><strike class="mrpcut<%= card%>"></strike> <span class="mrp<%= card %>"></span></p>
											<p><b>Seller: </b><a href="#" class="farmer<%= card%>" style="text-decoration:none;"></a></p>

											<div class="star-rating">
												<ul class="list-inline">
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star-o"></i></li>
												</ul>
											</div>
											
											<a href="#" class="btn btn-primary cart<%= card%>" id="">Add to Cart</a>
											<a href="#" class="btn btn-primary buy<%= card%>">Buy</a>
										</div>						
									</div>
								</div>
							</a>
							<%}%>
							<!--End -->
						</div>
					</div>
				
					<div class="item carousel-item">
						<div class="row">
							<!--Start -->
							<%for(card=18;card<=23;card++){%>
							<a class="crop<%= card%>" href="" style="text-decoration:none;">
								<div class="col-sm-2">
									<div class="thumb-wrapper">
										<div class="img-box">
											<img class="card-img-top img-responsive img-fluid" src="images/pulses.png" style="width:200px;height:150px" alt="Card image" id="image<%= card%>" alt="" />
										</div>
								
										<div class="thumb-content">
											<h6 class="commodity<%= card %>" style="color:#1f2021;font-weight:bold;text-align:center;"></h6>
											<p class="item-price"><strike class="mrpcut<%=card%>"></strike> <span class="mrp<%= card %>"></span></p>
											<p><b>Seller: </b><a href="#" class="farmer<%= card%>" style="text-decoration:none;"></a>
											</p>
											
											<div class="star-rating">
												<ul class="list-inline">
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star-o"></i></li>
												</ul>
											</div>
											
											<a href="#" class="btn btn-primary cart<%= card%>" id="">Add to Cart</a>
											<a href="#" class="btn btn-primary buy<%= card%>">Buy</a>
										</div>						
									</div>
								</div>
							</a>
							<%}%>
						</div>
					</div>
					
					<!-- Carousel controls -->
					<a class="carousel-control left carousel-control-prev" href="#myCarousel3" data-slide="prev">
						<i class="fa fa-angle-left"></i>
					</a>
					<a class="carousel-control right carousel-control-next" href="#myCarousel3" data-slide="next">
						<i class="fa fa-angle-right"></i>
					</a>
				</div>
			
			</div>
		</div>
	</div>
</div>




<div class="container-fluid">
	<div class="row">
		<div class="col-md-12">
			<h2>Trending <b>offers</b></h2>
			<div id="myCarousel4" class="carousel slide" data-ride="carousel" data-interval="0">
			<!-- Carousel indicators -->
			 
				<!-- Wrapper for carousel items -->
				<div class="carousel-inner">
					<div class="item carousel-item active">
						<div class="row">
							<!--Start -->
							<%for(card=24;card<=29;card++){%>
							<a class="crop<%= card%>" href="" style="text-decoration:none;">
								<div class="col-sm-2">
									<div class="thumb-wrapper">
										<div class="img-box">
											<img class="card-img-top img-responsive img-fluid" src="images/pulses.png" style="width:200px;height:150px" alt="Card image" id="image<%= card%>" alt="" >
								
										</div>
								
										<div class="thumb-content">
											<h6 class="commodity<%= card %>" style="color:#1f2021;font-weight:bold;text-align:center;"></h6>
											<p class="item-price"><strike class="mrpcut<%= card%>"></strike> <span class="mrp<%= card %>"></span></p>
											<p><b>Seller: </b><a href="#" class="farmer<%= card%>" style="text-decoration:none;"></a></p>

											<div class="star-rating">
												<ul class="list-inline">
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star-o"></i></li>
												</ul>
											</div>
											
											<a href="#" class="btn btn-primary cart<%= card%>" id="">Add to Cart</a>
											<a href="#" class="btn btn-primary buy<%= card%>">Buy</a>
										</div>						
									</div>
								</div>
							</a>
							<%}%>
							<!--End -->
						</div>
					</div>
				
					<div class="item carousel-item">
						<div class="row">
							<!--Start -->
							<%for(card=30;card<=35;card++){%>
							<a class="crop<%= card%>" href="" style="text-decoration:none;">
								<div class="col-sm-2">
									<div class="thumb-wrapper">
										<div class="img-box">
											<img class="card-img-top img-responsive img-fluid" src="images/pulses.png" style="width:200px;height:150px" alt="Card image" id="image<%= card%>" alt="" />
										</div>
								
										<div class="thumb-content">
											<h6 class="commodity<%= card %>" style="color:#1f2021;font-weight:bold;text-align:center;"></h6>
											<p class="item-price"><strike class="mrpcut<%=card%>"></strike> <span class="mrp<%= card %>"></span></p>
											<p><b>Seller: </b><a href="#" class="farmer<%= card%>" style="text-decoration:none;"></a>
											</p>
											
											<div class="star-rating">
												<ul class="list-inline">
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star-o"></i></li>
												</ul>
											</div>
											
											<a href="#" class="btn btn-primary cart<%= card%>" id="">Add to Cart</a>
											<a href="#" class="btn btn-primary buy<%= card%>">Buy</a>
										</div>						
									</div>
								</div>
							</a>
							<%}%>
						</div>
					</div>
					
					<!-- Carousel controls -->
					<a class="carousel-control left carousel-control-prev" href="#myCarousel4" data-slide="prev">
						<i class="fa fa-angle-left"></i>
					</a>
					<a class="carousel-control right carousel-control-next" href="#myCarousel4" data-slide="next">
						<i class="fa fa-angle-right"></i>
					</a>
				</div>
			
			</div>
		</div>
	</div>
</div>








<div class="container-fluid">
	<div class="row">
		<div class="col-md-12">
			<h2>FasalBazaar <b>offers</b></h2>
			<div id="myCarousel5" class="carousel slide" data-ride="carousel" data-interval="0">
			<!-- Carousel indicators -->
			 
				<!-- Wrapper for carousel items -->
				<div class="carousel-inner">
					<div class="item carousel-item active">
						<div class="row">
							<!--Start -->
							<%for(card=36;card<=41;card++){%>
							<a class="crop<%= card%>" href="" style="text-decoration:none;">
								<div class="col-sm-2">
									<div class="thumb-wrapper">
										<div class="img-box">
											<img class="card-img-top img-responsive img-fluid" src="images/pulses.png" style="width:200px;height:150px" alt="Card image" id="image<%= card%>" alt="" >
								
										</div>
								
										<div class="thumb-content">
											<h6 class="commodity<%= card %>" style="color:#1f2021;font-weight:bold;text-align:center;"></h6>
											<p class="item-price"><strike class="mrpcut<%= card%>"></strike> <span class="mrp<%= card %>"></span></p>
											<p><b>Seller: </b><a href="#" class="farmer<%= card%>" style="text-decoration:none;"></a></p>

											<div class="star-rating">
												<ul class="list-inline">
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star-o"></i></li>
												</ul>
											</div>
											
											<a href="#" class="btn btn-primary cart<%= card%>" id="">Add to Cart</a>
											<a href="#" class="btn btn-primary buy<%= card%>">Buy</a>
										</div>						
									</div>
								</div>
							</a>
							<%}%>
							<!--End -->
						</div>
					</div>
				
					<div class="item carousel-item">
						<div class="row">
							<!--Start -->
							<%for(card=42;card<=47;card++){%>
							<a class="crop<%= card%>" href="" style="text-decoration:none;">
								<div class="col-sm-2">
									<div class="thumb-wrapper">
										<div class="img-box">
											<img class="card-img-top img-responsive img-fluid" src="images/pulses.png" style="width:200px;height:150px" alt="Card image" id="image<%= card%>" alt="" />
										</div>
								
										<div class="thumb-content">
											<h6 class="commodity<%= card %>" style="color:#1f2021;font-weight:bold;text-align:center;"></h6>
											<p class="item-price"><strike class="mrpcut<%=card%>"></strike> <span class="mrp<%= card %>"></span></p>
											<p><b>Seller: </b><a href="#" class="farmer<%= card%>" style="text-decoration:none;"></a>
											</p>
											
											<div class="star-rating">
												<ul class="list-inline">
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star-o"></i></li>
												</ul>
											</div>
											
											<a href="#" class="btn btn-primary cart<%= card%>" id="">Add to Cart</a>
											<a href="#" class="btn btn-primary buy<%= card%>">Buy</a>
										</div>						
									</div>
								</div>
							</a>
							<%}%>
						</div>
					</div>
					
					<!-- Carousel controls -->
					<a class="carousel-control left carousel-control-prev" href="#myCarousel5" data-slide="prev">
						<i class="fa fa-angle-left"></i>
					</a>
					<a class="carousel-control right carousel-control-next" href="#myCarousel5" data-slide="next">
						<i class="fa fa-angle-right"></i>
					</a>
				</div>
			
			</div>
		</div>
	</div>
</div>








<div class="container-fluid">
	<div class="row">
		<div class="col-md-12">
			<h2>Featured <b>crops</b></h2>
			<div id="myCarousel6" class="carousel slide" data-ride="carousel" data-interval="0">
			<!-- Carousel indicators -->
			 
				<!-- Wrapper for carousel items -->
				<div class="carousel-inner">
					<div class="item carousel-item active">
						<div class="row">
							<!--Start -->
							<%for(card=48;card<=53;card++){%>
							<a class="crop<%= card%>" href="" style="text-decoration:none;">
								<div class="col-sm-2">
									<div class="thumb-wrapper">
										<div class="img-box">
											<img class="card-img-top img-responsive img-fluid" src="images/pulses.png" style="width:200px;height:150px" alt="Card image" id="image<%= card%>" alt="" >
								
										</div>
								
										<div class="thumb-content">
											<h6 class="commodity<%= card %>" style="color:#1f2021;font-weight:bold;text-align:center;"></h6>
											<p class="item-price"><strike class="mrpcut<%= card%>"></strike> <span class="mrp<%= card %>"></span></p>
											<p><b>Seller: </b><a href="#" class="farmer<%= card%>" style="text-decoration:none;"></a></p>

											<div class="star-rating">
												<ul class="list-inline">
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star-o"></i></li>
												</ul>
											</div>
											
											<a href="#" class="btn btn-primary cart<%= card%>" id="">Add to Cart</a>
											<a href="#" class="btn btn-primary buy<%= card%>">Buy</a>
										</div>						
									</div>
								</div>
							</a>
							<%}%>
							<!--End -->
						</div>
					</div>
				
					<div class="item carousel-item">
						<div class="row">
							<!--Start -->
							<%for(card=54;card<=59;card++){%>
							<a class="crop<%= card%>" href="" style="text-decoration:none;">
								<div class="col-sm-2">
									<div class="thumb-wrapper">
										<div class="img-box">
											<img class="card-img-top img-responsive img-fluid" src="images/pulses.png" style="width:200px;height:150px" alt="Card image" id="image<%= card%>" alt="" />
										</div>
								
										<div class="thumb-content">
											<h6 class="commodity<%= card %>" style="color:#1f2021;font-weight:bold;text-align:center;"></h6>
											<p class="item-price"><strike class="mrpcut<%=card%>"></strike> <span class="mrp<%= card %>"></span></p>
											<p><b>Seller: </b><a href="#" class="farmer<%= card%>" style="text-decoration:none;"></a>
											</p>
											
											<div class="star-rating">
												<ul class="list-inline">
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star"></i></li>
													<li class="list-inline-item"><i class="fa fa-star-o"></i></li>
												</ul>
											</div>
											
											<a href="#" class="btn btn-primary cart<%= card%>" id="">Add to Cart</a>
											<a href="#" class="btn btn-primary buy<%= card%>">Buy</a>
										</div>						
									</div>
								</div>
							</a>
							<%}%>
						</div>
					</div>
					
					<!-- Carousel controls -->
					<a class="carousel-control left carousel-control-prev" href="#myCarousel6" data-slide="prev">
						<i class="fa fa-angle-left"></i>
					</a>
					<a class="carousel-control right carousel-control-next" href="#myCarousel6" data-slide="next">
						<i class="fa fa-angle-right"></i>
					</a>
				</div>
			
			</div>
		</div>
	</div>
</div>





<!-- <div class="container-fluid">
	<div class="row">
		<div class="col-md-12">
			<h2>Trending <b>Products</b></h2>
			<div id="myCarousel2" class="carousel slide" data-ride="carousel" data-interval="0">
			Carousel indicators
			 
			Wrapper for carousel items
			<div class="carousel-inner">
				<div class="item carousel-item active">
					<div class="row">
					Start
					<%for(card=12;card<=17;card++){%>
					<a class="crop<%= card%>" href="" style="text-decoration:none;">
						<div class="col-sm-2">
							<div class="thumb-wrapper">
								<div class="img-box">
								<img class="card-img-top img-responsive img-fluid" src="images/pulses.png" style="width:200px;height:150px" alt="Card image" id="image<%= card%>" alt="" >
								
								</div>
								<div class="thumb-content">
									<h6 class="commodity<%= card %>" style="color:#1f2021;font-weight:bold;text-align:center;"></h6>
									<p class="item-price"><strike class="mrpcut<%=card%>">.00</strike> <span class="mrp<%= card %>"></span></p>
									<p><a href="#" class="farmer<%= card%>" style="text-decoration:none;"></a>
									</p>
									<div class="star-rating">
										<ul class="list-inline">
											<li class="list-inline-item"><i class="fa fa-star"></i></li>
											<li class="list-inline-item"><i class="fa fa-star"></i></li>
											<li class="list-inline-item"><i class="fa fa-star"></i></li>
											<li class="list-inline-item"><i class="fa fa-star"></i></li>
											<li class="list-inline-item"><i class="fa fa-star-o"></i></li>
										</ul>
									</div>
									<a href="#" class="btn btn-primary cart<%= card%>" id="">Add</a>
									<a href="#" class="btn btn-primary buy<%= card%>">Buy</a>
								</div>						
							</div>
						</div></a>
					<%}%>
					End
						
					</div>
				</div>
				<div class="item carousel-item">
					<div class="row">
					Start
					<%for(card=18;card<=23;card++){%>
					<a class="crop<%= card%>" href="" style="text-decoration:none;">
						<div class="col-sm-2">
							<div class="thumb-wrapper">
								<div class="img-box">
								<img class="card-img-top img-responsive img-fluid" src="images/pulses.png" style="width:200px;height:150px" alt="Card image" id="image<%= card%>" alt="" >
								
								</div>
								<div class="thumb-content">
									<h6 class="commodity<%= card %>" style="color:#1f2021;font-weight:bold;text-align:center;"></h6>
									<p class="item-price"><strike class="mrpcut<%=card%>">.00</strike> <span class="mrp<%= card %>"></span></p>
									<p><a href="#" class="farmer<%= card%>" style="text-decoration:none;"></a>
									</p>
									<div class="star-rating">
										<ul class="list-inline">
											<li class="list-inline-item"><i class="fa fa-star"></i></li>
											<li class="list-inline-item"><i class="fa fa-star"></i></li>
											<li class="list-inline-item"><i class="fa fa-star"></i></li>
											<li class="list-inline-item"><i class="fa fa-star"></i></li>
											<li class="list-inline-item"><i class="fa fa-star-o"></i></li>
										</ul>
									</div>
									<a href="#" class="btn btn-primary cart<%= card%>" id="">Add</a>
									<a href="#" class="btn btn-primary buy<%= card%>">Buy</a>
								</div>						
							</div>
						</div>
					</a>
					<%}%>
				</div>
				
			</div>
			Carousel controls
			<a class="carousel-control left carousel-control-prev" href="#myCarousel2" data-slide="prev">
				<i class="fa fa-angle-left"></i>
			</a>
			<a class="carousel-control right carousel-control-next" href="#myCarousel2" data-slide="next">
				<i class="fa fa-angle-right"></i>
			</a>
		</div>
		</div>
	</div>
</div> -->