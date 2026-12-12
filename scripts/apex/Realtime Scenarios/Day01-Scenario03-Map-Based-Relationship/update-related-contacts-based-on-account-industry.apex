
/*
 SCENARIO 3:
 Update related Contacts based on Account Industry
*/

// STEP 1: Create test Account

Account acc = new Account(
    Name = 'Scenario 3 Test Account',
    Industry = 'Other'
);

insert acc;

System.debug('Account Created: ' + acc.Id);


// STEP 2: Create related Contacts

List<Contact> contacts = new List<Contact>();

contacts.add(new Contact(
    FirstName = 'John',
    LastName = 'Technology',
    AccountId = acc.Id
));

contacts.add(new Contact(
    FirstName = 'David',
    LastName = 'Finance',
    AccountId = acc.Id
));

contacts.add(new Contact(
    FirstName = 'Peter',
    LastName = 'Support',
    AccountId = acc.Id
));

insert contacts;

System.debug('Contacts Created: ' + contacts.size());


// STEP 3: Update Account Industry to Technology

acc.Industry = 'Technology';

update acc;

System.debug('Account Industry Updated to Technology');


// STEP 4: Verify Contact Descriptions

List<Contact> updatedContacts = [
    SELECT Id, FirstName, LastName, AccountId, Description
    FROM Contact
    WHERE AccountId = :acc.Id
];

System.debug('----- TECHNOLOGY RESULTS -----');

for (Contact con : updatedContacts) {

    System.debug(
        'Contact: ' + con.FirstName + ' ' + con.LastName +
        ' | Description: ' + con.Description
    );
}


// STEP 5: Change Account Industry to Finance

acc.Industry = 'Finance';

update acc;


// STEP 6: Verify Finance Results

updatedContacts = [
    SELECT Id, FirstName, LastName, Description
    FROM Contact
    WHERE AccountId = :acc.Id
];

System.debug('----- FINANCE RESULTS -----');

for (Contact con : updatedContacts) {

    System.debug(
        'Contact: ' + con.FirstName + ' ' + con.LastName +
        ' | Description: ' + con.Description
    );
}


// STEP 7: Change Account Industry to Other

acc.Industry = 'Other';

update acc;


// STEP 8: Verify Description Cleared

updatedContacts = [
    SELECT Id, FirstName, LastName, Description
    FROM Contact
    WHERE AccountId = :acc.Id
];

System.debug('----- OTHER INDUSTRY RESULTS -----');

for (Contact con : updatedContacts) {

    System.debug(
        'Contact: ' + con.FirstName + ' ' + con.LastName +
        ' | Description: ' + con.Description
    );
}


/***
 * Executing apex script
 * 
 * 
 * 
 * murali@murali salesforce-developer-journey % sf apex run \
  --file scripts/apex/Realtime\ Scenarios/Day03-Map-Based-Relationship/update-related-contacts-based-on-account-industry.apex \                 
  --target-org ApexPracticeOrg
 ›   Warning: @salesforce/cli update available from 2.77.6 to 2.161.16.
Compiled successfully.
Executed successfully.

68.0 APEX_CODE,DEBUG;APEX_PROFILING,INFO
Execute Anonymous: 
Execute Anonymous: /*
Execute Anonymous:  SCENARIO 3:
Execute Anonymous:  Update related Contacts based on Account Industry
Execute Anonymous: 
Execute Anonymous: 
Execute Anonymous: // STEP 1: Create test Account
Execute Anonymous: 
Execute Anonymous: Account acc = new Account(
Execute Anonymous:     Name = 'Scenario 3 Test Account',
Execute Anonymous:     Industry = 'Other'
Execute Anonymous: );
Execute Anonymous: 
Execute Anonymous: insert acc;
Execute Anonymous: 
Execute Anonymous: System.debug('Account Created: ' + acc.Id);
Execute Anonymous: 
Execute Anonymous: 
Execute Anonymous: // STEP 2: Create related Contacts
Execute Anonymous: 
Execute Anonymous: List<Contact> contacts = new List<Contact>();
Execute Anonymous: 
Execute Anonymous: contacts.add(new Contact(
Execute Anonymous:     FirstName = 'John',
Execute Anonymous:     LastName = 'Technology',
Execute Anonymous:     AccountId = acc.Id
Execute Anonymous: ));
Execute Anonymous: 
Execute Anonymous: contacts.add(new Contact(
Execute Anonymous:     FirstName = 'David',
Execute Anonymous:     LastName = 'Finance',
Execute Anonymous:     AccountId = acc.Id
Execute Anonymous: ));
Execute Anonymous: 
Execute Anonymous: contacts.add(new Contact(
Execute Anonymous:     FirstName = 'Peter',
Execute Anonymous:     LastName = 'Support',
Execute Anonymous:     AccountId = acc.Id
Execute Anonymous: ));
Execute Anonymous: 
Execute Anonymous: insert contacts;
Execute Anonymous: 
Execute Anonymous: System.debug('Contacts Created: ' + contacts.size());
Execute Anonymous: 
Execute Anonymous: 
Execute Anonymous: // STEP 3: Update Account Industry to Technology
Execute Anonymous: 
Execute Anonymous: acc.Industry = 'Technology';
Execute Anonymous: 
Execute Anonymous: update acc;
Execute Anonymous: 
Execute Anonymous: System.debug('Account Industry Updated to Technology');
Execute Anonymous: 
Execute Anonymous: 
Execute Anonymous: // STEP 4: Verify Contact Descriptions
Execute Anonymous: 
Execute Anonymous: List<Contact> updatedContacts = [
Execute Anonymous:     SELECT Id, FirstName, LastName, AccountId, Description
Execute Anonymous:     FROM Contact
Execute Anonymous:     WHERE AccountId = :acc.Id
Execute Anonymous: ];
Execute Anonymous: 
Execute Anonymous: System.debug('----- TECHNOLOGY RESULTS -----');
Execute Anonymous: 
Execute Anonymous: for (Contact con : updatedContacts) {
Execute Anonymous: 
Execute Anonymous:     System.debug(
Execute Anonymous:         'Contact: ' + con.FirstName + ' ' + con.LastName +
Execute Anonymous:         ' | Description: ' + con.Description
Execute Anonymous:     );
Execute Anonymous: }
Execute Anonymous: 
Execute Anonymous: 
Execute Anonymous: // STEP 5: Change Account Industry to Finance
Execute Anonymous: 
Execute Anonymous: acc.Industry = 'Finance';
Execute Anonymous: 
Execute Anonymous: update acc;
Execute Anonymous: 
Execute Anonymous: 
Execute Anonymous: // STEP 6: Verify Finance Results
Execute Anonymous: 
Execute Anonymous: updatedContacts = [
Execute Anonymous:     SELECT Id, FirstName, LastName, Description
Execute Anonymous:     FROM Contact
Execute Anonymous:     WHERE AccountId = :acc.Id
Execute Anonymous: ];
Execute Anonymous: 
Execute Anonymous: System.debug('----- FINANCE RESULTS -----');
Execute Anonymous: 
Execute Anonymous: for (Contact con : updatedContacts) {
Execute Anonymous: 
Execute Anonymous:     System.debug(
Execute Anonymous:         'Contact: ' + con.FirstName + ' ' + con.LastName +
Execute Anonymous:         ' | Description: ' + con.Description
Execute Anonymous:     );
Execute Anonymous: }
Execute Anonymous: 
Execute Anonymous: 
Execute Anonymous: // STEP 7: Change Account Industry to Other
Execute Anonymous: 
Execute Anonymous: acc.Industry = 'Other';
Execute Anonymous: 
Execute Anonymous: update acc;
Execute Anonymous: 
Execute Anonymous: 
Execute Anonymous: // STEP 8: Verify Description Cleared
Execute Anonymous: 
Execute Anonymous: updatedContacts = [
Execute Anonymous:     SELECT Id, FirstName, LastName, Description
Execute Anonymous:     FROM Contact
Execute Anonymous:     WHERE AccountId = :acc.Id
Execute Anonymous: ];
Execute Anonymous: 
Execute Anonymous: System.debug('----- OTHER INDUSTRY RESULTS -----');
Execute Anonymous: 
Execute Anonymous: for (Contact con : updatedContacts) {
Execute Anonymous: 
Execute Anonymous:     System.debug(
Execute Anonymous:         'Contact: ' + con.FirstName + ' ' + con.LastName +
Execute Anonymous:         ' | Description: ' + con.Description
Execute Anonymous:     );
Execute Anonymous: }
16:49:40.73 (73913751)|USER_INFO|[EXTERNAL]|005gK00006CfGjv|mbairyone@gmail.com|(GMT-08:00) Pacific Standard Time(America/Los_Angeles)|GMT-08:00
16:49:40.73 (73949652)|EXECUTION_STARTED
16:49:40.73 (73975685)|CODE_UNIT_STARTED|[EXTERNAL]|execute_anonymous_apex
16:49:40.73 (173885408)|CODE_UNIT_STARTED|[EXTERNAL]|01qgK000007LfCD|AccountIndustryTrigger on Account trigger event BeforeInsert|__sfdc_trigger/AccountIndustryTrigger
16:49:40.185 (185011716)|CUMULATIVE_LIMIT_USAGE
16:49:40.185 (185011716)|LIMIT_USAGE_FOR_NS|(default)|
  Number of SOQL queries: 0 out of 100
  Number of query rows: 0 out of 50000
  Number of SOSL queries: 0 out of 20
  Number of DML statements: 1 out of 150
  Number of Publish Immediate DML: 0 out of 150
  Number of DML rows: 1 out of 10000
  Maximum CPU time: 0 out of 10000
  Maximum heap size: 0 out of 10000000
  Number of callouts: 0 out of 100
  Number of Email Invocations: 0 out of 10
  Number of future calls: 0 out of 50
  Number of queueable jobs added to the queue: 0 out of 50
  Number of Mobile Apex push calls: 0 out of 10

16:49:40.185 (185011716)|CUMULATIVE_LIMIT_USAGE_END

16:49:40.73 (185428011)|CODE_UNIT_FINISHED|AccountIndustryTrigger on Account trigger event BeforeInsert|__sfdc_trigger/AccountIndustryTrigger
16:49:40.73 (221994594)|CODE_UNIT_STARTED|[EXTERNAL]|DuplicateDetector
16:49:40.73 (287862110)|CODE_UNIT_FINISHED|DuplicateDetector
16:49:40.73 (325110967)|CODE_UNIT_STARTED|[EXTERNAL]|01qgK000007Po7F|AccountContactTrigger on Account trigger event AfterInsert|__sfdc_trigger/AccountContactTrigger
16:49:40.73 (382350879)|CODE_UNIT_STARTED|[EXTERNAL]|DuplicateDetector
16:49:40.73 (479741439)|CODE_UNIT_FINISHED|DuplicateDetector
16:49:40.527 (527505595)|CUMULATIVE_LIMIT_USAGE
16:49:40.527 (527505595)|LIMIT_USAGE_FOR_NS|(default)|
  Number of SOQL queries: 0 out of 100
  Number of query rows: 0 out of 50000
  Number of SOSL queries: 0 out of 20
  Number of DML statements: 2 out of 150
  Number of Publish Immediate DML: 0 out of 150
  Number of DML rows: 2 out of 10000
  Maximum CPU time: 0 out of 10000
  Maximum heap size: 0 out of 10000000
  Number of callouts: 0 out of 100
  Number of Email Invocations: 0 out of 10
  Number of future calls: 0 out of 50
  Number of queueable jobs added to the queue: 0 out of 50
  Number of Mobile Apex push calls: 0 out of 10

16:49:40.527 (527505595)|CUMULATIVE_LIMIT_USAGE_END

16:49:40.73 (527788946)|CODE_UNIT_FINISHED|AccountContactTrigger on Account trigger event AfterInsert|__sfdc_trigger/AccountContactTrigger
16:49:40.73 (532674617)|CODE_UNIT_STARTED|[EXTERNAL]|01qgK000007S22r|AccountContactQueryTrigger on Account trigger event AfterInsert|__sfdc_trigger/AccountContactQueryTrigger
16:49:40.73 (557109008)|USER_DEBUG|[27]|DEBUG|Contact Name: Scenario 3 Test Account
16:49:40.73 (557219165)|USER_DEBUG|[28]|DEBUG|Related Account ID: 001gK00001yv3nhQAA
16:49:40.73 (557309453)|USER_DEBUG|[31]|DEBUG|Total Accounts processed: 1
16:49:40.73 (557336220)|USER_DEBUG|[32]|DEBUG|Total Contacts retrieved: 1
16:49:40.557 (557365800)|CUMULATIVE_LIMIT_USAGE
16:49:40.557 (557365800)|LIMIT_USAGE_FOR_NS|(default)|
  Number of SOQL queries: 1 out of 100
  Number of query rows: 1 out of 50000
  Number of SOSL queries: 0 out of 20
  Number of DML statements: 2 out of 150
  Number of Publish Immediate DML: 0 out of 150
  Number of DML rows: 2 out of 10000
  Maximum CPU time: 0 out of 10000
  Maximum heap size: 0 out of 10000000
  Number of callouts: 0 out of 100
  Number of Email Invocations: 0 out of 10
  Number of future calls: 0 out of 50
  Number of queueable jobs added to the queue: 0 out of 50
  Number of Mobile Apex push calls: 0 out of 10

16:49:40.557 (557365800)|CUMULATIVE_LIMIT_USAGE_END

16:49:40.73 (557667822)|CODE_UNIT_FINISHED|AccountContactQueryTrigger on Account trigger event AfterInsert|__sfdc_trigger/AccountContactQueryTrigger
16:49:40.73 (569695945)|USER_DEBUG|[16]|DEBUG|Account Created: 001gK00001yv3nhQAA
16:49:40.73 (575958178)|CODE_UNIT_STARTED|[EXTERNAL]|DuplicateDetector
16:49:40.73 (630564201)|CODE_UNIT_FINISHED|DuplicateDetector
16:49:40.73 (663188334)|USER_DEBUG|[43]|DEBUG|Contacts Created: 3
16:49:40.73 (669877168)|CODE_UNIT_STARTED|[EXTERNAL]|01qgK000007LfCD|AccountIndustryTrigger on Account trigger event BeforeUpdate|__sfdc_trigger/AccountIndustryTrigger
16:49:40.671 (671882319)|CUMULATIVE_LIMIT_USAGE
16:49:40.671 (671882319)|LIMIT_USAGE_FOR_NS|(default)|
  Number of SOQL queries: 1 out of 100
  Number of query rows: 1 out of 50000
  Number of SOSL queries: 0 out of 20
  Number of DML statements: 4 out of 150
  Number of Publish Immediate DML: 0 out of 150
  Number of DML rows: 6 out of 10000
  Maximum CPU time: 0 out of 10000
  Maximum heap size: 0 out of 10000000
  Number of callouts: 0 out of 100
  Number of Email Invocations: 0 out of 10
  Number of future calls: 0 out of 50
  Number of queueable jobs added to the queue: 0 out of 50
  Number of Mobile Apex push calls: 0 out of 10

16:49:40.671 (671882319)|CUMULATIVE_LIMIT_USAGE_END

16:49:40.73 (677776390)|CODE_UNIT_FINISHED|AccountIndustryTrigger on Account trigger event BeforeUpdate|__sfdc_trigger/AccountIndustryTrigger
16:49:40.73 (679191262)|CODE_UNIT_STARTED|[EXTERNAL]|DuplicateDetector
16:49:40.73 (679310673)|CODE_UNIT_FINISHED|DuplicateDetector
16:49:40.73 (836462732)|CODE_UNIT_STARTED|[EXTERNAL]|01qgK000007S9Fd|AccountContactUpdateTrigger on Account trigger event AfterUpdate|__sfdc_trigger/AccountContactUpdateTrigger
16:49:40.73 (876674372)|CODE_UNIT_STARTED|[EXTERNAL]|DuplicateDetector
16:49:40.73 (876818186)|CODE_UNIT_FINISHED|DuplicateDetector
16:49:40.895 (895154444)|CUMULATIVE_LIMIT_USAGE
16:49:40.895 (895154444)|LIMIT_USAGE_FOR_NS|(default)|
  Number of SOQL queries: 2 out of 100
  Number of query rows: 5 out of 50000
  Number of SOSL queries: 0 out of 20
  Number of DML statements: 5 out of 150
  Number of Publish Immediate DML: 0 out of 150
  Number of DML rows: 10 out of 10000
  Maximum CPU time: 0 out of 10000
  Maximum heap size: 0 out of 10000000
  Number of callouts: 0 out of 100
  Number of Email Invocations: 0 out of 10
  Number of future calls: 0 out of 50
  Number of queueable jobs added to the queue: 0 out of 50
  Number of Mobile Apex push calls: 0 out of 10

16:49:40.895 (895154444)|CUMULATIVE_LIMIT_USAGE_END

16:49:40.73 (895372227)|CODE_UNIT_FINISHED|AccountContactUpdateTrigger on Account trigger event AfterUpdate|__sfdc_trigger/AccountContactUpdateTrigger
16:49:40.73 (897134774)|USER_DEBUG|[52]|DEBUG|Account Industry Updated to Technology
16:49:40.73 (908557117)|USER_DEBUG|[63]|DEBUG|----- TECHNOLOGY RESULTS -----
16:49:40.73 (908712710)|USER_DEBUG|[67]|DEBUG|Contact: null Scenario 3 Test Account &#124; Description: Technology Customer
16:49:40.73 (908884976)|USER_DEBUG|[67]|DEBUG|Contact: John Technology &#124; Description: Technology Customer
16:49:40.73 (908897275)|USER_DEBUG|[67]|DEBUG|Contact: David Finance &#124; Description: Technology Customer
16:49:40.73 (908906828)|USER_DEBUG|[67]|DEBUG|Contact: Peter Support &#124; Description: Technology Customer
16:49:40.73 (914884283)|CODE_UNIT_STARTED|[EXTERNAL]|01qgK000007LfCD|AccountIndustryTrigger on Account trigger event BeforeUpdate|__sfdc_trigger/AccountIndustryTrigger
16:49:40.915 (915217341)|CUMULATIVE_LIMIT_USAGE
16:49:40.915 (915217341)|LIMIT_USAGE_FOR_NS|(default)|
  Number of SOQL queries: 3 out of 100
  Number of query rows: 9 out of 50000
  Number of SOSL queries: 0 out of 20
  Number of DML statements: 6 out of 150
  Number of Publish Immediate DML: 0 out of 150
  Number of DML rows: 11 out of 10000
  Maximum CPU time: 160 out of 10000
  Maximum heap size: 0 out of 10000000
  Number of callouts: 0 out of 100
  Number of Email Invocations: 0 out of 10
  Number of future calls: 0 out of 50
  Number of queueable jobs added to the queue: 0 out of 50
  Number of Mobile Apex push calls: 0 out of 10

16:49:40.915 (915217341)|CUMULATIVE_LIMIT_USAGE_END

16:49:40.73 (915410853)|CODE_UNIT_FINISHED|AccountIndustryTrigger on Account trigger event BeforeUpdate|__sfdc_trigger/AccountIndustryTrigger
16:49:40.73 (915989317)|CODE_UNIT_STARTED|[EXTERNAL]|DuplicateDetector
16:49:40.73 (916106247)|CODE_UNIT_FINISHED|DuplicateDetector
16:49:40.73 (924487995)|CODE_UNIT_STARTED|[EXTERNAL]|01qgK000007S9Fd|AccountContactUpdateTrigger on Account trigger event AfterUpdate|__sfdc_trigger/AccountContactUpdateTrigger
16:49:40.73 (944777206)|CODE_UNIT_STARTED|[EXTERNAL]|DuplicateDetector
16:49:40.73 (944915445)|CODE_UNIT_FINISHED|DuplicateDetector
16:49:40.959 (959759929)|CUMULATIVE_LIMIT_USAGE
16:49:40.959 (959759929)|LIMIT_USAGE_FOR_NS|(default)|
  Number of SOQL queries: 4 out of 100
  Number of query rows: 13 out of 50000
  Number of SOSL queries: 0 out of 20
  Number of DML statements: 7 out of 150
  Number of Publish Immediate DML: 0 out of 150
  Number of DML rows: 15 out of 10000
  Maximum CPU time: 160 out of 10000
  Maximum heap size: 0 out of 10000000
  Number of callouts: 0 out of 100
  Number of Email Invocations: 0 out of 10
  Number of future calls: 0 out of 50
  Number of queueable jobs added to the queue: 0 out of 50
  Number of Mobile Apex push calls: 0 out of 10

16:49:40.959 (959759929)|CUMULATIVE_LIMIT_USAGE_END

16:49:40.73 (960069722)|CODE_UNIT_FINISHED|AccountContactUpdateTrigger on Account trigger event AfterUpdate|__sfdc_trigger/AccountContactUpdateTrigger
16:49:40.73 (971847678)|USER_DEBUG|[89]|DEBUG|----- FINANCE RESULTS -----
16:49:40.73 (971965196)|USER_DEBUG|[93]|DEBUG|Contact: null Scenario 3 Test Account &#124; Description: Finance Customer
16:49:40.73 (971984171)|USER_DEBUG|[93]|DEBUG|Contact: John Technology &#124; Description: Finance Customer
16:49:40.73 (971997163)|USER_DEBUG|[93]|DEBUG|Contact: David Finance &#124; Description: Finance Customer
16:49:40.73 (972009200)|USER_DEBUG|[93]|DEBUG|Contact: Peter Support &#124; Description: Finance Customer
16:49:40.73 (977725272)|CODE_UNIT_STARTED|[EXTERNAL]|01qgK000007LfCD|AccountIndustryTrigger on Account trigger event BeforeUpdate|__sfdc_trigger/AccountIndustryTrigger
16:49:40.978 (978044944)|CUMULATIVE_LIMIT_USAGE
16:49:40.978 (978044944)|LIMIT_USAGE_FOR_NS|(default)|
  Number of SOQL queries: 5 out of 100
  Number of query rows: 17 out of 50000
  Number of SOSL queries: 0 out of 20
  Number of DML statements: 8 out of 150
  Number of Publish Immediate DML: 0 out of 150
  Number of DML rows: 16 out of 10000
  Maximum CPU time: 160 out of 10000
  Maximum heap size: 0 out of 10000000
  Number of callouts: 0 out of 100
  Number of Email Invocations: 0 out of 10
  Number of future calls: 0 out of 50
  Number of queueable jobs added to the queue: 0 out of 50
  Number of Mobile Apex push calls: 0 out of 10

16:49:40.978 (978044944)|CUMULATIVE_LIMIT_USAGE_END

16:49:40.73 (978261961)|CODE_UNIT_FINISHED|AccountIndustryTrigger on Account trigger event BeforeUpdate|__sfdc_trigger/AccountIndustryTrigger
16:49:40.73 (978958033)|CODE_UNIT_STARTED|[EXTERNAL]|DuplicateDetector
16:49:40.73 (979056284)|CODE_UNIT_FINISHED|DuplicateDetector
16:49:40.73 (988862955)|CODE_UNIT_STARTED|[EXTERNAL]|01qgK000007S9Fd|AccountContactUpdateTrigger on Account trigger event AfterUpdate|__sfdc_trigger/AccountContactUpdateTrigger
16:49:40.73 (1012041237)|CODE_UNIT_STARTED|[EXTERNAL]|DuplicateDetector
16:49:40.73 (1012175528)|CODE_UNIT_FINISHED|DuplicateDetector
16:49:41.29 (1029849885)|CUMULATIVE_LIMIT_USAGE
16:49:41.29 (1029849885)|LIMIT_USAGE_FOR_NS|(default)|
  Number of SOQL queries: 6 out of 100
  Number of query rows: 21 out of 50000
  Number of SOSL queries: 0 out of 20
  Number of DML statements: 9 out of 150
  Number of Publish Immediate DML: 0 out of 150
  Number of DML rows: 20 out of 10000
  Maximum CPU time: 160 out of 10000
  Maximum heap size: 0 out of 10000000
  Number of callouts: 0 out of 100
  Number of Email Invocations: 0 out of 10
  Number of future calls: 0 out of 50
  Number of queueable jobs added to the queue: 0 out of 50
  Number of Mobile Apex push calls: 0 out of 10

16:49:41.29 (1029849885)|CUMULATIVE_LIMIT_USAGE_END

16:49:40.73 (1030076246)|CODE_UNIT_FINISHED|AccountContactUpdateTrigger on Account trigger event AfterUpdate|__sfdc_trigger/AccountContactUpdateTrigger
16:49:40.73 (1042797452)|USER_DEBUG|[115]|DEBUG|----- OTHER INDUSTRY RESULTS -----
16:49:40.73 (1042950791)|USER_DEBUG|[119]|DEBUG|Contact: null Scenario 3 Test Account &#124; Description: null
16:49:40.73 (1042979688)|USER_DEBUG|[119]|DEBUG|Contact: John Technology &#124; Description: null
16:49:40.73 (1042998448)|USER_DEBUG|[119]|DEBUG|Contact: David Finance &#124; Description: null
16:49:40.73 (1043015415)|USER_DEBUG|[119]|DEBUG|Contact: Peter Support &#124; Description: null
16:49:41.101 (1101796029)|CODE_UNIT_STARTED|[EXTERNAL]|DuplicateDetector
16:49:41.101 (1116273269)|CODE_UNIT_FINISHED|DuplicateDetector
16:49:41.101 (1116459058)|CODE_UNIT_STARTED|[EXTERNAL]|DuplicateDetector
16:49:41.101 (1131326635)|CODE_UNIT_FINISHED|DuplicateDetector
16:49:41.101 (1131469706)|CODE_UNIT_STARTED|[EXTERNAL]|DuplicateDetector
16:49:41.101 (1142388994)|CODE_UNIT_FINISHED|DuplicateDetector
16:49:41.101 (1142579306)|CODE_UNIT_STARTED|[EXTERNAL]|DuplicateDetector
16:49:41.101 (1156118431)|CODE_UNIT_FINISHED|DuplicateDetector
16:49:41.156 (1156345412)|CUMULATIVE_LIMIT_USAGE
16:49:41.156 (1156345412)|LIMIT_USAGE_FOR_NS|(default)|
  Number of SOQL queries: 7 out of 100
  Number of query rows: 25 out of 50000
  Number of SOSL queries: 0 out of 20
  Number of DML statements: 9 out of 150
  Number of Publish Immediate DML: 0 out of 150
  Number of DML rows: 20 out of 10000
  Maximum CPU time: 160 out of 10000
  Maximum heap size: 0 out of 10000000
  Number of callouts: 0 out of 100
  Number of Email Invocations: 0 out of 10
  Number of future calls: 0 out of 50
  Number of queueable jobs added to the queue: 0 out of 50
  Number of Mobile Apex push calls: 0 out of 10

16:49:41.156 (1156345412)|CUMULATIVE_LIMIT_USAGE_END

16:49:41.101 (1156467100)|CODE_UNIT_FINISHED|execute_anonymous_apex
16:49:41.101 (1156481055)|EXECUTION_FINISHED
 */