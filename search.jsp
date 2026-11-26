<!doctype html>
<html lang="en">
 <head>
   <meta charset="utf-8" />
		 
		 <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
		 <title>FASALBAZAR</title>
		 <meta content='width=device-width,height=device-width, initial-scale=1.0' name='viewport' />
		 
		 
		 <!-- CSS Files -->
		 <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
		 <script src="bootstrap/jquery/jquery.min.js"></script>
		 <script src="bootstrap/js/bootstrap.min.js"></script>
		 <script src="js/myjs.js"></script>
		 
		 <!-- MY CSS -->
		 <link rel="stylesheet" href="css/mystyle.css"/>
		 <link rel="stylesheet" href="css/index.css"/>
		 <link rel="stylesheet" href="css/hover.css"/>
		 

		 <!-- Sidebar jsp -->
		 <link rel="stylesheet" href="css/sidebar.css"/>
		 <script src="js/sidebar.js"></script>
  <link rel="stylesheet" href="css/session.css"></link>
  <title>Document</title>
 </head>
 <body>
		<%@ include file="loginModal.jsp"%>																			
		 <%@ include file="signupModal.jsp"%>

		 <%@ include file="filter.jsp"%>		
		 <%@ include file="dropdown.jsp"%>	
	<%@ include file="header_main.jsp"%>
	<c:forEach var="commodity" items="${commodities}" varStatus="abc">
		<a href="crop_detail.do?commodity_id=${commodity.commodityId}" style="text-decoration:none;">
			<div class="col-md-2">
				<div class="card img-hover">
					<img class="card-img-top img-responsive" src="crop_pic.do?picPath=${commodity.commodityPics.picPath}" alt="Card image" style="height:200px;width:330px">
					<div class="card-body">
						<h4 class="card-title" ><strong style="color:#828282;">${commodity.commodity}</strong></h4>
						<p class="card-text">MRP=${commodity.mrp}</p>
						<p class="item-price"><span>${commodity.mrp} Per Kg</span></p>
						<p class="card-text">Seller: <a href="seller_profile.do?user_id=${commodity.user.userId}"><span class="text-capitalize">${commodity.user.userName}</span></a></p>
						<%if(user!=null){%>
						<a href="#" class="btn btn-primary cart${commodity.commodityId}">Add to cart</a>
						<a href="buy_crop.do?commodityId=${commodity.commodityId}" class="btn btn-primary" >Buy</a>
						<%}else{%>
							
							<a href="#" class="btn btn-primary" id="" data-toggle="modal" data-target="#loginModal">Add to Cart</a>

							<a href="#" class="btn btn-primary" id="" data-toggle="modal" data-target="#loginModal">Buy</a>
							
						<%}%>
					</div>
		
		
				</div>
			</div>
		</a>
		</c:forEach>
		
 </body>
</html>
