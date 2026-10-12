/*
 * Academic License - for use in teaching, academic research, and meeting
 * course requirements at degree granting institutions only.  Not for
 * government, commercial, or other organizational use.
 *
 * File: gm_PID_interface.c
 *
 * Code generated for Simulink model 'gm_PID_interface'.
 *
 * Model version                  : 1.3
 * Simulink Coder version         : 25.2 (R2025b) 28-Jul-2025
 * C/C++ source code generated on : Fri Oct  9 12:48:58 2026
 *
 * Target selection: ert.tlc
 * Embedded hardware selection: ARM Compatible->ARM Cortex-A (64-bit)
 * Code generation objectives: Unspecified
 * Validation result: Not run
 */

#include "gm_PID_interface.h"
#include <string.h>
#include "rtwtypes.h"
#include "gm_PID_interface_private.h"
#include "gm_PID_interface_dt.h"

/* user code (top of source file) */
/* System '<Root>/Controller' */
#include "axi_lct.h"

/* Block signals (default storage) */
B_gm_PID_interface_T gm_PID_interface_B;

/* Block states (default storage) */
DW_gm_PID_interface_T gm_PID_interface_DW;

/* Real-time model */
static RT_MODEL_gm_PID_interface_T gm_PID_interface_M_;
RT_MODEL_gm_PID_interface_T *const gm_PID_interface_M = &gm_PID_interface_M_;

/* Model step function */
void gm_PID_interface_step(void)
{
  uint32_T rtb_DataTypeConversion_n;

  /* Step: '<Root>/Step' */
  if (gm_PID_interface_M->Timing.taskTime0 < gm_PID_interface_P.Step_Time) {
    /* Step: '<Root>/Step' */
    gm_PID_interface_B.Step = gm_PID_interface_P.Step_Y0;
  } else {
    /* Step: '<Root>/Step' */
    gm_PID_interface_B.Step = gm_PID_interface_P.Step_YFinal;
  }

  /* End of Step: '<Root>/Step' */

  /* DiscreteTransferFcn: '<Root>/Discrete Transfer Fcn' */
  gm_PID_interface_B.DiscreteTransferFcn =
    gm_PID_interface_P.DiscreteTransferFcn_NumCoef *
    gm_PID_interface_DW.DiscreteTransferFcn_states;

  /* Outputs for Atomic SubSystem: '<Root>/Controller' */

  /* FloatTypecast: '<S3>/FloatTypecast' */
  memcpy(&rtb_DataTypeConversion_n, &gm_PID_interface_B.Step, 4U);

  /* MATLABSystem: '<S6>/AXI4-Interface Write' incorporates:
   *  DataTypeConversion: '<S3>/DataTypeConversion'
   */
  AXI4LITE_WRITE(gm_PID_interface_DW.obj_f.DeviceState,
                 &rtb_DataTypeConversion_n, 256U, 4U);

  /* FloatTypecast: '<S3>/FloatTypecast1' */
  memcpy(&rtb_DataTypeConversion_n, &gm_PID_interface_B.DiscreteTransferFcn, 4U);

  /* MATLABSystem: '<S5>/AXI4-Interface Write' incorporates:
   *  DataTypeConversion: '<S3>/DataTypeConversion1'
   */
  AXI4LITE_WRITE(gm_PID_interface_DW.obj_a.DeviceState,
                 &rtb_DataTypeConversion_n, 260U, 4U);

  /* MATLABSystem: '<S4>/AXI4-Interface Read' */
  AXI4LITE_READ(gm_PID_interface_DW.obj.DeviceState, &rtb_DataTypeConversion_n,
                268U, 4U);

  /* FloatTypecast: '<S2>/FloatTypecast' incorporates:
   *  MATLABSystem: '<S4>/AXI4-Interface Read'
   */
  memcpy(&gm_PID_interface_B.FloatTypecast, &rtb_DataTypeConversion_n, 4U);

  /* End of Outputs for SubSystem: '<Root>/Controller' */

  /* Update for DiscreteTransferFcn: '<Root>/Discrete Transfer Fcn' */
  gm_PID_interface_DW.DiscreteTransferFcn_states =
    (gm_PID_interface_B.FloatTypecast -
     gm_PID_interface_P.DiscreteTransferFcn_DenCoef[1] *
     gm_PID_interface_DW.DiscreteTransferFcn_states) /
    gm_PID_interface_P.DiscreteTransferFcn_DenCoef[0];

  /* External mode */
  rtExtModeUploadCheckTrigger(1);

  {                                    /* Sample time: [0.001s, 0.0s] */
    rtExtModeUpload(0, (real_T)gm_PID_interface_M->Timing.taskTime0);
  }

  /* signal main to stop simulation */
  {                                    /* Sample time: [0.001s, 0.0s] */
    if ((rtmGetTFinal(gm_PID_interface_M)!=-1) &&
        !((rtmGetTFinal(gm_PID_interface_M)-gm_PID_interface_M->Timing.taskTime0)
          > gm_PID_interface_M->Timing.taskTime0 * (DBL_EPSILON))) {
      rtmSetErrorStatus(gm_PID_interface_M, "Simulation finished");
    }

    if (rtmGetStopRequested(gm_PID_interface_M)) {
      rtmSetErrorStatus(gm_PID_interface_M, "Simulation finished");
    }
  }

  /* Update absolute time for base rate */
  /* The "clockTick0" counts the number of times the code of this task has
   * been executed. The absolute time is the multiplication of "clockTick0"
   * and "Timing.stepSize0". Size of "clockTick0" ensures timer will not
   * overflow during the application lifespan selected.
   */
  gm_PID_interface_M->Timing.taskTime0 =
    ((time_T)(++gm_PID_interface_M->Timing.clockTick0)) *
    gm_PID_interface_M->Timing.stepSize0;
}

/* Model initialize function */
void gm_PID_interface_initialize(void)
{
  /* Registration code */
  rtmSetTFinal(gm_PID_interface_M, -1);
  gm_PID_interface_M->Timing.stepSize0 = 0.001;

  /* External mode info */
  gm_PID_interface_M->Sizes.checksums[0] = (2818501116U);
  gm_PID_interface_M->Sizes.checksums[1] = (1043806393U);
  gm_PID_interface_M->Sizes.checksums[2] = (1904068463U);
  gm_PID_interface_M->Sizes.checksums[3] = (320435915U);

  {
    static const sysRanDType rtAlwaysEnabled = SUBSYS_RAN_BC_ENABLE;
    static RTWExtModeInfo rt_ExtModeInfo;
    static const sysRanDType *systemRan[5];
    gm_PID_interface_M->extModeInfo = (&rt_ExtModeInfo);
    rteiSetSubSystemActiveVectorAddresses(&rt_ExtModeInfo, systemRan);
    systemRan[0] = &rtAlwaysEnabled;
    systemRan[1] = &rtAlwaysEnabled;
    systemRan[2] = &rtAlwaysEnabled;
    systemRan[3] = &rtAlwaysEnabled;
    systemRan[4] = &rtAlwaysEnabled;
    rteiSetModelMappingInfoPtr(gm_PID_interface_M->extModeInfo,
      &gm_PID_interface_M->SpecialInfo.mappingInfo);
    rteiSetChecksumsPtr(gm_PID_interface_M->extModeInfo,
                        gm_PID_interface_M->Sizes.checksums);
    rteiSetTPtr(gm_PID_interface_M->extModeInfo, rtmGetTPtr(gm_PID_interface_M));
  }

  /* data type transition information */
  {
    static DataTypeTransInfo dtInfo;
    (void) memset((char_T *) &dtInfo, 0,
                  sizeof(dtInfo));
    gm_PID_interface_M->SpecialInfo.mappingInfo = (&dtInfo);
    dtInfo.numDataTypes = 25;
    dtInfo.dataTypeSizes = &rtDataTypeSizes[0];
    dtInfo.dataTypeNames = &rtDataTypeNames[0];

    /* Block I/O transition table */
    dtInfo.BTransTable = &rtBTransTable;

    /* Parameters transition table */
    dtInfo.PTransTable = &rtPTransTable;
  }

  {
    int32_T i;
    char_T b[14];
    static const char_T b_0[14] = "/dev/mwipcore";

    {
      /* user code (Start function Header) */

      /* System '<Root>/Controller' */
      AXI4LITE_RESET_IPCORE("/dev/mwipcore");
    }

    /* InitializeConditions for DiscreteTransferFcn: '<Root>/Discrete Transfer Fcn' */
    gm_PID_interface_DW.DiscreteTransferFcn_states =
      gm_PID_interface_P.DiscreteTransferFcn_InitialStat;

    /* SystemInitialize for Atomic SubSystem: '<Root>/Controller' */

    /* Start for MATLABSystem: '<S6>/AXI4-Interface Write' */
    gm_PID_interface_DW.obj_f.matlabCodegenIsDeleted = false;
    gm_PID_interface_DW.obj_f.isInitialized = 1;
    for (i = 0; i < 14; i++) {
      b[i] = b_0[i];
    }

    gm_PID_interface_DW.obj_f.DeviceState = AXI4LITE_INIT(&b[0]);
    gm_PID_interface_DW.obj_f.isSetupComplete = true;

    /* End of Start for MATLABSystem: '<S6>/AXI4-Interface Write' */

    /* Start for MATLABSystem: '<S5>/AXI4-Interface Write' */
    gm_PID_interface_DW.obj_a.matlabCodegenIsDeleted = false;
    gm_PID_interface_DW.obj_a.isInitialized = 1;
    for (i = 0; i < 14; i++) {
      b[i] = b_0[i];
    }

    gm_PID_interface_DW.obj_a.DeviceState = AXI4LITE_INIT(&b[0]);
    gm_PID_interface_DW.obj_a.isSetupComplete = true;

    /* End of Start for MATLABSystem: '<S5>/AXI4-Interface Write' */

    /* Start for MATLABSystem: '<S4>/AXI4-Interface Read' */
    gm_PID_interface_DW.obj.matlabCodegenIsDeleted = false;
    gm_PID_interface_DW.obj.isInitialized = 1;
    for (i = 0; i < 14; i++) {
      b[i] = b_0[i];
    }

    gm_PID_interface_DW.obj.DeviceState = AXI4LITE_INIT(&b[0]);
    gm_PID_interface_DW.obj.isSetupComplete = true;

    /* End of Start for MATLABSystem: '<S4>/AXI4-Interface Read' */

    /* End of SystemInitialize for SubSystem: '<Root>/Controller' */
  }
}

/* Model terminate function */
void gm_PID_interface_terminate(void)
{
  /* Terminate for Atomic SubSystem: '<Root>/Controller' */

  /* Terminate for MATLABSystem: '<S6>/AXI4-Interface Write' */
  if (!gm_PID_interface_DW.obj_f.matlabCodegenIsDeleted) {
    gm_PID_interface_DW.obj_f.matlabCodegenIsDeleted = true;
    if ((gm_PID_interface_DW.obj_f.isInitialized == 1) &&
        gm_PID_interface_DW.obj_f.isSetupComplete) {
      AXI4LITE_TERMINATE(gm_PID_interface_DW.obj_f.DeviceState);
    }
  }

  /* End of Terminate for MATLABSystem: '<S6>/AXI4-Interface Write' */

  /* Terminate for MATLABSystem: '<S5>/AXI4-Interface Write' */
  if (!gm_PID_interface_DW.obj_a.matlabCodegenIsDeleted) {
    gm_PID_interface_DW.obj_a.matlabCodegenIsDeleted = true;
    if ((gm_PID_interface_DW.obj_a.isInitialized == 1) &&
        gm_PID_interface_DW.obj_a.isSetupComplete) {
      AXI4LITE_TERMINATE(gm_PID_interface_DW.obj_a.DeviceState);
    }
  }

  /* End of Terminate for MATLABSystem: '<S5>/AXI4-Interface Write' */

  /* Terminate for MATLABSystem: '<S4>/AXI4-Interface Read' */
  if (!gm_PID_interface_DW.obj.matlabCodegenIsDeleted) {
    gm_PID_interface_DW.obj.matlabCodegenIsDeleted = true;
    if ((gm_PID_interface_DW.obj.isInitialized == 1) &&
        gm_PID_interface_DW.obj.isSetupComplete) {
      AXI4LITE_TERMINATE(gm_PID_interface_DW.obj.DeviceState);
    }
  }

  /* End of Terminate for MATLABSystem: '<S4>/AXI4-Interface Read' */

  /* End of Terminate for SubSystem: '<Root>/Controller' */
}

/*
 * File trailer for generated code.
 *
 * [EOF]
 */
