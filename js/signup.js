window.onload = initAll;

var farmer_first,farmer_last,user_first,user_last,texts,passwords,password_farmer,password_user,pass,rePass,passLen;
function initAll(){
	var params = window.location.href.split('=');
	params1 = params[1].split('&');
	num = document.getElementById("num");
	num1 = document.getElementById("num1");
	num.value = params1[0];
	num1.value = params1[0];

	getAllElements();
	setAllActions();
}

function getAllElements(){
	texts = document.getElementsByClassName("text");
	farmer_first = texts[0];
	farmer_last = texts[1];
	user_first = texts[2];
	user_last = texts[3];

	passwords = document.getElementsByClassName("password");
	password_farmer = passwords[0];
	password_user = passwords[1];

	re_passwords = document.getElementsByClassName("re_password");
	re_password_farmer = re_passwords[0];
	re_password_user = re_passwords[1];
	
	farmer_first.onblur
	farmer_last.onblur
	user_first.onblur
	user_last.onblur
}

function setAllActions(){
	//////////////  validation ////////////
	password_farmer.onblur = checkLen;
	password_user.onblur = checkLen;

	re_password_farmer.onblur = checkPass;
	re_password_user.onblur = checkPass;

	for(var i=0;i<4;i++){
		texts[i].onblur = checkText;
	}
}

function checkText(){
	if(this.value.trim().length<3){
		alert("Please provide right input!");
		this.value = "";
	}
}

var pass,pas_inp;
function checkLen(){
	if(this.value.length!=0||this.value!=""){
		pas_inp = this;
		pass = this.value;
		passLen = pass.trim();
		if(/^(?=.*[0-9])(?=.*[a-zA-Z])([a-zA-Z0-9]+)$/.exec(passLen)==null){
		alert("Please input atleast a charachter and a number");
		this.value = "";
		}
	}
}

function checkPass(){
	rePass = this.value;
	if(pass!=""){
		if(pass!=rePass){
			alert("Both passwords must be same. ");
			pas_inp.value = "";
			this.value = "";
		}
	}
}
