*** Settings ***
Documentation     Search Module (TC-SEA) — เทียบเท่า tests/search.spec.js
Resource          ../resources/common.resource
Suite Setup       Open Gallery Browser
Suite Teardown    Close Browser
Test Setup        Open Gallery Page And Search Bar
Test Teardown     Close Context

*** Keywords ***
Open Gallery Page And Search Bar
    Open Gallery Page
    Open Search Bar

*** Test Cases ***
TC-SEA-01: ค้นหาผลงานด้วยการระบุคำค้นหา (Keyword Search)
    Fill Text    id=q    เสียงในเงา
    Click    css=#nav-search-form button.btn-search
    ${url}=    Get Url
    Should Contain    ${url}    q=
    Project Cards Should Be Visible

TC-SEA-02: ค้นหาผลงานด้วยการเลือกฟิลเตอร์รวม (ปีการศึกษา + หมวดหมู่ + อาจารย์ที่ปรึกษา)
    Select Custom Dropdown    year        2025
    Select Custom Dropdown    category    2
    Select Custom Dropdown    advisor     11
    Click    css=#nav-search-form button.btn-search
    ${url}=    Get Url
    Should Contain    ${url}    year=2025
    Should Contain    ${url}    category=2
    Should Contain    ${url}    advisor=11
    Project Cards Should Be Visible
