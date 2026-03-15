*** Settings ***
Library    SeleniumLibrary
Library     ../Libraries/CommonLibrary.py
Variables    ../Variables/loginpage.py
Variables    ../Variables/common.py

*** Variables ***
${URL}    https://marmelab.com/react-admin-demo
@{sales_submenu}    Orders    Invoices
@{catalog_submenu}    Posters    Categories
@{customers_submenu}    Customers    Segments
&{MENU}    Sales=${sales_submenu}    Catalog=${catalog_submenu}    Customers=${customers_submenu}
@{USERS}

*** Keywords ***
Launch Browser
    [Arguments]    ${url}=${URL}
    Open Browser    ${url}    chrome    options=add_argument("--start-maximized")
    Wait Until Element Is Visible    ${login_txt_username}    30s
Login User
    [Arguments]    ${text}=mando     ${text2}=pass
    Input Text    ${login_txt_username}    ${text}
    Input Text    ${login_txt_password}    ${text2}
    Capture Page Screenshot
    Click Button    ${login_btn_submit}
    Wait Until Element Is Visible    ${main_content}
Get Parent Menu
    [Arguments]    ${sub_menu}
    FOR    ${key}    IN    @{MENU.keys()}
        # Log To Console    ${key}
        Return From Keyword If    "${sub_menu}" in ${MENU['${key}']}    //li[descendant::p[text()="${key}"]]
    END
    RETURN    ${None}
Navigate
    [Arguments]    ${sub_menu}
    
    ${sub_menu_loc}    Set Variable    //a[descendant::p[text()="${sub_menu}"]]
    ${status}    Run Keyword And Return Status    Element Should Be Visible    ${sub_menu_loc}
    IF  not ${status}
        ${parent_name}    Get Parent Menu    ${sub_menu}    
        Click Element    ${parent_name}
        Wait Until Element Is Visible    ${sub_menu_loc}
    END
    Click Element    //a[descendant::p[text()="${sub_menu}"]]
    # Wait Until Element Is Visible    //h6[//span[text()="${sub_menu}"]]
    Run Keyword If    "${sub_menu}"=="Customers"
    ...    Sleep    2s




