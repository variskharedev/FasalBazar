<!DOCTYPE html>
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
		
		<!-- MY CSS -->
		<link rel="stylesheet" href="css/userProfile.css"/>
		
		<!-- Sidebar jsp -->
	
		<script src="js/sidebar.js"></script>
	</head>

	<body>
		

		<%@ include file="dropdown.jsp"%>

		<div id="main">
			<!--Header start-->

			<%@ include file="header_main.jsp"%>

			<!--SignUp - LogIn Modal start-->

			<%@ include file="loginModal.jsp"%>																			
			<%@ include file="signupModal.jsp"%>

			<%@ include file="filter.jsp"%>


		<!-- Container 2 Start -->
			<div class="container-fluid cardcar2">
				<div class="row title">
					<strong>Crop Detail</strong>
				</div>
				<c:forEach var="commodity" items="${crop_detail}">
				<div class="row">
					<div class="col-md-6">
						<div class="card img-hover">
							<img class="img-responsive img-rounded" style="width:100%;height:500px !important" src="crop_pic.do?picPath=${commodity.commodityPics.picPath}" alt="Card image"/><hr/>
							<div class="row">
								<div class="col-md-6">
									<a href="buy_crop.do?commodityId=${commodity.commodityId}" class="btn btn-primary form-control" style="border-radius:15px">Buy
									</a>
								</div>

								<div class="col-md-6">
									<a href="#" class="btn btn-success form-control" id="cart${commodity.commodityId}" style="border-radius:15px">Add to Cart
									</a>	
								</div>
							</div>
							
							
													
						</div>
					</div>

					<div class="col-md-6">
						<div class="card-body">
							<h2 class="card-title">${commodity.commodity}</h2>
							<p class="card-text">MRP=${commodity.mrp}/Kg</p>
							<p class="card-text">Quantity=${commodity.quantity}</p>
							<p class="card-text">Seller: <a href="seller_profile.do?user_id=${commodity.user.userId}"><span class="text-capitalize">${commodity.user.userName}</span></a>
							</p>
						</div>						
					</div>
				</c:forEach>
				</div>
					

		

	</body>
</html>