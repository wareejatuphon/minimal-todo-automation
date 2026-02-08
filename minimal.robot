*** Settings ***
Library         AppiumLibrary
Suite Setup     Open Minimal App
Suite Teardown  Close Application
Test Setup      Wait Until App Ready


*** Variables ***
# Appium / Device
${REMOTE_URL}        http://127.0.0.1:4723
${PLATFORM_NAME}     Android
${AUTOMATION_NAME}   UiAutomator2
${DEVICE_NAME}       emulator-5554

# App
${APP_PACKAGE}       com.avjindersinghsekhon.minimaltodo
${APP_ACTIVITY}      com.example.avjindersinghsekhon.toodle.MainActivity
${NO_RESET}          true

# Locators
${ADD_FAB}           id=${APP_PACKAGE}:id/addToDoItemFAB
${TITLE_INPUT}       id=${APP_PACKAGE}:id/userToDoEditText
${SAVE_BTN}          id=${APP_PACKAGE}:id/makeToDoFloatingActionButton
${TODO_ITEM_TEXT}    id=${APP_PACKAGE}:id/toDoListItemTextview

${REMIND_SWITCH}     id=${APP_PACKAGE}:id/toDoHasDateSwitchCompat
${DATE_FIELD}        id=${APP_PACKAGE}:id/newTodoDateEditText


*** Keywords ***
Open Minimal App
    Open Application    ${REMOTE_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    automationName=${AUTOMATION_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    appWaitPackage=${APP_PACKAGE}
    ...    appWaitActivity=*
    ...    noReset=${NO_RESET}
    ...    newCommandTimeout=120
    Set Appium Timeout    10s


Wait Until App Ready
    Wait Until Page Contains Element    ${TODO_ITEM_TEXT}    10s


Tap Add Todo Button
    Click Element    ${ADD_FAB}


Add Todo With Title
    [Arguments]    ${title}
    Wait Until Element Is Visible    ${TITLE_INPUT}    10s
    Clear Text    ${TITLE_INPUT}
    Input Text    ${TITLE_INPUT}    ${title}


Set Remind Switch
    [Arguments]    ${expected}=true
    ${current}=    Get Element Attribute    ${REMIND_SWITCH}    checked
    Run Keyword If    '${current}' != '${expected}'
    ...    Click Element    ${REMIND_SWITCH}


Verify Todo Exists
    [Arguments]    ${title}
    Wait Until Page Contains Element
    ...    xpath=//android.widget.TextView[@resource-id="${APP_PACKAGE}:id/toDoListItemTextview" and @text="${title}"]
    ...    10s


*** Test Cases ***
TC_Add_Todo_With_Reminder_Today
    Tap Add Todo Button
    Add Todo With Title    ทดสอบ minimal
    Set Remind Switch    true
    Element Text Should Be    ${DATE_FIELD}    Today
    Click Element    ${SAVE_BTN}
    Verify Todo Exists    ทดสอบ minimal
