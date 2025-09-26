public with sharing class MergeContactService {
    public MergeContactService() {

    }

    public SObject mergeSObjects(SObject first, SObject second) {
        Map<Id,SObject> firstMap = first.getSObjectType().getDescribe().fields.getMap();
        Map<Id,SObject> secondMap = second.getSObjectType().getDescribe().fields.getMap();
    }
}