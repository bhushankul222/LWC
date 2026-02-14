public class InsertMassAccDatabase {
    public void m1(){
   List<Account> accList = new List<Account>();
        
      /*    List<Account> accList = [Select id,name from account where createdDate = today];
system.debug('accList=======:'+accList);
delete accList;
*/

      
        accList.add(new Account(Name='Dk', SLASerialNumber__c='1',phone='777777777',Rating='Hot',SLA__c='Gold') );
        accList.add(new Account(Name='SR', SLASerialNumber__c='2',phone='888888888',Rating='Hot',SLA__c='Silver') );
        accList.add(new Account(Name='PS', SLASerialNumber__c='3',phone='799999999') );
        accList.add(new Account(Name='CB', SLASerialNumber__c='4',phone='744444444') );
        
      /*  Database.SaveResult[] resultList = Database.insert(accList,false) ;
        
        for(Database.SaveResult result: resultList){
            if(result.isSuccess()){
                system.debug('success records:'+result.getid());
            }
            else
                for(Database.Error error: result.getErrors()){
                     system.debug('error'+error);
                    system.debug('Errormessage records:'+error.getMessage());
                    system.debug('Errorfield records:'+error.getFields());
                    system.debug('Error statuscode records:'+error.getStatusCode());
                   
                  
                   
                }
        }  */
        
        
        Database.SaveResult[] saveResult= Database.insert(accList,false);
        
        for(Database.SaveResult result: saveResult){
            if(result.isSuccess()){
                system.debug('insert successfully:'+result.getid());
                   
            }
            else{
               for(Database.Error error : result.geterrors())
               {
                   system.debug('error'+error);
                   system.debug('error field'+error.getFields());
                   system.debug('error message'+error.getMessage());
                   system.debug('error statuscode'+error.getStatusCode());
               }
                   }
        }
            

        
    }
}