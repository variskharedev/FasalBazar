window.onload = initAll;


var card_,i,card_id,card_mrp,card_quantity,total_amount,amount,mrp,quantity;
function initAll(){
	amount = 0;
	total_amount = document.getElementById("total_amount");
	for(i=0;;i++){
		card_id = document.getElementById("card_"+i);
		if(card_id==null){
			break;
		}
		card_mrp = document.getElementById("card_"+i+"_mrp");
		card_quantity = document.getElementById("card_"+i+"_quantity");
		
		card_quantity.onchange = function(){ updateAmount()};
	}
}

function updateAmount(){
	amount = 0;
	total_amount = document.getElementById("total_amount");
	for(i=0;;i++){
		quantity = 1;
		card_id = document.getElementById("card_"+i);
		if(card_id==null){
			break;
		}
		card_mrp = document.getElementById("card_"+i+"_mrp");
		card_quantity = document.getElementById("card_"+i+"_quantity");
		quantity = card_quantity.value;
		mrp = parseInt(card_mrp.innerHTML.substring(5));
		mrp = mrp*quantity;
		amount += mrp;
		card_quantity.onchange = function(){ updateAmount(this)};
	}
	total_amount.innerHTML= amount;	

}