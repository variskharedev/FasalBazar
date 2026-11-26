<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!doctype html>
<html lang="en">
 <head>
  <meta charset="UTF-8">
  <meta name="Generator" content="EditPlus®">
  <meta name="Author" content="">
  <meta name="Keywords" content="">
  <meta name="Description" content="">
  <title>Document</title>
 </head>
 <body>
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
		<link rel="stylesheet" href="css/farmerProfile.css"/>
		
		<!-- Sidebar jsp -->
		<link rel="stylesheet" href="css/sidebar.css"/>
		
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
		<script src="admin/js/deletecommodity.js"></script>

	</head>

	<body>
		
			<%@ include file="header_main.jsp"%>

		<div id="main">
			<!--Header start-->


		
		<!-- Container 2 Start -->
			<div class="container-fluid cardcar2">
				<div class="row title">
					<strong>Farmer Profile</strong>
				</div>
<div>
		
		<p style="font-size:20px;font-weight:bold" class="text-capitalize">Name: <c:out value="${userfarmer.userName}"/></p>
		<p style="font-size:20px;font-weight:bold">Contact: <c:out value="${userfarmer.contact}"/></p>
		<p style="font-size:20px;font-weight:bold">Address: <c:out value="${userfarmer.address}"/></p>
		
		</div>

				<div class="row title2">
					<strong>Uploaded Crops</strong>
				</div>

				
				<div class="row">
				<!-- Box Starts from here-->
				
			<c:forEach var="commodity" items="${commodities}">					
					<div class="col-md-3" id="main${commodity.commodityId}">
						<div class="card img-hover">
							<img src="crop_pic.do?picPath=${commodity.commodityPics.picPath}" style="width:400px;height:250px;" class="card-img-top img-responsive"/>
							<div class="card-body">
								<p class="card-title">Commodity:${commodity.commodity}</p>
								<p class="card-title">Mrp:${commodity.mrp}</p>
								<p class="card-title">Max Quantity:${commodity.quantity}</p>
																
								<button class="btn btn-danger" id="delete${commodity.commodityId}">Delete</button>
							</div>
						</div>
					</div>
				</c:forEach>
					
			</div><hr/>

			<div class="container-fluid cardcar2">
				
				<div class="row title2">
					<strong>Orders</strong>
				</div>

				
				<div class="row">
				<!-- Box Starts from here-->
				
				<c:forEach var="shippingAdd" items="${shippingAddress}">
					<div class="col-md-3">
						<div class="card img-hover">
							<img src="crop_pic.do?picPath=${shippingAdd.commodity.commodityPics.picPath}" style="width:400px;height:250px;" class="card-img-top img-responsive"/>
							<div class="card-body">
								<p class="card-title">Buyer: ${shippingAdd.user.userName}</p>
								<p class="card-title">Contact: ${shippingAdd.user.contact}</p>
								<p class="card-title">Commodity: ${shippingAdd.commodity.commodity}</p>
								<p class="card-title">MRP: ${shippingAdd.mrp}</p>
								<p class="card-title">Quantity: ${shippingAdd.quantity}</p>
								<p class="card-title">House Number: ${shippingAdd.housePlotFlatNumber}</p>
								<p class="card-title">Street: ${shippingAdd.streetLane}</p>
								<p class="card-title">Pincode: ${shippingAdd.pinCode}</p>
								<p class="card-title">City: ${shippingAdd.city.city}</p>
								<p class="card-title">Order Status: <strong>undelivered</strong></p>
																
								
							</div>
						</div>
					</div>
				</c:forEach>
					
			</div><hr/>






			<!-- Footer Start -->
			<footer>
				<h4 class="text-center">6 days ago</h4>
			</footer>

		</div>
			</body>
</html>
 </body>
</html>
