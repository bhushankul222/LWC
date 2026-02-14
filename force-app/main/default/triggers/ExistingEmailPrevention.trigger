trigger ExistingEmailPrevention on Contact (before insert, before update) {
    
    Map<String, Contact> emailMap = new Map<String, Contact>();
        
    for(Contact contact : trigger.new) {
        
        if(trigger.isInsert) {            
            emailMap.put(contact.Email, contact);
        }
        
        if(trigger.isUpdate && trigger.oldMap.get(contact.Id).Email != contact.Email) {
            emailMap.put(contact.Email, contact);            
        }
    }
    
    if(emailMap.isEmpty()) return;

    List<Contact> existingContactList = [Select Id, Email FROM Contact Where Email IN :emailMap.keySet()];
    
    if(existingContactList == null) return;
    
    for(Contact contactRec : existingContactList) {
        emailMap.get(contactRec.Email).addError('Email already Exists.Please try another');
    }

}