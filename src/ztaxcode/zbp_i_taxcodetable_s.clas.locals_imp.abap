CLASS lhc_rap_tdat_cts DEFINITION FINAL.
  PUBLIC SECTION.
    CLASS-METHODS:
      get
        RETURNING
          VALUE(result) TYPE REF TO if_mbc_cp_rap_tdat_cts.

ENDCLASS.

CLASS lhc_rap_tdat_cts IMPLEMENTATION.
  METHOD get.
    result = mbc_cp_api=>rap_tdat_cts( tdat_name = 'ZTAXCODETABLE'
                                       table_entity_relations = VALUE #(
                                         ( entity = 'TaxCodeTable' table = 'ZTAXCODE' )
                                       ) ) ##NO_TEXT.
  ENDMETHOD.
ENDCLASS.
CLASS lhc_zi_taxcodetable_s DEFINITION FINAL INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_instance_features FOR INSTANCE FEATURES
        IMPORTING
                  keys   REQUEST requested_features FOR TaxCodeTableAll
        RESULT    result,
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR TaxCodeTableAll
        RESULT result.
ENDCLASS.

CLASS lhc_zi_taxcodetable_s IMPLEMENTATION.
  METHOD get_instance_features.
    DATA: edit_flag            TYPE abp_behv_op_ctrl    VALUE if_abap_behv=>fc-o-enabled.

    IF lhc_rap_tdat_cts=>get( )->is_editable( ) = abap_false.
      edit_flag = if_abap_behv=>fc-o-disabled.
    ENDIF.
    result = VALUE #( FOR key IN keys (
               %tky = key-%tky
               %action-edit = edit_flag
               %assoc-_TaxCodeTable = edit_flag ) ).
  ENDMETHOD.
  METHOD get_global_authorizations.
    AUTHORITY-CHECK OBJECT 'S_TABU_NAM' ID 'TABLE' FIELD 'ZI_TAXCODETABLE' ID 'ACTVT' FIELD '02'.
    DATA(is_authorized) = COND #( WHEN sy-subrc = 0 THEN if_abap_behv=>auth-allowed
                                  ELSE if_abap_behv=>auth-unauthorized ).
    result-%update      = is_authorized.
    result-%action-Edit = is_authorized.
  ENDMETHOD.
ENDCLASS.
CLASS lsc_zi_taxcodetable_s DEFINITION FINAL INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.
    METHODS:
      save_modified REDEFINITION.
ENDCLASS.

CLASS lsc_zi_taxcodetable_s IMPLEMENTATION.
  METHOD save_modified ##NEEDED.
  ENDMETHOD.
ENDCLASS.
CLASS lhc_zi_taxcodetable DEFINITION FINAL INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_features FOR GLOBAL FEATURES
        IMPORTING
        REQUEST requested_features FOR TaxCodeTable
        RESULT result,
      copytaxcodetable FOR MODIFY
        IMPORTING
          keys FOR ACTION TaxCodeTable~CopyTaxCodeTable,
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR TaxCodeTable
        RESULT result,
      get_instance_features FOR INSTANCE FEATURES
        IMPORTING
                  keys   REQUEST requested_features FOR TaxCodeTable
        RESULT    result,
      fill_description FOR DETERMINE ON SAVE
        IMPORTING keys FOR TaxCodeTable~fill_description.
ENDCLASS.

CLASS lhc_zi_taxcodetable IMPLEMENTATION.
  METHOD get_global_features.
    DATA edit_flag TYPE abp_behv_op_ctrl VALUE if_abap_behv=>fc-o-enabled.
    IF lhc_rap_tdat_cts=>get( )->is_editable( ) = abap_false.
      edit_flag = if_abap_behv=>fc-o-disabled.
    ENDIF.
    result-%update = edit_flag.
    result-%delete = edit_flag.
  ENDMETHOD.
  METHOD copytaxcodetable.
    DATA new_TaxCodeTable TYPE TABLE FOR CREATE ZI_TaxCodeTable_S\_TaxCodeTable.

    IF lines( keys ) > 1.
      INSERT mbc_cp_api=>message( )->get_select_only_one_entry( ) INTO TABLE reported-%other.
      failed-TaxCodeTable = VALUE #( FOR fkey IN keys ( %tky = fkey-%tky ) ).
      RETURN.
    ENDIF.

    READ ENTITIES OF ZI_TaxCodeTable_S IN LOCAL MODE
      ENTITY TaxCodeTable
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(ref_TaxCodeTable)
        FAILED DATA(read_failed).

    IF ref_TaxCodeTable IS NOT INITIAL.
      ASSIGN ref_TaxCodeTable[ 1 ] TO FIELD-SYMBOL(<ref_TaxCodeTable>).
      DATA(key) = keys[ KEY draft %tky = <ref_TaxCodeTable>-%tky ].
      DATA(key_cid) = key-%cid.
      APPEND VALUE #(
        %tky-SingletonID = 1
        %is_draft = <ref_TaxCodeTable>-%is_draft
        %target = VALUE #( (
          %cid = key_cid
          %is_draft = <ref_TaxCodeTable>-%is_draft
          %data = CORRESPONDING #( <ref_TaxCodeTable> EXCEPT
          SingletonID
          CreatedBy
          CreatedAt
          LastChangedBy
          LastChangedAt
          LocalLastChangedAt
        ) ) )
      ) TO new_TaxCodeTable ASSIGNING FIELD-SYMBOL(<new_TaxCodeTable>).
      <new_TaxCodeTable>-%target[ 1 ]-Taxcode = to_upper( key-%param-Taxcode ).

      MODIFY ENTITIES OF ZI_TaxCodeTable_S IN LOCAL MODE
        ENTITY TaxCodeTableAll CREATE BY \_TaxCodeTable
        FIELDS (
                 Taxcode
                 Description
                 Rate
                 Transactiontypedetermination
               ) WITH new_TaxCodeTable
        MAPPED DATA(mapped_create)
        FAILED failed
        REPORTED reported.

      mapped-TaxCodeTable = mapped_create-TaxCodeTable.
    ENDIF.

    INSERT LINES OF read_failed-TaxCodeTable INTO TABLE failed-TaxCodeTable.

    IF failed-TaxCodeTable IS INITIAL.
      reported-TaxCodeTable = VALUE #( FOR created IN mapped-TaxCodeTable (
                                                 %cid = created-%cid
                                                 %action-CopyTaxCodeTable = if_abap_behv=>mk-on
                                                 %msg = mbc_cp_api=>message( )->get_item_copied( )
                                                 %path-TaxCodeTableAll-%is_draft = created-%is_draft
                                                 %path-TaxCodeTableAll-SingletonID = 1 ) ).
    ENDIF.
  ENDMETHOD.
  METHOD get_global_authorizations.
    AUTHORITY-CHECK OBJECT 'S_TABU_NAM' ID 'TABLE' FIELD 'ZI_TAXCODETABLE' ID 'ACTVT' FIELD '02'.
    DATA(is_authorized) = COND #( WHEN sy-subrc = 0 THEN if_abap_behv=>auth-allowed
                                  ELSE if_abap_behv=>auth-unauthorized ).
    result-%action-CopyTaxCodeTable = is_authorized.
  ENDMETHOD.
  METHOD get_instance_features.
    result = VALUE #( FOR row IN keys ( %tky = row-%tky
                                        %action-CopyTaxCodeTable = COND #( WHEN row-%is_draft = if_abap_behv=>mk-off THEN if_abap_behv=>fc-o-disabled ELSE if_abap_behv=>fc-o-enabled )
    ) ).
  ENDMETHOD.

  METHOD fill_description.

    LOOP AT keys ASSIGNING FIELD-SYMBOL(<wa_keys>).

      SELECT SINGLE FROM I_TaxCodeText AS a
      LEFT JOIN I_TaxCodeRate AS b ON a~TaxCode = b~TaxCode AND b~Country = 'IN'
      FIELDS a~TaxCodeName , b~AccountKeyForGLAccount, b~ConditionRateRatio
      WHERE a~TaxCode = @<wa_keys>-Taxcode
      INTO @DATA(lv_taxcodename) PRIVILEGED ACCESS.


      IF lv_taxcodename IS NOT INITIAL.
        MODIFY ENTITIES OF ZI_TaxCodeTable_S IN LOCAL MODE
          ENTITY TaxCodeTable
            UPDATE FIELDS ( Description Rate Transactiontypedetermination )
            WITH VALUE #( (
              %tky    = <wa_keys>-%tky
              description = lv_taxcodename-TaxCodeName
              rate = lv_taxcodename-ConditionRateRatio
              Transactiontypedetermination = lv_taxcodename-AccountKeyForGLAccount
            ) ).
      ENDIF.
      CLEAR lv_taxcodename.
    ENDLOOP.

  ENDMETHOD.

ENDCLASS.
