public class OppProcessor implements Database.batchable<sObject>, Database.stateful {

    public Integer recordCount = 0;
    
    public Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator([select Id, LeadSource from Opportunity]);
    }
    
    public void execute(Database.BatchableContext bc, List<Opportunity> opList){
        if(!opList.isEmpty()){
            for (Opportunity op : opList){
                op.LeadSource = 'Web';
            }
            update opList;
            recordCount = recordCount + opList.size();
        }
    }
    
    public void finish(Database.BatchableContext bc){
        System.debug('Total Record Processed = ' + recordCount);
    }
    
}