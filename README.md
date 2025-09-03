# Oxford Risk - Integration Example (Salesforce)
An example Lightning Web Component to demonstrate real-time integration between Oxford Risk and Salesforce.

Note: This repo is designed to work with the **[Lightweight - Oxford Risk Auth Provider](https://github.com/jfwberg/lightweight-oxford-risk-auth-provider)**. This package and dependencies needs to be installed first.
Due to the security, only the **managed** package dependencies are supported to avoid conflicts. The core package is unlocked.

## Package Info
|   |   |   |   |
|---|---|---|---|
|Package Name|**[Oxford Risk Integration Example](https://github.com/jfwberg/oxford-risk-integration-example)**||
|Package Version|0.1.0-1||
|Last updated date|Sep 1, 2025||
|**Unlocked** Package | <ul><li> `sf package install --wait 30 --security-type AllUsers --package 04tKk000000kaZUIAY`</li><li>`/packaging/installPackage.apexp?p0=04tKk000000kaZUIAY`</li></ul> | [Install in Production](https://login.salesforce.com/packaging/installPackage.apexp?p0=04tKk000000kaZUIAY) | [Install in Sandbox](https://test.salesforce.com/packaging/installPackage.apexp?mgd=true&p0=04tKk000000kaZUIAY)|


## Dependencies
The following packages need to be installed before installing the main package in the order as below. Due to security reasons in the auth provider, only the managed is supported.
Both the TEST and REST packages are a requirement for the auth provider as well.
|   |   |   |   |
|---|---|---|---|
|Package Name|**[Lightweight - Apex Unit Test Util v2](https://github.com/jfwberg/lightweight-apex-unit-test-util-v2)**||
|Package Version|2.5.0-1||
|Last updated date|Nov 5, 2024||
|Managed Package | <ul><li> `sf package install --wait 30 --security-type AllUsers --package 04tP3000000rUmLIAU`</li><li>`/packaging/installPackage.apexp?p0=04tP3000000rUmLIAU`</li></ul> | [Install in Production](https://login.salesforce.com/packaging/installPackage.apexp?p0=04tP3000000rUmLIAU) | [Install in Sandbox](https://test.salesforce.com/packaging/installPackage.apexp?mgd=true&p0=04tP3000000rUmLIAU)|


|   |   |   |   |
|---|---|---|---|
|Package Name|**[Lightweight - REST Util](https://github.com/jfwberg/lightweight-rest-util)**||
|Package Version|0.13.0-1||
|Last updated date|Dec 16, 2024||
|Managed Package | <ul><li> `sf package install --wait 30 --security-type AllUsers --package 04tP30000012SvhIAE`</li><li>`/packaging/installPackage.apexp?p0=04tP30000012SvhIAE`</li></ul> | [Install in Production](https://login.salesforce.com/packaging/installPackage.apexp?p0=04tP30000012SvhIAE) | [Install in Sandbox](https://test.salesforce.com/packaging/installPackage.apexp?mgd=true&p0=04tP30000012SvhIAE)|


|   |   |   |   |
|---|---|---|---|
|Package Name|**[Lightweight - JSON Util](https://github.com/jfwberg/lightweight-json-util)**||
|Package Version|0.8.0-1||
|Last updated date|Dec 16, 2024||
|Managed Package | <ul><li> `sf package install --wait 30 --security-type AllUsers --package 04tP3000000tDMPIA2`</li><li>`/packaging/installPackage.apexp?p0=04tP3000000tDMPIA2`</li></ul> | [Install in Production](https://login.salesforce.com/packaging/installPackage.apexp?p0=04tP3000000tDMPIA2) | [Install in Sandbox](https://test.salesforce.com/packaging/installPackage.apexp?mgd=true&p0=04tP3000000tDMPIA2)|

## Manual
- Install the dependencies
- Install the core package
- Setup and test the custom auth provider
- Create a Named Credential with the Api Name `Oxford_Risk` (or update the dapp.OrConstant class)
- Test your Named Credential from Anonymous Apex to be sure it works
- Drag the "dapp.orClientDetails" LWC to the `Account Record Page`
- Set a client reference to the `dapp.Oxford_Risk_Client_Id__c` field
- Test the component

![image](/media/01.png)
![image](/media/02.png)
![image](/media/03.png)
![image](/media/04.png)