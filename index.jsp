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
		<script src="js/cart.js"></script>
		
		<!-- MY CSS -->
		<link rel="stylesheet" href="css/mystyle.css"/>
		<link rel="stylesheet" href="css/index.css"/>
		<link rel="stylesheet" href="css/hover.css"/>
		
		

		<!-- Sidebar jsp -->
		<link rel="stylesheet" href="css/sidebar.css"/>
		<script src="js/sidebar.js"></script>
		<script src="js/modal_signup.js"></script>
	</head>

	<body>
	

	<%@include file="showCropsDescription.jsp"%>
		
	<!--SignUp - LogIn Modal start-->

		<%@ include file="loginModal.jsp"%>																			
		<%@ include file="signupModal.jsp"%>

		<%@ include file="filter.jsp"%>		
		<%@ include file="dropdown.jsp"%>

		<div id="main">
			<!--Header start-->

			<%@ include file="header_main.jsp"%>
			<%@ include file="header.jsp"%>
			
						<!--  alerts   ----->
			<% if(request.getAttribute("success_msg")!=null){ %>			
				<div class="alert alert-success">
					  <strong>Success!</strong>${success_msg}
				</div>
			<%}%>

			<% if(request.getAttribute("error_msg")!=null){ %>
					<div class="alert alert-danger">
						<strong>Error</strong>${error_msg}	
					</div>
				<%}%>

			
			<!--  validation   ----->
					
			<% int card = 0; %>
			<%@include file="carousel.jsp"%>
			<hr/>

			<!-- Footer Start -->
			<footer>
				<h4 class="text-center">6 days ago</h4>
			</footer>

		</div>
	</body>
</html>