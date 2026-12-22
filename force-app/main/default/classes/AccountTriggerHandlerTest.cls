@isTest
private class AccountTriggerHandlerTest {
    static Id personAccountRecordTypeId = Schema.SObjectType.Account
        .getRecordTypeInfosByDeveloperName()
        .get('PersonAccount')
        .getRecordTypeId();
    @isTest
    static void longDescriptionIsTruncatedInsert() {
        Account acc = new Account(LastName = 'Test', FirstName = 'Test', RecordTypeId = personAccountRecordTypeId, Description = 'a'.repeat(150));
        insert acc;
        System.debug('@@@ ' + acc);
        acc = [SELECT DescriptionShort__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals('a'.repeat(100), acc.DescriptionShort__c);
    }
    @isTest
    static void longDescriptionIsTruncatedUpdate() {
        Account acc = new Account(LastName = 'Test', FirstName = 'Test', RecordTypeId = personAccountRecordTypeId, Description = 'a'.repeat(150));
        insert acc;
        acc.Description = 'b'.repeat(150);
        update acc;
        System.debug('@@@ ' + acc);
        acc = [SELECT DescriptionShort__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals('b'.repeat(100), acc.DescriptionShort__c);
    }
    @IsTest
    static void shortDescriptionIsCopiedInsert () {
        Account acc = new Account(LastName = 'Test', FirstName = 'Test', RecordTypeId = personAccountRecordTypeId, Description = 'Hello');
        insert acc;
        System.debug('@@@ ' + acc);
        acc = [SELECT DescriptionShort__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals('Hello', acc.DescriptionShort__c);
    }
    @IsTest
    static void shortDescriptionIsCopiedUpdate () {
        Account acc = new Account(LastName = 'Test', FirstName = 'Test', RecordTypeId = personAccountRecordTypeId, Description = 'Hello');
        insert acc;
        acc.Description = 'Hi';
        update acc;
        System.debug('@@@ ' + acc);
        acc = [SELECT DescriptionShort__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals('Hi', acc.DescriptionShort__c);
    }
    @IsTest
    static void descriptionLimitReachedInsert() {
        Account acc = new Account(LastName = 'Test', FirstName = 'Test', RecordTypeId = personAccountRecordTypeId, Description = 'a'.repeat(100));
        insert acc;
        System.debug('@@@ ' + acc);
        acc = [SELECT DescriptionShort__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals('a'.repeat(100), acc.DescriptionShort__c);
    }
    @IsTest
    static void descriptionLimitReachedUpdate() {
        Account acc = new Account(LastName = 'Test', FirstName = 'Test', RecordTypeId = personAccountRecordTypeId, Description = 'a'.repeat(100));
        insert acc;
        acc.Description = 'b'.repeat(100);
        update acc;
        System.debug('@@@ ' + acc);
        acc = [SELECT DescriptionShort__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals('b'.repeat(100), acc.DescriptionShort__c);
    }
    @IsTest
    static void nullDescriptionIsHandledInsert() {
        Account acc = new Account(LastName = 'Test', FirstName = 'Test', RecordTypeId = personAccountRecordTypeId);
        insert acc;
        System.debug('@@@ ' + acc);
        acc = [SELECT DescriptionShort__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals(null, acc.DescriptionShort__c);
    }
    @IsTest
    static void nullDescriptionIsHandledUpdate() {
        Account acc = new Account(LastName = 'Test', FirstName = 'Test', RecordTypeId = personAccountRecordTypeId, Description = 'Hello');
        insert acc;
        acc.Description = null;
        update acc;
        System.debug('@@@ ' + acc);
        acc = [SELECT DescriptionShort__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals(null, acc.DescriptionShort__c);
    }
}