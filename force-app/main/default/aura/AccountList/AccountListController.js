({
	doInit : function(component, event, helper) {
		var getaction = component.get("c.getAccountList");
        getaction.setCallback(this, function(response){
                              var state = response.getState();
        if(state === "SUCCESS"){
            component.set("v.acList", response.getReturnValue());
        }
                              });
        $A.enqueueAction(getaction);
                              
	}
})