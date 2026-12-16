trigger AccountTrigger on Account (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        AccountTriggerHandler.makeDescriptionShort(Trigger.isInsert, Trigger.new, Trigger.oldMap);
    }
}