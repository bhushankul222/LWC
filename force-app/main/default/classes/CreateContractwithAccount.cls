public with sharing class CreateContractwithAccount {
    public CreateContractwithAccount() {
        Account acc = new Account();
        acc.Name = 'name';
        acc.Rating = 'Warm';
        acc.AccountSource = 'Web'; 
        insert acc;
    }
}