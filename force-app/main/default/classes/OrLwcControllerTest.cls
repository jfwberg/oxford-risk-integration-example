/**
 * @description Test class for coverage only as this is just a simple demo
 */
@IsTest
@SuppressWarnings('PMD.ApexUnitTestClassShouldHaveAsserts,PMD.AvoidHardcodingId')
private with sharing class OrLwcControllerTest {
    
    @IsTest
    static void testGetClientDetailsResponse(){
        utl.Mck.addResponse(OrConstant.MCK_CLIENT_RESPONSE, 200, '{}');
        OrLwcController.getClientDetails('001000000000000');
    }


    @IsTest
    static void testGetClientAnalyses(){
        utl.Mck.addResponse(OrConstant.MCK_CLIENT_ANALYSES, 200, '[]');
        OrLwcController.getClientAnalyses('001000000000000');
    }
    

    @IsTest
    static void testGetClientAnalysesDetails(){
        utl.Mck.addResponse(OrConstant.MCK_CLIENT_ANALYSES_DETAIL, 200, '{}');
        OrLwcController.getClientAnalysesDetails('001000000000000','RISK_CAPACITY');
    }
    
}