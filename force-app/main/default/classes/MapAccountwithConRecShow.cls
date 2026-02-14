public class MapAccountwithConRecShow {
    
    public void m1() {
        // Query Accounts with related Contacts
        List<Account> accList = [SELECT Id, Name, (SELECT Id, Name FROM Contacts) FROM Account];
        
        Integer totalContactsCount = 0;
        
        for (Account acc : accList) {
            System.debug('Account Name : ' + acc.Name);
            
            // Count contacts for this account
            Integer accountContactsCount = acc.Contacts.size();
            //   totalContactsCount += accountContactsCount;
            
            System.debug('Contact Count : ' + accountContactsCount);
            
            // Show each contact
            for (Contact con : acc.Contacts) {
                System.debug('Contact Name : ' + con.Name);
            }        
            System.debug('------------------------');
        }        
    }
}