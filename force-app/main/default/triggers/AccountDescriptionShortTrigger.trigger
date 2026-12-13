trigger AccountDescriptionShortTrigger on Account (before insert, before update) {
    for (Account acc : Trigger.new) {
        Boolean isInsert = Trigger.isInsert;
        if (isInsert || acc.Description != Trigger.oldMap.get(acc.Id).Description) {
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