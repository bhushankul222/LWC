public class MapOpportunityExp {

    // to find the opportunity which having the same account 
    //  also showing that same account havinng the different opportunityes
    
    public void m1(){
        
        /*
    List<Opportunity> oppList = [Select id , name , AccountId from Opportunity where AccountID != null];
        
        System.debug('oppList :'+oppList);
        System.debug('oppList :'+oppList.size());
        
        set<Id> uniqOppAccId = new set<Id>();
        set<Id> duplicateOppAccId = new set<Id>();
        
        for(Opportunity opp: oppList){
            if(!uniqOppAccId.contains(opp.AccountId)){
                uniqOppAccId.add(opp.AccountId);
           //    System.debug('uniqOppAccId :'+uniqOppAccId);
            }
            else{
                duplicateOppAccId.add(opp.AccountId);
               //  System.debug('duplicateOppAccId :'+duplicateOppAccId);
            }
            
          
        }
        
        List<Opportunity> newOppList = new List<Opportunity>();
        if(!duplicateOppAccId.isEmpty()){
            newOppList = [Select id,name,AccountId from Opportunity where AccountId in: duplicateOppAccId] ;
        
        System.debug('newOppList :'+newOppList);
         System.debug('newOppList :'+newOppList.size());
        }
        
       
        List<Account> accList = new List<Account>();
        accList = [Select id, name,(select id,name from Opportunities) from Account];
        System.debug('accList :'+accList);
        System.debug('accList :'+accList.size());
        
        for(Account acc : accList){
            system.debug('Account Name :'+acc.Name+'  '+'Opportunity name :'+acc.oppo);
        } 
        
*/
        
        
        Map<Id, List<Opportunity>> accountOppMap = new Map<Id, List<Opportunity>>();

List<Opportunity> oppList = [
    SELECT Id, Name, AccountId
    FROM Opportunity
    WHERE AccountId != null
];

for (Opportunity opp : oppList) {
    if (!accountOppMap.containsKey(opp.AccountId)) {
        accountOppMap.put(opp.AccountId, new List<Opportunity>());
    }
    accountOppMap.get(opp.AccountId).add(opp);
}

// Show only accounts with more than 1 Opportunity
for (Id accId : accountOppMap.keySet()) {
    if (accountOppMap.get(accId).size() > 1) {
        System.debug('AccountId: ' + accId + 
                     ' has these Opportunities: ' + accountOppMap.get(accId));
    }
}

        
        
        }
}