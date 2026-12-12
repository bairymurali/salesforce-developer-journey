
public with sharing class AccountContactQueryHandler {

    public static void processAccounts(List<Account> accounts) {

        // Step 1: Collect Account IDs
        Set<Id> accountIds = new Set<Id>();

        for (Account acc : accounts) {
            accountIds.add(acc.Id);
        }

        // Step 2: Exit if no Accounts
        if (accountIds.isEmpty()) {
            return;
        }

        // Step 3: Execute one SOQL query
        List<Contact> contactList = [
            SELECT Id, FirstName, LastName, Email, AccountId
            FROM Contact
            WHERE AccountId IN :accountIds
        ];

        // Step 4: Process retrieved Contacts
        for (Contact con : contactList) {

            System.debug('Contact Name: ' + con.LastName);
            System.debug('Related Account ID: ' + con.AccountId);
        }

        System.debug('Total Accounts processed: ' + accounts.size());
        System.debug('Total Contacts retrieved: ' + contactList.size());
    }
}


// Deploy
/*

sf project deploy start \
  --source-dir force-app/main/default/classes/AccountContactQueryHandler.cls \
  --target-org ApexPracticeOrg
*/

/*

murali@murali salesforce-developer-journey % sf project deploy start \
  --source-dir force-app/main/default/classes/Realtime\ Scenarios/Day01/AccountContactQueryHandler.cls \
  --target-org ApexPracticeOrg
 ›   Warning: @salesforce/cli update available from 2.77.6 to 2.161.16.

 ─────────────── Deploying Metadata ───────────────

 Deploying v62.0 metadata to mbairyone@gmail.com using the v68.0 SOAP API.

 ✔ Preparing 987ms
 ◯ Waiting for the org to respond - Skipped
 ◯ Deploying Metadata - Skipped
 ◯ Running Tests - Skipped
 ◯ Updating Source Tracking - Skipped
 ✔ Done 0ms

 Status: Succeeded
 Deploy ID: 0AfgK00000dXj1XSAS
 Target Org: mbairyone@gmail.com
 Elapsed Time: 1.03s


Deployed Source
┌─────────┬────────────────────────────┬───────────┬─────────────────────────────────────────────────────────────┐
│ State   │ Name                       │ Type      │ Path                                                        │
├─────────┼────────────────────────────┼───────────┼─────────────────────────────────────────────────────────────┤
│ Created │ AccountContactQueryHandler │ ApexClass │ force-app/main/default/classes/Realtime                     │
│         │                            │           │ Scenarios/Day01/AccountContactQueryHandler.cls              │
│ Created │ AccountContactQueryHandler │ ApexClass │ force-app/main/default/classes/Realtime                     │
│         │                            │           │ Scenarios/Day01/AccountContactQueryHandler.cls-meta.xml     │
└─────────┴────────────────────────────┴───────────┴─────────────────────────────────────────────────────────────┘


*/