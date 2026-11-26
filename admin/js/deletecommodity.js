$(document).ready(function(){
	var commodity_value;
    $("button").click(function(){
        var x= $(this).attr("id");
		commodity_value = x.substring(6);

		
		$.get("delete_farmer_crop.do?commodity_id="+commodity_value,function(data, status){

			
			
			$("#main"+commodity_value).css("display","none");
			
		});
		
		
    });
});