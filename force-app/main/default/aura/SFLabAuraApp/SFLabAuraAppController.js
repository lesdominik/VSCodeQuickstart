({
    showMore : function(component, event, helper) {
        var displayAdditionalText = component.get('v.displayAdditionalText');
        component.set('v.displayAdditionalText', !displayAdditionalText);
    },

    handleRecordUpdate : function(component, event, helper) {
        var action = component.get('c.getAccountById');
        // console.log('recordId: ' + component.get('v.recordId'));
        action.setParams({
            accountId : component.get('v.recordId')
        });

        action.setCallback(this, function(response) {
            var state = response.getState();
            // console.log(response.getReturnValue())
            if (state === 'SUCCESS') {
                component.set('v.accRecord', response.getReturnValue());
            }
        });

        $A.enqueueAction(action);
    }
})