trigger LeadLogs on Lead (after update) {
List<Lead_Change_Log__c> logs = new List<Lead_Change_Log__c>();
    
    for(Lead l : Trigger.new){
        Lead Oldl = trigger.oldmap.get(l.id);
        if(l.Status != oldl.Status)
        {
            Logs.add(new Lead_Change_Log__c(Name = l.Name, Lead_Field_Change__c='Status',Old_value__c = oldl.Status,New_Value__c=l.Status));
        }
        
        
    }
    insert logs;
}