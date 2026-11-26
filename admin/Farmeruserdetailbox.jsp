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
		<script src="js/myjs.js"></script>
		<script src="js/signup.js"></script>
		<script src="admin/js/deleteFarmer.js"></script>
		<script src="admin/js/deleteUser.js"></script>

		<!-- MY CSS -->
		<link rel="stylesheet" href="css/mystyle.css"/>
		<link rel="stylesheet" href="css/index.css"/>
		<link rel="stylesheet" href="css/userFarmerSignup.css"/>
		<link rel="stylesheet" href="../css/hover.css"/>
	</head>

	<body>

				<!-- Container 2 Start -->
			<div class="container-fluid cardcar2" style="margin-top:-12px">
				<div class="row ">
					<div class="col-md-6 title2">
						<strong>User and Farmer Details</strong>
					</div>

					
				</div>

				<div class="row">
						

					<div class="col-md-6">
					<strong style="font-size:25px">Farmer's</Strong>
					<c:forEach var="farmer" items="${farmer}">
						<div class="card img-hover" id="farmer${farmer.userId}">
		<span style="float:left;font-weight:bold;font-size:15px" class="text-capitalize">${farmer.userName}</span>&nbsp<a href="viewFarmerProfile.do?userId=${farmer.userId}" class="btn btn-primary">View Profile</a>&nbsp
		<button style="float:right" class="btn btn-danger" id="delete${farmer.userId}">Delete</button>
		
			
		
						</div>
						</c:forEach>

					</div>
											
					<!-- Start From Here-->
					<div class="col-md-6">
					<strong style="font-size:25px">User's</Strong>
					<c:forEach var="consumer" items="${consumer}">
					<div class="card img-hover" id="user${consumer.userId}">
		<span style="float:left;font-weight:bold;font-size:15px" class="text-capitalize">${consumer.userName}</span>&nbsp<a href="viewConsumerProfile.do?userId=${consumer.userId}" class="btn btn-primary">View Profile</a>&nbsp
	<button style="float:right" class="btn btn-danger" id="deleteuser${consumer.userId}">Delete</button>
		</div>
				</c:forEach>
					</div>
					
				</div>
				
			</div>
			
			<!-- End Here-->

	</body>
</html>