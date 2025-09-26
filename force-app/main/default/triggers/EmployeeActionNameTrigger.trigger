trigger EmployeeActionNameTrigger on EmployeeAction__c (before insert, before update) {
    Set<Id> employeeIds = new Set<Id>();
    Set<Id> actionIds = new Set<Id>();

    for (EmployeeAction__c ea : Trigger.new) {
        if (ea.Employee__c != null) {
            employeeIds.add(ea.Employee__c);
        }
        if (ea.Action__c != null) {
            actionIds.add(ea.Action__c);
        }
    }
}