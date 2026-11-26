$(document).ready(function(){
	var user_value;
    $("button").click(function(){
        var x= $(this).attr("id");
		user_value = x.substring(10);
		

		
		$.get("delete_user.do?user_id="+user_value,function(data, status){

			
			
			$("#user"+user_value).css("display","none");
			
		});
		
		
    });
});