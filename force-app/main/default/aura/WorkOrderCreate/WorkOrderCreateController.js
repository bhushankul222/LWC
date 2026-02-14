({
    
    
    doInit: function(component, event, helper) {        
        var action = component.get("c.getPickListFieldValue");
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                var fieldMap = [];
                for(var key in result){
                    fieldMap.push({key: key, value: result[key]});
                }
                component.set("v.fieldMap", fieldMap);
            }
        });
        $A.enqueueAction(action);
    },
    
    
    onChange: function(component, event, helper) { 
        
        var workordertype = component.find('WorkOrderSubType').get('v.value') ;  //find value dropdown           
        
        component.set("v.Type",workordertype);
        component.set("v.buttonDisabled",false);
        
    },
    
    
    doSave: function(component, event, helper) { 
        component.set("v.showSpinner",true)
        var type = component.get("v.Type");
        var validationFlag = false;
        var errorMsg = '';
        if(component.get("v.recordId") == '' || component.get("v.recordId") == 'undefined' || component.get("v.recordId") == null ){
            validationFlag = true;
            errorMsg = 'Please Select Atleast One Contract to Create Work Order.';
        }
        else if(type == '' || type == undefined || type == null ){
            validationFlag = true;
            errorMsg = 'Please Select Work Order Sub Type';
        }
        if(validationFlag == false){
            var action = component.get("c.saveRecord");
            
            action.setParams({contIds : component.get("v.recordId"),
                              workOrderType : type }); //dropdown value pass
            action.setCallback(this, function(response) {
                var state = response.getState();
                if (state === "SUCCESS") {
                    if(response.getReturnValue() == 'SUCCESS'){
                        var tOut = setTimeout(function(){
                            clearTimeout(tOut);
                            component.set("v.showSuccess", false);
                          //  document.getElementById('doSave').addEventListener('click', () => {
                           //     location.href = 'https://pleasant-view--dev.sandbox.lightning.force.com/lightning/o/WorkOrder/list?filterName=Recent';
                           // });
                           //  window.history.back();
                                 window.location.href = 'https://pleasant-view--dev.sandbox.lightning.force.com/lightning/o/WorkOrder/list?filterName=Recent';
                            }, 3000);
                                component.set("v.showSuccess", true);
                                component.set("v.showSpinner",false);
                                
                                // window.location.replace( '/lightning/r/Matter__c/'+component.get("v.recordId")+'/view');
                                //  sforce.one.navigateToSObject(component.get("v.recordId"));
                                
                                
                            }else{
                                component.set("v.errorMessage", response.getReturnValue());
                                var tOut = setTimeout(function(){
                                clearTimeout(tOut);
                                component.set("v.showError", false);
                            }, 3000);
                                component.set("v.showError", true);
                                
                                component.set("v.showSpinner",false);
                                component.set("v.buttonDisabled",true);
                            }                                       
                            }
                                else{
                                var errors = response.getError();
                                alert("Error message: " + 
                                errors[0].message);
                                if (errors) {
                                if (errors[0] && errors[0].message) {
                                alert("Error message: " + 
                                errors[0].message);
                            }
                            } else {
                                alert("Unknown error");
                            }
                                
                                component.set("v.showSpinner",false);
                                component.set("v.buttonDisabled",true);
                            }
                            });
                                $A.enqueueAction(action);
                            }else{
                                component.set("v.errorMsg", errorMsg);
                                var tOut = setTimeout(function(){
                                clearTimeout(tOut);
                                component.set("v.showError", false);
                            }, 3000);
                                component.set("v.showError", true);
                                
                                component.set("v.showSpinner",false);
                                component.set("v.buttonDisabled",true);
                                
                            }
                                
                                
                                
                            }, 
                                
                                
                                
                                
                                doCancel: function(component, event, helper) {
                                    // Set isModalOpen attribute to false  
                                    
                                    window.history.back();
                                },
                                
                            })