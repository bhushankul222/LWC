public class MapExpOpp {
    
    /*  
1)just need to show the opp id , opp name  
2)opp name should not be duplicate 
3)show closed won only
4)display id with name 
5)find duplicate and show

*/
    
    public void m1(){
        map<id,Opportunity> mapAccRecords = new map<id,Opportunity>([Select id,name from Opportunity]);
        
        System.debug('mapAccRecords=== :'+mapAccRecords);
        
        
        Set<id> mapId = mapAccRecords.keySet();
        System.debug('mapId=='+mapId);
        
//       List<String> mapOpp = mapAccRecords.values();
  //      System.debug('mapOpp=='+mapOpp);
       
        
        for(id co : mapId){
     //   System.debug('Key ='+co  +'value= '+mapAccRecords.get(co));
            }


        
        List<Opportunity> oppList = new List<Opportunity>();
        oppList = [Select id,name,StageName from Opportunity];
        
        set<String> OppName = new set<String>();
        
        for(Opportunity opp : oppList){
            if(opp.StageName == 'Closed Won'){
                OppName.add(opp.Name);
            }
        }
        System.debug('OppName==: '+OppName);
    }
        
        public void m2(){
            
            List<Opportunity> oppList1 = [Select id,Name from Opportunity];
            
            Set<String> DuplicateOpp = new Set<String>();
            
            for(Opportunity opp: oppList1){
                
                String str = opp.name.toLowerCase();
            }
            
        }
  
}