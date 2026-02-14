public class CreatAccExample1 {
    public void m1(){
        Account acc = new Account();
        acc.Name = 'Kalyug';
        acc.Industry = 'Hot';
        acc.Rating = 'Education';
        acc.Active__c ='Yes';
        acc.SLA__c ='Gold';
        acc.SLAExpirationDate__c = Date.newInstance(2025, 7, 23);
        acc.SLASerialNumber__c = '1';
        insert acc;
    }
    
    public void m2(){
        List<Account> accList = new List<Account>();
        
        accList.add(new Account( Name = 'Kalyug1', Industry = 'Hot',Rating = 'Education',Active__c ='Yes',SLA__c ='Gold',SLAExpirationDate__c = Date.newInstance(2025, 7, 23),SLASerialNumber__c = '1'));
        accList.add(new Account( Name = 'Kalyug2', Industry = 'Hot',Rating = 'Education',Active__c ='Yes',SLA__c ='Gold', SLAExpirationDate__c = Date.newInstance(2025, 7, 23),SLASerialNumber__c = '1'));   
        insert accList;
        
    }
    
    
    public void m3(){
        
        List<Account> accListEx = new List<Account>();
        
        Account acc = new Account();
        acc.Name = 'Karan';
        acc.Industry = 'Hot';
        acc.Rating = 'Education';
        acc.Active__c ='Yes';
        acc.SLA__c ='Gold';
        acc.SLAExpirationDate__c = Date.newInstance(2025, 7, 23);
        acc.SLASerialNumber__c = '1';
        
        
        Account acc1 = new Account();
        acc1.Name = 'Karan';
        acc1.Industry = 'Hot';
        acc1.Rating = 'Education';
        acc1.Active__c ='Yes';
        acc1.SLA__c ='Gold';
        acc1.SLAExpirationDate__c = Date.newInstance(2025, 7, 23);
        acc1.SLASerialNumber__c = '1';
        
    accListEx.add(acc); 
    accListEx.add(acc1);
        
        insert accListEx ;
    }
    
    Public Integer addition(integer a, integer b){
        system.debug('integer a=== '+a);
        system.debug('integer b=='+b);
       integer c= a + b ;
        system.debug('integer c==='+c);
        return c;
    }
}