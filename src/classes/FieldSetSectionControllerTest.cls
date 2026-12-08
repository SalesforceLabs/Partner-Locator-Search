/*
 * Copyright (c) 2025, Salesforce, Inc.
 * SPDX-License-Identifier: Apache-2
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
@isTest(seeAllData=false)
private class FieldSetSectionControllerTest {

    @testSetup
    static void createTestData(){
        
        Account testAccount = new Account();
        testAccount.Name = 'Avengers Corp Test';
        testAccount.AnnualRevenue = 5000000;
        testAccount.Industry = 'Energy';
        testAccount.NumberOfEmployees = 150;
        testAccount.Rating = 'Hot';
        
        insert testAccount;
        System.assert(testAccount.Id != null);
		
        /*
        Case testCase = new Case();
        testCase.Subject = 'FS Case Test';
        testCase.Status = 'Open';
        insert testCase;
        System.assert(testCase.Id != null); */
    }

    @isTest
    private static void testGetOutputFields(){
        Account testAccount = [SELECT Id FROM Account WHERE Name = 'Avengers Corp Test' LIMIT 1];
        
        // Case testCase = [SELECT Id FROM Case WHERE Subject = 'FS Case Test' LIMIT 1];
        
        Test.startTest();
        Field[] sectionFields = FieldSetSectionController.getOutputFields(testAccount.Id, 'partner_locator__Selected_Account_Fields');
        System.assert(sectionFields.size() > 0);
        Test.stopTest();
    }
    
    @isTest
    private static void testGetOutputFields_NegativeScenario(){
        Account testAccount = [SELECT Id FROM Account WHERE Name = 'Avengers Corp Test' LIMIT 1];
        
        // Case testCase = [SELECT Id FROM Case WHERE Subject = 'FS Case Test' LIMIT 1];
        
        Test.startTest();
        Field[] sectionFields = FieldSetSectionController.getOutputFields(testAccount.Id, 'DummyFieldSet');
        System.assert(sectionFields == null);
        Test.stopTest();
    }

}