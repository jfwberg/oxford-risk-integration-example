REM --------------------------------------------------------
REM MANGED DEPENDENCIES (PICK EITHER MANAGED OR UNLOCKED)  -
REM --------------------------------------------------------
rem Lightweight - Apex Unit Test Util v2@2.5.0-2
sf package install -p "04tP3000000rUmLIAU" -w 30

REM Lightweight - Apex LWC Util@0.9.0-1
sf package install -p "04tP30000012SvhIAE" -w 30

rem Lightweight - REST Util@0.13.0-1
sf package install -p "04tP3000000wMhhIAE" -w 30

rem Lightweight - JSON Util@0.8.0-1
sf package install -p "04tP3000000tDMPIA2" -w 30

REM ----------------- OPTIONAL BUT ADVICED -----------------
rem Lightweight - Oxford Risk Auth Provider@0.1.0-1
sf package install -p "04tP3000001PmTtIAK" -w 30

rem Lightweight - Auth Provider Util v2@0.12.0-1
sf package install -p "04tP3000000MVUzIAO" -w 30

REM --------------------- CORE PACKAGE ---------------------
rem Oxford Risk Integration Example@0.1.0-1
sf package install -p "04tKk000000kaZUIAY" -w 30


REM --------------------------------------------------------
REM                  ASSIGN PERMISSION SETS                -
REM --------------------------------------------------------
sf org assign permset --name "Lightweight_Apex_Unit_Test_Util_v2"
sf org assign permset --name "Lightweight_LWC_Util"
sf org assign permset --name "Lightweight_REST_Util"
sf org assign permset --name "Lightweight_JSON_Util"

REM ----------------- OPTIONAL BUT ADVICED -----------------
sf org assign permset --name "Lightweight_Oxford_Risk_Auth_Provider"
sf org assign permset --name "Lightweight_Auth_Provider_Util"

REM --------------------- CORE PACKAGE ---------------------
sf org assign permset --name "Oxford_Risk_Integration_Example"
