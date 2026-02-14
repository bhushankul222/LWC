public class PracticeEx1 {
    
    /* public void m1(){

List<Account> accList = new List<Account>();

accList.add(new Account(name = 'Bhupen',Rating = 'Hot' , Phone = '99999999', SLA__c = 'Silver', SLASerialNumber__c= '1'));
accList.add(new Account(name = 'Kamlesh',Rating = 'Cold' , Phone = '95555', SLA__c = 'Gold', SLASerialNumber__c= '2'));
accList.add(new Account(name = 'Ramesh',Rating = 'Hot' ));
accList.add(new Account(name = 'Suresh',Rating = 'Cold'));     

Database.SaveResult[] SaveResult= database.insert(accList,false);

for(Database.SaveResult result: SaveResult)
if(result.isSuccess()){
system.debug('Successs==='+result.getid());
}
else{
for(Database.Error error: result.geterrors()){
system.debug('error==='+error);
system.debug('getLines==='+error.getMessage());
system.debug('getFields==='+error.getFields());
system.debug('getStatusCode==='+error.getStatusCode());
}
}

} */
    
    /*
    public void m1(){
        List<Account> accList = new List<Account>();
        
        
        
        accList.add(new Account(name = 'Ram',Rating = 'Hot' , Phone = '99999999', SLA__c = 'Silver', SLASerialNumber__c= '1'));
        accList.add(new Account(name = 'Raju',Rating = 'Hot'));
                    
                    Database.SaveResult[] saveResult = Database.insert(accList,false);
                    
        for(database.saveResult result: saveResult){
                    if(result.isSuccess()){
                        system.debug('Success=='+result.getid());
                            }else{
                                for(database.Error error : result.geterrors())
                                {
                                    system.debug('error'+error);
                                    system.debug('messgae'+error.getMessage());
                                    system.debug('field'+error.getFields());
                                    system.debug('Status Code'+error.getStatusCode());
                                }
                            }
                    
        }
                    
                    
                    }

*/
    
    
    
    /*
    public void m1(){
        List<Account> accList = [Select id, name ,(select id from Contacts) from Account];
        
        for(Account acc: accList){
            integer totalcount = acc.Contacts.size();
            system.debug('Account Name'+acc.Name+'has contacts=='+totalcount);
        }
        
    }
    */
    
    
    public void m1(){
        List<Account> accList = [Select id,name,Rating,AnnualRevenue from Account where Rating = 'Cold'];
        
       Decimal Total = 0;
        
        for(Account acc :accList ){
            if(acc.AnnualRevenue != null){
            Total += acc.AnnualRevenue ;
            }
        }
        System.debug('AnnualRevenue :'+Total);
    }
    
    
                    }