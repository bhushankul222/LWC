public class OppwithProductcount {
    
    
    public void m1(){
        List<Opportunity> oppList = new List<Opportunity>();
        
        oppList = [select id, name ,(select id , name from OpportunityLineItems) from Opportunity];
      //  integer CountContact = 0;
        
        for(Opportunity opp : oppList)
        {
            System.debug('Opportunity name :'+opp.name);
            
        Integer CountContact = opp.OpportunityLineItems.size();
            
            System.debug('opp line Item :'+CountContact);
            
            for(OpportunityLineItem Oli : opp.OpportunityLineItems){
                
                System.debug('Oli Name :'+ Oli.name);
                
            }
            System.debug('---------------');
        }   
    }

}