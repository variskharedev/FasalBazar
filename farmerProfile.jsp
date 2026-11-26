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
		<script src="js/sidebar.js"></script>
		<script src="js/myjs.js"></script>


		<style>
* {box-sizing: border-box;}

body { 
  margin: 0;
  font-family: Arial;
}

.header {
  overflow: hidden;
  background-color: #f1f1f1;
  padding: 20px 10px;
}

.header a {
  float: left;
  color: black;
  text-align: center;
  padding: 12px;
  text-decoration: none;
  font-size: 18px; 
  line-height: 25px;
  border-radius: 4px;
}

.header a.logo {
  font-size: 25px;
  font-weight: bold;
}

.header a:hover {
  background-color: #ddd;
  color: black;
}

.header a.active {
  background-color: dodgerblue;
  color: white;
}

.header-right {
  float: right;
}

@media screen and (max-width: 500px) {
  .header a {
    float: none;
    display: block;
    text-align: left;
  }
  .header-right {
    float: none;
  }
}
</style>


	</head>

	

	<body>
		<!-- <div id="mySidenav" class="sidenav">
			<a href="javascript:void(0)" class="closebtn" onclick="closeNav()">&times;</a>
			<a class="dropdown-btn" href="#" data-toggle="modal" data-target="#myModal" style="outline:none">Add Crops</a>
			
			<a class="dropdown-btn" href="crop_order.do">Your Orders</a>
		
			<a class="dropdown-btn" href="farmerinvoice.do">Your Invoices</a>
			
			<a class="dropdown-btn" href="cropsStatus.jsp">Check Status</a>
		</div> -->

		<%@ include file="dropdown.jsp"%>

		<div id="main">
			<!--Header start-->

			<%@ include file="header_main.jsp"%>

			<div class="header">
			<a href="#" class="logo">Crops You Uploaded Yet</a>
  <div class="header-right">
			
   
			<a class="dropdown-btn" href="#" data-toggle="modal" data-target="#myModal" style="outline:none">Add Crops</a>
			
			<a class="dropdown-btn" href="crop_order.do">Your Orders</a>
		
			<a class="dropdown-btn" href="farmerinvoice.do">Your Invoices</a>
			
			<a class="dropdown-btn" href="cropsStatus.jsp">Check Status</a>
  </div>
</div>

			<!--SignUp - LogIn Modal start-->

			<%@ include file="cropsAdd.jsp"%>
			<%@ include file="cropsUpdate.jsp"%>

			
		<!-- Container 2 Start -->
			<div class="container-fluid cardcar2">
				
				<div class="row title2">
					<strong>Wheat</strong>
				</div>

				
				<div class="row">
				<!-- Box Starts from here-->
				
				<c:forEach var="entry" items="${map}" >				    
					<c:set var="commodity" value="${entry.value}" scope="request" />
					<div class="col-md-3" id="farmer_cart${entry.key.commodityId}">
						<div class="card img-hover">
						<% String comm = (String)request.getAttribute("commodity");  %>
					<img src='<%= comm!=null?"commoditypic.do?name="+comm:"images/pulses.png" %>' style="width:400px;height:250px;" class="card-img-top img-responsive"/>
							<div class="card-body">
								<h4 class="card-title">${entry.key.commodity}</h4>
								<h4 class="card-title">MRP = ${entry.key.mrp} </h4>
								<h4 class="card-title">Quantity = ${entry.key.quantity} </h4>
								<h4 class="card-title">${entry.key.description}</h4>
								
								<button class="btn btn-danger delete" id="delete${entry.key.commodityId}" ><span class="glyphicon glyphicon-remove"></span>Delete</button>
								
								<button class="btn btn-default edit" id="commodityId${entry.key.commodityId}" data-toggle="modal" data-target="#cropsUpdate"><span class="glyphicon glyphicon-edit"></span>Edit</button>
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
		<%@include file="showCropsDescription.jsp"%>
	</body>
</html>