public class CaseSolutionRecordCreateHandler {
    public static void caseSolutionRecordCreate(List<Case> newCaseList){
        List<Case_Solution__c> caseSolutionList = new List<Case_Solution__c>();
        for(Case caseRecord : newCaseList){
            if(caseRecord.Status == 'Closed' && caseRecord.Accept_Solution__c == true){
                Case_Solution__c caseSolutionRecord = new Case_Solution__c();
                caseSolutionRecord.Case_Description__c = caseRecord.Description;
                caseSolutionRecord.Resolution__c = caseRecord.Resolution__c;
                caseSolutionList.add(caseSolutionRecord);
            }
        }
        insert(caseSolutionList);
    }

}