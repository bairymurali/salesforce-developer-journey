
// Step 1: Prepare 200 Accounts
List<Account> accountList = new List<Account>();

for (Integer i = 1; i <= 200; i++) {

    accountList.add(new Account(
        Name = 'Scenario02 Bulk Account ' + i
    ));
}

// Step 2: Insert Accounts
insert accountList;

// Step 3: Prepare 200 related Contacts
List<Contact> contactList = new List<Contact>();

for (Account acc : accountList) {

    contactList.add(new Contact(
        LastName = 'Scenario02 Contact',
        AccountId = acc.Id
    ));
}

// Step 4: Insert Contacts
insert contactList;

// Step 5: Call the handler
AccountContactQueryHandler.processAccounts(accountList);

// Step 6: Display results
System.debug('Accounts inserted: ' + accountList.size());
System.debug('Contacts inserted: ' + contactList.size());

/*
sf apex run \
  --file scripts/apex/day01Scenario02SOQLBulkification.apex \
  --target-org ApexPracticeOrg
*/
