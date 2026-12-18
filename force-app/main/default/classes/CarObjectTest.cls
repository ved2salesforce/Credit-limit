@isTest
private class CarObjectTest {
    
    @isTest
    static void testCarObjectCRUDAndFLS() {
        // Verify the user has CRUD access to Car__c
        Schema.DescribeSObjectResult carDescribe = Schema.SObjectType.Car__c;
        
        // Check object-level CRUD permissions
        System.assert(carDescribe.isCreateable(), 'User should be able to create Car__c records');
        System.assert(carDescribe.isUpdateable(), 'User should be able to update Car__c records');
        System.assert(carDescribe.isAccessible(), 'User should be able to read Car__c records');
        System.assert(carDescribe.isDeletable(), 'User should be able to delete Car__c records');
        
        // Check FLS on Name field
        Schema.DescribeFieldResult nameField = Schema.SObjectType.Car__c.fields.Name;
        System.assert(nameField.isAccessible(), 'User should be able to read the Name field on Car__c');
        System.assert(nameField.isCreateable(), 'User should be able to create the Name field on Car__c');
    }
    
    @isTest
    static void testCarObjectCreate() {
        // Verify CRUD: Create
        if (!Schema.SObjectType.Car__c.isCreateable()) {
            return;
        }
        
        Car__c car = new Car__c(Name = 'Test Car');
        insert car;
        
        // Verify CRUD: Read
        if (Schema.SObjectType.Car__c.isAccessible()) {
            List<Car__c> cars = [SELECT Id, Name FROM Car__c WHERE Id = :car.Id];
            System.assertEquals(1, cars.size(), 'Should have created one Car record');
            System.assertEquals('Test Car', cars[0].Name, 'Car name should match');
        }
        
        // Verify CRUD: Update
        if (Schema.SObjectType.Car__c.isUpdateable()) {
            car.Name = 'Updated Car';
            update car;
            Car__c updatedCar = [SELECT Name FROM Car__c WHERE Id = :car.Id];
            System.assertEquals('Updated Car', updatedCar.Name, 'Car name should be updated');
        }
        
        // Verify CRUD: Delete
        if (Schema.SObjectType.Car__c.isDeletable()) {
            delete car;
            List<Car__c> deletedCars = [SELECT Id FROM Car__c WHERE Id = :car.Id];
            System.assertEquals(0, deletedCars.size(), 'Car record should be deleted');
        }
    }
    
    @isTest
    static void testCarObjectQueryable() {
        // Verify that Car__c is queryable
        List<Car__c> cars = [SELECT Id, Name FROM Car__c LIMIT 1];
        System.assertNotEquals(null, cars, 'Query should return a list (empty is fine)');
    }
}
