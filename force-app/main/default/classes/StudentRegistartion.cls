public with sharing class StudentRegistartion {
 @AuraEnabled
    public static Contact createContact(Contact contact){
       
            insert Contact;
            return contact;
     }
}