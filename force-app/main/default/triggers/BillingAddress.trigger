trigger BillingAddress on Account (before insert, after insert) {
    
    if(trigger.isBefore && trigger.isInsert){
        
        for(Account acc : trigger.new){
        System.debug('@@@'+ acc);
       
       acc.ShippingCity =   acc.BillingCity ;
        acc.ShippingCountry = acc.BillingCountry;
        }
    }
    
    if(trigger.isAfter && trigger.isInsert){
        List<Contact> conList = new List<Contact>();
        for(Account acc : trigger.new){
            Contact con = new Contact();
            con.LastName = acc.Name;
            con.AccountId = acc.Id;
            conList.add(con);
        }
        if(conList.size()>0)
            INSERT conList;
    }
}