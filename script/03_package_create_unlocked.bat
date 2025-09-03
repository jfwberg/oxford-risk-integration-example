REM *****************************
REM        PACKAGE CREATION   
REM *****************************

REM Package Create Config
SET devHub=jfwberg
SET packageName=Oxford Risk - Integration Example
SET packageDescription=An example Lightning Web Component to demonstrate real-time integration between Oxford Risk and Salesforce
SET packageType=Unlocked
SET packagePath=force-app

REM Package Config
SET packageId=0HoKk000000TN1FKAW
SET packageVersionId=04tKk000000kaZUIAY

REM Create package
sf package create --name "%packageName%" --description "%packageDescription%" --package-type "%packageType%" --path "%packagePath%" --target-dev-hub %devHub%

REM Create package version
sf package version create --package "%packageName%"  --target-dev-hub %devHub% --code-coverage --installation-key-bypass --wait 30

REM Delete package
sf package:delete -p %packageId% --target-dev-hub %devHub% --no-prompt

REM Delete package version
sf package:version:delete -p %packageVersionId% --target-dev-hub %devHub% --no-prompt

REM Promote package version
sf package:version:promote -p %packageVersionId% --target-dev-hub %devHub% --no-prompt
