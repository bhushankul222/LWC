public with sharing class OpportunityTaskController {
    @AuraEnabled
    public static List<String> getTaskStatusPicklistValues() {
        List<String> values = new List<String>();
        Schema.DescribeFieldResult fieldResult = Task.Status.getDescribe();
        for (Schema.PicklistEntry entry : fieldResult.getPicklistValues()) {
            values.add(entry.getLabel());
        }
        return values;
    }

    @AuraEnabled
    public static void createChildAndTasks(List<Id> opportunityIds, String taskStatus) {
        List<Opportunity> childOpps = new List<Opportunity>();
        List<Task> tasks = new List<Task>();

        for (Opportunity oppId : [SELECT Id, Name, AccountId FROM Opportunity WHERE Id IN :opportunityIds]) {
            // Create child Opportunity
            Opportunity childOpp = new Opportunity();
            childOpp.Name = 'Child';
            childOpp.AccountId = oppId.AccountId;
            childOpp.StageName = 'Prospecting'; // You can customize this
            childOpp.CloseDate = Date.today().addDays(30);
            childOpp.Parent_Opportunity__c = oppId.Id; // Custom field if needed
            childOpps.add(childOpp);

            // Create Task
            Task newTask = new Task();
            newTask.Subject = 'Follow up';
            newTask.WhatId = oppId.Id;
            newTask.Status = taskStatus;
            newTask.Priority = 'Normal';
            tasks.add(newTask);
        }

        insert childOpps;
        insert tasks;
    }
}