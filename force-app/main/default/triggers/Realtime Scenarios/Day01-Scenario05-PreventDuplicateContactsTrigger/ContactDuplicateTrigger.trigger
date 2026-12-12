
trigger ContactDuplicateTrigger on Contact (before insert) {

    ContactDuplicateHandler.preventDuplicates(
        Trigger.new
    );

}

/***
 * 
 * Deploy
 * 
 * 
 * sf project deploy start \
--source-dir force-app/main/default/triggers/ContactDuplicateTrigger.trigger \
--target-org ApexPracticeOrg
 */

 