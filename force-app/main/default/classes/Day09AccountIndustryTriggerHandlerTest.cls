@isTest
public with sharing class Day09AccountIndustryTriggerHandlerTest {

    @isTest
    static void testSingleTechnologyAccountInsert() {
        Account acc = new Account(
            Name = 'Day09 Test Technology',
            Industry = 'Technology'
        );

        Test.startTest();

        insert acc;

        Test.stopTest();

        Account insertedAccount = [
            SELECT Id, Name, Industry, Rating
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals(
            'Hot',
            insertedAccount.Rating,
            'Technology Account should have Hot rating'
        );
    }

    @isTest
    static void testBulkTechnologyAccountInsert() {
        List<Account> accounts = new List<Account>();

        for(Integer i = 1; i <= 200; i++) {
            accounts.add(
                new Account(
                    Name = 'Bulk Test Account ' + i,
                    Industry = 'Technology'
                )
            );
        }   

        Test.startTest();

        insert accounts;

        Test.stopTest();

        List<Account> insertedAccounts = [
            SELECT Id, Name, Industry, Rating
            FROM Account
            WHERE Id IN :accounts
            // behaves like WHERE Id IN ('001AAA', '001BBB', '001CCC')
        ];

        System.assertEquals(200, insertedAccounts.size());

        for(Account acc : insertedAccounts) {
            System.assertEquals(
                'Hot',
                acc.Rating,
                'Every Technology Account should have Hot rating'
            );
        }
    }

    @isTest
    static void testNonTechnologyAccountInsert() {
        Account acc = new Account(
            Name = 'Day09 Finance Account',
            Industry = 'Finance'
        );

        Test.startTest();

        insert acc;

        Test.stopTest();

        Account insertedAccount = [
            SELECT Id, Industry, Rating
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals('Finance', insertedAccount.Industry);

        System.assertEquals(
            null,
            insertedAccount.Rating,
            'Non-Technology Account should not receive Hot rating'
        );
    }

    @isTest
    static void testTechnologyAccountUpdate() {
        Account acc = new Account(
            Name = 'Day09 Test Technology',
            Industry = 'Finance'
        );

        insert acc;

        acc.Industry = 'Technology';

        Test.startTest();

        update acc;

        Test.stopTest();    

        /*
        Remember this distinction for Salesforce interviews:
            - Test.startTest() – Resets governor limits for the test execution section.
            - update acc – Performs DML and fires the trigger.
            - Test.stopTest() – Ends the section and executes eligible asynchronous work.
        */

        Account updatedAccount = [
            SELECT Id, Name, Industry, Rating
            FROM Account
            WHERE Id = :acc.Id
        ];
        
        System.assertEquals('Technology', updatedAccount.Industry);

        System.assertEquals(
            'Hot',
            updatedAccount.Rating,
            'Rating should become Hot when Industry changes to Technology'
            );
    }
}

/** another example of using bind variables with operators
 * 
 * String industryName = 'Technology';

List<Account> results = [
    SELECT Id, Name
    FROM Account
    WHERE Industry = :industryName
];

Remember this for interviews: The colon (:) in SOQL represents an Apex bind variable. 
It allows you to dynamically pass Apex variables and collections into SOQL queries.
 */


 //Deploy
 /*
sf project deploy start \
--source-dir force-app/main/default/classes/Day09AccountIndustryTriggerHandlerTest.cls \
--target-org ApexPracticeOrg
 ›   Warning: @salesforce/cli update available from 2.77.6 to 2.160.6.

 ─────────────── Deploying Metadata ───────────────

 Deploying v62.0 metadata to mbairyone@gmail.com using the v68.0 SOAP API.

 ✔ Preparing 309ms
 ◯ Waiting for the org to respond - Skipped
 ✔ Deploying Metadata 493ms
   ▸ Components: 1/1 (100%)
 ◯ Running Tests - Skipped
 ◯ Updating Source Tracking - Skipped
 ✔ Done 0ms

 Status: Succeeded
 Deploy ID: 0AfgK00000dC9x7SAC
 Target Org: mbairyone@gmail.com
 Elapsed Time: 846ms


Deployed Source
┌─────────┬────────────────────────────────────────┬───────────┬───────────────────────────────────────────────────────────┐
│ State   │ Name                                   │ Type      │ Path                                                      │
├─────────┼────────────────────────────────────────┼───────────┼───────────────────────────────────────────────────────────┤
│ Created │ Day09AccountIndustryTriggerHandlerTest │ ApexClass │ force-app/main/default/classes/Day09AccountIndustryTrigge │
│         │                                        │           │ rHandlerTest.cls                                          │
│ Created │ Day09AccountIndustryTriggerHandlerTest │ ApexClass │ force-app/main/default/classes/Day09AccountIndustryTrigge │
│         │                                        │           │ rHandlerTest.cls-meta.xml                                 │
└─────────┴────────────────────────────────────────┴───────────┴───────────────────────────────────────────────────────────┘

 */

 /* run tests
murali@murali salesforce-developer-journey % sf apex run test \
  --class-names Day09AccountIndustryTriggerHandlerTest \
  --target-org ApexPracticeOrg \
  --result-format human \
  --wait 10
 ›   Warning: @salesforce/cli update available from 2.77.6 to 2.160.6.


=== Test Results
TEST NAME                                                                 OUTCOME  MESSAGE  RUNTIME (MS)
────────────────────────────────────────────────────────────────────────  ───────  ───────  ────────────
Day09AccountIndustryTriggerHandlerTest.testBulkTechnologyAccountInsert    Pass              723         
Day09AccountIndustryTriggerHandlerTest.testNonTechnologyAccountInsert     Pass              59          
Day09AccountIndustryTriggerHandlerTest.testSingleTechnologyAccountInsert  Pass              62          
Day09AccountIndustryTriggerHandlerTest.testTechnologyAccountUpdate        Pass              87          


=== Test Summary
NAME                 VALUE              
───────────────────  ───────────────────
Outcome              Passed             
Tests Ran            4                  
Pass Rate            100%               
Fail Rate            0%                 
Skip Rate            0%                 
Test Run Id          707gK00001COl4u    
Test Setup Time      0 ms               
Test Execution Time  931 ms             
Test Total Time      931 ms             
Org Id               00DgK00000VLzD7UAL 
Username             mbairyone@gmail.com
 */