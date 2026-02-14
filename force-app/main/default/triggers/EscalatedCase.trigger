trigger EscalatedCase on Case (after update) {
    List<messaging.singleEmailMessage> mails = new List<messaging.singleEmailMessage>();
    
    for(Case c: Trigger.new){
        if(c.isEscalated && !trigger.oldmap.get(c.id).isEscalated){
            messaging.singleEmailMessage mail = new messaging.singleEmailMessage();
            mail.setSubject(c.caseNumber);
            mail.setPlainTextBody('these case is escalted');
            mail.setToAddresses(new String[]{'bhushankul222@gmail.com'});
                mails.add(mail);
        }
    }
    
    if(!mails.isEmpty()){
        messaging.sendEmail(mails);
    }
    
}