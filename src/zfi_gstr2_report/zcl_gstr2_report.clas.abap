CLASS zcl_gstr2_report DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_rap_query_provider .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_GSTR2_REPORT IMPLEMENTATION.


  METHOD if_rap_query_provider~select.

    IF io_request->is_data_requested( ).

      DATA: lt_response    TYPE TABLE OF zfi_gstr2_ce,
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
        IF  ls_filter_cond-name = 'SUPPLIERINVOICE'.
          DATA(lt_invoice) = ls_filter_cond-range[].
        ELSEIF ls_filter_cond-name = 'TRANS_TYPE'.
          DATA(lt_transtype) = ls_filter_cond-range[].
        ELSEIF ls_filter_cond-name = 'COMPANYCODE'.
          DATA(lt_bukrs) = ls_filter_cond-range[].
        ELSEIF ls_filter_cond-name = 'INVOICE_DATE'.
          DATA(lt_invdate) = ls_filter_cond-range[].
        ELSEIF ls_filter_cond-name = 'FISCALYEARVALUE'.
          DATA(lt_gjahr) = ls_filter_cond-range[].
        ELSEIF ls_filter_cond-name = 'BP_CODE'.
          DATA(lt_lifnr) = ls_filter_cond-range[].
 ENDIF.
      ENDLOOP.

      DATA lv_lifnr TYPE c LENGTH 10.
      LOOP AT lt_lifnr INTO DATA(wa_lifnr).
        IF wa_lifnr-low IS NOT INITIAL.
          lv_lifnr = |{ wa_lifnr-low ALPHA = IN }|.
          wa_lifnr-low = lv_lifnr.
          MODIFY lt_lifnr FROM wa_lifnr.
          CLEAR lv_lifnr.
        ENDIF.
        IF wa_lifnr-high IS NOT INITIAL.
          lv_lifnr = |{ wa_lifnr-high ALPHA = IN }|.
          wa_lifnr-high = lv_lifnr.
          MODIFY lt_lifnr FROM wa_lifnr.
          CLEAR lv_lifnr.
        ENDIF.
        CLEAR : wa_lifnr.
      ENDLOOP.

      SELECT FROM zdt_pur_reg_new AS a
*      LEFT JOIN ZI_PlantTable AS b ON b~Pin = a~plantpin
      LEFT JOIN I_Supplier AS c ON c~Supplier = a~vendorcode
      LEFT JOIN I_SupplierCompany AS d ON d~Supplier = a~vendorcode AND d~CompanyCode = a~companycode
      LEFT JOIN I_GLAccountText AS e ON e~GLAccount = d~ReconciliationAccount AND e~Language = 'E'
      FIELDS a~companycode, a~fiscalyearvalue, a~supplierinvoice, a~supplierinvoiceitem,
        a~plantgst, a~plantcity, a~mirodocumenttype, a~postingdate,a~vendor_invoice_no, a~vendor_invoice_date,
        a~product,  a~productname, a~hsncode,a~materialgroup, a~materialtype," a~pouom, a~poqty,
        a~vendorcode, a~vendorname, a~vendorgstin, a~netamount,
        a~igst, a~rateigst, a~cgst, a~ratecgst, a~sgst, a~ratesgst, a~totalamount, a~taxcodename,
        a~roundoff , a~manditax, a~mandicess, a~freightval, "a~insurancechargesper,
        a~packingchargesper, a~chachargesval, a~cifvalue , a~cifandcustomduty, a~clearingcharges,
        A~reversecgst,
        A~reverseigst,
        A~reversesgst,
        a~ldguldgchgsval,
*      b~StateName, b~City,
        c~CityName,
        d~ReconciliationAccount, e~GLAccountLongName
        WHERE a~supplierinvoice IN @lt_invoice
        AND a~mirodocumenttype IN @lt_transtype
        AND a~fiscalyearvalue IN @lt_gjahr
        AND a~postingdate IN @lt_invdate AND a~companycode IN @lt_bukrs
        AND a~vendorcode IN @lt_lifnr
       INTO TABLE @DATA(it_final) PRIVILEGED ACCESS.


      LOOP AT it_final INTO DATA(wa).
        ls_response-companycode = wa-companycode.
        ls_response-fiscalyearvalue = wa-fiscalyearvalue.
        ls_response-supplierinvoice = wa-supplierinvoice.
        ls_response-supplierinvoiceitem = wa-supplierinvoiceitem.


*        ls_response-state = wa-StateName.
*
        ls_response-place_of_supply = wa-CityName.
        ls_response-GL_Code = wa-ReconciliationAccount.
        ls_response-GL_Description = wa-GLAccountLongName.


        ls_response-recipientgstin = wa-plantgst.
        ls_response-trans_type = wa-mirodocumenttype.
        ls_response-invoice_date = wa-postingdate.
        ls_response-trans_type = wa-mirodocumenttype.
        ls_response-location = wa-plantcity.
        ls_response-recipientgstin = wa-plantgst.
        ls_response-bp_invoice_num = wa-vendor_invoice_no.
        ls_response-bp_invoice_date = wa-vendor_invoice_date.
        ls_response-bp_code = wa-vendorcode.
        ls_response-bp_billing_name = wa-vendorname.
        ls_response-bp_billto_gstin = wa-vendorgstin.
        ls_response-bp_shipto_gstin = wa-vendorgstin.
        ls_response-other_charges = wa-roundoff + wa-manditax + wa-mandicess + wa-freightval
                                     + wa-packingchargesper + "wa-insurancechargesper
                                      wa-chachargesval + wa-cifvalue + wa-cifandcustomduty + wa-clearingcharges + wa-ldguldgchgsval.

        ls_response-materialcode = wa-product.
        ls_response-item_type = wa-materialtype.
        ls_response-materialdescription = wa-productname.
        ls_response-hsn_code = wa-hsncode.
        ls_response-item_group_code = wa-materialgroup.
*        ls_response- = wa-materialtype.
*        ls_response-item_qty = wa-poqty.
*        ls_response-uom = wa-pouom.
*        ls_response-rate = wa-basicrate.
        ls_response-gst_code = wa-taxcodename.

        ls_response-igst_rate = wa-rateigst.
        ls_response-IGST_amt = wa-igst.
        ls_response-cgst_rate = wa-ratecgst.
        ls_response-CGSt_amt = wa-cgst.
        ls_response-sgst_rate = wa-ratesgst.
        ls_response-SGST_amt = wa-sgst.
        ls_response-Total_Inv_Value = wa-totalamount.
        ls_response-item_taxable_value = wa-netamount.
        ls_response-reversed_igst = wa-reverseigst.
        ls_response-reversed_Sgst = wa-reverseSgst.
        ls_response-reversed_Cgst = wa-reverseCgst.

        APPEND ls_response TO lt_response.
        CLEAR : ls_response, wa.
      ENDLOOP.
      CLEAR: it_final.


      SORT lt_response BY companycode fiscalyearvalue supplierinvoice supplierinvoiceitem.

      LOOP AT lt_sort INTO DATA(ls_sort).
        CASE ls_sort-element_name.
          WHEN 'COMPANYCODE'.
            SORT lt_response BY companycode ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY companycode DESCENDING.
            ENDIF.
          WHEN 'SUPPLIERINVOICE'.
            SORT lt_response BY supplierinvoice ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY supplierinvoice DESCENDING.
            ENDIF.

            WHEN 'BP_BILLING_NAME'.
            SORT lt_response BY bp_billing_name ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY bp_billing_name DESCENDING.
            ENDIF.


            WHEN 'BP_BILLTO_GSTIN'.
            SORT lt_response BY bp_billto_gstin ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY bp_billto_gstin  DESCENDING.
            ENDIF.

             WHEN 'ITEM_TYPE'.
            SORT lt_response BY item_type ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY item_type DESCENDING.
            ENDIF.


             WHEN 'ITEM_TAXABLE_VALUE'.
            SORT lt_response BY item_taxable_value ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY item_taxable_value DESCENDING.
            ENDIF.



        WHEN 'TOTAL_INV_VALUE'.
            SORT lt_response BY Total_Inv_Value ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY Total_Inv_Value  DESCENDING.
            ENDIF.

             WHEN 'GL_cODE'.
            SORT lt_response BY GL_Code ASCENDING.
            IF ls_sort-descending = abap_true.
              SORT lt_response BY GL_Code DESCENDING.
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

    ENDIF.

  ENDMETHOD.
ENDCLASS.
