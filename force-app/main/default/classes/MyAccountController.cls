public with sharing class MyAccountController {
    
    @AuraEnabled
    public static Account getAccountById(Id accountId) {
        return [SELECT Id, Name, Phone, Website FROM Account WHERE Id = :accountId];
    }
}