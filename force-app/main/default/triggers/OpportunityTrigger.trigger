trigger OpportunityTrigger on Opportunity (before insert, after update) {
    If(Trigger.isUpdate){
        If(Trigger.isAfter){
            if(!PreventRecursionOnOpportunity.firstCall){
                PreventRecursionOnOpportunity.firstCall = true;
                OpportunityTriggerHandler.updateDescription(Trigger.New, Trigger.oldMap); 
            }  
        }
    }
    if(Trigger.isInsert){
        if(Trigger.isBefore){
            OpportunityTriggerHandler.insertOpportunity(Trigger.New);
        }
    }
  
}