@isTest
private class PetObjectTest {

    @isTest
    static void testPetObjectCRUD() {
        // Verify CRUD permissions on pet__c
        Schema.DescribeSObjectResult petDescribe = Schema.SObjectType.pet__c;

        System.assert(petDescribe.isCreateable(), 'User should be able to create pet__c records');
        System.assert(petDescribe.isAccessible(), 'User should be able to read pet__c records');
        System.assert(petDescribe.isUpdateable(), 'User should be able to update pet__c records');
        System.assert(petDescribe.isDeletable(), 'User should be able to delete pet__c records');
    }

    @isTest
    static void testPetObjectFLS() {
        // Verify FLS on the Name field of pet__c
        Schema.DescribeFieldResult nameField = Schema.SObjectType.pet__c.fields.Name;

        System.assert(nameField.isCreateable(), 'Name field should be createable');
        System.assert(nameField.isAccessible(), 'Name field should be accessible');
        System.assert(nameField.isUpdateable(), 'Name field should be updateable');
    }

    @isTest
    static void testPetObjectCreateAndQuery() {
        // Check CRUD before DML
        if (!Schema.SObjectType.pet__c.isCreateable()) {
            return;
        }

        Test.startTest();
        pet__c petRecord = new pet__c(Name = 'Test Pet');
        insert petRecord;
        Test.stopTest();

        List<pet__c> pets = [SELECT Id, Name FROM pet__c WHERE Id = :petRecord.Id];
        System.assertEquals(1, pets.size(), 'One pet record should be found');
        System.assertEquals('Test Pet', pets[0].Name, 'Pet name should match');
    }
}