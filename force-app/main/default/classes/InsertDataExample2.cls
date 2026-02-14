public class InsertDataExample2 {
    
    public void m1(){
        /*  
Account acc = new Account();

acc.Name = 'Kapa';
acc.SLASerialNumber__c = '234';
acc.Phone = '543244245';
acc.SLA__c = 'Bronze';
acc.Rating = 'Hot';

insert acc;

Account acc1 = new Account();
acc1.Name = 'Zapa';
acc1.SLASerialNumber__c = '234';
acc1.Phone = '543244245';
acc1.SLA__c = 'Bronze';
acc1.Rating = 'Hot';

insert acc1;

*/
        
        List<Account> accList = new List<Account>();
        
        accList.add(new Account(Name = 'Op5', SLASerialNumber__c ='123', Phone = '999999', SLA__c='Bronze', Rating = 'Hot'));
        accList.add(new Account(Name = 'Op6', SLASerialNumber__c ='123', Phone = '999999', SLA__c='Bronze', Rating = 'Hot'));
        accList.add(new Account(Name = 'Op7'));
        
        
        Database.insert(accList,false);
        
        System.debug('accList'+accList);
            
            
            /*  
List<Account> accList1 =  new List<Account>();

Account acc2 = new Account();
acc2.Name = 'Tripl H' ;
acc2.SLASerialNumber__c = '89' ;
acc2.Phone = '13321312' ;
acc2.SLA__c = 'Silver' ;
acc2.Rating = 'Hot';

Account acc3 = new Account();
acc3.Name = 'Matt Hardy' ;
acc3.SLASerialNumber__c = '89' ;
acc3.Phone = '13321312' ;
acc3.SLA__c = 'Silver' ;
acc3.Rating = 'Hot';

accList1.add(acc2);
accList1.add(acc3);

insert accList1; */
            
            }
    
    
}