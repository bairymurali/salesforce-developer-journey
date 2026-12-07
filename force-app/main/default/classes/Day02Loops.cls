public with sharing class Day02Loops {

    // Basic version of for loop
    public static void practiceForLoop() {
        for(Integer i = 1; i <= 5; i++) {
            System.debug('Number: ' + i);
        }
    }

    // Calculate annual salary using for loop
    public static void calculateAnnualSalaryUsingLoop(){
        Decimal monthlySalary = 50000;
        Decimal totalSalary = 0;

        for(Integer i = 1; i <= 12; i++){
            totalSalary += monthlySalary;
            System.debug('month ' + i + ': ' + totalSalary);
        }

        System.debug('Annual salary: ' + totalSalary);
    }

    // Identify even and odd numbers from 1 to 20 and print count of evens and odds
    public static void identifyEvenOddNumbers() {

        Integer evenCount = 0;
        Integer oddCount = 0;
        Boolean isOdd = false;

        for(Integer i = 1; i <= 20; i++){
            isOdd = !isOdd;
            if(isOdd){
                System.debug(i + ' is an odd number');
                oddCount++;
            }else{
                System.debug(i + ' is an even number');
                evenCount++;
            }
        }

        System.debug('Even numbers count: ' + evenCount);
        System.debug('Odd numbers count: ' + oddCount);
    }

    // Another way of doing even and odd without using Math.mod() method
    public static void identifyEvenOddNumbersAnotherWay() {

        Integer evenCount = 0;
        Integer oddCount = 0;
        Integer counter = 1;

        for(Integer i = 1; i <= 20; i++){
            if(counter == 2){
                System.debug(i + ' is an even number');
                evenCount++;
                counter = 1;
            }else{
                System.debug(i + ' is an even number');
                oddCount++;
                counter++;
            }
        }

        System.debug('Even numbers count: ' + evenCount);
        System.debug('Odd numbers count: ' + oddCount);

    }

    // Sum of even and odd between 1 and 100 using for loop
    public static void sumOfEvenAndSumOfOdd() {

        Integer counter = 1;
        Integer sumOfEven = 0;
        Integer sumOfOdd = 0;

        for(Integer i = 1; i <= 20; i++){
            if(counter == 2){
                sumOfEven += i;
                counter = 1;
            }else{
                sumOfOdd += i;
                counter++;
            }
        }

        System.debug('Sum of even: ' + sumOfEven);
        System.debug('Sum of odd: ' + sumOfOdd);
    }

    // Identify even and odd using Math.mod() method
    public static void identifyEvenOddNumbersUsingMod() {
       
        // Loop through 1 to 20
        for(Integer i = 1; i <= 20; i++){
            if(Math.mod(i, 2) == 0){
                System.debug(i + ' is an even number');
            }else{
                System.debug(i + ' is an odd number');
            }
        }
    }

    // Multiplication table using for loop
    public static void printMultiplicationTable() {

        Integer numberForMultiplication = 7;

        for(Integer i = 1; i <= 10; i++){
            // 7 * 1 = 7
            System.debug(numberForMultiplication + ' * ' + i + ' = ' + numberForMultiplication * i);
        }
    }

    // Basic nested for loop
    public static void basicNestedForLoop(){
        /**
            i = 1, j = 1
            i = 1, j = 2
            i = 2, j = 1
            i = 2, j = 2
            i = 3, j = 1
            i = 3, j = 2
        */
        for(Integer i = 1; i <= 3; i++){
            for(Integer j = 1; j <= 2; j++){
                System.debug('i = ' + i + ', j = ' + j);
            }
        }
    }

    // Print multiplication tables from 1 to 5
    public static void printMultipleTables(){
        // 5 * 1 = 5
        // 5 * 2 = 10
        for(Integer i = 1; i <= 2; i++){
            for(Integer j = 1; j <= 10; j++){
                System.debug(i + ' * ' + j + ' = ' + i * j);
            }
        }
    }

    // Basic while loop
    public static void basicWhileLoop(){
        // print 1 to 10
        Integer i = 1;
        while(i <= 10){
            System.debug(i);
            i++;
        }
    }

    // Calculate monhtly savings of an employee using while loop
    public static void calculateSavingsGoal() {

        /**
        Month 1: Savings = 5000
        Month 2: Savings = 10000
        Month 3: Savings = 15000
        .
        .
        Month 10: Savings = 50000

        
        */
        
        Integer monthlySavings = 5000;
        Integer savingsGoal = 50000;
        Integer month = 1;
        Integer totalSavings = 0;
        while(totalSavings < savingsGoal){
            totalSavings += monthlySavings;
            System.debug('Month ' + month + ': Savings = ' + totalSavings);
            month++;
        }
    }

    // Basic Do While Loop
    public static void basicDoWhileLoop(){

        /**
        Number: 1
        Number: 2
        Number: 3
        Number: 4
        Number: 5
        */
        Integer numberToLoop = 1;

        do{
            System.debug('Number: '+ numberToLoop);
            numberToLoop++;
        }while(numberToLoop <= 5);
    }

    // Simulate ATM Withdrawals using do while loop
    public static void simulateATMWithdrawals(){

        /**
        Withdrawal 1: Remaining Balance = 6000
        Withdrawal 2: Remaining Balance = 3000
        Withdrawal 3: Remaining Balance = 0
        Total Successful Withdrawals: 3
        Final Account Balance: 0
        */
        Integer accountBalance = 9000;
        Integer withdrawalAmount = 3000;
        Integer withdrawalCount = 0;

        do{
            if(accountBalance < withdrawalAmount){
                System.debug('Insufficient Balance!');
                break;
            }

            withdrawalCount++;
            accountBalance -= withdrawalAmount;
            System.debug('Withdrawal ' + withdrawalCount + ': Remaining Balance = ' + accountBalance);
        }while(accountBalance >= withdrawalAmount);

        System.debug('Total Successful Withdrawals: '+ withdrawalCount);
        System.debug('Final Account Balance: ' + accountBalance);

    }
}