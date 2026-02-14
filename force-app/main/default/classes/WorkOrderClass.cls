public class WorkOrderClass {
    
    @AuraEnabled 
    public static Map<String, String> getPickListFieldValue(){
        Map<String, String> options = new Map<String, String>();        
        Schema.DescribeFieldResult fieldResult = Contract_Question__c.Work_Order_Sub_type__c.getDescribe();
        
        List<Schema.PicklistEntry> pValues = fieldResult.getPicklistValues();
        for (Schema.PicklistEntry p: pValues) {
            System.debug(p.getValue()+' '+p.getLabel());
            
            options.put(p.getValue(), p.getLabel());
        }
        return options;
    }
    
    @AuraEnabled 
    public static String saveRecord(String contIds, String workOrderType){
        
        try{
        
        System.debug('====WOOOOOO'+workOrderType);
        System.debug('===='+contIds);
         Set<id> selectedIds = New Set<Id>();
        contIds = contIds.substring(1, contIds.length()-1); // remove braces from start and end from string 
          System.debug('===='+contIds);
        
        List<String> IDs = contIds.split(',');
        for(String rec: IDs){
            selectedIds.add(String.valueOf(rec.trim()));
            System.debug('===='+String.valueOf(rec.trim()));
        }
        System.debug('===='+selectedIds);

         
        List<WorkOrder> listOfWorkOrder = new List<WorkOrder>();
        
        List<Contract> listOfSelectedContracts = [SELECT Id, AccountId FROM Contract where id =: selectedIds ];
        List<Contract_Question__c> listOfContractQuestions = [SELECT Id, Work_Order_Sub_type__c FROM Contract_Question__c where Work_Order_Sub_type__c =:workOrderType ];
       Id recordId = SObjectType.WorkOrder.getRecordTypeInfosByName().get('Other').getRecordTypeId(); //getrecortypeid
        if(!listOfSelectedContracts.isEmpty() && !listOfContractQuestions.isEmpty()){
            for(Contract selected: listOfSelectedContracts){
                WorkOrder newWo = new WorkOrder();
              //  newWo.RecordTypeId = recordId;
                newWo.AccountId = selected.AccountId;
              //  newWo.Crew_Members__c = String.valueOf(listOfContractQuestions[0].Laborers__c);
                newWo.Contract__c = selected.Id;
                newWo.Contract_Question__c = listOfContractQuestions[0].Id;
                listOfWorkOrder.add(newWo);
            }
        }
        
        if(!listOfWorkOrder.isEmpty()){
            insert listOfWorkOrder; 
        } 
        }
        catch(Exception e){
            return e.getMessage();
            
        }
        return 'SUCCESS';
    }
    
}