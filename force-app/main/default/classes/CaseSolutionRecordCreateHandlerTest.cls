@isTest

public class CaseSolutionRecordCreateHandlerTest {
    
    @testSetup static void testData(){
    List<Case>CasesWithAcceptResolution = new List<Case>();
    for(integer i=0;i<2;i++)
    {
        
        case caseobj = new case();
        caseobj.Status='New';
        caseobj.origin='Phone';
        caseobj.Resolution__c='Resolved';
        CasesWithAcceptResolution.add(caseobj);
    }
    insert(CasesWithAcceptResolution);

}

@isTest static void test_OnInsertOfCase(){
    case caseobj = new case();
    caseobj.Status='Closed';
    caseobj.Origin='Phone';
    caseobj.Resolution__c='Resolved 1';
    caseobj.Accept_Solution__c=TRUE;
    insert caseobj;
    Test.startTest();
    List<Case_Solution__c>caseSolutionList = [SELECT Id FROM Case_Solution__c WHERE Resolution__c='Resolved 1'];
    system.assertEquals(1, caseSolutionList.size());
    Test.stopTest();
}
    
    @isTest static void test_OnupdateOfCase(){
        List<Case>lstCases = new List<Case>();
        lstCases=[SELECT Id,Resolution__c,Accept_Solution__c FROM Case WHERE Resolution__c='Resolved' AND Status ='New'];
        Test.startTest();
        for(Case caseObj : lstCases){
            caseObj.Status='Closed';
            caseObj.Accept_Solution__c=TRUE;
        }
        update(lstCases);
        List<Case_Solution__c> caseSolutionList = [SELECT Id FROM Case_Solution__c WHERE Resolution__c='Resolved'];
        system.assertEquals(2, caseSolutionList.size());
        Test.stopTest();
    }
}