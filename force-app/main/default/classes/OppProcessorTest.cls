@isTest
public class OppProcessorTest {

    @isTest
    static void testCountOfUpdatedValues(){
        List<Opportunity> oppList = new List<Opportunity>();
        
        for (Integer i = 1; i <= 200; i++){
            Opportunity opp = new Opportunity();
            
            opp.Name = 'Test ' + i;
            opp.StageName = 'Media';
            opp.CloseDate = System.Today();
            
            oppList.add(opp);
        }
        Test.startTest();
        insert oppList;
        
        OppProcessor opPro = new OppProcessor();
        Id nid = Database.executeBatch(opPro,200);
        Test.stopTest();
        
        List<Opportunity> opList = [select Id from Opportunity where LeadSource = 'Web'];
        
        System.assertEquals(200,opList.size());
        
    }
}