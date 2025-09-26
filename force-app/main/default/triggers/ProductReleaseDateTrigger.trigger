trigger ProductReleaseDateTrigger on Product2 (after update) {
    List<Id> postponedProductIds = new List<Id>();

    for (Product2 p : Trigger.new) {
        Product2 oldP = Trigger.oldMap.get(p.Id);
        if (p.SFLAB_Release_Date__c != null && oldP.SFLAB_Release_Date__c != null) {
            if (p.SFLAB_Release_Date__c > oldP.SFLAB_Release_Date__c) {
                postponedProductIds.add(p.Id);
            }
        }
    }

    if (!postponedProductIds.isEmpty()) {
        System.enqueueJob(new ReleaseDelayCaseCreator(postponedProductIds));
    }
}