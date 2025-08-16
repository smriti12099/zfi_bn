CLASS zcltestcus_due_repo DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCLTESTCUS_DUE_REPO IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


    TYPES: BEGIN OF ty_st,
             companycode  TYPE string,
             customer     TYPE string,
             customername TYPE string,
             rec          TYPE string,
             out          TYPE string,
           END OF ty_st.

    DATA: wa_final TYPE ty_st.
    DATA: lt_final TYPE TABLE OF ty_st.

    SELECT FROM
    i_operationalacctgdocitem AS a
    FIELDS
    a~CompanyCode,
    a~Customer
    WHERE a~FinancialAccountType = 'D' AND a~CompanyCode = 'BNAL' AND a~Customer = '0011000004'
    GROUP BY a~CompanyCode,a~Customer
    INTO TABLE @DATA(lt).

    SORT lt BY companycode customer.

    LOOP AT lt INTO DATA(wa).

      SELECT SINGLE FROM
      i_customer AS a
      FIELDS
      a~CustomerName
      WHERE a~Customer = @wa-Customer
      INTO @DATA(lv_custname).

      SELECT SINGLE FROM
      i_customercompany AS a
      FIELDS
      a~ReconciliationAccount
      WHERE a~Customer = @wa-Customer AND
      a~CompanyCode = @wa-CompanyCode
      INTO @DATA(lv_rec).

      SELECT FROM
      i_operationalacctgdocitem AS a
*      INNER JOIN I_JournalEntry AS b ON a~AccountingDocument = b~AccountingDocument AND a~CompanyCode = b~CompanyCode
      FIELDS
      a~AmountInCompanyCodeCurrency,
      a~AccountingDocument,
      a~DebitCreditCode,
      a~AccountingDocumentItem,
      a~CompanyCode
      WHERE a~Customer = @wa-Customer
      AND a~CompanyCode = @wa-CompanyCode
      AND a~SpecialGLCode NOT IN ( 'F','H' )
      AND a~AccountingDocumentType = 'RV'
      AND a~ClearingJournalEntry IS INITIAL
      INTO TABLE @DATA(lv_out).  " doubt

      DATA: lv_sum_S TYPE string VALUE '0'.
      DATA: lv_sum_H TYPE string VALUE '0'.

      LOOP AT lv_out INTO DATA(wa_out).

        SELECT SINGLE FROM
        I_JournalEntry AS a
        FIELDS
        a~AccountingDocument
        WHERE
        a~AccountingDocument = @wa_out-AccountingDocument AND
        a~CompanyCode = @wa_out-CompanyCode AND
        a~IsReversed IS INITIAL
        INTO @DATA(lv_check).

        IF lv_check IS NOT INITIAL.
          IF wa_out-DebitCreditCode = 'S'.
            lv_sum_s = lv_sum_S + wa_out-AmountInCompanyCodeCurrency.
          ENDIF.
          IF wa_out-DebitCreditCode = 'H'.
            lv_sum_h = lv_sum_H + wa_out-AmountInCompanyCodeCurrency.
          ENDIF.
        ENDIF.

      ENDLOOP.


      wa_final-companycode = wa-CompanyCode.
      wa_final-customer = wa-Customer.
      wa_final-customername = lv_custname.
      wa_final-out = lv_sum_s + lv_sum_h.
      wa_final-rec = lv_rec.

      APPEND wa_final TO lt_final.
      CLEAR wa_final.
      CLEAR wa.
      CLEAR lv_custname.
      CLEAR lv_out.
      CLEAR lv_rec.
      CLEAR lv_sum_h.
      CLEAR lv_sum_s.

    ENDLOOP.


    out->write( lt_final ).








  ENDMETHOD.
ENDCLASS.
