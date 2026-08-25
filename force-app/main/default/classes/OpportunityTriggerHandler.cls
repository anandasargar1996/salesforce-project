public class OpportunityTriggerHandler {
    
    public static void insertOpportunity(List<Opportunity> opppList){
        
        for (Opportunity oppp : opppList){
            if(oppp.Amount == null){
                oppp.addError('Please populate amount on opportunity');
            }
        }
    }
    
    public static void updateDescription(List<Opportunity> opList, Map<Id, Opportunity> mpOp){
        
        List<Opportunity> oppList = new List<Opportunity>();
        
        for(Opportunity op : opList){
            
            Opportunity o = new Opportunity();
            o.Id = op.Id;
            if(op.StageName != mpOp.get(op.Id).StageName){
                if(op.StageName == 'Closed Won'){
                    
                    o.Description = 'Stage Name is Updated as Closed Won';
                } else if(op.StageName == 'Closed Lost'){
                   
                    o.Description = 'Stage Name is Updated as Closed Lost';
                }
            }
            oppList.add(o);
        }
        if(!oppList.isEmpty()){
            update oppList;
        }
        
    }

}