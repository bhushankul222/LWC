public class OpportunityTriggerHandler { 
   /* public static void beforeinsert(List<Opportunity>oppList){
      for(Opportunity opp: oppList){
            if(opp.AccountId == null){
                Account acc = new Account();
                acc.Name = opp.Name;
                
                insert acc;
                opp.AccountId = acc.id;
                
                if(opp.Contact__c == null){
                    Contact con = new Contact();
                    con.LastName = opp.Name;
                    con.Email = 'Kamal'+opp.Name+'222@gmail.com';
                   
                    insert con;
                     opp.Contact__c = con.id ;
                } 
            }
        }
    }
    
    public static void afterinsert(List<Opportunity>oppList){
        list <OpportunityContactRole> ocrList = new List<OpportunityContactRole>();
        
        for(Opportunity opp: oppList){
            if(opp.Contact__c != null){
                OpportunityContactRole ocr = new OpportunityContactRole();
                ocr.ContactId = opp.Contact__c;
                ocr.IsPrimary = true;
                ocr.Role = 'Decision Maker';
                ocr.OpportunityId = opp.Id;
                ocrList.add(ocr);
            }
        }
        
        if(!ocrList.isEmpty()){
            insert ocrList;   
        }
    }
    
    
    
    public static void afterupdate(List<Opportunity>oppList){
        set <Id> UpdateToAccount = new set<Id>();
        
        for(Opportunity opp: oppList){
            if(opp.AccountId != null && opp.StageName == 'Qualification'){
                UpdateToAccount.add(opp.AccountId);
            }
            
            if(!UpdateToAccount.isEmpty()){
                List <Account> accList = [Select id, type from Account where id in:UpdateToAccount ];
                for(Account acc: accList){
                    acc.Type = 'other';
                  
                    
                }
                Update accList;
            }
        } 
    } */
        }