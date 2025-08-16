CLASS zcl_jv_print_dr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .
  PUBLIC SECTION.

    TYPES: BEGIN OF ty_final,
           AccountingDocument      TYPE i_operationalacctgdocitem-AccountingDocument,
           GLAccount                 TYPE i_operationalacctgdocitem-GLAccount,
           CompanyCode             type i_operationalacctgdocitem-CompanyCode,
           AbsoluteAmountInCoCodeCrcy TYPE i_operationalacctgdocitem-AbsoluteAmountInCoCodeCrcy,
           SupplierName            TYPE i_supplier-SupplierName,
           CustomerName            TYPE i_customer-CustomerName,
           GLAccountLongName       TYPE I_GLAccountTextRawData-GLAccountLongName,
           DebitCreditCode         type i_operationalacctgdocitem-DebitCreditCode,
           DocumentItemText        type i_operationalacctgdocitem-DocumentItemText,
           BusinessPlace           type i_operationalacctgdocitem-BusinessPlace,
           AccountName TYPE STRING,
            DEBIT TYPE STRING,
            CREDIT TYPE STRING,
            REMARKS TYPE STRING,
            DebitRemarks TYPE STRING,
            CreditRemarks TYPE STRING,
       END OF ty_final.

*    INTERFACES if_oo_adt_classrun .
*      CLASS-DATA: VAR1 TYPE i_operationalacctgdocitem-AccountingDocument.
    CLASS-DATA : access_token TYPE string .
    CLASS-DATA : xml_file TYPE string .
    TYPES :
      BEGIN OF struct,
        xdp_template TYPE string,
        xml_data     TYPE string,
        form_type    TYPE string,
        form_locale  TYPE string,
        tagged_pdf   TYPE string,
        embed_font   TYPE string,
      END OF struct."

    CLASS-METHODS :
      create_client
        IMPORTING url           TYPE string
        RETURNING VALUE(result) TYPE REF TO if_web_http_client
        RAISING   cx_static_check ,

      read_posts
        IMPORTING
        lv_belnr2                 TYPE string
        lv_companycode            type string
        lv_fiscalyear             type string
        RETURNING VALUE(result12) TYPE string
        RAISING   cx_static_check .
  PROTECTED SECTION.
  PRIVATE SECTION.
    CONSTANTS lc_ads_render TYPE string VALUE '/ads.restapi/v1/adsRender/pdf'.
    CONSTANTS  lv1_url    TYPE string VALUE 'https://adsrestapi-formsprocessing.cfapps.jp10.hana.ondemand.com/v1/adsRender/pdf?templateSource=storageName&TraceLevel=2'  .
    CONSTANTS  lv2_url    TYPE string VALUE 'https://dev-tcul4uw9.authentication.jp10.hana.ondemand.com/oauth/token'  .
    CONSTANTS lc_storage_name TYPE string VALUE 'templateSource=storageName'.
    CONSTANTS lc_template_name TYPE string VALUE 'zfi_Journal_Voucher/zfi_Journal_Voucher'."'zpo/zpo_v2'."

ENDCLASS.



CLASS ZCL_JV_PRINT_DR IMPLEMENTATION.


METHOD create_client .
    DATA(dest) = cl_http_destination_provider=>create_by_url( url ).
    result = cl_web_http_client_manager=>create_by_http_destination( dest ).
ENDMETHOD .


METHOD read_posts .

*    DATA : user_belnr TYPE string.
*       VAR1 = LV_BELNR2.
*       VAR1   = |{ VAR1 ALPHA = IN }|.
*       user_belnr = LV_BELNR2.
*       user_belnr =  VAR1.


******************************* HEADER *****************************
  SELECT SINGLE
   FROM i_operationalacctgdocitem AS a
   LEFT JOIN I_CompanyCode AS b ON a~CompanyCode = b~CompanyCode
   LEFT JOIN i_address_2 AS c ON b~AddressID = c~AddressID
   FIELDS b~CompanyCodeName,
          c~HouseNumber, c~StreetName, c~CityName, c~PostalCode, c~Region, c~Country,
          a~AccountingDocument, a~PostingDate, a~NetDueDate, a~DocumentDate , a~CompanyCode
   WHERE a~AccountingDocument = @lv_belnr2   "'1900000000'
    AND   a~CompanyCode = @lv_companycode
    and a~FiscalYear = @lv_fiscalyear
   INTO @DATA(wa)
   PRIVILEGED ACCESS.


*********************************   COMPANY ADDRESS
  SELECT SINGLE FROM i_operationalacctgdocitem AS a
  FIELDS CompanyCode, AccountingDocument, FiscalYear, BusinessPlace
   WHERE     a~CompanyCode = @lv_companycode
             AND a~AccountingDocument = @lv_belnr2
             AND a~financialaccounttype = 'S'
             AND a~FiscalYear = @lv_fiscalyear
*               and a~BusinessPlace is not INITIAL
      INTO @DATA(Cmpny_data).


  SELECT SINGLE FROM ztable_plant WITH PRIVILEGED ACCESS
      FIELDS  address1, address2, city, state_name, pin, country , mob_no, email, remark2, remark3,
              gstin_no, pan_no, cin_no, fssai_no
*          WHERE    comp_code = @lv_Companycode
           WHERE plant_code = @cmpny_data-BusinessPlace
     INTO @DATA(Cmpny_Address).

*********************************   PLANT CODE/ PLANT NAME
  SELECT SINGLE FROM ztable_plant WITH PRIVILEGED ACCESS
  FIELDS  plant_code, plant_name1, plant_name2
      WHERE comp_code = @lv_companycode
   INTO @DATA(Plant_Data).

******************************** VARIABLES
  DATA : cmpny_adress1 TYPE string.
  CONCATENATE Cmpny_Address-address1  Cmpny_Address-address2
               INTO cmpny_adress1 SEPARATED BY ' '.

  DATA : cmpny_adress2 TYPE string.
  CONCATENATE Cmpny_Address-city  Cmpny_Address-state_name  Cmpny_Address-pin  Cmpny_Address-country
               INTO cmpny_adress2 SEPARATED BY ' '.

  DATA : Plant_adress TYPE string.
  CONCATENATE Plant_Data-plant_code  Plant_Data-plant_name1  Plant_Data-plant_name2
               INTO Plant_adress SEPARATED BY ' '.





******************************* LINE ITEM *****************************
  DATA: lt_final TYPE TABLE OF ty_final,
        wa_final TYPE ty_final.

*************** SUPPLIER & CUSTOMER
  SELECT
      a~AccountingDocument,
      a~GLAccount,
      a~AbsoluteAmountInCoCodeCrcy,
      a~DebitCreditCode,
      a~DocumentItemText,
      a~BusinessPlace,
      b~SupplierName,
      c~CustomerName
  FROM i_operationalacctgdocitem AS a
  LEFT JOIN i_supplier AS b ON a~Supplier = b~Supplier
  LEFT JOIN i_customer AS c ON a~Customer = c~Customer
  WHERE a~AccountingDocument = @lv_belnr2   "'1900000000'
      AND   a~CompanyCode = @lv_companycode
      and a~FiscalYear = @lv_fiscalyear
      AND DebitCreditCode IN ( 'S', 'H' )
  INTO CORRESPONDING FIELDS OF TABLE @lt_final
  PRIVILEGED ACCESS.



***************** GLAccountLongName AND OTHER CONDITIONS.
  LOOP AT lt_final INTO DATA(wa_test).

    IF wa_test-suppliername IS INITIAL AND wa_test-customername IS INITIAL.

      SELECT SINGLE
          b~GLAccountLongName
      FROM I_GLAccountTextRawData AS b
      WHERE b~GLAccount = @wa_test-GLAccount
      INTO @wa_test-GLAccountLongName.

*    SELECT single
*        a~GLAccount,
*           b~GLAccountLongName
*    FROM i_operationalacctgdocitem AS a
*    LEFT JOIN I_GLAccountTextRawData AS b ON a~GLAccount = b~GLAccount
*    where a~AccountingDocument = @LV_BELNR2   "'1900000000'
*     and   a~CompanyCode = @lv_companycode
*      AND a~DebitCreditCode = @wa_test-DebitCreditCode
*    INTO (@wa_test-GLAccount , @wa_test-GLAccountLongName).

    ENDIF.


**************************** DEBIT / DebitRemarks / CREDIT / CreditRemarks
    IF wa_test-DebitCreditCode = 'S'.
      wa_test-debit = wa_test-absoluteamountincocodecrcy.
      wa_test-remarks = wa_test-documentitemtext.
    ELSEIF wa_test-debitcreditcode = 'H'.
      wa_test-credit = wa_test-absoluteamountincocodecrcy.
      wa_test-remarks = wa_test-documentitemtext.
    ENDIF.


    IF wa_test-suppliername IS NOT INITIAL .
      wa_test-accountname = wa_test-suppliername.
    ELSEIF wa_test-customername IS NOT INITIAL .
      wa_test-accountname = wa_test-customername.
    ELSEIF wa_test-glaccountlongname IS NOT INITIAL.
      wa_test-accountname = wa_test-glaccountlongname.
    ENDIF.


    MODIFY lt_final FROM wa_test.
    CLEAR: wa_test.

  ENDLOOP.


************* VARIABLES
  DATA:  CompanyAddress1 TYPE String.
  DATA:  CompanyAddress2 TYPE String.

  CONCATENATE: wa-HouseNumber wa-StreetName INTO CompanyAddress1 SEPARATED BY space.
  CONCATENATE: wa-CityName '-' wa-StreetName wa-PostalCode wa-Region wa-Country INTO CompanyAddress2 SEPARATED BY space.


* Header
  DATA(lv_xml) =    |<Form>| &&
                    |<AccountingRow>| &&
                    |<InternalDocumentNode>| &&
                    |<CompanyName>{ wa-CompanyCodeName }</CompanyName>| &&
                    |<CompanyCode>{ wa-CompanyCode }</CompanyCode>| &&
                      |<CompanyAdress1>{ cmpny_adress1 }</CompanyAdress1>| &&
                      |<CompanyAdress2>{ cmpny_adress2 }</CompanyAdress2>| &&
                      |<GstNo>{ Cmpny_Address-gstin_no }</GstNo>| &&
                      |<PanNo>{ Cmpny_Address-pan_no }</PanNo>| &&
                      |<CinNo>{ Cmpny_Address-cin_no }</CinNo>| &&
                      |<FssaiNo>{ cmpny_address-fssai_no }</FssaiNo>| &&
                      |<PlantAdress>{ Plant_adress }</PlantAdress>| &&
                      |<PhoneNo>{ Cmpny_Address-mob_no }</PhoneNo>| &&
                      |<EmailId>{ Cmpny_Address-email }</EmailId>| &&
*                      |<CompanyAddress1>{ CompanyAddress1 }</CompanyAddress1>| &&
*                      |<CompanyAddress2>{ CompanyAddress2 }</CompanyAddress2>| &&
                    |<DocumentNumber>{ wa-AccountingDocument }</DocumentNumber>| &&
                    |<PostingDate>{ wa-PostingDate }</PostingDate>| &&
                    |<DueDate>{ wa-NetDueDate }</DueDate>| &&
*                      |<TransactionCode>{ wa-CustomerName }</TransactionCode>| &&
                    |<DocumentDate>{ wa-DocumentDate }</DocumentDate>| &&
                    |</InternalDocumentNode>| &&
                    |<Table>|.


* Item
  LOOP AT lt_final INTO DATA(wa_lines).

    DATA(lv_xml1) = |<tableDataRows>| &&
*                   |<AccountCode>{ wa_lines-AccountName }</AccountCode>| &&
*                   |<AccountNameDate>{ wa_lines-glaccount }</AccountNameDate>| &&
                  |<AccountCode>{ wa_lines-glaccount }</AccountCode>| &&
                 |<AccountNameDate>{ wa_lines-AccountName }</AccountNameDate>| &&
*                   |<Project>{  }</Project>| &&
                 |<Debit>{ wa_lines-debit }</Debit>| &&
                 |<Credit>{ wa_lines-credit }</Credit>| &&
                 |<Remarks>{ wa_lines-remarks }</Remarks>| &&
                 |<BusinessPlace>{ wa_lines-businessplace }</BusinessPlace>| &&
                 |</tableDataRows>| .

    CONCATENATE: lv_xml lv_xml1 INTO lv_xml.

    CLEAR : wa_lines.

  ENDLOOP.

  DATA(lv_xml2) = |</Table>| &&
                  |</AccountingRow>| &&
                  |</Form>|.

  CONCATENATE: lv_xml lv_xml2 INTO lv_xml.

  REPLACE ALL OCCURRENCES OF '&' IN lv_xml WITH 'and'.


  CALL METHOD zcl_ads_print=>getpdf(
    EXPORTING
      xmldata  = lv_xml
      template = lc_template_name
    RECEIVING
      result   = result12 ).

ENDMETHOD .
ENDCLASS.
