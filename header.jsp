

<style>


.navbar-nav>li>.dropdown-menu {
    margin-top:1px;
    border-top-left-radius:4px;
    border-top-right-radius:4px;
	border-radius:10px;
}
.navbar-default .navbar-nav>li>a {
    width:200px;
    font-weight:bold;
}
.mega-dropdown {
  position: static !important;
  width:100%;
  
}
.mega-dropdown-menu {
    padding: 20px 0px;
    width: 100%;
    box-shadow: none;
	background: linear-gradient(to top right, #000000 11%, #199999 75%);"
	/* background:#143532; */
	color:white;
    -webkit-box-shadow: none;
}
.mega-dropdown-menu:before {
    content: "";
    border-bottom: 15px solid #fff;
    border-right: 17px solid transparent;
    border-left: 17px solid transparent;
    position: absolute;
    top: -15px;
    left: 308px;
    z-index: 10;
}
.mega-dropdown-menu:after {
    content: "";
    border-bottom: 17px solid #ccc;
    border-right: 19px solid transparent;
    border-left: 19px solid transparent;
    position: absolute;
    top: -17px;
    left: 306px;
    z-index: 8;
}
.mega-dropdown-menu > li > ul {
  padding: 0;
  margin: 0;
}
.mega-dropdown-menu > li > ul > li {
  list-style: none;
}
.mega-dropdown-menu > li > ul > li > a {
  display: block;
  padding: 3px 20px;
  clear: both;
  font-weight: normal;
  line-height: 1.428571429;
  color: white;
  white-space: normal;
}
.mega-dropdown-menu > li ul > li > a:hover,
.mega-dropdown-menu > li ul > li > a:focus {
  text-decoration: none;
  color: black;
  background-color:#f4ff81;
  border-radius:20px;
}
.mega-dropdown-menu .dropdown-header {
  color: white;
  font-size: 18px;
  font-weight:bold;
}
.mega-dropdown-menu form {
    margin:3px 20px;
}
.mega-dropdown-menu .form-group {
    margin-bottom: 3px;
}

.dropdown:hover .dropdown-menu {display: block;}






</style>

<div class="container-fluid" style="border-radius:20px;border-width:0;">
<nav class="navbar navbar-default" style="background:white;border-width:0;">
    <div class="navbar-header">
		<button class="navbar-toggle" type="button" data-toggle="collapse" data-target=".js-navbar-collapse">
			<span class="sr-only">Toggle navigation</span>
			<span class="icon-bar"></span>
			<span class="icon-bar"></span>
			<span class="icon-bar"></span>
		</button>
		<a class="navbar-brand" href="#" style="color:white;color: #000;
	font-size: 26px;
	font-weight: 300;
	text-align: center;
	text-transform: uppercase;
	position: relative;">Select Your >></a>
	</div>
	
	
	<div class="collapse navbar-collapse js-navbar-collapse">
		<ul class="nav navbar-nav">
			<li class="dropdown mega-dropdown">
				<a href="#" class="dropdown-toggle" data-toggle="dropdown" style="color: #ffc000;text-transform: uppercase;">Crops Here <span class="glyphicon glyphicon-chevron-down pull-right"></span></a>
				
				<ul class="dropdown-menu mega-dropdown-menu row">
					<li class="col-sm-3">
						<ul>
							<li class="dropdown-header">New in Stores</li>                            
                            


							
														
							  <li class="divider"></li>
							<li><a href="#">View all Collection <span class="glyphicon glyphicon-chevron-right pull-right"></span></a></li>
						</ul>
					</li>
					<li class="col-sm-3">
						<ul>
							<li class="dropdown-header text-center" style="background:#eeeeee;border-top-left-radius:50px;border-bottom-right-radius:50px;color:black">Wheat</li>
							<li style="margin-top:10px"><a href="#">abc</a></li>
							<li><a href="#">xyz</a></li>
							<li><a href="#">mno</a></li>
							<li><a href="#">pqr</a></li>
							<li><a href="#">acd</a></li>
							<li class="divider"></li>
							
						</ul>
					</li>
					<li class="col-sm-3">
						<ul>
							<li class="dropdown-header text-center" style="background:#eeeeee;border-top-left-radius:50px;border-bottom-right-radius:50px;color:black">Rice</li>
							<li style="margin-top:10px"><a href="#">abc</a></li>
							<li><a href="#">xyz</a></li>
							<li><a href="#">mno</a></li>
							<li><a href="#">pqr</a></li>
							<li><a href="#">acd</a></li>
							<li class="divider"></li>
							
						</ul>
					</li>
					<li class="col-sm-3">
						<ul>
							<li class="dropdown-header text-center" style="background:#eeeeee;border-top-left-radius:50px;border-bottom-right-radius:50px;color:black">Pulses</li>
							<li style="margin-top:10px"><a href="#">abc</a></li>
							<li><a href="#">xyz</a></li>
							<li><a href="#">mno</a></li>
							<li><a href="#">pqr</a></li>
							<li><a href="#">acd</a></li>
							<li class="divider"></li>
							
						</ul>
					</li>
				</ul>
				
			</li>
		</ul>
		
	</div><!-- /.nav-collapse -->
</nav>
</div>

