@isTest
private class CarObjectTest {

    @isTest
    static void testCarObjectCRUD() {
        // Verify CRUD permissions on Car__c
        Schema.DescribeSObjectResult carDescribe = Schema.SObjectType.Car__c;

        System.assert(carDescribe.isCreateable(), 'User should be able to create Car__c records');
        System.assert(carDescribe.isAccessible(), 'User should be able to read Car__c records');
        System.assert(carDescribe.isUpdateable(), 'User should be able to update Car__c records');
        System.assert(carDescribe.isDeletable(), 'User should be able to delete Car__c records');
    }

    @isTest
    static void testCarNameFieldFLS() {
        // Verify FLS on the Name field of Car__c
        Map<String, Schema.SObjectField> fieldMap = Schema.SObjectType.Car__c.fields.getMap();
        Schema.DescribeFieldResult nameField = fieldMap.get('Name').getDescribe();

        System.assert(nameField != null, 'Name field should exist on Car__c');
        System.assert(nameField.isAccessible(), 'Name field should be readable');
        System.assert(nameField.isCreateable(), 'Name field should be createable');
    }

    @isTest
    static void testCreateCarRecord() {
        // Test creating a Car record (only if CRUD allows)
        Schema.DescribeSObjectResult carDescribe = Schema.SObjectType.Car__c;
        if (!carDescribe.isCreateable()) {
            System.assert(false, 'Car__c is not creatable in this context');
            return;
        }

        Car__c car = new Car__c(Name = 'Test Car');
        insert car;

        List<Car__c> cars = [SELECT Id, Name FROM Car__c WHERE Id = :car.Id];
        System.assertEquals(1, cars.size(), 'Should have created one Car record');
        System.assertEquals('Test Car', cars[0].Name, 'Car name should match');
    }

    @isTest
    static void testUpdateCarRecord() {
        // Test updating a Car record (only if CRUD allows)
        Schema.DescribeSObjectResult carDescribe = Schema.SObjectType.Car__c;
        if (!carDescribe.isCreateable() || !carDescribe.isUpdateable()) {
            System.assert(false, 'Car__c is not creatable/updatable in this context');
            return;
        }

        Car__c car = new Car__c(Name = 'Original Car');
        insert car;

        car.Name = 'Updated Car';
        update car;

        Car__c updatedCar = [SELECT Id, Name FROM Car__c WHERE Id = :car.Id];
        System.assertEquals('Updated Car', updatedCar.Name, 'Car name should be updated');
    }

    @isTest
    static void testDeleteCarRecord() {
        // Test deleting a Car record (only if CRUD allows)
        Schema.DescribeSObjectResult carDescribe = Schema.SObjectType.Car__c;
        if (!carDescribe.isCreateable() || !Schema.SObjectType.Car__c.isDeletable()) {
            System.assert(false, 'Car__c is not creatable/deletable in this context');
            return;
        }

        Car__c car = new Car__c(Name = 'Car to Delete');
        insert car;

        delete car;

        List<Car__c> cars = [SELECT Id FROM Car__c WHERE Id = :car.Id];
        System.assertEquals(0, cars.size(), 'Car record should be deleted');
    }

    @isTest
    static void testQueryCars() {
        // Verify that Car__c is queryable
        Schema.DescribeSObjectResult carDescribe = Schema.SObjectType.Car__c;
        if (!carDescribe.isCreateable() || !carDescribe.isAccessible()) {
            System.assert(false, 'Car__c is not creatable/queryable in this context');
            return;
        }

        Car__c car1 = new Car__c(Name = 'Car One');
        Car__c car2 = new Car__c(Name = 'Car Two');
        insert new List<Car__c>{ car1, car2 };

        List<Car__c> cars = [SELECT Id, Name FROM Car__c ORDER BY Name];
        System.assertEquals(2, cars.size(), 'Should have two Car records');
        System.assertEquals('Car One', cars[0].Name);
        System.assertEquals('Car Two', cars[1].Name);
    }
}
