function checkAsNumber(inp){
	var x = inp.value;
	if(x.trim().length>0){
		if (isNaN(x)){
			alert("Must input numbers");
			inp.value = "";
		}
	}else{
		alert("Do you want it to be emptied, Please fill zero if you dont want to provide discount");
		inp.value = 0;
	}
}

function checkAsQuantity(inp){
	var x = inp.value;
	if(x>0){
		if (isNaN(x)){
			alert("Must input numbers");
			inp.value = "";
		}
	}else{
		alert("Quantity must be greater than zero.");
		inp.value = "";
	}
}


function textonly(e){
var code;
if (!e) var e = window.event;
if (e.keyCode) code = e.keyCode;
else if (e.which) code = e.which;
var character = String.fromCharCode(code);
//alert('Character was ' + character);
    //alert(code);
    //if (code == 8) return true;
    var AllowRegex  = /^[\ba-zA-Z\s-]$/;
    if (AllowRegex.test(character)) return true;    
    return false;
}

function isNumber(evt) {
    evt = (evt) ? evt : window.event;
    var charCode = (evt.which) ? evt.which : evt.keyCode;
    if (charCode > 31 && (charCode < 48 || charCode > 57)) {
        return false;
    }
    return true;
}