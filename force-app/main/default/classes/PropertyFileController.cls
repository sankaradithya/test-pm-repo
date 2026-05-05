public with sharing class PropertyFileController {

    @AuraEnabled
    public static Boolean hasFiles(Id recordId) {
        List<ContentDocumentLink> links = [
            SELECT Id
            FROM ContentDocumentLink
            WHERE LinkedEntityId = :recordId
            LIMIT 1
        ];
        return !links.isEmpty();
    }
}