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
global class AccountRecordTypes extends VisualEditor.DynamicPickList{
    
	global override VisualEditor.DataRow getDefaultValue(){
        VisualEditor.DataRow defaultValue = new VisualEditor.DataRow('All', 'All', true); 
        System.debug('defaultValue: ' + defaultValue);
        return defaultValue;
    }
    global override VisualEditor.DynamicPickListRows getValues() {
        
        VisualEditor.DynamicPickListRows  myValues = new VisualEditor.DynamicPickListRows();
        
        Schema.DescribeSObjectResult R = Account.SObjectType.getDescribe();
        
        VisualEditor.DataRow defaultValue = new VisualEditor.DataRow('All', 'All', true); 
        System.debug('defaultValue: ' + defaultValue);
        myValues.addRow(defaultValue);
        
        List<Schema.RecordTypeInfo> RT = R.getRecordTypeInfos();
        system.debug('RT: ' + RT);
        for (Schema.RecordTypeInfo theRT : RT) {
            if(!theRT.isMaster()){
                if(theRT.isActive()){
                    String rtName = theRT.getName();
                    System.debug('rtName: ' + rtName);
                    
                    String rtId = theRT.getRecordTypeId();
                    System.debug('rtId: ' + rtId);
                    
                    VisualEditor.DataRow val = new VisualEditor.DataRow(rtName,rtId);
                    myValues.addRow(val);
                }
            }
        }
        return myValues;
    }
}