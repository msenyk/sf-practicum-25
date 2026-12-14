trigger AccountTrigger on Account (before insert, before update) {
    if (Trigger.isBefore) {
        AccountDescriptionShort.getDescriptionShort(Trigger.isInsert, Trigger.new, Trigger.oldMap);
    }
}