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
global class FieldSetPicklistDesign extends VisualEditor.DynamicPickList {
	
    global override VisualEditor.DataRow getDefaultValue(){
        VisualEditor.DataRow defaultValue = new VisualEditor.DataRow('Selected Account Fields', 'Selected_Account_Fields', true); 
        System.debug('defaultValue: ' + defaultValue);
        return defaultValue;
    }
    global override VisualEditor.DynamicPickListRows getValues() {
        
        VisualEditor.DynamicPickListRows  myValues = new VisualEditor.DynamicPickListRows();
        
        Map<String, Schema.FieldSet> FsMap = Schema.SObjectType.Account.fieldSets.getMap();
        for (String key : FsMap.keySet()) {
            // The "key" variable is also available inside the loop
            Schema.FieldSet fs = FsMap.get(key);
            String fsAPINamespace = fs.getNamespace();
            System.debug('fsAPINamespace: ' +fsAPINamespace);
            String fsAPI = fs.getName();
            System.debug('fsAPI: ' +fsAPI);
            String fsLabel = fs.getLabel();
            System.debug('fsLabel: ' +fsLabel);
            if(fsAPINamespace != null){
                fsAPI = fsAPINamespace+'__'+fsAPI;
            }
            System.debug('fsAPI: ' +fsAPI);
            VisualEditor.DataRow val = new VisualEditor.DataRow(fsLabel, fsAPI);
            myValues.addRow(val);
        }
        return myValues;
    }
    
}