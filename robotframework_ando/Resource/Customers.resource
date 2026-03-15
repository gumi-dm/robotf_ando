*** Settings ***
Library    SeleniumLibrary
Library    Collections
Variables    ../Variables/common.py
Variables    ../Variables/customers.py
Resource    ./App.resource


*** Keywords ***
Open Create Modal
    Click Element    //a[text()="Create"]
    Wait Until Element Is Visible    //h6[//span[text()="Create Customer"]]
Add A Customer
    [Arguments]    ${user}
    Input Text     ${cust_txt_first_name}    ${user["first_name"]}
    Input Text     ${cust_txt_last_name}    ${user["last_name"]}
    Input Text     ${cust_txt_email}    ${user["email"]}
    Input Text     ${cust_txt_birthday}    ${user["birthday"]}
    Input Text     ${cust_txt_address}    ${user["address"]["street"]} ${user["address"]["suite"]}
    Input Text     ${cust_txt_city}    ${user["address"]["city"]}
    Input Text     ${cust_txt_stateAbbr}    ${user["address"]["stateAbbr"]}
    Input Text     ${cust_txt_zipcode}    ${user["address"]["zipcode"]}
    Input Text     ${cust_txt_password}    ${user["password"]}
    Input Text     ${cust_txt_confirm_password}    ${user["password"]}
    Click Button    // button[text()="Save"]
    Wait Until Element Is Visible    //div[text()="Customer created"] 
Format Birthday
    [Arguments]    ${date}
    #11/26/2000 != 2000-11-26
    ${formatted}    Evaluate    "/".join("${date}".split("-")[1:]+["${date}".split("-")[0]])
    RETURN    ${formatted}
Verify Customer Entity Details
    [Arguments]    ${user}
    ${locators}    Create List      ${cust_txt_first_name}    ${cust_txt_last_name}    ${cust_txt_email}    ${cust_txt_birthday}    ${cust_txt_address}    ${cust_txt_city}    ${cust_txt_stateAbbr}    ${cust_txt_zipcode}    ${cust_txt_password}   ${cust_txt_confirm_password}
    ${expected_values}    Create List    ${user["first_name"]}    ${user["last_name"]}    ${user["email"]}    ${user["birthday"]}    ${user["address"]["street"]} ${user["address"]["suite"]}     ${user["address"]["city"]}     ${user["address"]["stateAbbr"]}     ${user["address"]["zipcode"]}   ${user["password"]}    ${user["password"]}
    Navigate    Customers
    ${user_row}    Get Customer Row    ${user}
    Wait Until Element Is Visible    (//tbody//tr)[${user_row}]//td[2]     #((//tbody//tr)[1]//td)[2]
    Click Element    (//tbody//tr)[${user_row}]//td[2]
    # Dismiss Alert If Present    
    Wait Until Element Is Visible    ${cust_txt_first_name} 
    FOR    ${i}    ${locator}    IN ENUMERATE   @{locators}
        Mouse Over    ${locator}
        ${value_text}    Get Value     ${locator}
        IF    '${locator}'=='${cust_txt_birthday}'
            ${value_text}    Format Birthday    ${value_text}
            
        END
        Should Be Equal As Strings     ${expected_values[${i}]}    ${value_text}
    END
Get Table Rows
    ${text}     Get Text    ((//tbody//tr)[1]//td[2])
    ${table_rows}    Set Variable    //tbody//tr
    Should Be Equal As Strings    ${text}    ${USERS[0]}["first_name"] ${USERS[0]["last_name"]}
    Wait Until Element Is Visible    ((${table_rows})[1]//td)[2]

Get Customer Row
    [Arguments]    ${user}
    Navigate    Customers
    ${web_elems}    Get WebElements    //tbody//tr
    FOR    ${i}    ${elem}    IN ENUMERATE    @{web_elems}
        ${name}    Get Text    ((//tbody//tr)[${i+1}]//td)[2]
        ${name}    Clean Text    ${name}    1    Name
        # Log To Console    ${i} ${name} ${user['first_name']} ${user['last_name']}
        Return From Keyword If    "${user['first_name']} ${user['last_name']}"=="${name}"  ${i+1}
    END
    RETURN    None
Clean Text
    [Arguments]    ${text}    ${i}    ${type}
    IF    "\\n" in """${text}"""
        IF    "${type}"=="Name"
            ${text}    Evaluate    """${text}""".replace("\\n","")[${i}:]
        ELSE IF    "${type}"=="Segment"
            ${text}    Evaluate    """${text}""".replace("\\n",", ")[${i}:]
        END
    END
    Return From Keyword    ${text}

Clean Amount
    [Arguments]    ${amount}
    IF    "," in """${amount}"""
        ${amount}    Evaluate    """${amount}""".replace(",","")[1:]
    ELSE
        ${amount}    Evaluate    """${amount}""".replace("","")[1:]
    END
    Return From Keyword    ${amount}
    

Verify If Customer Is Added In The Table
    [Arguments]    ${user}
    ${user_row}     Get Customer Row    ${user}
    Should Not Be Equal As Strings    None    ${user_row}

Open Update Modal
    [Arguments]    ${row} 
    Click Element    ((//tbody//tr)[${row}]//td)[2]
    Wait Until Element Is Visible    ${cust_txt_first_name}
Update a Customer 
    [Arguments]    ${user}
    ${locators}    Create List      ${cust_txt_first_name}    ${cust_txt_last_name}    ${cust_txt_email}    ${cust_txt_birthday}    ${cust_txt_address}    ${cust_txt_city}    ${cust_txt_stateAbbr}    ${cust_txt_zipcode}    ${cust_txt_password}   ${cust_txt_confirm_password}
    ${text}    Create List    ${user["first_name"]}    ${user["last_name"]}    ${user["email"]}    ${user["birthday"]}    ${user["address"]["street"]} ${user["address"]["suite"]}     ${user["address"]["city"]}     ${user["address"]["stateAbbr"]}     ${user["address"]["zipcode"]}   ${user["password"]}    ${user["password"]}
    Clear Then Input Text    ${locators}    ${text}

Clear Then Input Text
    [Arguments]    ${locators}    ${text}
    FOR    ${i}    ${locator}    IN ENUMERATE   @{locators}
        IF    """${locator}""" != """${cust_txt_birthday}"""
            
            Press Keys    ${locator}    CTRL+a     BACKSPACE
        END
        Input Text    ${locator}    ${text[${i}]}
    END
    Click Button    // button[text()="Save"]

Get Table Length
    Navigate    Customers
    Wait Until Element Is Visible    //h6[//span[text()="Customers"]]
    sleep     5s
    ${num}    Get Value    //span//div//div[2]//input
    Return From Keyword    ${num}


Get Table Data
    [Arguments]    ${i}
    ${header}    Create List    Name:    Last Seen:    Orders:    Total Spent:    Latest purchase:    News.:    Segments:
    ${len}    Get Length    ${header}
    ${data}    Create Dictionary
    FOR    ${j}    IN RANGE   0    ${len}
        IF    "${header[${j}]}"=="Name:"
            ${value}    Get Text    ((//tbody//tr)[${i}]//td)[${j+2}]  
            ${value}    Clean Text    ${value}     1      Name      
        ELSE IF    "${header[${j}]}"=="News.:"
            ${value}    Get Element Attribute     ((//tbody//tr)[${i}]//td)[${j+2}]//*[name()="svg"]     aria-label
        ELSE IF    "${header[${j}]}"=="Segments:"
            ${web_elems}    Get WebElements    ((//tbody//tr)[${i}]//td)[${j+2}]  
            FOR    ${t}    ${elem}    IN ENUMERATE    @{web_elems}
                ${value}    Get Text    ${elem}            
                ${value}    Clean Text    ${value}    0     Segment
            END
        ELSE
            ${value}    Get Text    ((//tbody//tr)[${i}]//td)[${j+2}] 
        END
        ${len}    Get Length    ${value} 
        IF    ${len}>0
            Set To Dictionary    ${data}    ${header[${j}]}=${value}
        END
    END
    RETURN    ${data}
Print Page
    Navigate    Customers
    Wait Until Element Is Visible    //h6[//span[text()="Customers"]]
    
    ${num}    Get Table Length
    FOR    ${i}    IN RANGE    1    ${${num}+1} 
        Log To Console    \n===== User ${i} =====
        ${data}    Get Table Data    ${i}
       FOR    ${key}    ${value}    IN    &{data}
           Log To Console    ${key} ${value}
        END
    END

Display Users With Spending
    ${num}    Get Table Length
    ${customer_no}   Set Variable    1 
    Log To Console    \n
    FOR    ${i}    IN RANGE    1    ${${num}+1} 
        ${data}    Get Table Data    ${i}
        IF    '${data['Total Spent:']}'!="$0.00"
                Log To Console    ${customer_no}. ${data['Name:']} ${data['Total Spent:']}    
                ${customer_no}    Evaluate    ${customer_no}+${1}
        END
    END
    
Calculate Total Spending
    ${num}    Get Table Length
    ${total_spent}    Set Variable    0
    FOR    ${i}    IN RANGE    1    ${${num}+1} 
       ${data}    Get Table Data    ${i}
       ${value}   Set Variable     ${data['Total Spent:']}
        IF    '${value}'!="$0.00"
                ${value}    Clean Amount    ${value}   
                ${total_spent}    Evaluate    ${total_spent}+${value}
        END
    END
    ${amount}    Evaluate    f'{${total_spent}:,.2f}'
    Log To Console    ========================\nTotal Customer Spending: $${amount}\n========================
    RETURN    ${total_spent}

Validate Total Spending
    [Arguments]    ${total_spent}
    ${amount}    Evaluate    f'{${total_spent}:,.2f}'
    IF    ${total_spent}<3500
        Fail    FAIL: Total spending ($${amount}) is below minimum threshold ($3,500)
    ELSE
        Pass Execution    PASS: Total spending($${amount}) meets minimum threshold ($3,500)
    END
    
    