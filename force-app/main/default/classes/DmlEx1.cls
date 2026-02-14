public class DmlEx1 {
    
    public void m1(){
        
        List<Opportunity> oppList = new List<Opportunity>();
        
        oppList.add(new Opportunity(name = 'Jim Bim', StageName = 'Closed Won', CloseDate = Date.today()));
        oppList.add(new Opportunity(name = 'Steve Smith', StageName = 'Closed Won', CloseDate = Date.today()));
        oppList.add(new Opportunity(StageName = 'Closed Won', CloseDate = Date.today()));
        
        
        Database.SaveResult[] resultList = Database.insert(oppList,false);
        
        for(Database.SaveResult result : resultList){
            if(Result.isSuccess()){
                system.debug('succes'+result.getid());
            }
            
        
        
        else{
            for(Database.error error :result.geterrors()){
                system.debug('error'+error);
                system.debug('field '+error.getFields());
                system.debug('error message'+error.getMessage());
                system.debug('Status Code'+error.statusCode);
                
            }
        }
        
    }
                             }
    
    Public void m2(){
        List<Opportunity> oppList1 = [Select id, name from Opportunity where name = 'Jadeja'];
        
        System.debug('oppList1 ==:'+oppList1);
        for(Opportunity opp : oppList1){
            if(opp.name == 'Jadeja'){
                opp.name ='Ravindra Jadeja';
            }
        }
        
        Update oppList1;
    }
    
    Public void m3(){
        List<Opportunity> oppList2 = [Select id, name from Opportunity where name = 'Ravindra Jadeja'];
        
        System.debug('oppList1 ==:'+oppList2);
        
        
        Delete oppList2;
        
        
        
    }
    
}