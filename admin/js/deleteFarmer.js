$(document).ready(function(){
	var user_value;
    $("button").click(function(){
        var x= $(this).attr("id");
		user_value = x.substring(6);
		

		
		$.get("delete_farmer.do?user_id="+user_value,function(data, status){

			
			
			$("#farmer"+user_value).css("display","none");
			
		});
		
		
    });
});