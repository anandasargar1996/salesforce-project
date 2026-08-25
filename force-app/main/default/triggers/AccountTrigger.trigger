trigger AccountTrigger on Account (before insert, after insert, before update, after update, before delete) {
    if(Trigger.isInsert){
        if(Trigger.isBefore){
            AccountTriggerHandler.updateRating(Trigger.new);         
        } else if(Trigger.isAfter){
            AccountTriggerHandler.updateOpportunityWithAccount(Trigger.New);
        }
    }
    if(Trigger.isAfter){
        if(Trigger.isInsert){
               AccountTriggerHandler.insertAccountRelatedOpp(Trigger.new); 
               boolean b = AccountTriggerHandler.checktriggermethod(Trigger.new);
        }
        
    }
    if(Trigger.isupdate){
        if(Trigger.isBefore){
            UpdateTriggerHandler.updateAccount(Trigger.New, Trigger.oldMap);
        }else if(Trigger.isAfter){
            UpdateTriggerHandler.updateContactPhone(Trigger.New, Trigger.oldMap);
        }
    }
    if(Trigger.isdelete){
        if(Trigger.isBefore){
            UpdateTriggerHandler.restrictdelete(Trigger.old);
        }
    }
    if(Trigger.isupdate){
        if(Trigger.isAfter){
            if(!PreventRecursion.firstCall){
                PreventRecursion.firstCall = true;
                UpdateTriggerHandler.updateAccountDescription(Trigger.New, Trigger.oldMap);
            }
            
        }
    }
    

}