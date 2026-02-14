public class CountAccWithCon {
    
    public void m1() {
        
        List<Account> accList = [SELECT Id, Name,(SELECT Id FROM Contacts) FROM Account];
        
        for (Account acc : accList) {
            Integer TotalContactcounts = acc.Contacts.size(); // count related contacts
            System.debug('Account: ' + acc.Name + ' with ' + TotalContactcounts + ' contacts.');
        }
    } 
    
    
    
}