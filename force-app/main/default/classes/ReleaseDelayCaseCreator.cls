public with sharing class ReleaseDelayCaseCreator implements Queueable {
    private List<Id> productIds;

    public ReleaseDelayCaseCreator(List<Id> productIds) {
        this.productIds = productIds;
    }

    public void execute(QueueableContext context) {
        List<OrderItem> orderItems = [SELECT Id, Product2Id, Product2.Name, OrderId FROM OrderItem WHERE Product2Id IN :productIds];
        
        if (orderItems.isEmpty()) {
            return;
        }

        Map<Id, Set<String>> orderIdToProductNames = new Map<Id, Set<String>>();
        Set<Id> orderIds = new Set<Id>();

        for (OrderItem oi : orderItems) {
            orderIds.add(oi.OrderId);

            if (!orderIdToProductNames.containsKey(oi.OrderId)) {
                orderIdToProductNames.put(oi.OrderId, new Set<String>());
            }
            orderIdToProductNames.get(oi.OrderId).add(oi.Product2.Name);
        }

        List<Order> qualifyingOrders = [SELECT Id, Status FROM Order WHERE Id IN :orderIds AND Status IN ('Pending', 'Confirmed')];
        List<Case> casesToInsert = new List<Case>();

        for (Order o : qualifyingOrders) {
            Set<String> productNames = orderIdToProductNames.get(o.Id);

            if (productNames == null || productNames.isEmpty()) {
                continue;
            }

            String productList = String.join(new List<String>(productNames), ', ');

            Case c = new Case();
            c.Status = 'New';
            c.Origin = 'Web';
            c.SFLAB_Case_Category__c = 'Release delay';
            c.Description = 'Release date postponed for product(s): ' + productList;
            c.SFLAB_Related_Order__c = o.Id;
            casesToInsert.add(c);
        }

        if (!casesToInsert.isEmpty()) {
            insert casesToInsert;
        }
    }

}