*** Settings ***
Resource    ../Resource/App.resource
Resource    ../Resource/Customers.resource

Suite Setup    Suite Init

*** Test Cases ***

TEST-1
    [Documentation]    User Should Be Able to Add 5 Customers
    Create Customers
    Verify Customers    0    5
    Sleep     5s

TEST-2
    [Documentation]    User Should Be Able to Update Existing Customers
    Update Customers
    Verify Customers    5    10

TEST-3
    [Documentation]    Log Customer Table Data
    Print Page

TEST-4
    [Documentation]    Analyze User Spending
    Analyze User Spending



*** Keywords ***
Suite Init
    ${users}    Get Users
    Set Suite Variable    ${USERS}    ${users}
    Launch Browser
    Login User
Create Customers
    FOR    ${i}    IN RANGE    0    5
        Navigate    Customers
        Open Create Modal
        Add A Customer    ${USERS}[${i}]
    END
Verify Customers
    [Arguments]    ${start}    ${end}
    FOR    ${i}    IN RANGE   ${start}    ${end}
        Verify If Customer Is Added In The Table    ${USERS[${i}]}
        Verify Customer Entity Details    ${USERS[${i}]}
    END
Update Customers
    FOR    ${i}    IN RANGE   5    10
        Navigate    Customers
        Open Update Modal    ${i+1}
        Update a Customer    ${USERS[${i}]}
    END   
Analyze User Spending
    Display Users With Spending
    ${total_spent}    Calculate Total Spending
    Validate Total Spending    ${total_spent}