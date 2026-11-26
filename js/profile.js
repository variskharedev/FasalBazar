window.onload = initAll;

var city,records,save_unm,edit_unm,cancel_unm,unm,val,sp,pass,editpass,repassbox;
var	newpassbox,newpass,repass,cancelpass,savepass,editcity,cancelcity,cancelcity;

function initAll(){
	city = document.getElementById('city');
	records = document.getElementById('records');
	editcity = document.getElementById('editcity');
	savecity = document.getElementById('savecity');
	cancelcity = document.getElementById('cancelcity');
	cancelcity.onclick = cancelCity;
	editcity.onclick = editCity;
	savecity.onclick = saveCity;

	//password//
	pass =  document.getElementById('pass');
	editpass =  document.getElementById('editpass');
	repassbox =  document.getElementById('repassbox');
	newpassbox =  document.getElementById('newpassbox');
	newpass =  document.getElementById('newpass');
	repass =  document.getElementById('repass');
	savepass =  document.getElementById('savepass');
	cancel =  document.getElementById('cancelpass');
	editpass.onclick = editPass;
	//cancelpass.onclick = cancelPass;
	savepass.onclick = savePass;
	
	////userName////
	edit_unm  = document.getElementById('edit_unm');
	save_unm  = document.getElementById('save_unm');
	cancel_unm  = document.getElementById('cancel_unm');
	unm  = document.getElementById('unm');
	sp  = document.getElementById('sp');
	val = unm.value;
	//////Set Actions///
	city.onkeyup = showCities;
	edit_unm.onclick = editUserName;
	cancel_unm.onclick = cancelUserName;
	save_unm.onclick = saveUserName;
} 

//password//

function editPass(){
	repassbox.style.display="block";	
	newpassbox.style.display="block";	
	
}

function cancelPass(){
	repassbox.style.display="none";	
	newpassbox.style.display="none";
} 
	var sqt;
function savePass(){
	sqt = new XMLHttpRequest();
	sqt.open('get','change_pass.do?pass='+newpass.value,true);
	sqt.onreadystatechange = showPassChange;
	sqt.send(null);

}

function showPassChange(){
	if(sqt.readyState==4&&sqt.status==200){
		alert(sqt.responseText);
	}
}

//userName///
function editUserName(){
	save_unm.style.display="inline";
	cancel_unm.style.display="inline";
	unm.removeAttribute("disabled");
} 

function cancelUserName(){
	save_unm.style.display="none";
	cancel_unm.style.display="none";
	unm.setAttribute("disabled","disabled");
}
var utq;
function saveUserName(){
	if(val!=unm.value){
	utq = new XMLHttpRequest();
	utq.open('get','update_unm.do?unm='+unm.value,true);
	val=unm.value;
	utq.onreadystatechange = updateUserName;
	utq.send(null);
	}else{
		sp.style.display="inline";	
	}

}

function updateUserName(){
	if(utq.readyState==4&&utq.status==200){
		save_unm.style.display="none";
		cancel_unm.style.display="none";
		sp.style.display="none";	

		unm.setAttribute("disabled","disabled");

		
	}
}

///city///

function editCity(){
	savecity.style.display="inline";
	cancelcity.style.display="inline";
	city.removeAttribute("disabled");	
}

function cancelCity(){
	savecity.style.display="none";
	cancelcity.style.display="none";
	city.setAttribute("disabled","disabled");
}
var ctc;
function saveCity(){
	alert("hello");
		 ctc = new XMLHttpRequest();
	 ctc.open('get','save_city.do?city_id='+city.cityid,true);
	 ctc.onreadystatechange = showCitiesChange;
	 ctc.send(null);

	}

function showCitiesChange(){
	alert("Hello...");
	if(ctc.readyState==4&&ctc.status==200){
		alert("Hello...");
		savecity.style.display="none";
		cancelcity.style.display="none";
		city.value = city.value;
		city.setAttribute("disabled","disabled");
	
	}
}

var ctq;
function showCities(){
	
	 ctq = new XMLHttpRequest();
	 ctq.open('get','city.do?city='+city.value,true);
	 ctq.onreadystatechange = cities;
	 ctq.send(null);

	
}
var obj,i;
function cities(){
	
	if(city.value.trim().length>2){
	if(ctq.readyState==4&&ctq.status==200){
		alert(ctq.responseText);
		records.innerHTML = '';
		var arr = eval(ctq.responseText);
			for(i=0;i<arr.length;i++){
				obj= document.createElement('div');
				obj.innerHTML = arr[i].citynm+','+arr[i].statenm;
				obj.onmouseover = show;
				obj.onmouseout = hide;
				obj.title = arr[i].cityid;
				obj.cityid = arr[i].cityid;
				alert(cityid);
				alert(title);
				
				obj.onclick = onck;
				records.appendChild(obj);
			}
			records.style.display='block';
	} 
	}
}

function onck(){
	city.value = this.innerHTML;
	city.cityid = this.cityid;
	
	records.style.display="none";
	

}

function show(){
	this.className = 'on';
}
function hide(){
	this.className = 'out';
}
