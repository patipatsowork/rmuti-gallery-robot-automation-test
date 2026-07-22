*** Settings ***
Documentation     Authentication Module (TC-AUTH) — เทียบเท่า tests/auth.spec.js
Resource          ../resources/common.resource
Suite Setup       Open Gallery Browser
Suite Teardown    Close Browser
Test Setup        Open Gallery Page
Test Teardown     Close Context

*** Test Cases ***
TC-AUTH-01: ทดสอบการเปิดป็อปอัป Sign Up และสมัครสมาชิกสำเร็จ
    ${timestamp}=    Get Time    epoch
    ${email}=    Set Variable    somchai.mu.${timestamp}@rmuti.ac.th
    ${student_id}=    Set Variable    6512${timestamp}
    Wait For Elements State    id=btn-open-signup    visible
    Click    id=btn-open-signup
    Fill Text    id=signup-name               สมชาย มัลติมีเดีย
    Fill Text    id=signup-student-id         ${student_id}
    Fill Text    id=signup-email              ${email}
    Fill Text    id=signup-password           Password123
    Fill Text    id=signup-confirm-password   Password123
    Click    css=#auth-signup-view button.auth-submit
    Get Url    contains    success

TC-AUTH-02: ทดสอบระบบ Login แบบ Popup (Admin/Advisor)
    Wait For Elements State    id=btn-open-signin    visible
    Click    id=btn-open-signin
    Fill Text    id=signin-email       ${ADMIN_EMAIL}
    Fill Text    id=signin-password    ${ADMIN_PASS}
    Click    css=#auth-signin-view button.auth-submit
    Get Url    contains    manage_projects

TC-AUTH-03: ทดสอบการสมัครสมาชิกไม่สำเร็จ กรณีรหัสผ่านไม่ตรงกัน
    Wait For Elements State    id=btn-open-signup    visible
    Click    id=btn-open-signup
    Fill Text    id=signup-name               สมชาย มัลติมีเดีย
    Fill Text    id=signup-student-id         112233445566-7
    Fill Text    id=signup-email              somchai.mu@rmuti.ac.th
    Fill Text    id=signup-password           Password123
    Fill Text    id=signup-confirm-password   WrongPassword999
    Click    css=#auth-signup-view button.auth-submit
    Wait For Elements State    id=signup-popup-error    visible

TC-AUTH-04: ทดสอบการเข้าสู่ระบบสำเร็จ สำหรับ Role นักศึกษา
    Wait For Elements State    id=btn-open-signin    visible
    Click    id=btn-open-signin
    Fill Text    id=signin-email       ${STUDENT_EMAIL}
    Fill Text    id=signin-password    ${STUDENT_PASS}
    Click    css=#auth-signin-view button.auth-submit
    Get Url    contains    my_projects
