public class AccountInsertData1 {
    public void m1() {
        // Fetch all Account records
        List<Account> accList = [SELECT Id, Name, SLA__c,SLAExpirationDate__c FROM Account where SLAExpirationDate__c = today] ;
        System.debug('accList ==== ' + accList);
        
        // Use Set to track duplicate Ids
        //   Set<Id> accIdSet = new Set<Id>();
        List<Account> bronzList = new List<Account>();
        
        // Traverse and filter Bronze accounts
        for (Account acc : accList) {
            if (acc.SLA__c =='Bronze' ) {
                //  accIdSet.add(acc.Id);
                bronzList.add(acc);
                System.debug('Added to bronzList: ' + bronzList);
            }
        }
        
        // Delete only if list is not empty
        System.debug('Added to bronzList: ' + bronzList);
        delete bronzList;
        
    }
}