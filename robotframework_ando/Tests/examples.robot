*** Settings ***
Library    SeleniumLibrary
Library    Collections

*** Variables ***
${var1}    5

*** Test Cases ***
TEST-00001
    [Documentation]      Test Descriptions
    ${var_1}    Set Variable    16
    ${var_2}    Set Variable    8
    #addition
    ${ans}    Evaluate    ${var_1}+${var_2}
    Log To Console    ${ans}
    Log To Console    ${${var_1}+${var_2}}
    #subtraction
    ${ans}    Evaluate    ${var_1}-${var_2}
    Log To Console    ${ans}
    Log To Console    ${${var_1}-${var_2}}

TEST-00002
    [Documentation]    String Concat
    ${var_1}    Set Variable    ${16}
    ${var_2}    Set Variable    8
    ${var_3}    Set Variable    ABC
    ${var_4}    Set Variable    abc
    ${result}    Evaluate    "${var_1}"+" "+"${var_2}"
    ${result}    Set Variable    ${var_1} ${var_2}
    Log To Console    ${result}
    Log To Console    ${var_1} ${var_2}${SPACE}${var_3}${var_4}
   
TEST-00003
    [Documentation]    List Examples
    #${a}    Set Variable    ['1,''2'] #string pa rin to 
    ${a}    Create List   a    b     c
    Log To Console    ${a}
    Log To Console    ${a[0]}
    Append To List    ${a}    d

TEST-00004
    [Documentation]    Create Dictionary
    ${dict_1}        Create Dictionary    key_1=value1    key_2=value2
    Log To Console    ${dict_1}
    Log To Console    ${dict_1['key_1']}
    Set To Dictionary    ${dict_1}    key_3=value3    key_1=value4
    Log To Console    ${dict_1}

TEST-00005
    [Documentation]    For loop examples
    ${a}    Create List   a    b     c
    FOR    ${item}    IN    @{a}
        Log To Console    ${item}
    END
    FOR    ${item}    IN    d    e    f
        Log To Console      ${item}
    END
    FOR    ${i}    IN RANGE   0    10   #steps
        Log To Console    ${i}
    END
    FOR    ${i}    IN RANGE   11    20   2
        Log To Console    ${i}
    END
    
    ${len}    Get Length    ${a}
    FOR    ${i}    IN RANGE    0    ${len}
        Log To Console    ${a[${i}]}
    END
    FOR    ${i}    ${element}    IN ENUMERATE  @{a}
        Log To Console    ${i+1} - ${element}
    END
    
   ${dict_1}        Create Dictionary    key_1=value1111    key_2=value2222
   FOR    ${key}    IN    @{dict_1.keys()}
       Log To Console    ${key}
   END
   FOR    ${key}    IN    @{dict_1.keys()}
       Log To Console    ${dict_1["${key}"]}
   END
   #nested for loop
   FOR    ${i}    IN    1    2    3
       FOR    ${j}    IN    A    B    C
           Log To Console    ${i} - ${j}
       END
       
   END
   FOR    ${i}    IN RANGE       1    5
       FOR    ${j}    IN    a    b    c
           Log To Console    ${i}:${j}
       END
   END

TEST-00006
    [Documentation]    Assertions
    ${ans}    Evaluate    1+1
    # Should Be Equal    ${ans}    2
    Should Be Equal As Integers    ${ans}    2
    # Should Be Equal As Strings    ${ans}    2
   
TEST-00007
    [Documentation]     If Statements   
    ${ans}    Evaluate    1+1
    IF    ${ans}!=3
        Fail    Failed
    END

TEST-00008
    [Documentation]    Browser
    Open Browser    https://google.com    chrome
    Sleep           5s
    

*** Keywords ***
Log Console
    [Arguments]        ${text}    ${level}=INFO
    Log                ${text}
    Log To Console     \n${text}    


