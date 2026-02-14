public class MapPracticeOnContactObj {

    public void m1(){
        
        
        //1)just need to show the contact , contact name and email. 
        List<Contact> conList = new List<Contact>();
        conList = [Select id,name,phone,email from Contact where email != null];
        System.debug('conList :  '+conList);
        
   //     2)email should not be duplicate 
        Set<String> emailUniq = new set<String>();
        Set<Id> IdUniq = new set<Id>();
        for(Contact con: conList){
            emailUniq.add(con.email);
            
        }
        System.debug('emailUniq :  '+emailUniq);
        
        //3)title = bad need to show after that 
          List<Contact> conList2 = new List<Contact>();
        conList2 = [Select id,name,phone,email from Contact where Title = 'Bad'];
        System.debug('conList2 :  '+conList2);
        integer allcount = conList2.size();
        System.debug('all records count :  '+allcount);
        
    //    4)display id with email 
        map<id,Contact> conList1 = new map<id,Contact>([Select id,email from Contact]);
     
        System.debug('conList1 : '+conList1);
        
        //5)also showing with contact is active 
      
        List<Contact> conList3 = new List<Contact>();
         List<Contact> conList4 = new List<Contact>();
        conList3 = [Select id,Name,email,IsActive__c from Contact];
        System.debug('conList3 : '+conList3);
        for(Contact con :conList3){
            if(con.IsActive__c == 'Yes'){
                conList4.add(con);
            }
        }
         System.debug('conList4 : '+conList4);
                System.debug('coount  : '+conList4.size());
        
        
        
        
        List<Contact> conList5 = conList3 = [Select id,Name,email,IsActive__c from Contact where IsActive__c = 'Yes'];
        System.debug('conList5'+conList5);
        System.debug('conList5'+conList5.size());
        
        Map<Id,Contact> mapContacts = new Map<Id,Contact>([Select Id,Name,IsActive__c from Contact Where IsActive__c = 'Yes' ]);
        System.debug('mapContacts'+mapContacts);
        System.debug('mapContacts count'+mapContacts.size());
        
        /* =========================== */
         
        
        List<Contact> contactList = new List<Contact>();
        contactList = [Select id,name,email from Contact];
        
        Set<String> UniqEmail = new Set<String>();
        Set<String> DuplicateEmail = new Set<String>();
        
        for(Contact con: contactList){
            if( con.Email != null){
            String emailloop = con.Email.toLowerCase();
            
            if(!UniqEmail.contains(emailloop)){
                UniqEmail.add(emailloop);
            //    System.debug('UniqEmail'+UniqEmail);
            }
            else{
                DuplicateEmail.add(emailloop);
            //     System.debug('DuplicateEmail'+DuplicateEmail);
            }
       //    System.debug('emailloop'+emailloop);
            }
           
        }
         
        List<Contact> DuplcateConRecords = new List<Contact>();
        
        if(!DuplicateEmail.isEmpty()){
        DuplcateConRecords = [Select id ,name, email from Contact where email in : DuplicateEmail];
      
 
        
        }
        System.debug('DuplcateConRecords'+DuplcateConRecords);
         System.debug('DuplcateConRecords'+DuplcateConRecords.size());
        
        
        
        //Find duplicated contact based on name showig all te duplicate contacts and also count of this contacts
        
        List<Contact> ConRecList = [Select id,name from Contact];
        
        Set<String> UniqNameRecords = new Set<String>();
        Set<String> DuplicateNameRecords = new Set<String>();
        
        for(Contact con: ConRecList){
            
            
            String ContacName = con.name.toLowerCase();
            
            // for Uniq/ New Name record and stored 
            if(!UniqNameRecords.contains(ContacName)){
                UniqNameRecords.add(ContacName);
            }
            else{
                DuplicateNameRecords.add(ContacName);
            }
        }
        
        List<Contact> ContactNameList = [Select id,name from Contact where Name in:DuplicateNameRecords];
        
        System.debug('ContactNameList'+ContactNameList);
         System.debug('ContactNameList'+ContactNameList.size());
        
        
        
        
    

        
    }
}