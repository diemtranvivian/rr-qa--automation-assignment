# DISCOVER_TEST

This is a **Robot Framework** test automation project, likely designed for web application testing given the presence of `web_ui` resources and a `webdriver` folder.

## Project Description

This project utilizes Robot Framework for creating and executing automated tests. It follows best practices by separating test data, libraries, locators, reusable resources, and test suites into dedicated directories.

The structure suggests a focus on:
* **Data-Driven Testing:** Using data from `data/common.robot`.
* **Keyword Reusability:** Custom keywords are defined in `libraries`.
* **Maintainable Locators/Pages:** Locators are centralized in `locations`.
* **Web UI Testing:** Dedicated resources and configurations for web testing are under `resources/web_ui`.
* **Test Organization:** Test cases are organized into suites, such as `tests/filters.robot`.

## Prerequisites

Before running the tests, ensure you have the following installed:

* **Python 3.x**
* **Robot Framework**
* **Required Libraries:** (e.g., SeleniumLibrary, collections) - *These are listed in `requirements.txt`.*
* **Web Browser:** Chrome (as `chromedriver.exe` is included)

## Installation

1.  **Clone the repository:**
    ```bash
    git clone [YOUR_REPO_URL]
    cd DISCOVER_TEST
    ```

2.  **Install dependencies:**
    The necessary Python libraries are specified in the `requirements.txt` file.
    ```bash
    pip install -r requirements.txt
    ```

3.  **Setup WebDriver:**
    The project already includes `webdriver\chrome\chromedriver.exe`. Ensure the driver is compatible with your installed Chrome browser version. If necessary, you may need to update the driver.

## Project Structure Explained

```bash
data/
├── common.robot    # Global variable

library/
├── common_function.py  #Custom function using python

locators/
├── web_ui/
|   ├── file_01.robot     # element each xpath, id
|   ├── file_01.robot
|   ├── file_01.robot
├── ios/
|   ├── file_01.robot
|   ├── file_01.robot
|   ├── file_01.robot

resource/
├── web_/
|   ├── file_01.robot     # custom function using robot framework
|   ├── file_01.robot
|   ├── file_01.robot
├── api/
|   ├── file_01.robot
|   ├── file_01.robot
|   ├── file_01.robot
result/
|   ├── log.html     
|   ├── output.xml
|   ├── report.html
|   ├── screeshot_failed_1.robot
testcase/
├── filters.robot      
```

## How to Run Tests

To execute the entire test suite, navigate to the project root directory and run:

```bash
robot -d results --varible API_KEY:your_api_key tests/test_suite.robot
```

## How to Run Tests

```bash
+-----------------------------------+          +-----------------------------------+
|        GitLab Repository          |          |      Jenkins Master (Jobs)       |
|  - Push .robot + Python libs      |  WEBHOOK |  - Freestyle Job Config          |
|  - Test Cases in .robot Files     | ------>  |  - Connect GitLab (Poll/Webhook) |
+-----------------------------------+          |  - Invoke TestLink Plugin (Retrieve Only)
                                           |    +----------------+----------------+
                                           v    |                 |
                                 +-------------------+           | Env Injection
                                 |   Jenkins Slave   |           | - ${TESTLINK_
                                 | (Env Sẵn: Python, |           |   TESTCASE_ID}
                                 |  Robot Framework) |           | - ${TESTLINK_
                                 | - Checkout GitLab |           |   TESTPLAN_ID}
                                 +----------+--------+           | - DevKey (Global)
                                            |                    +-----------------+
                                            | 1. Checkout Code & Retrieve
                                            v                    | (Inject cho Robot Vars)
                                 +-------------------+                 
                                 | Retrieve Tests    |                 
                                 | from TestLink     |                 
                                 | (Via Plugin API)  |                 
                                 | - XML-RPC Call    |                 
                                 | - Get Automated   |                 
                                 |   Cases (Plan/    |                 
                                 |   Build)          |                 
                                 | - Custom Field:   |                 
                                 |   "robot_script"  |                 
                                 +----------+--------+                 
                                            |                         
                                            | 2. Run Robot Suite Iterative
                                            v                         
                                 +-------------------+                 
                                 |   Robot Framework |                 
                                 |   Execution       |                 
                                 | on Slave          |                 
                                 | - *** Settings ***:|                 
                                 |   Import Python   |                 
                                 |   Lib (Custom     |                 
                                 |   Keywords for    |                 
                                 |   XML-RPC)        |                 
                                 | - *** Test Cases *:|                 
                                 |   ${test_name}    |                 
                                 |   Run Steps...    |                 
                                 | - *** Test Teardown ***:|          
                                 |   ${status} = Run Keyword And Return Status  | Get Test Status
                                 |   Run If  ${status} == True  Update TestLink PASS  | (Skip if Failed)
                                 +----------+--------+                 
                                            |                         
                                            | 3. Per-Case Teardown Logic
                                            |    - Python Func: update_testlink_pass()
                                            |      - xmlrpc.client.ServerProxy(URL)
                                            |      - reportTCResult(status=1, notes=...)
                                            v                         
                                 +-------------------+                 
                                 | Python Function   |                 
                                 | (Direct XML-RPC)  |                 
                                 | - Endpoint:       |                 
                                 |   http://testlink-|                 
                                 |   server/lib/api/ |                 
                                 |   xmlrpc.php      |                 
                                 | - Params: devKey, |                 
                                 |   testplanid,     |                 
                                 |   testcaseid,     |                 
                                 |   status=1 (PASS) |                 
                                 | - Called from     |                 
                                 |   Robot Keyword   |                 
                                 +----------+--------+                 
                                            |                         
                                            | 4. Update Only If PASS
                                            |    (Failed: No Call, Status "Not Run")
                                            v                         
                                 +-------------------+                 
                                 |      TestLink     |                 
                                 | (Test Management) |                 
                                 | - Update Executions|                 
                                 |   Per Case (PASS) |                 
                                 | - No Update If    |                 
                                 |   Failed          |                 
                                 | - Attachments:    |                 
                                 |   Optional (Log/  |                 
                                 |   Screenshots)    |                 
                                 +-------------------+                 
                                            ^                         
                                            | 5. Feedback & Reporting
                                            |    - Robot Output XML
                                            |    - Jenkins Post-Build (JUnit)
                                            +------------------------+

Legend:
- Arrows (-->) : Trigger/Data Flow (e.g., webhook, keyword calls)
- Numbers (1-5): Sequential Steps (Retrieve → Execute → Teardown Update)
- Boxes: Core Components (GitLab → Jenkins → Robot/Python → TestLink)
- *** Sections ***: Robot Framework structure (Settings, Test Cases, Teardown)

### Work Flow
1. **GitLab Push → Jenkins Trigger**:
   - Push .robot files (*** Test Cases *** inclue steps) + Python lib (e.g., testlink_updater.py) on GitLab.
   - Webhook trigger job, checkout on Slave.

2. **Retrieve Từ TestLink (Plugin Chỉ Để Lấy Data)**:
   - Invoke TestLink: Fetch cases, inject env vars into Robot (e.g., `${TESTLINK_TESTCASE_ID}=123` into --variable).

3. **Execute Robot Suite (Iterative Per Case)**:
   - Shell step: `robot --variable TESTLINK_DEVKEY:yourkey --variable TESTLINK_URL:http://testlink-server/lib/api/xmlrpc.php --suite ${TESTLINK_TESTPLAN_NAME} tests/`

```