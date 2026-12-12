public with sharing class AccountContactUpdateHandler {
    public static void updateContactDescriptions(
        List<Account> newAccounts,
        Map<Id, Account> oldMap
    ) {

        // STEP 1: Collect Accounts whose Industry changed
        Map<Id, Account> accountMap = new Map<Id, Account>();

        for (Account acc : newAccounts) {

            Account oldAccount = oldMap.get(acc.Id);

            if (oldAccount.Industry != acc.Industry) {
                accountMap.put(acc.Id, acc);
            }
        }

        // Stop if no Account Industry changes
        if (accountMap.isEmpty()) {
            return;
        }

        // STEP 2: Collect Account IDs
        Set<Id> accountIds = accountMap.keySet();

        // STEP 3: Query related Contacts
        List<Contact> contactList = [
            SELECT Id, LastName, AccountId, Description
            FROM Contact
            WHERE AccountId IN :accountIds
        ];

        // STEP 4: Prepare Contacts for update
        List<Contact> contactsToUpdate = new List<Contact>();

        for (Contact con : contactList) {

            Account parentAccount = accountMap.get(con.AccountId);

            String newDescription;

            if (parentAccount.Industry == 'Technology') {
                newDescription = 'Technology Customer';
            }
            else if (parentAccount.Industry == 'Finance') {
                newDescription = 'Finance Customer';
            }

            // Update only if the description needs changing
            if (newDescription != null &&
                con.Description != newDescription) {

                con.Description = newDescription;
                contactsToUpdate.add(con);
            }

            // Clear a description previously managed by this handler
            // if the Account moves to another Industry.
            else if (newDescription == null &&
                (con.Description == 'Technology Customer' ||
                 con.Description == 'Finance Customer')) {

                con.Description = null;
                contactsToUpdate.add(con);
            }
        }

        // STEP 5: Perform one bulk DML operation
        if (!contactsToUpdate.isEmpty()) {
            update contactsToUpdate;
        }
    }
}

// Deploy

/***
 * 
 * sf project deploy start \
  --source-dir force-app/main/default/classes/Realtime\ Scenarios/Day03-Map-Based-Relationship/AccountContactUpdateHandler.cls \                
  --target-org ApexPracticeOrg
 */

 // Output

 /**
  * 
  sf project deploy start \
  --source-dir force-app/main/default/classes/Realtime\ Scenarios/Day03-Map-Based-Relationship/AccountContactUpdateHandler.cls \                
  --target-org ApexPracticeOrg
 ›   Warning: @salesforce/cli update available from 2.77.6 to 2.161.16.

 ─────────────── Deploying Metadata ───────────────

 Deploying v62.0 metadata to mbairyone@gmail.com using the v68.0 SOAP API.

 ✔ Preparing 268ms
 ✔ Waiting for the org to respond 4.64s
 ✔ Deploying Metadata 948ms
   ▸ Components: 1/1 (100%)
 ◯ Running Tests - Skipped
 ◯ Updating Source Tracking - Skipped
 ✔ Done 0ms

 Status: Succeeded
 Deploy ID: 0AfgK00000dXsXuSAK
 Target Org: mbairyone@gmail.com
 Elapsed Time: 6.03s


Deployed Source
┌─────────┬─────────────────────────────┬───────────┬────────────────────────────────────────────────────────────┐
│ State   │ Name                        │ Type      │ Path                                                       │
├─────────┼─────────────────────────────┼───────────┼────────────────────────────────────────────────────────────┤
│ Created │ AccountContactUpdateHandler │ ApexClass │ force-app/main/default/classes/Realtime Scenarios/Day03-Ma │
│         │                             │           │ p-Based-Relationship/AccountContactUpdateHandler.cls       │
│ Created │ AccountContactUpdateHandler │ ApexClass │ force-app/main/default/classes/Realtime                    │
│         │                             │           │ Scenarios/Day03-Map-Based-Relationship/AccountContactUpdat │
│         │                             │           │ eHandler.cls-meta.xml                                      │
└─────────┴─────────────────────────────┴───────────┴────────────────────────────────────────────────────────────┘

  */