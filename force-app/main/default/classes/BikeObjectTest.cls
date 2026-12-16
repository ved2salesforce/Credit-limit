@isTest
private class BikeObjectTest {
    
    @isTest
    static void testBikeObjectCRUDAndFLS() {
        // Verify the user has CRUD access to Bike__c
        Schema.DescribeSObjectResult bikeDescribe = Schema.SObjectType.Bike__c;
        
        // Check object-level CRUD permissions
        System.assert(bikeDescribe.isCreateable(), 'User should be able to create Bike__c records');
        System.assert(bikeDescribe.isUpdateable(), 'User should be able to update Bike__c records');
        System.assert(bikeDescribe.isAccessible(), 'User should be able to read Bike__c records');
        System.assert(bikeDescribe.isDeletable(), 'User should be able to delete Bike__c records');
        
        // Check FLS on Name field
        Schema.DescribeFieldResult nameField = Schema.SObjectType.Bike__c.fields.Name;
        System.assert(nameField.isAccessible(), 'User should be able to read the Name field on Bike__c');
        System.assert(nameField.isCreateable(), 'User should be able to create the Name field on Bike__c');
    }
    
    @isTest
    static void testBikeObjectCreate() {
        // Verify CRUD: Create
        if (!Schema.SObjectType.Bike__c.isCreateable()) {
            return;
        }
        
        Bike__c bike = new Bike__c(Name = 'Test Bike');
        insert bike;
        
        // Verify CRUD: Read
        if (Schema.SObjectType.Bike__c.isAccessible()) {
            List<Bike__c> bikes = [SELECT Id, Name FROM Bike__c WHERE Id = :bike.Id];
            System.assertEquals(1, bikes.size(), 'Should have created one Bike record');
            System.assertEquals('Test Bike', bikes[0].Name, 'Bike name should match');
        }
        
        // Verify CRUD: Update
        if (Schema.SObjectType.Bike__c.isUpdateable()) {
            bike.Name = 'Updated Bike';
            update bike;
            Bike__c updatedBike = [SELECT Name FROM Bike__c WHERE Id = :bike.Id];
            System.assertEquals('Updated Bike', updatedBike.Name, 'Bike name should be updated');
        }
        
        // Verify CRUD: Delete
        if (Schema.SObjectType.Bike__c.isDeletable()) {
            delete bike;
            List<Bike__c> deletedBikes = [SELECT Id FROM Bike__c WHERE Id = :bike.Id];
            System.assertEquals(0, deletedBikes.size(), 'Bike record should be deleted');
        }
    }
    
    @isTest
    static void testBikeObjectQueryable() {
        // Verify that Bike__c is queryable
        List<Bike__c> bikes = [SELECT Id, Name FROM Bike__c LIMIT 1];
        System.assertNotEquals(null, bikes, 'Query should return a list (empty is fine)');
    }
}
