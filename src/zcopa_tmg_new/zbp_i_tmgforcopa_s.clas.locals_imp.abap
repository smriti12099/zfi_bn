CLASS lhc_rap_tdat_cts DEFINITION FINAL.
  PUBLIC SECTION.
    CLASS-METHODS:
      get
        RETURNING
          VALUE(result) TYPE REF TO if_mbc_cp_rap_tdat_cts.

ENDCLASS.

CLASS lhc_rap_tdat_cts IMPLEMENTATION.
  METHOD get.
    result = mbc_cp_api=>rap_tdat_cts( tdat_name = 'ZTMGFORCOPA'
                                       table_entity_relations = VALUE #(
                                         ( entity = 'TmgForCopa' table = 'ZDT_TMG' )
                                       ) ) ##NO_TEXT.
  ENDMETHOD.
ENDCLASS.
CLASS lhc_zi_tmgforcopa_s DEFINITION FINAL INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_instance_features FOR INSTANCE FEATURES
        IMPORTING
                  keys   REQUEST requested_features FOR TmgForCopaAll
        RESULT    result,
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR TmgForCopaAll
        RESULT result.
ENDCLASS.

CLASS lhc_zi_tmgforcopa_s IMPLEMENTATION.
  METHOD get_instance_features.
    DATA: edit_flag            TYPE abp_behv_op_ctrl    VALUE if_abap_behv=>fc-o-enabled.

    IF lhc_rap_tdat_cts=>get( )->is_editable( ) = abap_false.
      edit_flag = if_abap_behv=>fc-o-disabled.
    ENDIF.
    result = VALUE #( FOR key IN keys (
               %tky = key-%tky
               %action-edit = edit_flag
               %assoc-_TmgForCopa = edit_flag ) ).
  ENDMETHOD.
  METHOD get_global_authorizations.
    AUTHORITY-CHECK OBJECT 'S_TABU_NAM' ID 'TABLE' FIELD 'ZI_TMGFORCOPA' ID 'ACTVT' FIELD '02'.
    DATA(is_authorized) = COND #( WHEN sy-subrc = 0 THEN if_abap_behv=>auth-allowed
                                  ELSE if_abap_behv=>auth-unauthorized ).
    result-%update      = is_authorized.
    result-%action-Edit = is_authorized.
  ENDMETHOD.
ENDCLASS.
CLASS lsc_zi_tmgforcopa_s DEFINITION FINAL INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.
    METHODS:
      save_modified REDEFINITION.
ENDCLASS.

CLASS lsc_zi_tmgforcopa_s IMPLEMENTATION.
  METHOD save_modified ##NEEDED.
  ENDMETHOD.
ENDCLASS.
CLASS lhc_zi_tmgforcopa DEFINITION FINAL INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_features FOR GLOBAL FEATURES
        IMPORTING
        REQUEST requested_features FOR TmgForCopa
        RESULT result,
      copytmgforcopa FOR MODIFY
        IMPORTING
          keys FOR ACTION TmgForCopa~CopyTmgForCopa,
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR TmgForCopa
        RESULT result,
      get_instance_features FOR INSTANCE FEATURES
        IMPORTING
                  keys   REQUEST requested_features FOR TmgForCopa
        RESULT    result,
      fill_descrip FOR DETERMINE ON MODIFY
        IMPORTING keys FOR TmgForCopa~fill_descrip.
ENDCLASS.

CLASS lhc_zi_tmgforcopa IMPLEMENTATION.
  METHOD get_global_features.
    DATA edit_flag TYPE abp_behv_op_ctrl VALUE if_abap_behv=>fc-o-enabled.
    IF lhc_rap_tdat_cts=>get( )->is_editable( ) = abap_false.
      edit_flag = if_abap_behv=>fc-o-disabled.
    ENDIF.
    result-%update = edit_flag.
    result-%delete = edit_flag.
  ENDMETHOD.
  METHOD copytmgforcopa.
    DATA new_TmgForCopa TYPE TABLE FOR CREATE ZI_TmgForCopa_S\_TmgForCopa.

    IF lines( keys ) > 1.
      INSERT mbc_cp_api=>message( )->get_select_only_one_entry( ) INTO TABLE reported-%other.
      failed-TmgForCopa = VALUE #( FOR fkey IN keys ( %tky = fkey-%tky ) ).
      RETURN.
    ENDIF.

    READ ENTITIES OF ZI_TmgForCopa_S IN LOCAL MODE
      ENTITY TmgForCopa
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(ref_TmgForCopa)
        FAILED DATA(read_failed).

    IF ref_TmgForCopa IS NOT INITIAL.
      ASSIGN ref_TmgForCopa[ 1 ] TO FIELD-SYMBOL(<ref_TmgForCopa>).
      DATA(key) = keys[ KEY draft %tky = <ref_TmgForCopa>-%tky ].
      DATA(key_cid) = key-%cid.
      APPEND VALUE #(
        %tky-SingletonID = 1
        %is_draft = <ref_TmgForCopa>-%is_draft
        %target = VALUE #( (
          %cid = key_cid
          %is_draft = <ref_TmgForCopa>-%is_draft
          %data = CORRESPONDING #( <ref_TmgForCopa> EXCEPT
          SingletonID
        ) ) )
      ) TO new_TmgForCopa ASSIGNING FIELD-SYMBOL(<new_TmgForCopa>).
      <new_TmgForCopa>-%target[ 1 ]-Glaccount = key-%param-Glaccount.
      <new_TmgForCopa>-%target[ 1 ]-Header = key-%param-Header.
      <new_TmgForCopa>-%target[ 1 ]-LevelCopa = key-%param-LevelCopa.

      MODIFY ENTITIES OF ZI_TmgForCopa_S IN LOCAL MODE
        ENTITY TmgForCopaAll CREATE BY \_TmgForCopa
        FIELDS (
                 Glaccount
                 Header
                 GroupCopa
                 LevelCopa
                 SubGroupCopa
                 GlTypeCopa
                 GlDescCopa
               ) WITH new_TmgForCopa
        MAPPED DATA(mapped_create)
        FAILED failed
        REPORTED reported.

      mapped-TmgForCopa = mapped_create-TmgForCopa.
    ENDIF.

    INSERT LINES OF read_failed-TmgForCopa INTO TABLE failed-TmgForCopa.

    IF failed-TmgForCopa IS INITIAL.
      reported-TmgForCopa = VALUE #( FOR created IN mapped-TmgForCopa (
                                                 %cid = created-%cid
                                                 %action-CopyTmgForCopa = if_abap_behv=>mk-on
                                                 %msg = mbc_cp_api=>message( )->get_item_copied( )
                                                 %path-TmgForCopaAll-%is_draft = created-%is_draft
                                                 %path-TmgForCopaAll-SingletonID = 1 ) ).
    ENDIF.
  ENDMETHOD.
  METHOD get_global_authorizations.
    AUTHORITY-CHECK OBJECT 'S_TABU_NAM' ID 'TABLE' FIELD 'ZI_TMGFORCOPA' ID 'ACTVT' FIELD '02'.
    DATA(is_authorized) = COND #( WHEN sy-subrc = 0 THEN if_abap_behv=>auth-allowed
                                  ELSE if_abap_behv=>auth-unauthorized ).
    result-%action-CopyTmgForCopa = is_authorized.
  ENDMETHOD.
  METHOD get_instance_features.
    result = VALUE #( FOR row IN keys ( %tky = row-%tky
                                        %action-CopyTmgForCopa = COND #( WHEN row-%is_draft = if_abap_behv=>mk-off THEN if_abap_behv=>fc-o-disabled ELSE if_abap_behv=>fc-o-enabled )
    ) ).
  ENDMETHOD.




  METHOD fill_descrip.

    LOOP AT keys ASSIGNING FIELD-SYMBOL(<wa_keys>).

      SELECT SINGLE FROM I_GLAccountInChartOfAccounts AS a
      LEFT JOIN I_GLAccountTextRawData AS b ON a~GLAccount = b~GLAccount
      FIELDS a~GLAccount,a~GLAccountType , b~GLAccountLongName
      WHERE a~GLAccount = @<wa_keys>-Glaccount
      INTO @DATA(lv_glaccountlongname) PRIVILEGED ACCESS.

      IF lv_glaccountlongname IS NOT INITIAL.
        MODIFY ENTITIES OF ZI_TmgForCopa_S IN LOCAL MODE
          ENTITY TmgForCopa
            UPDATE FIELDS ( GlDescCopa GlTypeCopa )
            WITH VALUE #( (
              %tky    = <wa_keys>-%tky
              GlDescCopa = lv_glaccountlongname-GLAccountLongName
              GlTypeCopa = lv_glaccountlongname-GLAccountType
            ) ).
      ENDIF.
      CLEAR : lv_glaccountlongname.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
