public with sharing class Day07DML {
    public static void insertAccount(){
        Account account = new Account();
        account.Name = 'MBairy One Two';
        account.Industry = 'Technology';

        insert account;

        System.debug('Created Account ID: ' + account.Id);
    }

    
    public static void insertContact() {

        // Step 1: Create a Contact object
        Contact contact = new Contact();

        // Step 2: Assign Contact field values
        contact.FirstName = 'Murali';
        contact.LastName = 'BairyOne';
        contact.Email = 'murali.bairyone@example.com';

        // Step 3: Insert Contact into Salesforce
        insert contact;

        // Step 4: Display the newly created Contact ID
        System.debug('Created Contact ID: ' + contact.Id);
    }

    public static void updateAccount(){
        Account account = new Account();

        account.Name = 'MBairy Account 22';
        insert account;

        account.Industry = 'Banking';

        update account;

        System.debug('Updated Acocunt ID: ' + account.Id + ', Name');

        System.debug('Updated Acocunt ID: ' + account.Id + ', Industry: ' + account.Industry);
    }

    public static void updateContact(){
        Contact contact = new Contact();

        contact.FirstName = 'Priya';
        contact.LastName = 'Reddy ';
        contact.Email = 'priya@example.com';

        insert contact;

        System.debug('Updated Contact ID: ' + contact.Id + ', First Nem');

        contact.Email = 'priya.reddy@example.com';

        update contact;

        System.debug('Updated Contact ID: ' + contact.Id + ', Email: ' + contact.Email);    
    }


    public static void updateContact2() {

        // Step 1: Create Contact object
        Contact contact = new Contact();

        // Step 2: Assign field values
        contact.FirstName = 'John';
        contact.LastName = 'Doe';
        contact.Email = 'john.doe@example.com';

        // Step 3: Insert Contact
        insert contact;

        // Step 4: Change Email
        contact.Email = 'john.doe.updated@example.com';

        // Step 5: Update Contact
        update contact; 

        // Step 6: Display Con  tact ID and updated Email
        System.debug('Updated Contact ID: ' + contact.Id + ', Email: ' + contact.Email);
    }

    public static void deleteContact(){
        // Step: 1 Create Contact
        Contact contact = new Contact();
        contact.FirstName = 'Test';
        contact.LastName = 'Delete';
        contact.Email = 'test.delete@example.com';

        // Step 2: Insert Contact
        insert contact;
        
        System.debug('Contact inserted: ' + contact.Id);

        delete contact;

        System.debug('Contact deleted: ' + contact.Id);
    }

    public static void deleteContactMurali(){
        Contact contactRecord = new Contact();
        contactRecord.FirstName = 'Murali';
        contactRecord.LastName = 'Bairy';
        contactRecord.Email = 'mbairyone@gmail.com';

        insert contactRecord;

        Id contactId = contactRecord.Id;

        System.debug('Contact Inserted: '+ contactId);

        delete contactRecord;

        System.debug('Contact deleted: ' + contactId);

    }

    public static void upsertAccount(){
        Account accountRecord = new Account();
        accountRecord.Name = 'Murali Manufacturing';
        accountRecord.Industry = 'Manufacturing';

        upsert accountRecord;

        System.debug('ManufacturingAccount upserted: ' + accountRecord.Id);
    }

    public static void upsertAccountExisting(){
        Account accountRecord = [
            SELECT Id, Name, Industry FROM Account WHERE Name = 'Murali Manufacturing' LIMIT 1
        ];

        accountRecord.Industry = 'Shipping';
        upsert accountRecord;
    }

    public static void upsertAccountUsingExternalId() {

        Account accountRecord = new Account();

        accountRecord.Name = 'Murali Textiles';
        accountRecord.Industry = 'Other';
        accountRecord.External_Id__c = 'EXT12345';

        upsert accountRecord External_Id__c;

        System.debug('Account ID: ' + accountRecord.Id);
        System.debug('External ID: ' + accountRecord.External_Id__c);
    }

    public static void upsertAccountUsingExternalId2(){

        Account accountRecord = new Account();

        accountRecord.Name = 'Murali Textiles';
        accountRecord.Industry = 'Banking';
        accountRecord.External_Id__c = 'EXT12345';

        upsert accountRecord External_Id__c;

        System.debug('Account ID: ' + accountRecord.Id);
        System.debug('Account Name: ' + accountRecord.Name);
        System.debug('Industry: ' + accountRecord.Industry);
    }

    public static void databaseInsertPartialSuccess(){
        // Step1: Create Account List
        List<Account> accountList = new List<Account>();

        // Step 2: Create first Account
        Account accountRecord1 = new Account();
        accountRecord1.Name = 'Murali Account 1';
        accountList.add(accountRecord1);

        // Step 3: Create second Account (intentionally invalid)
        Account accountRecord2 = new Account();
        accountList.add(accountRecord2);

        // Step 4: Create third Account
        Account accountRecord3 = new Account();
        accountRecord3.Name = 'Murali Solutions';
        accountList.add(accountRecord3);

        // Step 5: Database.insert with partial success
        Database.saveResult[] saveResults = Database.insert(accountList, false);

        for(Integer i = 0; i < saveResults.size(); i++){
            if(saveResults[i].isSuccess()){
                System.debug('Insert Account Id: '+ saveResults[i].getId());
            }else{
                for(Database.Error error : saveResults[i].getErrors()){
                    System.debug('Error: ' + error.getMessage());
                }
            }
        }
    }

    public static void databaseInsertPartialSuccessChallenge(){

        List<Account> accountList = new List<Account>();

        // Account 1
        Account accountRecord1 = new Account();
        accountRecord1.Name = 'MBairy One';
        accountRecord1.Industry = 'Technology';
        accountList.add(accountRecord1);

        // Account 2 - Intentionally invalid
        Account accountRecord2 = new Account();
        accountList.add(accountRecord2);

        // Account 3
        Account accountRecord3 = new Account();
        accountRecord3.Name = 'MBairy Three';
        accountRecord3.Industry = 'Manufacturing';
        accountList.add(accountRecord3);

        // Database Insert with Partial Success
        Database.SaveResult[] results =
            Database.insert(accountList, false);

        // Process Results
        for(Integer i = 0; i < results.size(); i++){

            if(results[i].isSuccess()){

                System.debug(
                    'Inserted Record ID: ' + results[i].getId()
                );

            }else{

                for(Database.Error error : results[i].getErrors()){

                    System.debug(
                        'DB Error: ' + error.getMessage()
                    );
                }
            }
        }
    }

    public static void databaseUpdatePartialSuccessChallenge() {

        List<Account> accountList = new List<Account>();

        List<Account> existingAccounts = [
            SELECT Id, Name, Industry
            FROM Account
            WHERE Name IN ('MBairy One', 'MBairy Three')
            ORDER BY CreatedDate DESC
        ];

        Set<String> addedNames = new Set<String>();

        for (Account acc : existingAccounts) {

            if (addedNames.contains(acc.Name)) {
                continue;
            }

            if (acc.Name == 'MBairy One') {
                acc.Industry = 'Banking';
            } else if (acc.Name == 'MBairy Three') {
                acc.Industry = 'Manufacturing';
            }

            accountList.add(acc);
            addedNames.add(acc.Name);
        }

        // Intentionally invalid Account (missing ID)
        Account invalidAccount = new Account();
        invalidAccount.Name = 'Invalid Update Account';
        invalidAccount.Industry = 'Technology';

        accountList.add(invalidAccount);

        Database.SaveResult[] results =
            Database.update(accountList, false);

        for (Integer i = 0; i < results.size(); i++) {

            if (results[i].isSuccess()) {
                System.debug('Updated Account ID: ' + results[i].getId());
            } else {
                for (Database.Error err : results[i].getErrors()) {
                    System.debug('Update failed: ' + err.getMessage());
                }
            }
        }
    }

    public static void createAccountsForUpdatePractice() {

        List<Account> accountList = new List<Account>();

        Account account1 = new Account(
            Name = 'MBairy One',
            Industry = 'Technology'
        );

        Account account2 = new Account(
            Name = 'MBairy Three',
            Industry = 'Manufacturing'
        );

        accountList.add(account1);
        accountList.add(account2);

        Database.SaveResult[] results =
            Database.insert(accountList, false);

        for (Database.SaveResult result : results) {

            if (result.isSuccess()) {
                System.debug('Account created: ' + result.getId());
            } else {
                System.debug('Error: ' + result.getErrors()[0].getMessage());
            }
        }
    }

    public static void updateExistingAccount(){
        Account account = [
            Select Id, Name, Industry From Account where Id = '001gK00001vi514QAA' Limit 1
        ];

        account.Industry = 'Agriculture';

        update account;

        System.debug('Updated Account ID: ' + account.Id + ', Industry: ' + account.Industry + 'Account Name: ' + account.Name);

    }

    public static void deleteContactUsingSOQL(){

        Contact contactRecord = new Contact();
        contactRecord.FirstName = 'Day07';
        contactRecord.LastName = 'DeletePractice';
        contactRecord.Email = 'delete.practice@example.com';
        insert contactRecord;

        // Contact contact = [
        //     Select Id, Name, Email From Contact where Name = 'Day07 DeletePractice' Limit 1
        // ];

        Contact contact = [
            SELECT Id, Name, Email FROM Contact WHERE Id = :contactRecord.Id LIMIT 1
        ];
        delete contact;

        System.debug('Deleted Contact ID: ' + contact.Id + ', Name: ' + contact.Name + ', Email: ' + contact.Email);
    }

    public static void upsertAccountUsingExternalId3() {

        // Step 1: Create Account object
        Account accountRecord = new Account();

        // Step 2: Assign Name, Industry and External ID
        accountRecord.Name = 'Day07 Upsert Account';
        accountRecord.Industry = 'Technology';
        accountRecord.External_Id__c = 'DAY07-UPSERT-001';

        // Step 3: Execute UPSERT
        upsert accountRecord External_Id__c;
        System.debug('Upserted Account ID: ' + accountRecord.Id + ', Name: ' + accountRecord.Name + ', Industry: ' + accountRecord.Industry + ', External ID: ' + accountRecord.External_Id__c);

        // Step 4: Store Account ID
        Id originalAccountId = accountRecord.Id;

        // Step 5: Change Name and Industry
        accountRecord.Name = 'Day07 Upsert Account Updated';
        accountRecord.Industry = 'Banking';
        // Step 6: Execute UPSERT again
        upsert accountRecord External_Id__c;
        System.debug('Same Account ID: ' + (originalAccountId == accountRecord.Id));
        // Step 7: Display Account ID and updated values
        System.debug('Upserted Account ID: ' + accountRecord.Id + ', Name: ' + accountRecord.Name + ', Industry: ' + accountRecord.Industry + ', External ID: ' + accountRecord.External_Id__c);
    }

    public static void databaseInsertPartialSuccess2() {

        List<Account> accountList = new List<Account>();

        Account account1 = new Account(Name = 'Day07 Partial Success A', Industry = 'Technology');
        Account account2 = new Account(Name = '', Industry = 'Banking'); // Intentionally invalid
        Account account3 = new Account(Name = 'Day07 Partial Success C', Industry = 'Finance');

        accountList.add(account1);
        accountList.add(account2);
        accountList.add(account3);

        // Insert with partial success
        Database.SaveResult[] results = Database.insert(accountList, false);

        // Evaluate individual results
        for(Integer i = 0; i < results.size(); i++){
            if(results[i].isSuccess()){
                System.debug('Account ' + (i+1) + ' inserted successfully. ID: ' + results[i].getId());
            }else{
                for(Database.Error error : results[i].getErrors()){
                    System.debug('Account ' + (i+1) + ' failed to insert. Error: ' + error.getMessage());
                }
            }
        }
        
    }
}