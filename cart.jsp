<%@ page import="java.util.ArrayList"%>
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
		<script src="js/order.js"></script>
		<script src="js/deletecart.js"></script>
		

		<!-- MY CSS -->
		<link rel="stylesheet" href="css/cart.css"/>
		
	</head>

	<body>
		<%@ include file="header_main.jsp"%>

				<!-- Container 2 Start -->
			<div class="container-fluid cardcar2" style="margin-top:-12px">
				<div class="row ">
					<div class="col-md-6 title2">
						<strong>Your Cart</strong>
					</div>
				</div>
					
				
				<div class="row">
				<form action="place_cart.do" method="post">
					<div class="col-md-8" >
						<div class="row">
							<div class="card img-hover">
							
							<% int count = 0; %>
								<c:forEach var="cart" items="${carts}">
								<div class="row">
									<div class="col-md-12" id="hide${cart.cartId}">
										<div class="row">
											<div class="col-md-3">
												<img class="card-img-top" src="crop_pic.do?picPath=${cart.cartItem.commodity.commodityPics.picPath}" alt="Card image" style="width:300px;height:300px">
											</div>
											
											<div class="col-md-1">
											</div>
											
											<div class="col-md-8">
												<div class="card-body" id="card_<%= count%>">
													<h4 class="card-title "><strong >${cart.cartItem.commodity.commodity}</strong></h4>
													<input name="card_<%= count%>_mrp" value="${cart.cartItem.commodity.mrp}" style="display:none" />
													<p class="card-text" id="card_<%= count%>_mrp">Mrp: ${cart.cartItem.commodity.mrp}</p>
													<p class="card-text ">Max Quantity: ${cart.cartItem.commodity.quantity}</p>
														<input name="card_<%= count%>_quantity" id="card_<%= count%>_quantity" type="number" min="1" max="${cart.cartItem.commodity.quantity}" value="1"/>
													<p class="card-text ">Added Date: ${cart.cartDate}</p>
													<input name="card_<%= count%>_seller" value="${cart.cartItem.commodity.user.userId}" style="display:none" />
													<p class="card-text ">Seller: 
														<a href="seller_profile.do?user_id=${cart.cartItem.commodity.user.userId}"><span class="text-capitalize">${cart.cartItem.commodity.user.userName}</span></a>
													</p>
													
													<button class="btn btn-danger" id="delete${cart.cartId}" type="button" >Delete</button>
													<a href="buy_crop.do?commodityId=${cart.cartItem.commodity.commodityId}" class="btn btn-primary ">Buy</a>
												</div>
											</div>
											<% count++; %>
										</div>
									</div>
								</div><hr/>
								</c:forEach>

							</div>
						</div>
					</div>
					
				

					<div class="col-md-4">
						<div class="card">
							<div class="card-header" style="background:#eeeeee "><strong>Price Details</strong></div>
							
							<div class="card-body">
								<p><input type="text" placeholder="Enter Name" class="form-control center-block" style="width:80%;margin-top:10px;border-radius:15px" value="${user.userName}"/></p>
								<p><input type="text" placeholder="Enter Mobile Number" class="form-control center-block" style="width:80%;border-radius:15px" value="${user.contact}"/></p>
								<p><input type="text" placeholder="Enter Address" class="form-control  center-block" style="width:80%;border-radius:15px" value="${user.address}"/></p>
					
								<form action="place_order.do" method="post">
									<p><input type="text" placeholder="Enter House Number,Use Only Number e.g. 1111" class="form-control center-block" style="width:80%;border-radius:15px" name="house_no"/></p>
									<p><input type="text" placeholder="Enter Street Lane" class="form-control center-block" style="width:80%;border-radius:15px" name="street"/></p>
									<p><input type="text" placeholder="Enter Pincode,Use Only Number e.g. 50003" class="form-control center-block" style="width:80%;border-radius:15px" name="pincode"/></p>
								</form>
							</div>
							
							<hr/>
								<%ArrayList cart = (ArrayList)session.getAttribute("carts"); %>
								<%	int i = cart.size(); %>
								<%if(i>0){%>
								<span class="form-control center-block" style="margin-top:15px;width:50%;background-color:#eeeeee;color:black;border-radius:5px" id="amount">Total Amount: <span id="total_amount">${carts.get(i).cartAmount }</span></span>
								
								<button type="submit" class="btn btn-primary form-control" style="margin-top:20px;font-size:15px;border-radius:20px" id="plc">Place Order</button>
								<%}else{%>
								<div style="color:#00ccff;font-size:30px" id="msg">You Have Not Added Anything Yet</div>
								<%}%>
						</div>
						
					</div>
					</form>
				</div>
				 
				
				

				

			<!--	<div class="row">
					<div class="col-md-12">
						<div class="card img-hover">
							<div class="row">
								<div class="col-md-3">
									<img class="card-img-top" src="images/pulses.png" alt="Card image">
								</div>
								
								<div class="col-md-1">
								</div>
								
								<div class="col-md-8">
									<div class="card-body">
										<h4 class="card-title text-left"><strong>XYZ Fasal:</strong></h4>
										<p class="card-text text-left">Some example text.</p>
										<p class="card-text text-left">Some example text.</p>
										<p class="card-text text-left">Some example text.</p>
										<p class="card-text text-left">Some example text.</p>
										<p class="card-text text-left">Some example text.</p>
										<a href="#" class="btn btn-primary pull-left">Buy</a>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>

				<!--<div class="row">
					<div class="col-md-12">
						<div class="card img-hover">
							<div class="row">
								<div class="col-md-3">
									<img class="card-img-top" src="images/pulses.png" alt="Card image">
								</div>
								
								<div class="col-md-1">
								</div>
								
								<div class="col-md-8">
									<div class="card-body">
										<h4 class="card-title text-left"><strong>XYZ Fasal:</strong></h4>
										<p class="card-text text-left">Some example text.</p>
										<p class="card-text text-left">Some example text.</p>
										<p class="card-text text-left">Some example text.</p>
										<p class="card-text text-left">Some example text.</p>
										<p class="card-text text-left">Some example text.</p>
										<a href="#" class="btn btn-primary pull-left">Buy</a>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>-->
			
			

	</body>
</html>