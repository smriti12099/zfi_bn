CLASS zcl_cus_due_repo DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_CUS_DUE_REPO IMPLEMENTATION.


  METHOD if_rap_query_provider~select.
    IF io_request->is_data_requested(  ).
      DATA: lt_response    TYPE TABLE OF zcds_cus_due_repo,
            ls_response    LIKE LINE OF lt_response,
            lt_responseout LIKE lt_response,
            ls_responseout LIKE LINE OF lt_responseout.
      DATA(lv_top)           = io_request->get_paging( )->get_page_size( ).
      DATA(lv_skip)          = io_request->get_paging( )->get_offset( ).
      DATA(lv_max_rows) = COND #( WHEN lv_top = if_rap_query_paging=>page_size_unlimited THEN 0
                                  ELSE lv_top ).
*      DATA(lt_clause)        = io_request->get_filter( )->get_as_ranges( ).
      DATA(lt_parameter)     = io_request->get_parameters( ).
      DATA(lt_fields)        = io_request->get_requested_elements( ).
      DATA(lt_sort)          = io_request->get_sort_elements( ).
      TRY.
          DATA(lt_filter_cond) = io_request->get_filter( )->get_as_ranges( ).
        CATCH cx_rap_query_filter_no_range INTO DATA(lx_no_sel_option).
          DATA(lv_catch) = 1.
      ENDTRY.




      LOOP AT lt_filter_cond INTO DATA(ls_filter_cond).
        IF ls_filter_cond-name = 'COMPANYCODE'.
          DATA(lt_companycode) = ls_filter_cond-range[].
        ELSEIF ls_filter_cond-name = 'CUSTOMERCODE'.
          DATA(lt_customercode) = ls_filter_cond-range[].
        ELSEIF ls_filter_cond-name = 'CUSTOMERNAME'.
          DATA(lt_customername) = ls_filter_cond-range[].
        ELSEIF ls_filter_cond-name = 'DATERANGE1'.
          DATA(lt_daybracket1) = ls_filter_cond-range[] .
        ELSEIF ls_filter_cond-name = 'DATERANGE2'.
          DATA(lt_daybracket2) = ls_filter_cond-range[] .
        ELSEIF ls_filter_cond-name = 'DATERANGE3'.
          DATA(lt_daybracket3) = ls_filter_cond-range[] .
        ELSEIF ls_filter_cond-name = 'DATERANGE4'.
          DATA(lt_daybracket4) = ls_filter_cond-range[] .
        ELSEIF ls_filter_cond-name = 'DATERANGE5'.
          DATA(lt_daybracket5) = ls_filter_cond-range[] .
        ELSEIF ls_filter_cond-name = 'DATERANGE6'.
          DATA(lt_daybracket6) = ls_filter_cond-range[] .
        ELSEIF ls_filter_cond-name = 'OPENKEYDATE'.
          DATA(lt_openkeydate) = ls_filter_cond-range[] .
        ENDIF.
      ENDLOOP.
*
*      IF lt_daybracket2 < lt_daybracket1.
*        RAISE EXCEPTION NEW zcx_daybracket_error( message = |Day bracket 2 must be greater than Day bracket 1|
*                                                  ).
*      ENDIF.

*   IF lt_daybracket2 < lt_daybracket1.
*  RAISE EXCEPTION NEW cx_static_check(
*    EXPORTING
*      msgid = '00'
*      msgno = '001'
*      msgv1 = |Day bracket 2 must be greater than Day bracket 1|
*  ).
*ENDIF.
      IF lt_customercode IS NOT INITIAL.
        LOOP AT lt_customercode INTO DATA(wa_customercode).

          DATA : var1 TYPE i_operationalacctgdocitem-Customer.

          IF wa_customercode-low IS NOT INITIAL.
            var1 = wa_customercode-low.
            wa_customercode-low = |{ var1 ALPHA = IN }|.
          ENDIF.

          IF wa_customercode-high IS NOT INITIAL.
            CLEAR var1.
            var1 = wa_customercode-high.
            wa_customercode-high = |{ var1 ALPHA = IN }|.
          ENDIF.
          MODIFY lt_customercode FROM wa_customercode.
        ENDLOOP.
*        DELETE lt_customercode WHERE sign IS NOT INITIAL.
*        APPEND wa_customercode TO lt_customercode..
      ENDIF.

      READ TABLE lt_daybracket1 INTO DATA(lv_day1) INDEX 1.
      READ TABLE lt_daybracket2 INTO DATA(lv_day2) INDEX 1.
      READ TABLE lt_daybracket3 INTO DATA(lv_day3) INDEX 1.
      READ TABLE lt_daybracket4 INTO DATA(lv_day4) INDEX 1.
      READ TABLE lt_daybracket5 INTO DATA(lv_day5) INDEX 1.
      READ TABLE lt_daybracket6 INTO DATA(lv_day6) INDEX 1.
      READ TABLE lt_openkeydate INTO DATA(lv_openkeydate) INDEX 1.
      DATA: lv1 TYPE cl_abap_context_info=>ty_system_date.
      DATA: lv2 TYPE cl_abap_context_info=>ty_system_date.
      DATA: lv3 TYPE cl_abap_context_info=>ty_system_date.
      DATA: lv4 TYPE cl_abap_context_info=>ty_system_date.
      DATA: lv5 TYPE cl_abap_context_info=>ty_system_date.
      DATA: lv6 TYPE cl_abap_context_info=>ty_system_date.

      DATA: lv_temp_day TYPE cl_abap_context_info=>ty_system_date.
      DATA: lv_base TYPE c LENGTH 3 VALUE '0'.
      lv_temp_day = lv_openkeydate-low.


**      IF lv_day1-low IS NOT INITIAL.
*      lv_base = lv_base + lv_day1-low.
*      lv1 = lv_temp_day - lv_base + 1.
**      ENDIF.
**      IF lv_day2-low IS NOT INITIAL.
*      lv_base = lv_day2-low.
*      lv2 = lv_temp_day - lv_base + 1.
**      ENDIF.
**      IF lv_day3-low IS NOT INITIAL.
*      lv_base = lv_day3-low.
*      lv3 = lv_temp_day - lv_base + 1.
**      ENDIF.
**      IF lv_day4-low IS NOT INITIAL.
*      lv_base =  lv_day4-low.
*      lv4 = lv_temp_day - lv_base + 1.
**      ENDIF.
**      IF lv_day5-low IS NOT INITIAL.
*      lv_base =  lv_day5-low.
*      lv5 = lv_temp_day - lv_base + 1.
**      ENDIF.
**      IF lv_day6-low IS NOT INITIAL.
*      lv_base =  lv_day6-low.
*      lv6 = lv_temp_day - lv_base + 1.
**      ENDIF.

*      lv_base = lv_base + lv_day1-low.
*      lv1 = lv_temp_day - lv_base.
*
*      lv_base = lv_base + lv_day2-low.
*      lv2 = lv_temp_day - lv_base.
*
*      lv_base = lv_base + lv_day3-low.
*      lv3 = lv_temp_day - lv_base.
*
*      lv_base = lv_base + lv_day4-low.
*      lv4 = lv_temp_day - lv_base.
*
*      lv_base = lv_base + lv_day5-low.
*      lv5 = lv_temp_day - lv_base.
*
*      lv_base = lv_base + lv_day6-low.
*      lv6 = lv_temp_day - lv_base.

      lv_base = lv_base + lv_day1-low.
      lv1 = lv_temp_day - lv_base + 1.

      lv_base = lv_day2-low.
      lv2 = lv_temp_day - lv_base + 1.

      lv_base = lv_day3-low.
      lv3 = lv_temp_day - lv_base + 1.

      lv_base = lv_day4-low.
      lv4 = lv_temp_day - lv_base + 1.

      lv_base = lv_day5-low.
      lv5 = lv_temp_day - lv_base + 1.

      lv_base = lv_day6-low.
      lv6 = lv_temp_day - lv_base + 1.

      DATA : lv1_1 TYPE datum.
      lv1_1 = lv1 - 1.

      DATA : lv2_1 TYPE datum.
      lv2_1 = lv2 - 1.

      DATA : lv3_1 TYPE datum.
      lv3_1 = lv3 - 1.

      DATA : lv4_1 TYPE datum.
      lv4_1 = lv4 - 1.


      DATA : lv5_1 TYPE datum.
      lv5_1 = lv5 - 1.

      TYPES: BEGIN OF ty_st,
               companycode  TYPE string,
               customer     TYPE string,
               customername TYPE string,
               rec          TYPE string,
               out          TYPE string,
               day1         TYPE string,
               day2         TYPE string,
               day3         TYPE string,
               day4         TYPE string,
               day5         TYPE string,
               day6         TYPE string,
               day7         TYPE string,
             END OF ty_st.

      DATA: wa_final TYPE ty_st.
      DATA: lt_final TYPE TABLE OF ty_st.



      TYPES: BEGIN OF for_range,
               companycode                 TYPE c LENGTH 4,
               customercode                TYPE c LENGTH 10,
               recancilationaccount        TYPE c LENGTH 10,
               amountincompanycodecurrency TYPE p LENGTH 13 DECIMALS 2,
               totalout                    TYPE p LENGTH 13 DECIMALS 2,
               daterange1                  TYPE c LENGTH 3,
               daterange2                  TYPE c LENGTH 3,
               daterange3                  TYPE c LENGTH 3,
               daterange4                  TYPE c LENGTH 3,
               daterange5                  TYPE c LENGTH 3,
               daterange6                  TYPE c LENGTH 3,
               daterangeval1               TYPE p LENGTH 13 DECIMALS 2,
               daterangeval2               TYPE p LENGTH 13 DECIMALS 2,
               daterangeval3               TYPE p LENGTH 13 DECIMALS 2,
               daterangeval4               TYPE p LENGTH 13 DECIMALS 2,
               daterangeval5               TYPE p LENGTH 13 DECIMALS 2,
               daterangeval6               TYPE p LENGTH 13 DECIMALS 2,
             END OF for_range.


      DATA: wa_range TYPE zcds_cus_due_repo.
      DATA: it_range TYPE TABLE OF zcds_cus_due_repo.

*DATA: wa_range TYPE for_range.
*      DATA: it_range TYPE TABLE OF for_range.



      SELECT FROM
      i_operationalacctgdocitem AS a
      FIELDS
      a~CompanyCode,
      a~Customer
      WHERE a~FinancialAccountType = 'D' AND a~CompanyCode IN @lt_companycode AND a~Customer IN @lt_customercode
      AND a~AccountingDocumentType NOT IN ( 'WL' )
      GROUP BY a~CompanyCode,a~Customer
      INTO TABLE @DATA(lt).

      SORT lt BY companycode customer.



      LOOP AT lt INTO DATA(wa).

        SELECT SINGLE FROM i_customer AS a
        FIELDS a~CustomerName
        WHERE a~Customer = @wa-Customer
        INTO @DATA(lv_custname).


        SELECT SINGLE FROM i_customercompany AS a
        FIELDS a~ReconciliationAccount
        WHERE a~Customer = @wa-Customer AND a~CompanyCode = @wa-CompanyCode
        INTO @DATA(lv_rec).


        SELECT FROM
        i_operationalacctgdocitem AS a
*      INNER JOIN I_JournalEntry AS b ON a~AccountingDocument = b~AccountingDocument AND a~CompanyCode = b~CompanyCode
        FIELDS
        a~AmountInCompanyCodeCurrency,
        a~AccountingDocument,
        a~DebitCreditCode,
        a~AccountingDocumentItem,
        a~CompanyCode,
        a~PostingDate,
        a~DueCalculationBaseDate,
        a~ClearingDate,
        a~ClearingJournalEntry
        WHERE a~Customer = @wa-Customer
        AND a~CompanyCode = @wa-CompanyCode
        AND a~DocumentDate <= @lv_openkeydate-low
        AND a~SpecialGLCode NOT IN ( 'F','H' )
        AND a~AccountingDocumentType <> 'WL'
*        AND a~AccountingDocumentType = 'RV'
*        AND a~ClearingJournalEntry IS INITIAL
*        AND ( a~ClearingJournalEntry IS INITIAL AND a~ClearingDate >= @lv_openkeydate-low )
        AND ( a~ClearingJournalEntry IS INITIAL )
        INTO TABLE @DATA(lv_out).


****************************************************************************
        DATA(lv_currdate) = cl_abap_context_info=>get_system_date( ).

        IF lv_openkeydate-low < lv_currdate.
          clear lv_out.
          SELECT FROM
          i_operationalacctgdocitem AS a
          FIELDS
          a~AmountInCompanyCodeCurrency,
          a~AccountingDocument,
          a~DebitCreditCode,
          a~AccountingDocumentItem,
          a~CompanyCode,
          a~PostingDate,
          a~DueCalculationBaseDate,
          a~ClearingDate,
          a~ClearingJournalEntry
          WHERE a~Customer = @wa-Customer " done
          AND a~CompanyCode = @wa-CompanyCode " done
          AND a~DocumentDate <= @lv_openkeydate-low " done
          AND a~SpecialGLCode NOT IN ( 'F','H' )  " done
          AND a~financialaccounttype = 'D' " done
          AND
          ( ( a~ClearingJournalEntry IS INITIAL AND a~AccountingDocumentType <> 'WL' ) OR
          ( a~ClearingJournalEntry IS NOT INITIAL AND a~clearingdate > @lv_openkeydate-low  AND
          a~accountingdocument <> a~clearingjournalentry and a~AccountingDocumentType <> 'WL'  )
          )
          INTO TABLE @lv_out.
        ENDIF.




        DATA: lv_sum_S TYPE string VALUE '0.00'.
        DATA: lv_sum_H TYPE string VALUE '0.00'.
        DATA: lv_sum_D1 TYPE string VALUE '0.00'.
        DATA: lv_sum_D2 TYPE string VALUE '0.00'.
        DATA: lv_sum_D3 TYPE string VALUE '0.00'.
        DATA: lv_sum_D4 TYPE string VALUE '0.00'.
        DATA: lv_sum_D5 TYPE string VALUE '0.00'.
        DATA: lv_sum_D6 TYPE string VALUE '0.00'.
        DATA: lv_sum_D7 TYPE string VALUE '0.00'.

        SORT lv_out BY PostingDate DESCENDING.



        LOOP AT lv_out INTO DATA(wa_out).

          DATA: lv_date TYPE d.

          IF wa_out-duecalculationbasedate IS NOT INITIAL.
            lv_date = wa_out-duecalculationbasedate.
          ELSE.
            lv_date = wa_out-PostingDate.
          ENDIF.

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
              lv_sum_S = lv_sum_S + wa_out-AmountInCompanyCodeCurrency.
            ENDIF.
            IF wa_out-DebitCreditCode = 'H'.
              lv_sum_H = lv_sum_H + wa_out-AmountInCompanyCodeCurrency.
            ENDIF.
          ENDIF.


          IF lv_check IS NOT INITIAL AND lv_day1-low IS NOT INITIAL AND lv_date <= lv_openkeydate-low AND lv_date >= lv1.
            IF wa_out-DebitCreditCode = 'S' OR wa_out-DebitCreditCode = 'H'.
              lv_sum_D1 = lv_sum_D1 + wa_out-AmountInCompanyCodeCurrency.
            ENDIF.
          ENDIF.

          IF lv_check IS NOT INITIAL AND lv_day2-low IS NOT INITIAL AND  lv_date >= lv2 AND lv_date  <=  lv1_1.
            IF wa_out-DebitCreditCode = 'S' OR wa_out-DebitCreditCode = 'H'.
              lv_sum_D2 = lv_sum_D2 + wa_out-AmountInCompanyCodeCurrency.
            ENDIF.
          ENDIF.




          IF lv_check IS NOT INITIAL AND lv_day3-low IS NOT INITIAL AND  lv_date >= lv3 AND lv_date <= lv2_1.
            IF wa_out-DebitCreditCode = 'S' OR wa_out-DebitCreditCode = 'H'.
              lv_sum_D3 = lv_sum_D3 + wa_out-AmountInCompanyCodeCurrency.
            ENDIF.
          ENDIF.



          IF lv_check IS NOT INITIAL AND lv_day4-low IS NOT INITIAL AND lv_date >= lv4 AND lv_date <= lv3_1.
            IF wa_out-DebitCreditCode = 'S' OR wa_out-DebitCreditCode = 'H'.
              lv_sum_D4 = lv_sum_D4 + wa_out-AmountInCompanyCodeCurrency.
            ENDIF.
          ENDIF.



          IF lv_check IS NOT INITIAL AND lv_day5-low IS NOT INITIAL AND  lv_date >= lv5 AND lv_date <= lv4_1.
            IF wa_out-DebitCreditCode = 'S' OR wa_out-DebitCreditCode = 'H'.
              lv_sum_D5 = lv_sum_D5 + wa_out-AmountInCompanyCodeCurrency.
            ENDIF.
          ENDIF.

          IF lv_check IS NOT INITIAL AND lv_day6-low IS NOT INITIAL AND  lv_date >= lv6 AND lv_date <= lv5_1.
            IF wa_out-DebitCreditCode = 'S' OR wa_out-DebitCreditCode = 'H'.
              lv_sum_D6 = lv_sum_D6 + wa_out-AmountInCompanyCodeCurrency.
            ENDIF.
          ENDIF.

*          clear : lv_sum_S,lv_sum_H,lv_sum_D1,lv_sum_D2,lv_sum_D3,lv_sum_D4,lv_sum_D5,lv_sum_D6.


        ENDLOOP.

        DATA : lv_base_val TYPE p LENGTH 13 DECIMALS 2 VALUE 0.

        wa_final-companycode = wa-CompanyCode.
        wa_final-customer = wa-Customer.
        wa_final-customername = lv_custname.
        wa_final-out = lv_sum_s + lv_sum_h.
        wa_final-rec = lv_rec.

        wa_final-day1 = lv_sum_D1.
        wa_final-day2 = lv_sum_D2.
        wa_final-day3 = lv_sum_D3.
        wa_final-day4 = lv_sum_D4.
        wa_final-day5 = lv_sum_D5.
        wa_final-day6 = lv_sum_D6.
        wa_final-day7 = wa_final-out - ( lv_sum_D1 + lv_sum_D2 + lv_sum_D3 + lv_sum_D4 + lv_sum_D5 + lv_sum_D6 ).

*        IF lv_day1-low IS NOT INITIAL.
*          lv_base_val = lv_sum_d1 - lv_base_val.
*          wa_final-day1 = lv_base_val.
*        ENDIF.
*        IF lv_day2-low IS NOT INITIAL.
*          lv_base_val = lv_sum_d2 - lv_base_val.
*          wa_final-day2 = lv_base_val.
*        ENDIF.
*        IF lv_day3-low IS NOT INITIAL.
*          lv_base_val = lv_sum_d3 - lv_base_val.
*          wa_final-day3 = lv_base_val.
*        ENDIF.
*        IF lv_day4-low IS NOT INITIAL.
*          lv_base_val = lv_sum_d4 - lv_base_val.
*          wa_final-day4 = lv_base_val.
*        ENDIF.
*        IF lv_day5-low IS NOT INITIAL.
*          lv_base_val = lv_sum_d5 - lv_base_val.
*          wa_final-day5 = lv_base_val.
*        ENDIF.
*        IF lv_day6-low IS NOT INITIAL.
*          lv_base_val = lv_sum_d6 - lv_base_val.
*          wa_final-day6 = lv_base_val.
*        ENDIF.

        APPEND wa_final TO lt_final.
        CLEAR wa_final.
        CLEAR wa.
        CLEAR lv_custname.
        CLEAR lv_out.
        CLEAR lv_rec.
*        CLEAR lv_sum_h.
*        CLEAR lv_sum_s.
*        CLEAR lv_sum_D1.
*        CLEAR lv_sum_D2.
*        CLEAR lv_sum_D3.
*        CLEAR lv_sum_D4.
*        CLEAR lv_sum_D5.
*        CLEAR lv_sum_D6.
        lv_sum_h = '0.00'.
        lv_sum_s = '0.00'.
        lv_sum_D1 = '0.00'.
        lv_sum_D2 = '0.00'.
        lv_sum_D3 = '0.00'.
        lv_sum_D4 = '0.00'.
        lv_sum_D5 = '0.00'.
        lv_sum_D6 = '0.00'.


      ENDLOOP.

*      DATA lv_date_low TYPE string.
*      DATA lv_date_range TYPE string.
*      DATA lv_date_range1 TYPE string.
*      DATA lv_date_low1 TYPE string.
*      DATA lv_date_low2 TYPE string.
*  DATA lv_date_low3 TYPE string.
*     data : lv_temp          TYPE i.
*
*
*LOOP AT lt_filter_cond INTO ls_filter_cond.
*  IF ls_filter_cond-name = 'DATERANGE1'.
*    READ TABLE ls_filter_cond-range INDEX 1 INTO DATA(ls_range).
*    IF sy-subrc = 0.
*      lv_date_low = ls_range-low.  " Should be numeric or convertible
*     lv_date_range = |0 - { lv_date_low }|.
*    ENDIF.
*    ENDIF.
*
*    IF ls_filter_cond-name = 'DATERANGE2'.
*    READ TABLE ls_filter_cond-range INDEX 1 INTO DATA(ls_range2).
*    IF sy-subrc = 0.
*      lv_date_low1 = ls_range2-low.  " Should be numeric or convertible
*    lv_temp = lv_date_low + 1.
*      lv_date_range1 = |{ lv_temp }-{ lv_date_low1 }|.
*
*    ENDIF.
*    ENDIF.
*
*
*
*
*ENDLOOP.

      DATA: lv_date_low    TYPE string,
            lv_date_low1   TYPE string,
            lv_date_low2   TYPE string,
            lv_date_low3   TYPE string,
            lv_date_low4   TYPE string,
            lv_date_low5   TYPE string,
            lv_temp        TYPE i,
            lv_temp1       TYPE i,
            lv_date_range  TYPE string,
            lv_date_range1 TYPE string,
            lv_date_range2 TYPE string,
            lv_date_range3 TYPE string,
            lv_date_range4 TYPE string,
            lv_date_range5 TYPE string.

      LOOP AT lt_filter_cond INTO ls_filter_cond.

        IF ls_filter_cond-name = 'DATERANGE1'.
          READ TABLE ls_filter_cond-range INDEX 1 INTO DATA(ls_range1).
          IF sy-subrc = 0.
            lv_date_low = ls_range1-low.
            lv_date_range = |0 - { lv_date_low }|.
          ENDIF.
        ENDIF.

        IF ls_filter_cond-name = 'DATERANGE2'.
          READ TABLE ls_filter_cond-range INDEX 1 INTO DATA(ls_range2).
          IF sy-subrc = 0.
            lv_date_low1 = ls_range2-low.
            lv_temp = lv_date_low + 1.
            lv_temp1 = lv_date_low1.
            lv_date_range1 = |{ lv_temp } - { lv_temp1 }|.
          ENDIF.
        ENDIF.

        IF ls_filter_cond-name = 'DATERANGE3'.
          READ TABLE ls_filter_cond-range INDEX 1 INTO DATA(ls_range3).
          IF sy-subrc = 0.
            lv_date_low2 = ls_range3-low.
            lv_temp = lv_date_low1 + 1.
            lv_date_range2 = |{ lv_temp } - { lv_date_low2 }|.
          ENDIF.
        ENDIF.

        IF ls_filter_cond-name = 'DATERANGE4'.
          READ TABLE ls_filter_cond-range INDEX 1 INTO DATA(ls_range4).
          IF sy-subrc = 0.
            lv_date_low3 = ls_range4-low.
            lv_temp = lv_date_low2 + 1.
            lv_date_range3 = |{ lv_temp } - { lv_date_low3 }|.
          ENDIF.
        ENDIF.

        IF ls_filter_cond-name = 'DATERANGE5'.
          READ TABLE ls_filter_cond-range INDEX 1 INTO DATA(ls_range5).
          IF sy-subrc = 0.
            lv_date_low4 = ls_range5-low.
            lv_temp = lv_date_low3 + 1.
            lv_date_range4 = |{ lv_temp } - { lv_date_low4 }|.
          ENDIF.
        ENDIF.

        IF ls_filter_cond-name = 'DATERANGE6'.
          READ TABLE ls_filter_cond-range INDEX 1 INTO DATA(ls_range6).
          IF sy-subrc = 0.
            lv_date_low5 = ls_range6-low.
            lv_temp = lv_date_low4 + 1.
            lv_date_range5 = |{ lv_temp } - { lv_date_low5 }|.
          ENDIF.
        ENDIF.

      ENDLOOP.

      DATA lv_display_amount TYPE string.



*
      CLEAR: lt_response.

      DELETE lt_final WHERE out = 0.

      wa_range-Companycode = ' '.
      wa_range-customercode = ''.
      wa_range-Customername = ''.
      wa_range-AmountInCompanyCodeCurrency = ''.
      wa_range-recancilationaccount = ' '.
      wa_range-Daterangeval1 = lv_date_range.
      wa_range-Daterangeval2 = lv_date_range1.
      wa_range-Daterangeval3 = lv_date_range2.
      wa_range-Daterangeval4 = lv_date_range3.
      wa_range-Daterangeval5 = lv_date_range4.
      wa_range-Daterangeval6 = lv_date_range5.
      wa_range-Daterangeval7 = |> { lv_date_low5 }|.
      APPEND wa_range TO lt_response.
      CLEAR wa_range.


      LOOP AT lt_final INTO wa_final.
        ls_response-Companycode = wa_final-companycode.
        ls_response-customercode = wa_final-customer.
        ls_response-Customername = wa_final-customername.
        ls_response-AmountInCompanyCodeCurrency = wa_final-out.
        ls_response-recancilationaccount = wa_final-rec.
        ls_response-Daterangeval1 = wa_final-day1.
        ls_response-Daterangeval2 = wa_final-day2.
        ls_response-Daterangeval3 = wa_final-day3.
        ls_response-Daterangeval4 = wa_final-day4.
        ls_response-Daterangeval5 = wa_final-day5.
        ls_response-Daterangeval6 = wa_final-day6.
        ls_response-Daterangeval7 = wa_final-day7.
*        ls_response-Daterange1 = wa_final-day1.
*        IF wa_final-day1 IS NOT INITIAL.
*          ls_response-Daterangeval1 = '0.00'.
*        ENDIF.
*        IF wa_final-day2 IS NOT INITIAL.
*          ls_response-Daterangeval2 = '0.00'.
*        ENDIF.
*
*        IF wa_final-day3 IS NOT INITIAL.
*          ls_response-Daterangeval3 = '0.00'.
*        ENDIF.
*
*        IF wa_final-day4 IS NOT INITIAL.
*          ls_response-Daterangeval4 = '0.00'.
*        ENDIF.
*
*
*        IF wa_final-day5 IS NOT INITIAL.
*          ls_response-Daterangeval5 = '0.00'.
*        ENDIF.
*
*        IF wa_final-day6 IS NOT INITIAL.
*          ls_response-Daterangeval6 = '0.00'.
*        ENDIF.
*
*        ls_response-Daterangeval2 = wa_final-day2.
*        ls_response-Daterangeval3 = wa_final-day3.
*        ls_response-Daterangeval4 = wa_final-day4.
*        ls_response-Daterangeval5 = wa_final-day5.
*        ls_response-Daterangeval6 = wa_final-day6.

        APPEND ls_response TO lt_response.
        CLEAR wa_final.
      ENDLOOP.

      LOOP AT lt_sort INTO DATA(ls_sort).
        CASE ls_sort-element_name.
          WHEN 'COMPANYCODE'.
            IF ls_sort-descending = 'X'.
              SORT lt_response BY companycode DESCENDING.
            ELSE.
              SORT lt_response BY companycode ASCENDING.
            ENDIF.

          WHEN 'CUSTOMERCODE'.
            IF ls_sort-descending = 'X'.
              SORT lt_response BY customercode DESCENDING.
            ELSE.
              SORT lt_response BY customercode ASCENDING.
            ENDIF.

          WHEN 'CUSTOMERNAME'.
            IF ls_sort-descending = 'X'.
              SORT lt_response BY customername DESCENDING.
            ELSE.
              SORT lt_response BY customername ASCENDING.
            ENDIF.

          WHEN 'DATERANGEVAL1'.
            IF ls_sort-descending = 'X'.
              SORT lt_response BY Daterangeval1 DESCENDING.
            ELSE.
              SORT lt_response BY Daterangeval1 ASCENDING.
            ENDIF.

          WHEN 'DATERANGEVAL2'.
            IF ls_sort-descending = 'X'.
              SORT lt_response BY Daterangeval2 DESCENDING.
            ELSE.
              SORT lt_response BY Daterangeval2 ASCENDING.
            ENDIF.

          WHEN 'DATERANGEVAL3'.
            IF ls_sort-descending = 'X'.
              SORT lt_response BY Daterangeval3 DESCENDING.
            ELSE.
              SORT lt_response BY Daterangeval3 ASCENDING.
            ENDIF.

          WHEN 'DATERANGEVAL4'.
            IF ls_sort-descending = 'X'.
              SORT lt_response BY Daterangeval4 DESCENDING.
            ELSE.
              SORT lt_response BY Daterangeval4 ASCENDING.
            ENDIF.

          WHEN 'DATERANGEVAL5'.
            IF ls_sort-descending = 'X'.
              SORT lt_response BY Daterangeval5 DESCENDING.
            ELSE.
              SORT lt_response BY Daterangeval5 ASCENDING.
            ENDIF.

          WHEN 'DATERANGEVAL6'.
            IF ls_sort-descending = 'X'.
              SORT lt_response BY Daterangeval6 DESCENDING.
            ELSE.
              SORT lt_response BY Daterangeval6 ASCENDING.
            ENDIF.

          WHEN 'AMOUNTINCOMPANYCODECURRENCY'.
            IF ls_sort-descending = 'X'.
              SORT lt_response BY AmountInCompanyCodeCurrency DESCENDING.
            ELSE.
              SORT lt_response BY AmountInCompanyCodeCurrency ASCENDING.
            ENDIF.

          WHEN 'RECANCILATIONACCOUNT'.
            IF ls_sort-descending = 'X'.
              SORT lt_response BY recancilationaccount DESCENDING.
            ELSE.
              SORT lt_response BY recancilationaccount ASCENDING.
            ENDIF.
        ENDCASE.
      ENDLOOP.





      IF lt_sort IS INITIAL.
        SORT lt_response BY customercode.
      ENDIF.

      lv_max_rows = lv_skip + lv_top.
      IF lv_skip > 0.
        lv_skip = lv_skip + 1.
      ENDIF.

      CLEAR lt_responseout.
      LOOP AT lt_response ASSIGNING FIELD-SYMBOL(<lfs_out_line_item>) FROM lv_skip TO lv_max_rows.
        ls_responseout = <lfs_out_line_item>.
        APPEND ls_responseout TO lt_responseout.
      ENDLOOP.

      io_response->set_total_number_of_records( lines( lt_response ) ).
      io_response->set_data( lt_responseout ).

    ENDIF.


  ENDMETHOD.
ENDCLASS.
