CLASS lhc_zr_rap_s3_conn DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR ZrRapS3Conn
        RESULT result,
      openS3Url FOR MODIFY
        IMPORTING keys FOR ACTION ZrRapS3Conn~openS3Url RESULT result.
ENDCLASS.

CLASS lhc_zr_rap_s3_conn IMPLEMENTATION.
  METHOD get_global_authorizations.
  ENDMETHOD.
  METHOD openS3Url.

    " Read entity instances to get S3Arn
    READ ENTITIES OF zr_rap_s3_conn IN LOCAL MODE
      ENTITY ZrRapS3Conn
        FIELDS ( S3Arn )
        WITH CORRESPONDING #( keys )
      RESULT DATA(entities)
      FAILED failed.

    " Process each entity
    LOOP AT entities ASSIGNING FIELD-SYMBOL(<entity>).
      TRY.
          " Prepare simplified request JSON: { "arn": <S3Arn> }
          DATA: BEGIN OF ls_request,
                  arn TYPE string,
                END OF ls_request.
          ls_request-arn = <entity>-S3Arn.

          " Serialize to JSON
          DATA(lv_request_json) = /ui2/cl_json=>serialize( data = ls_request compress = abap_true pretty_name = /ui2/cl_json=>pretty_mode-camel_case ).

          " Create HTTP client via communication arrangement (cloud-compliant)
          DATA(lo_http_client) = cl_web_http_client_manager=>create_by_http_destination(
            i_destination = cl_http_destination_provider=>create_by_comm_arrangement(
              comm_scenario  = 'ZAWSPRESIGN_CSEN_000'
              service_id     = 'ZOS_PRESIGNED_URL_REST'
            )
          ).

          " Build and configure the request
          DATA(lo_request) = lo_http_client->get_http_request( ).
          lo_request->set_uri_path( i_uri_path = '/http/generatePresignedUrl' ).  " Relative path to iFlow trigger
          lo_request->set_content_type( 'application/json' ).
          lo_request->set_text( lv_request_json ).

          " Execute and get response (use correct constant for POST)
          DATA(lo_response) = lo_http_client->execute( i_method = if_web_http_client=>post ).
          DATA(lv_response_json) = lo_response->get_text( ).
          DATA(lv_status) = lo_response->get_status( )-code.

          IF lv_status <> 200.
            " Handle non-200 status without RAISE - use reported/failed
            APPEND VALUE #( %tky = <entity>-%tky
                            %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                          text     = |HTTP error: Status { lv_status } from iFlow| ) )
              TO reported-zrraps3conn.
            APPEND VALUE #( %tky = <entity>-%tky ) TO failed-zrraps3conn.
            CONTINUE.  " Skip further processing for this entity
          ENDIF.

          " Parse response JSON
          DATA: BEGIN OF ls_response,
                  presignedUrl TYPE string,
                  bucket       TYPE string,  " Optional, ignore if not needed
                  objectKey    TYPE string,
                  region       TYPE string,
                  expiresIn    TYPE string,
                  generatedAt  TYPE string,
                END OF ls_response.
          /ui2/cl_json=>deserialize( EXPORTING json = lv_response_json pretty_name = /ui2/cl_json=>pretty_mode-camel_case CHANGING data = ls_response ).

          " Update entity with pre-signed URL
          MODIFY ENTITIES OF zr_rap_s3_conn IN LOCAL MODE
            ENTITY ZrRapS3Conn
              UPDATE FIELDS ( S3Url )
              WITH VALUE #( ( %tky  = <entity>-%tky
                              S3Url = ls_response-presignedUrl ) )
            FAILED failed
            REPORTED reported.

          " Add success message if no failure
          IF NOT line_exists( failed-zrraps3conn[ %tky = <entity>-%tky ] ).
            APPEND VALUE #( %tky = <entity>-%tky
                            %msg = new_message_with_text( severity = if_abap_behv_message=>severity-success
                                                          text     = 'Pre-signed URL generated successfully.' ) )
              TO reported-zrraps3conn.
          ENDIF.

        CATCH cx_web_http_client_error cx_http_dest_provider_error INTO DATA(lx_http_error).
          " Handle HTTP/communication errors
          APPEND VALUE #( %tky = <entity>-%tky
                          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                        text     = lx_http_error->get_text( ) ) )
            TO reported-zrraps3conn.
          APPEND VALUE #( %tky = <entity>-%tky ) TO failed-zrraps3conn.

        CATCH cx_root INTO DATA(lx_general).
          " General error handling
          APPEND VALUE #( %tky = <entity>-%tky
                          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                        text     = lx_general->get_text( ) ) )
            TO reported-zrraps3conn.
          APPEND VALUE #( %tky = <entity>-%tky ) TO failed-zrraps3conn.
      ENDTRY.
    ENDLOOP.

    " Read updated entities for result (returns updated $self)
    READ ENTITIES OF zr_rap_s3_conn IN LOCAL MODE
      ENTITY ZrRapS3Conn
        ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(updated_entities)
      FAILED failed.

    result = VALUE #( FOR entity IN updated_entities ( %tky   = entity-%tky
                                                      %param = entity ) ).
  ENDMETHOD.

ENDCLASS.
