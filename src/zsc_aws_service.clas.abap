"! <p class="shorttext synchronized">Consumption model for client proxy - generated</p>
"! This class has been generated based on the metadata with namespace
"! <em>AWS.S3</em>
CLASS zsc_aws_service DEFINITION
  PUBLIC
  INHERITING FROM /iwbep/cl_v4_abs_pm_model_prov
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES:
      "! <p class="shorttext synchronized">S3Request</p>
      BEGIN OF tys_s_3_request,
        "! <em>Key property</em> arn
        arn TYPE string,
      END OF tys_s_3_request,
      "! <p class="shorttext synchronized">List of S3Request</p>
      tyt_s_3_request TYPE STANDARD TABLE OF tys_s_3_request WITH DEFAULT KEY.


    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the entity sets</p>
      "! <p><strong>Missing Elements</strong></p>
      "! <p>Some elements are missing because they require features not supported by the client proxy-framework or have missing dependencies.<br/> These elements are shown in the following list:</p>
      "! <ul>
      "! <li><strong>ResponseSet</strong>: Entity Set 'ResponseSet'  skipped, Entity Type 'S3Response' is missing
      "! </ul>
      BEGIN OF gcs_entity_set,
        "! RequestSet
        "! <br/> Collection of type 'S3Request'
        request_set TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'REQUEST_SET',
      END OF gcs_entity_set .

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for complex types</p>
      BEGIN OF gcs_complex_type,
         "! Dummy field - Structure must not be empty
         dummy TYPE int1 VALUE 0,
      END OF gcs_complex_type.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for entity types</p>
      "! <p><strong>Missing Elements</strong></p>
      "! <p>Some elements are missing because they require features not supported by the client proxy-framework or have missing dependencies.<br/> These elements are shown in the following list:</p>
      "! <ul>
      "! <li><strong>S3Response</strong>: Entity Type skipped. Creation of Entity Type 'S3Response' ended with error: Key property must not be nullable
      "! </ul>
      BEGIN OF gcs_entity_type,
        "! <p class="shorttext synchronized">Internal names for S3Request</p>
        "! See also structure type {@link ..tys_s_3_request}
        BEGIN OF s_3_request,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF s_3_request,
      END OF gcs_entity_type.


    METHODS /iwbep/if_v4_mp_basic_pm~define REDEFINITION.


  PRIVATE SECTION.

    "! <p class="shorttext synchronized">Model</p>
    DATA mo_model TYPE REF TO /iwbep/if_v4_pm_model.


    "! <p class="shorttext synchronized">Define S3Request</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_s_3_request RAISING /iwbep/cx_gateway.

ENDCLASS.



CLASS ZSC_AWS_SERVICE IMPLEMENTATION.


  METHOD /iwbep/if_v4_mp_basic_pm~define.

    mo_model = io_model.
    mo_model->set_schema_namespace( 'AWS.S3' ) ##NO_TEXT.

    def_s_3_request( ).

  ENDMETHOD.


  METHOD def_s_3_request.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'S_3_REQUEST'
                                    is_structure              = VALUE tys_s_3_request( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'S3Request' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'REQUEST_SET' ).
    lo_entity_set->set_edm_name( 'RequestSet' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'ARN' ).
    lo_primitive_property->set_edm_name( 'arn' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

  ENDMETHOD.
ENDCLASS.
