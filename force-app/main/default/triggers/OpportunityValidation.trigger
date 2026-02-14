trigger OpportunityValidation on Opportunity (before update) {
 set<id> oppIds = new set<id>();
    
    for(Opportunity opp : trigger.new){
        if(opp.StageName == 'Closed Won'){
            oppIds.add(opp.Id);
        }
    }
    
    map<id,integer> productCountMap =new map<id,integer>();
    for(OpportunityLineItem oli :[Select OpportunityId from OpportunityLineItem where OpportunityId in : oppIds])
    {
        if(!productCountMap.containsKey(oli.OpportunityId)){
            productCountMap.put(oli.OpportunityID,1);
        }
    }
    
    for(Opportunity opp: trigger.new){
        if(opp.StageName == 'Closed Won' && !productCountMap.containsKey(opp.Id)){
            opp.addError('Please select at least one Product');
        }
    }
}