public with sharing class frmController {
 @AuraEnabled
    public static Contact createContact(Contact contact){
             insert Contact;
             return contact;
    }
}