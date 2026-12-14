public with sharing class AccountDescriptionShort {
    public static void getDescriptionShort(Boolean isInsert, List<Account> accounts, Map<Id, Account> oldMap) {
        for (Account acc : accounts) {
            if (isInsert || acc.Description != oldMap.get(acc.Id).Description) {
                if (String.isBlank(acc.Description)) {
                    acc.DescriptionShort__c = null;
                } else if (acc.Description.length() > 100) {
                    acc.DescriptionShort__c = acc.Description.substring(0, 100);
                } else {
                    acc.DescriptionShort__c = acc.Description;
                }
            }
        }
    }
}