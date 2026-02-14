public class ChildToParentRel {

    public void m1(){
        List<Contact> conList = [SELECT id, name , Account.name, Account.Industry,Account.Phone from Contact where AccountId != null];
        
        System.debug('conList  :'+conList);
    }
    
}