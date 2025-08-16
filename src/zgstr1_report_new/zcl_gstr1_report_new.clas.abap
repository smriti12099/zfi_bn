CLASS zcl_gstr1_report_new DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_rap_query_provider .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_GSTR1_REPORT_NEW IMPLEMENTATION.


  METHOD if_rap_query_provider~select.


*    IF io_request->is_data_requested( ).

    DATA: lt_response    TYPE TABLE OF zgstr1_ce_new,
          ls_response    LIKE LINE OF lt_response,
          lt_responseout LIKE lt_response,
          ls_responseout LIKE LINE OF lt_responseout.

    DATA(lv_top)           = io_request->get_paging( )->get_page_size( ).
    DATA(lv_skip)          = io_request->get_paging( )->get_offset( ).
    DATA(lv_max_rows) = COND #( WHEN lv_top = if_rap_query_paging=>page_size_unlimited THEN 0
                                ELSE lv_top ).

    TRY.
        DATA(lt_clause)        = io_request->get_filter( )->get_as_ranges( ).
      CATCH cx_rap_query_filter_no_range INTO DATA(lo_error).
        DATA(lv_msg) = lo_error->get_text( ).
    ENDTRY.

    DATA(lt_parameter)     = io_request->get_parameters( ).
    DATA(lt_fields)        = io_request->get_requested_elements( ).
    DATA(lt_sort)          = io_request->get_sort_elements( ).

    TRY.
        DATA(lt_filter_cond) = io_request->get_filter( )->get_as_ranges( ).
      CATCH cx_rap_query_filter_no_range INTO DATA(lx_no_sel_option).
        lv_msg = lo_error->get_text( ).
    ENDTRY.


    LOOP AT lt_filter_cond INTO DATA(ls_filter_cond).

      IF  ls_filter_cond-name = 'INVOICE'.
        DATA(lt_invoice) = ls_filter_cond-range[].
      ELSEIF ls_filter_cond-name = 'TRANS_TYPE'.
        DATA(lt_transtype) = ls_filter_cond-range[].
      ELSEIF ls_filter_cond-name = 'INVOICE_DATE'.
        DATA(lt_invdate) = ls_filter_cond-range[].
      ELSEIF ls_filter_cond-name = 'BP_CODE'.
        DATA(lt_bpcode) = ls_filter_cond-range[].
      ELSEIF ls_filter_cond-name = 'PLACE_OF_SUPPLY'.
        DATA(lt_bupla) = ls_filter_cond-range[].
      ELSEIF ls_filter_cond-name = 'SALES_ORG'.
        DATA(lt_salesorg) = ls_filter_cond-range[].
      ELSEIF ls_filter_cond-name = 'BILL_TO_GSTIN'.
        DATA(lt_billtogstin) = ls_filter_cond-range[].
      ENDIF.
    ENDLOOP.

    LOOP AT lt_bpcode INTO DATA(ls_code).
      DATA lv_custcode TYPE c LENGTH 10.
      IF ls_code-low IS NOT INITIAL.
        lv_custcode = |{ ls_code-low ALPHA = IN }|.
        ls_code-low = lv_custcode.
        CLEAR lv_custcode.
      ENDIF.
      IF ls_code-high IS NOT INITIAL.
        lv_custcode = |{ ls_code-high ALPHA = IN }|.
        ls_code-high = lv_custcode.
        CLEAR lv_custcode.
      ENDIF.
      MODIFY lt_bpcode FROM ls_code.
    ENDLOOP.

     LOOP AT lt_invoice INTO DATA(ls_inv).
      DATA lv_inv TYPE c LENGTH 10.
      IF ls_inv-low IS NOT INITIAL.
        lv_inv = |{ ls_inv-low ALPHA = IN }|.
        ls_inv-low = lv_inv.
        CLEAR lv_inv.
      ENDIF.
      IF ls_inv-high IS NOT INITIAL.
        lv_inv = |{ ls_inv-high ALPHA = IN }|.
        ls_inv-high = lv_inv.
        CLEAR lv_inv.
      ENDIF.
      MODIFY lt_invoice FROM ls_inv.
    ENDLOOP.






    SELECT FROM zsales_reg_tb AS a
    FIELDS a~customer, a~product, a~invoiceno, a~itemno, a~invoicetype, a~salesordertypedesc, a~invoicedate,
    a~billtopartycode, a~billtopartyname, a~soldtocustomergstinno, a~businessplace,
    a~materialgroupcode, a~matgroupcodedescription, a~itemdescription, a~hsncode, a~salesinvoicequantity,
    a~salesinvoiceqtyuom, a~salesinvoiceunitprice, a~salesinvoicenetweight,
    a~salesinvoicetaxableamount, a~igstpercentage, a~igstamount, a~cgstpercentage, a~cgstamount, a~sgstpercentage,
    a~sgstamount, a~tcspercentage, a~tcsamount, a~invoiceamount ,
    a~invoicedocumenttypedes, a~salesorganization, a~accountingdocno,
    a~referenceinvoiceno, a~refinvoicedate, a~billtopartystate
    WHERE a~invoiceno IN @lt_invoice AND a~invoicetype IN @lt_transtype AND
    a~invoicedate IN @lt_invdate AND a~billtopartycode IN @lt_bpcode AND
    a~businessplace  IN @lt_bupla AND a~salesorganization IN @lt_salesorg AND
    a~soldtocustomergstinno IN @lt_billtogstin
    INTO TABLE @DATA(it_final) PRIVILEGED ACCESS.

************** GST CODE & TYPE
    SELECT FROM i_operationalacctgdocitem AS a
    FIELDS a~TaxCode, a~AccountingDocument, a~TransactionTypeDetermination, a~DocumentDate
    WHERE a~TaxCode IS NOT INITIAL AND a~TransactionTypeDetermination IS NOT INITIAL
    AND a~DocumentDate IS NOT INITIAL
    INTO TABLE @DATA(it_taxcode) PRIVILEGED ACCESS.


    SELECT FROM I_CustomerCompany AS a
    LEFT JOIN I_GLAccountText AS b ON b~GLAccount = a~ReconciliationAccount AND b~Language = 'E'
    FIELDS a~Customer, a~ReconciliationAccount, b~GLAccountLongName
    WHERE a~Customer <> '' AND a~ReconciliationAccount <> '' AND b~GLAccountLongName <> '' "@it_final-customer
    INTO TABLE @DATA(it_gl) PRIVILEGED ACCESS.


    LOOP AT it_final ASSIGNING FIELD-SYMBOL(<fs_final>).

      ls_response-invoice              = <fs_final>-invoiceno.
      ls_response-lineitemno          = <fs_final>-itemno.
      ls_response-trans_type          = <fs_final>-invoicetype.
      ls_response-trans_type_desc     = <fs_final>-invoicedocumenttypedes.
      ls_response-invoice_date        = <fs_final>-invoicedate.
      ls_response-bp_code             = <fs_final>-billtopartycode.
      ls_response-bp_billing_name     = <fs_final>-billtopartyname.
      ls_response-bp_billto_gstin     = <fs_final>-soldtocustomergstinno.
      ls_response-bp_shipto_gstin     = <fs_final>-soldtocustomergstinno.
      ls_response-place_of_supply     = <fs_final>-businessplace.
      ls_response-item_group_code     = <fs_final>-materialgroupcode.
      ls_response-item_group          = <fs_final>-matgroupcodedescription.
      ls_response-materialno          = <fs_final>-product.
      ls_response-materialdescription = <fs_final>-itemdescription.
      ls_response-hsn_code            = <fs_final>-hsncode.
      ls_response-item_qty            = <fs_final>-salesinvoicequantity.
      ls_response-uom                 = <fs_final>-salesinvoiceqtyuom.
      ls_response-rate                = <fs_final>-salesinvoiceunitprice.
      ls_response-weight              = <fs_final>-salesinvoicenetweight.
      ls_response-taxable_value       = <fs_final>-salesinvoicetaxableamount.
      ls_response-igst_rate           = <fs_final>-igstpercentage.
      ls_response-IGST_amt            = <fs_final>-igstamount.
      ls_response-cgst_rate           = <fs_final>-cgstpercentage.
      ls_response-CGSt_amt            = <fs_final>-cgstamount.
      ls_response-sgst_rate           = <fs_final>-sgstpercentage.
      ls_response-sGST_amt            = <fs_final>-sgstamount.
      ls_response-tcs_rate            = <fs_final>-tcspercentage.
      ls_response-tcs_amt             = <fs_final>-tcsamount.
      ls_response-Total_Inv_Value     = <fs_final>-invoiceamount.
      ls_response-businessplace       = <fs_final>-billtopartystate.
      ls_response-salesorganization   = <fs_final>-salesorganization.
      ls_response-referenceinvoiceno  = <fs_final>-referenceinvoiceno.
      ls_response-refinvoicedate      = <fs_final>-refinvoicedate.
      ls_response-soldtocustomergstinno = <fs_final>-soldtocustomergstinno.

      READ TABLE it_gl ASSIGNING FIELD-SYMBOL(<fs_gl>) WITH KEY Customer = <fs_final>-customer.
      IF <fs_gl> IS ASSIGNED.
        ls_response-GL_Code        = <fs_gl>-ReconciliationAccount.
        ls_response-GL_Description = <fs_gl>-GLAccountLongName.
        UNASSIGN <fs_gl>.
      ENDIF.

      READ TABLE it_taxcode ASSIGNING FIELD-SYMBOL(<fs_taxcode>)
        WITH KEY AccountingDocument = <fs_final>-accountingdocno
                 DocumentDate       = <fs_final>-refinvoicedate.
      IF <fs_taxcode> IS ASSIGNED.
        ls_response-gst_code = <fs_taxcode>-TaxCode.
        ls_response-gst_type = <fs_taxcode>-TransactionTypeDetermination.
        UNASSIGN <fs_taxcode>.
      ENDIF.

      APPEND ls_response TO lt_response.
      CLEAR ls_response.

    ENDLOOP.

    CLEAR it_final.


*    SORT lt_response BY invoice lineitemno.

     LOOP AT lt_sort INTO DATA(ls_sort).
      CASE ls_sort-element_name.
        WHEN 'INVOICE'.
          SORT lt_response BY INVOICE ASCENDING.
          IF ls_sort-descending = abap_true.
            SORT lt_response BY INVOICE DESCENDING.
          ENDIF.
*
          WHEN 'BP_CODE'.
            SORT lt_response BY  BP_CODE ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY BP_CODE DESCENDING.
            ENDIF.
*
*
             WHEN 'INVOICE_DATE'.
            SORT lt_response  BY invoice_date ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response  BY invoice_date DESCENDING.
            ENDIF.
*
            WHEN 'BP_BILLTO_GSTIN'.
            SORT lt_response BY bp_billto_gstin ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY bp_billto_gstin DESCENDING.
            ENDIF.
*
            WHEN 'BP_SHIPTO_GSTIN'.
            SORT lt_response BY bp_shipto_gstin ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY bp_shipto_gstin DESCENDING.
            ENDIF.
*
            WHEN 'ITEM_QTY'.
            SORT lt_response BY item_qty ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY item_qty DESCENDING.
            ENDIF.
*
*
          WHEN 'TAXABLE_VALUE'.
            SORT lt_response BY taxable_value ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY taxable_value DESCENDING.
            ENDIF.
*
*
          WHEN 'TOTAL_INV_VALUE'.
            SORT lt_response BY Total_Inv_Value ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY Total_Inv_Value DESCENDING.
            ENDIF.
*
*
          WHEN 'GL_CODE'.
            SORT lt_response BY GL_Code ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY GL_Code DESCENDING.
            ENDIF.

*
              WHEN 'SALESORGANIZATION'.
            SORT lt_response BY salesorganization ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY salesorganization DESCENDING.
            ENDIF.

              WHEN 'SOLDTOCUSTOMERGSTINNO'.
            SORT lt_response BY salesorganization ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY salesorganization DESCENDING.
            ENDIF.

              WHEN 'REFERENCEINVOICENO'.
            SORT lt_response BY salesorganization ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY salesorganization DESCENDING.
            ENDIF.


      ENDCASE.
    ENDLOOP.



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


*    ENDIF.


  ENDMETHOD.
ENDCLASS.
