public with sharing class Day03Collections {

    /**
        Lists
    */
    public static void listBasics(){
        List<String> employeeNames = new List<String>();
        employeeNames.add('Rahul');
        employeeNames.add('Amit');
        employeeNames.add('Priya');

        System.debug('employeeNames: ' + employeeNames);
    }

    public static void practiceEmployeeList(){
        List<String> employeeNames;
        employeeNames = new List<String>();

        employeeNames.add('Rahul');
        employeeNames.add('Amit');
        employeeNames.add('Priya');
        employeeNames.add('Sneha');

        System.debug('List of employees  ' + employeeNames);
        System.debug('Number of employees in the list: '+ employeeNames.size());
        System.debug('Second employee in the list: '+ employeeNames.get(1));
    }

    public static void practiceEmployeeLoop(){
        List<String> employeeNames;
        employeeNames = new List<String>();

        employeeNames.add('Rahul');
        employeeNames.add('Amit');
        employeeNames.add('Priya');
        employeeNames.add('Sneha');

        for(String employee : employeeNames){
            System.debug(employee);
            if(employee == 'Amit'){
                System.debug(employee + ' is a Salesforce Developer');
            }
        }
    }

    public static void pd1CertificationCheck1(){
        List<Integer> numbers = new List<Integer>{10, 20, 30};

        // Found is printed only once
        for(Integer num :numbers){
            if(num == 20){
                System.debug('Found');
            }
        }
    }

    /**
        Sets
    */

    public static void practiceDepartmentSet(){
        //Unique departments: {Finance, HR, IT, Sales} --> Order is not preserved
        Set<String> departments;
        departments = new Set<String>();

        departments.add('IT');
        departments.add('IT');
        departments.add('Finance');
        departments.add('HR');
        departments.add('Sales');

        System.debug('Unique departments: '+ departments);
    }

    public static void practiceDepartmentOperations(){
        
        //Contains()
        //Remove()
        // Declare a set of strings to hold department names
        Set<String> departments;
        departments = new Set<String>();

        departments.add('IT');
        departments.add('IT');
        departments.add('Finance');
        departments.add('HR');
        departments.add('Sales');

        System.debug('Unique departments: '+ departments);

        if(departments.contains('Finance')){
            System.debug('Finance department exists');
        }else{
            System.debug('Finance department does not exist');
        }

        if(departments.remove('IT')){
            System.debug('IT department has been removed');
        }else{
            System.debug('IT department does not exist');
        }

        System.debug('Remaining number of departments: '+ departments.size());

        System.debug('Remaining departments: ');
        for(String department: departments){
            System.debug(department);
        }
    }
    
    /**
        Maps
     */

     public static void mapBasics(){

        /**
        Employee Map: {101=Amit, 102=Sneha, 103=Raju, 104=Priya, 105=Anitha}
        */
        Map<Integer, String> employeeMap;
        employeeMap = new Map<Integer, String>();

        employeeMap.put(101, 'Amit');
        employeeMap.put(102, 'Sneha');
        employeeMap.put(103, 'Raju');
        employeeMap.put(104, 'Priya');
        employeeMap.put(105, 'Anitha');

        System.debug('Employee Map: '+ employeeMap);

        // Employee with 102 id: Sneha
        System.debug('Employee with 102 id: '+ employeeMap.get(102));
        employeeMap.put(null, 'Shiva');

        // Current employee map: {null=Shiva, 101=Amit, 102=Sneha, 103=Raju, 104=Priya, 105=Anitha}
        System.debug('Current employee map: '+ employeeMap);

        employeeMap.put(null, 'Sena');
        // Shiva is replaced with Sneha
        // Current employee map: {null=Sena, 101=Amit, 102=Sneha, 103=Raju, 104=Priya, 105=Anitha}
        System.debug('Current employee map: '+ employeeMap);

        System.debug('Map size: '+ employeeMap.size());
     }

     public static void practiceEmployeeMap(){

        // Declare a map to hold employee IDs and names
        Map<Integer, String> employeeMap;

        // Initialize the map
        employeeMap = new Map<Integer, String>();

        // Add employee IDs and names to the map
        employeeMap.put(101, 'Rahul');
        employeeMap.put(102, 'Priya');
        employeeMap.put(103, 'Amit');
        employeeMap.put(104, 'Sneha');

        // Print the entire map
        System.debug('Employee Map: ' + employeeMap);
        // Print the total number of employees
        System.debug('Total number of employees: ' + employeeMap.size());
        // Print the name of the employee with ID 103
        System.debug('Employee with ID 103: ' + employeeMap.get(103));

        // Check if an employee with ID 105 exists in the map
        if(employeeMap.containsKey(105)){
            System.debug('Employee with ID 105 exists');
        } else {
            System.debug('Employee with ID 105 does not exist');
        }
     }

     public static void practiceEmployeeMapLoop(){
         // Declare a map to hold employee IDs and names
        Map<Integer, String> employeeMap;

        // Initialize the map
        employeeMap = new Map<Integer, String>();

        // Add employee IDs and names to the map
        employeeMap.put(101, 'Rahul');
        employeeMap.put(102, 'Priya');
        employeeMap.put(103, 'Amit');
        employeeMap.put(104, 'Sneha');

        // Loop through the map and print each employee's ID and name
        System.debug('Employee Details: ');
        for(Integer employeeId:employeeMap.keySet()){

            String employeeName = employeeMap.get(employeeId);
            
            // Print the employee ID and name
            System.debug('Employee ID: ' + employeeId + ', Employee Name: ' + employeeName);
            // Check if the employee ID is 103 and print a special message
            if(employeeId == 103){
                System.debug(employeeName + ' is a Salesforce Developer');
            }
        }
     }

     // Practice with Account Map
     public static void practiceAccountMap(){
        
        // Declare a map to hold Account records with their IDs as keys
        Map<Id, Account>  accountMap;

        // Initialize the map with Account records retrieved from a SOQL query
        accountMap = new Map<Id, Account>([SELECT Id, Name, Industry FROM Account LIMIT 10]);
        
        // Print the total number of accounts retrieved and their details
        System.debug('Total number of accounts retrieved: ' + accountMap.size());

        // Loop through the map and print each account's ID, name, and industry
        System.debug('Account Details: ');
        for(Id accountId : accountMap.keySet()){

            Account acc;
            acc = accountMap.get(accountId);
            // Print the account ID, name, and industry
            System.debug('Account ID: ' + accountId + ', Account Name: ' + acc.Name + ', Industry: ' + acc.Industry);
        }
     }

     // Practice with Contact and Account Collections
     public static void practiceContactAccountCollections(){

        // Retrieve a list of Contact records with non-null Account IDs using a SOQL query
        List<Contact> contacts = [SELECT Id, Name, AccountId FROM Contact WHERE AccountId != null LIMIT 20];

        // Declare a set to hold unique Account IDs associated with the retrieved contacts
        Set<Id> accountIds;
        accountIds = new Set<Id>();

        // Loop through the list of contacts and add their Account IDs to the set
        for(Contact contact : contacts){
            accountIds.add(contact.AccountId);
        }

        // Print the total number of unique Account IDs and their details
        System.debug('Total unique Account IDs: ' + accountIds.size());

        // Declare a map to hold Account records with their IDs as keys
        Map<Id, Account> accountMap;

        // Initialize the map with Account records retrieved from a SOQL query using the unique Account IDs
        accountMap = new Map<Id, Account>([SELECT Id, Name, Industry FROM Account WHERE Id IN : accountIds]);

        // Print the total number of accounts retrieved and their details
        System.debug('Total number of accounts retrieved: ' + accountMap.size());


        /** Below code was replace with the one in the for loop to avoid null pointer exception when account is not found for a contact
        System.debug('Contact Name: ' + contact.Name +
            ', Account Name: ' + accountMap.get(contact.AccountId).Name);
        
        */
        // Loop through the list of contacts and print each contact's name along with their associated account's name
        for(Contact contact : contacts) {
            if(accountMap.containsKey(contact.AccountId)) {
                Account acc;
                acc = accountMap.get(contact.AccountId);

                System.debug('Contact Name: ' + contact.Name +
                    ', Account Name: ' + acc.Name);
                } else {
                    System.debug('Account not found for Contact: ' + contact.Name);
                }
        }
    }

}