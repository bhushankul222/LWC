public class MapExam2 {
    
    public void m1(){
        List<Account> accList = new List<Account>();
        accList = [Select id,name,phone from Account];
        
        
        system.debug('accList'+accList); 
        system.debug('acc size'+accList.size());
        system.debug('acc is empty :'+accList.isEmpty());
        system.debug(' ');
        
        
        /*
for(Account acc: accList){
system.debug('acc'+acc);

system.debug('acc name'+acc.Name);
system.debug('acc name'+acc.Phone);
system.debug(' ');

}
*/
        
        // Account id store and account name stored
        
        set<id> setAccId = new set<id>();
        set<string> setAccName = new set<string>();
        
        system.debug('setAccId ===:  '+setAccId);
        system.debug('setAccName==== '+setAccName);
        
        
        for(Account acc : accList){
            setAccId.add(acc.id);
            setAccName.add(acc.Name);
            
        }
        system.debug('setAccId ===:  '+setAccId);
        system.debug('setAccName==== '+setAccName);
        system.debug(' ');
   
    
    
    // Map 
    
    map<id,Account> MapAccAccounts = new map<id,Account>();
    
    for(Account acc : accList){
        MapAccAccounts.put(acc.id, acc);
        
        
    }
        system.debug('MapAccAccounts==== '+MapAccAccounts);
          system.debug(' ');
         system.debug(' ');
        
        List<Opportunity> oppList = [select id , name from Opportunity];
       
        map<id,Opportunity> MapOpportunities = new map<id,Opportunity>(oppList);
        system.debug('MapOpportunity==== '+MapOpportunities);
        
          system.debug(' ');
         system.debug(' ');
        
        
          map<id,Contact> MapContacts = new map<id,Contact>([Select id,name from Contact]);
         system.debug('MapContacts==== '+MapContacts);
        
    } 
}