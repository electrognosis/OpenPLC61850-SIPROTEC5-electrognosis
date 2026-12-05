PROGRAM plc_prg
  VAR
    dummy_var2 : BOOL;
    dummy_var3 : BOOL;
    dummy_var4 : BOOL;
    dummy_var5 : INT;
    dummy_var6 : BOOL;
    dummy_var7 : BOOL;
    dummy_var8 : BOOL;
    dummy_var9 : INT;
  END_VAR
  VAR
    oc_trip AT %QX00.1 : BOOL;
    oc_cb_pos AT %QX00.2 : BOOL;
    oc_cb_close_cmd AT %QX00.3 : BOOL;
    (* 1-6 = target settings group *)
    oc_sg_select AT %QW0.0 : INT;
    dist_trip AT %QX00.4 : BOOL;
    dist_cb_pos AT %QX00.5 : BOOL;
    dist_cb_close_cmd AT %QX00.6 : BOOL;
    (* 1-8 = target settings group, 7SX85 *)
    dist_sg_select AT %QW1.0 : INT;
  END_VAR
  dummy_var2 := oc_trip;
  dummy_var3 := oc_cb_pos;
  dummy_var4 := oc_cb_close_cmd;
  dummy_var5 := oc_sg_select;
  dummy_var6 := dist_trip;
  dummy_var7 := dist_cb_pos;
  dummy_var8 := dist_cb_close_cmd;
  dummy_var9 := dist_sg_select;

  IF oc_trip THEN
    oc_cb_close_cmd := FALSE;
  END_IF;
  IF dist_trip THEN
    dist_cb_close_cmd := FALSE;
  END_IF;
END_PROGRAM
CONFIGURATION Config0
  RESOURCE Res0 ON PLC
    TASK Main(INTERVAL := T#50ms,PRIORITY := 0);
    PROGRAM Inst0 WITH Main : plc_prg;
  END_RESOURCE
END_CONFIGURATION
