({
	handleClick : function(component, event, helper) {
        var msg = event.getSource().get("v.label");
        if(msg == "ClickMe"){
            component.set("v.Message", msg);
        }else
        {
            component.set("v.Message2", msg);
        }
		
	},
    
    handleEvent : function(component, event, helper){
        component.set("v.Message2", "Onclick changed the value");
    }
})