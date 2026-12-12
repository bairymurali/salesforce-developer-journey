
System.debug('===== SCENARIO 5 START =====');

// STEP 1: Create Accounts

List<Account> accounts = new List<Account>();

accounts.add(new Account(
    Name = 'Scenario 5 - ABC Technologies'
));

accounts.add(new Account(
    Name = 'Scenario 5 - XYZ Finance'
));

insert accounts;

Id accountA = accounts[0].Id;
Id accountB = accounts[1].Id;


// STEP 2: Create an existing Contact

Contact existingContact = new Contact(
    FirstName = 'John',
    LastName = 'Existing',
    Email = 'john@test.com',
    AccountId = accountA
);

insert existingContact;

System.debug('Existing Contact Created: ' + existingContact.Id);


// STEP 3: Prepare incoming Contacts

List<Contact> newContacts = new List<Contact>();

// Test 1: Existing duplicate under Account A
newContacts.add(new Contact(
    FirstName = 'Peter',
    LastName = 'Duplicate',
    Email = 'john@test.com',
    AccountId = accountA
));

// Test 2: New Contact - should succeed
newContacts.add(new Contact(
    FirstName = 'David',
    LastName = 'New',
    Email = 'david@test.com',
    AccountId = accountA
));

// Test 3: Same email, different Account - should succeed
newContacts.add(new Contact(
    FirstName = 'Steve',
    LastName = 'DifferentAccount',
    Email = 'john@test.com',
    AccountId = accountB
));

// Test 4: Duplicate within incoming batch
newContacts.add(new Contact(
    FirstName = 'Mark',
    LastName = 'BatchDuplicateOne',
    Email = 'mark@test.com',
    AccountId = accountA
));

// Test 5: Duplicate within incoming batch
newContacts.add(new Contact(
    FirstName = 'Robert',
    LastName = 'BatchDuplicateTwo',
    Email = 'mark@test.com',
    AccountId = accountA
));


// STEP 4: Perform partial-success insert

Database.SaveResult[] results =
    Database.insert(newContacts, false);


// STEP 5: Display individual results

System.debug('===== INSERT RESULTS =====');

Integer successCount = 0;
Integer failureCount = 0;

for (Integer i = 0; i < results.size(); i++) {

    if (results[i].isSuccess()) {

        successCount++;

        System.debug(
            'SUCCESS: ' +
            newContacts[i].FirstName + ' ' +
            newContacts[i].LastName +
            ' | Contact ID: ' + results[i].getId()
        );

    }
    else {

        failureCount++;

        for (Database.Error err : results[i].getErrors()) {

            System.debug(
                'FAILED: ' +
                newContacts[i].FirstName + ' ' +
                newContacts[i].LastName +
                ' | Error: ' + err.getMessage()
            );
        }
    }
}


// STEP 6: Display summary

System.debug('===== FINAL SUMMARY =====');

System.debug('Total Attempted: ' + results.size());

System.debug('Successful Inserts: ' + successCount);

System.debug('Failed Inserts: ' + failureCount);


// STEP 7: Verify saved Contacts

List<Contact> savedContacts = [
    SELECT Id, FirstName, LastName, Email, AccountId
    FROM Contact
    WHERE AccountId IN :accounts
    ORDER BY CreatedDate
];

System.debug('===== SAVED CONTACTS =====');

for (Contact con : savedContacts) {

    System.debug(
        con.FirstName + ' ' + con.LastName +
        ' | Email: ' + con.Email +
        ' | AccountId: ' + con.AccountId
    );
}

System.debug('===== SCENARIO 5 END =====');
