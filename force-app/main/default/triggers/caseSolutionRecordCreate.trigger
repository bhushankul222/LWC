trigger caseSolutionRecordCreate on Case (after insert, after update) {
    
    if((Trigger.isInsert || Trigger.isUpdate) && Trigger.isAfter){
        CaseSolutionRecordCreateHandler.caseSolutionRecordCreate(Trigger.new);
    }

}