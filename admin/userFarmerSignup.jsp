<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="utf-8" />
		
		<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
		<title>FASALBAZAR</title>
		<meta content='width=device-width,height=device-width, initial-scale=1.0' name='viewport' />
		
		
		</head>

	<body>

				<!-- Container 2 Start -->
			<div class="container-fluid cardcar2" style="margin-top:-12px">
				<div class="row ">
					<div class="col-md-6 title2">
						<strong>Fasal Bazaar Admin</strong>
					</div>

					
				</div>

				<div class="row">
					<div class="col-md-6">
						<div class="card img-hover">
							<form class="form-horizontal" action="../admin_login.do"">
								<div class="form-group">
									<label class="control-label col-sm-3 text-center" for="name"><span class="text-danger ">* </span>Contact:</label>
									<div class="col-sm-9">
									  <input type="text" name="contact" class="form-control control" id="name" placeholder="Enter Contact" required>
									</div>
								</div>
							
								
								
								
								<div class="form-group">
									<label class="control-label col-sm-3" for="pwd"><span class="text-danger ">* </span>Password:</label>
									<div class="col-sm-9"> 
									  <input type="password" name="password" class="form-control control" id="pwd" placeholder="Enter Password" required>
									</div>
								</div>

								
								<div class="form-group">
									<div class="col-sm-2">
									</div>
									
									<div class="col-sm-5" style="margin-top:10px;">
										<button type="submit" class="btn btn-success">Login</button>
											</div>
								</div><hr/>

								<div class="form-group">
									
																	</div>
							</form>

						</div>
					</div>
					
					<!-- Start From Here-->
					<div class="col-md-6">
						<div class="card img-hover">
							<form class="form-horizontal" action="../admin_register.do"">
								<div class="form-group">
									<label class="control-label col-sm-3 text-center" for="name"><span class="text-danger ">* </span>First Name:</label>
									<div class="col-sm-9">
									  <input type="text" name="user_name" class="form-control control" id="name" placeholder="" required>
									</div>
								</div>
							
								

								<div class="form-group">
									<label class="control-label col-sm-3" for="pwd"><span class="text-danger ">* </span>Mobile No:</label>
									<div class="col-sm-9"> 
									  <input type="text" name="contact" class="form-control control" id="num1" placeholder="" required>
									</div>
								</div>

								<div class="form-group">
									<label class="control-label col-sm-3" for="pwd"><span class="text-danger ">* </span>Aadhar No:</label>
									<div class="col-sm-9"> 
									  <input type="text" name="aadhar_number" class="form-control control" id="num" placeholder="" required>
									</div>
								</div>

								
								<div class="form-group">
									<label class="control-label col-sm-3" for="pwd">Email:</label>
									<div class="col-sm-9"> 
									  <input type="email" name="email" class="form-control control" id="email" placeholder="">
									</div>
								</div>

								<div class="form-group">
									<label class="control-label col-sm-3" for="pwd"><span class="text-danger ">* </span>Password:</label>
									<div class="col-sm-9"> 
									  <input type="password" name="password" class="form-control control" id="pwd" placeholder="" required>
									</div>
								</div>

								<div class="form-group">
									<label class="control-label col-sm-3" for="pwd"><span class="text-danger ">* </span>Confirm Password:</label>
									<div class="col-sm-9"> 
									  <input type="password" name="re_password" class="form-control control" id="pwd" placeholder="" required>
									</div>
								</div>
						  
								<div class="form-group" >
									<div class="col-sm-2">
									</div>
									
									<div class="col-sm-5">
										<button type="submit" class="btn btn-success">Register</button>
														
									</div>
								</div>
							</form>

						</div>
					</div>
				</div>
			</div>
			<!-- End Here-->

	</body>
</html>