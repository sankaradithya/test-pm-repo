public with sharing class PropertyController {

    @AuraEnabled(cacheable=true)
    public static List<Property__c> getProperties(
        Decimal minPrice,
        Decimal maxPrice,
        String status,
        String furnishing,
        Decimal userLat,
        Decimal userLong,
        Decimal distanceKm,
        Integer pageNumber
    ) {

        Integer pageSize = 25;
        Integer offsetValue = (pageNumber - 1) * pageSize;

        String baseQuery = 'SELECT Id, Name, Rent__c, Status__c, Furnishing_Status__c, ' +
                           'Location__Latitude__s, Location__Longitude__s ' +
                           'FROM Property__c WHERE Id != null';

        // Filters
        if(minPrice != null){
            baseQuery += ' AND Rent__c >= :minPrice';
        }

        if(maxPrice != null){
            baseQuery += ' AND Rent__c <= :maxPrice';
        }

        if(String.isNotBlank(status)){
            baseQuery += ' AND Status__c = :status';
        }

        if(String.isNotBlank(furnishing)){
            baseQuery += ' AND Furnishing_Status__c = :furnishing';
        }

        if(userLat != null && userLong != null && distanceKm != null){
            baseQuery += ' AND DISTANCE(Location__c, GEOLOCATION(:userLat, :userLong), \'km\') <= :distanceKm';
        }

        baseQuery += ' LIMIT :pageSize OFFSET :offsetValue';

        return Database.query(baseQuery);
    }
}