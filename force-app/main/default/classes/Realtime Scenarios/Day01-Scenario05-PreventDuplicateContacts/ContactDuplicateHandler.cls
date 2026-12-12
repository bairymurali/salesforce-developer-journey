public with sharing class ContactDuplicateHandler {
    
    public static void preventDuplicates(List<Contact> newContacts){

        // STEP 1: Store incoming Email + Account combinations
        Set<String> incomingKeys = new Set<String>();

        // STEP 2: Track duplicate keys within incoming batch
        Set<String> duplicateKeys = new Set<String>();

        for(Contact con : newContacts){
            
            if(String.isBlank(con.Email) || con.AccountId == null){
                continue;
            }

            String key = con.AccountId + '|' + con.Email.trim().toLowerCase();

            if(incomingKeys.contains(key)){
                duplicateKeys.add(key);
            }else {
                incomingKeys.add(key);
            }
        }

        // STEP 3: Collect Account IDs and Emails
        Set<Id> accountIds = new Set<Id>();
        Set<String> emails = new Set<String>();

        for (Contact con : newContacts) {

            if (con.Email != null && con.AccountId != null) {
                accountIds.add(con.AccountId);
                emails.add(con.Email.trim().toLowerCase());
            }
        }

        // STEP 4: Query existing Contacts
        Map<String, Id> existingContactMap =
            new Map<String, Id>();

        if (!accountIds.isEmpty() && !emails.isEmpty()) {

            List<Contact> existingContacts = [
                SELECT Id, Email, AccountId
                FROM Contact
                WHERE AccountId IN :accountIds
                AND Email IN :emails
            ];

            for (Contact existingCon : existingContacts) {

                String existingKey =
                    existingCon.AccountId + '|' +
                    existingCon.Email.trim().toLowerCase();

                existingContactMap.put(
                    existingKey,
                    existingCon.Id
                );
            }
        }

        // STEP 5: Validate incoming Contacts
        for (Contact con : newContacts) {

            if (String.isBlank(con.Email) ||
                con.AccountId == null) {
                continue;
            }

            String key = con.AccountId + '|' +
                         con.Email.trim().toLowerCase();

            if (duplicateKeys.contains(key)) {

                con.addError(
                    'Duplicate Contact found in the incoming batch.'
                );
            }
            else if (existingContactMap.containsKey(key)) {

                con.addError(
                    'A Contact with this Email already exists ' +
                    'under this Account.'
                );
            }
        }
    }
}

/**
 * Deploy
 * 
 * 
 * sf project deploy start \
--source-dir "force-app/main/default/classes/Realtime Scenarios/Day01-Scenario05-PreventDuplicateContacts/ContactDuplicateHandler.cls" \
--target-org ApexPracticeOrg
 */

 