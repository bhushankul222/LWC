public with sharing class CricketerAccountHelper {
    @AuraEnabled
    public static void createAccountsWithChildren(List<Id> cricketerIds, String accountType) {
        List<Cricketer__c> cricketers = [SELECT Id, Name FROM Cricketer__c WHERE Id IN :cricketerIds];

        List<Account> newAccounts = new List<Account>();
        List<Cricketer__c> newChildCricketers = new List<Cricketer__c>();

        for (Cricketer__c cricketer : cricketers) {
            newAccounts.add(new Account(
                Name = cricketer.Name + ' Account',
                Type = accountType
            ));

            newChildCricketers.add(new Cricketer__c(
                Name = 'Child - ' + cricketer.Name,
                Parent_Cricketer__c = cricketer.Id
            ));
        }

        insert newAccounts;
        insert newChildCricketers;
    }
}