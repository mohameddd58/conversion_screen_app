CLASS lhc_zi_conversion DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_conversion RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_conversion RESULT result.
    METHODS setdefaultdate FOR DETERMINE ON MODIFY
      IMPORTING keys FOR conversion~setdefaultdate.
    METHODS calculatevesselfactor FOR DETERMINE ON MODIFY
      IMPORTING keys FOR conversion~calculatevesselfactor.
    METHODS mandatoryallfields FOR VALIDATE ON SAVE
      IMPORTING keys FOR conversion~mandatoryallfields.

ENDCLASS.

CLASS lhc_zi_conversion IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD setDefaultDate.

   READ ENTITIES OF zi_conversion IN LOCAL MODE
  ENTITY Conversion
  ALL FIELDS
   WITH CORRESPONDING #( keys )
  RESULT DATA(it_date)
  FAILED data(it_faild).

  LOOP AT it_date ASSIGNING FIELD-SYMBOL(<fs_date>).

  <fs_date>-curr_datE = cl_abap_context_info=>get_system_date( ) .

  MODIFY ENTITIES OF zi_conversion IN LOCAL MODE
   ENTITY Conversion
   UPDATE FROM VALUE #( ( %tky = <fs_date>-%tky
                        curr_date = <fs_date>-curr_date
                         %control-curr_date =  if_abap_behv=>mk-on
                          ) )
   FAILED DATA(fialedDATE) .

  ENDLOOP.




  ENDMETHOD.

  METHOD calculateVesselFactor.

   READ ENTITIES OF zi_conversion IN LOCAL MODE
  ENTITY Conversion
  ALL FIELDS
   WITH CORRESPONDING #( keys )
  RESULT DATA(it_vesselFactor)
  FAILED data(it_faild).

  DATA: X TYPE P DECIMALS 3 .
  DATA: K TYPE p DECIMALS 10 .
  DATA: T TYPE P DECIMALS 10  .


  LOOP AT it_vesselFactor ASSIGNING FIELD-SYMBOL(<fs_vesselFactor>).

  if <fs_vesselFactor>-density is NOT INITIAL and <fs_vesselFactor>-temperature is NOT INITIAL .

   X = 2000 * ROUND( val = (  <fs_vesselFactor>-density / 2 )  dec = 3  ) .

   IF X < '770.5' .

   K = '346.4228' / ( X ** 2 ) + '0.4388' / X .

   ELSEIF X < '787.5' and X < '770.5' .

   K =  (  -1 * '0.0033631' ) + '2680.3206' /  ( X ** 2 ) .

   ELSEIF X < '838.5' AND  X > '787.5' .

   K = '594.5418' / ( X ** 2 ) .

   ELSEIF X < '107.5'  AND X > '838.5' .

   K = '186.9696' / ( X ** 2 ) + (   '0.4862' / X ) .


   ENDIF.

   T =  ( 25 * ( ROUND( VAL = (  <fs_vesselFactor>-temperature / 25 )  dec = 2 ) )  ) - 15 .

   DATA(POWER_VF) = -1 * ( (   K * T ) + '0.8' * ( K ** 2 ) * ( T ** 2 )  ) .


  data(lv_vessel_factor) = exp( POWER_VF ) .
  <fs_vesselFactor>-vessel_factor = round( val = lv_vessel_factor dec = 4  ) .

  MODIFY ENTITIES OF zi_conversion IN LOCAL MODE
   ENTITY Conversion
   UPDATE FROM VALUE #( ( %tky = <fs_vesselFactor>-%tky
                        vessel_factor = <fs_vesselFactor>-vessel_factor
                         %control-vessel_factor =  if_abap_behv=>mk-on
                          ) )
   FAILED DATA(fialedDATE) .

   ENDIF.

  ENDLOOP.




  ENDMETHOD.

  METHOD mandatoryAllFields.



  " check if any field is intial except temprature and density

  " Read the plant field from the buffer for all affected keys
  READ ENTITIES OF zi_conversion IN LOCAL MODE
    ENTITY Conversion
      all FIELDS
      WITH CORRESPONDING #( keys )
    RESULT DATA(lt_chk_intial)
    FAILED DATA(lt_failed).

  LOOP AT lt_chk_intial INTO DATA(ls_chk_intial).


    IF ls_chk_intial-Plant is INITIAL or ls_chk_intial-material is INITIAL  or ls_chk_intial-s_loc is INITIAL or ls_chk_intial-curr_date is INITIAL .

      " Add to FAILED response — marks the instance as failed
      APPEND VALUE #(
        %tky = ls_chk_intial-%tky
      ) TO failed-conversion.

      " Add error message to REPORTED response
      APPEND VALUE #(
        %tky        = ls_chk_intial-%tky
*        %state_area = 'VALIDATE_PLANT'
        %msg        = new_message_with_text(
                        severity = if_abap_behv_message=>severity-error
                        text     = 'Please Fill All Required Fields'
                      )
      ) TO reported-conversion.

    ENDIF.

  ENDLOOP.





  ENDMETHOD.

ENDCLASS.
