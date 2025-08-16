CLASS zcl_copa_report DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
            INTERFACES if_rap_query_provider.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_COPA_REPORT IMPLEMENTATION.


    METHOD if_rap_query_provider~select.

      IF io_request->is_data_requested(  ).
        DATA: lt_response    TYPE TABLE OF zcds_copa,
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
          IF ls_filter_cond-name = 'GLACCOUNT'.
            DATA(lt_glaccount) = ls_filter_cond-range[].
          ELSEIF ls_filter_cond-name = 'COMPANY_CODE'.
            DATA(lt_companycode) = ls_filter_cond-range[].
          ELSEIF ls_filter_cond-name = 'FISCAL_YEAR'.
            DATA(lt_year) = ls_filter_cond-range[].
          ELSEIF ls_filter_cond-name = 'PROFIT_CENTER'.
            DATA(lt_profitcenter) = ls_filter_cond-range[] .
          ELSEIF ls_filter_cond-name = 'ACTUAL'.
            DATA(lt_actual) = ls_filter_cond-range[] .
          ELSEIF ls_filter_cond-name = 'ALLOCATED_TYPE'.
            DATA(lt_allocatedtype) = ls_filter_cond-range[] .
          ELSEIF ls_filter_cond-name = 'COGS_TYPE'.
            DATA(lt_cogstype) = ls_filter_cond-range[] .
          ELSEIF ls_filter_cond-name = 'COGM_TYPE'.
            DATA(lt_cogmtype) = ls_filter_cond-range[] .
          ENDIF.
        ENDLOOP.



      ENDIF.

    ENDMETHOD.
ENDCLASS.
