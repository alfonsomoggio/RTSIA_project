/*
 * Academic License - for use in teaching, academic research, and meeting
 * course requirements at degree granting institutions only.  Not for
 * government, commercial, or other organizational use.
 *
 * File: gm_PID_interface.h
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

#ifndef gm_PID_interface_h_
#define gm_PID_interface_h_
#ifndef gm_PID_interface_COMMON_INCLUDES_
#define gm_PID_interface_COMMON_INCLUDES_
#include "rtwtypes.h"
#include "rtw_extmode.h"
#include "sysran_types.h"
#include "dt_info.h"
#include "ext_work.h"
#include "axi_lct.h"
#endif                                 /* gm_PID_interface_COMMON_INCLUDES_ */

#include "gm_PID_interface_types.h"
#include <float.h>
#include <string.h>
#include <stddef.h>

/* Macros for accessing real-time model data structure */
#ifndef rtmGetFinalTime
#define rtmGetFinalTime(rtm)           ((rtm)->Timing.tFinal)
#endif

#ifndef rtmGetRTWExtModeInfo
#define rtmGetRTWExtModeInfo(rtm)      ((rtm)->extModeInfo)
#endif

#ifndef rtmGetErrorStatus
#define rtmGetErrorStatus(rtm)         ((rtm)->errorStatus)
#endif

#ifndef rtmSetErrorStatus
#define rtmSetErrorStatus(rtm, val)    ((rtm)->errorStatus = (val))
#endif

#ifndef rtmGetStopRequested
#define rtmGetStopRequested(rtm)       ((rtm)->Timing.stopRequestedFlag)
#endif

#ifndef rtmSetStopRequested
#define rtmSetStopRequested(rtm, val)  ((rtm)->Timing.stopRequestedFlag = (val))
#endif

#ifndef rtmGetStopRequestedPtr
#define rtmGetStopRequestedPtr(rtm)    (&((rtm)->Timing.stopRequestedFlag))
#endif

#ifndef rtmGetT
#define rtmGetT(rtm)                   ((rtm)->Timing.taskTime0)
#endif

#ifndef rtmGetTFinal
#define rtmGetTFinal(rtm)              ((rtm)->Timing.tFinal)
#endif

#ifndef rtmGetTPtr
#define rtmGetTPtr(rtm)                (&(rtm)->Timing.taskTime0)
#endif

/* Block signals (default storage) */
typedef struct {
  real32_T Step;                       /* '<Root>/Step' */
  real32_T DiscreteTransferFcn;        /* '<Root>/Discrete Transfer Fcn' */
  real32_T FloatTypecast;              /* '<S2>/FloatTypecast' */
} B_gm_PID_interface_T;

/* Block states (default storage) for system '<Root>' */
typedef struct {
  zynq_AXIRead_gm_PID_interface_T obj; /* '<S4>/AXI4-Interface Read' */
  zynq_AXIWrite_gm_PID_interfac_T obj_f;/* '<S6>/AXI4-Interface Write' */
  zynq_AXIWrite_gm_PID_interfac_T obj_a;/* '<S5>/AXI4-Interface Write' */
  struct {
    void *LoggedData[2];
  } Scope_PWORK;                       /* '<Root>/Scope' */

  real32_T DiscreteTransferFcn_states; /* '<Root>/Discrete Transfer Fcn' */
} DW_gm_PID_interface_T;

/* Parameters (default storage) */
struct P_gm_PID_interface_T_ {
  real_T Step_Time;                    /* Expression: 5
                                        * Referenced by: '<Root>/Step'
                                        */
  real32_T Step_Y0;                    /* Computed Parameter: Step_Y0
                                        * Referenced by: '<Root>/Step'
                                        */
  real32_T Step_YFinal;                /* Computed Parameter: Step_YFinal
                                        * Referenced by: '<Root>/Step'
                                        */
  real32_T DiscreteTransferFcn_NumCoef;
                              /* Computed Parameter: DiscreteTransferFcn_NumCoef
                               * Referenced by: '<Root>/Discrete Transfer Fcn'
                               */
  real32_T DiscreteTransferFcn_DenCoef[2];
                              /* Computed Parameter: DiscreteTransferFcn_DenCoef
                               * Referenced by: '<Root>/Discrete Transfer Fcn'
                               */
  real32_T DiscreteTransferFcn_InitialStat;
                          /* Computed Parameter: DiscreteTransferFcn_InitialStat
                           * Referenced by: '<Root>/Discrete Transfer Fcn'
                           */
};

/* Real-time Model Data Structure */
struct tag_RTM_gm_PID_interface_T {
  const char_T *errorStatus;
  RTWExtModeInfo *extModeInfo;

  /*
   * Sizes:
   * The following substructure contains sizes information
   * for many of the model attributes such as inputs, outputs,
   * dwork, sample times, etc.
   */
  struct {
    uint32_T checksums[4];
  } Sizes;

  /*
   * SpecialInfo:
   * The following substructure contains special information
   * related to other components that are dependent on RTW.
   */
  struct {
    const void *mappingInfo;
  } SpecialInfo;

  /*
   * Timing:
   * The following substructure contains information regarding
   * the timing information for the model.
   */
  struct {
    time_T taskTime0;
    uint32_T clockTick0;
    time_T stepSize0;
    time_T tFinal;
    boolean_T stopRequestedFlag;
  } Timing;
};

/* Block parameters (default storage) */
extern P_gm_PID_interface_T gm_PID_interface_P;

/* Block signals (default storage) */
extern B_gm_PID_interface_T gm_PID_interface_B;

/* Block states (default storage) */
extern DW_gm_PID_interface_T gm_PID_interface_DW;

/* Model entry point functions */
extern void gm_PID_interface_initialize(void);
extern void gm_PID_interface_step(void);
extern void gm_PID_interface_terminate(void);

/* Real-time Model object */
extern RT_MODEL_gm_PID_interface_T *const gm_PID_interface_M;
extern volatile boolean_T stopRequested;
extern volatile boolean_T runModel;

/*-
 * The generated code includes comments that allow you to trace directly
 * back to the appropriate location in the model.  The basic format
 * is <system>/block_name, where system is the system number (uniquely
 * assigned by Simulink) and block_name is the name of the block.
 *
 * Use the MATLAB hilite_system command to trace the generated code back
 * to the model.  For example,
 *
 * hilite_system('<S3>')    - opens system 3
 * hilite_system('<S3>/Kp') - opens and selects block Kp which resides in S3
 *
 * Here is the system hierarchy for this model
 *
 * '<Root>' : 'gm_PID_interface'
 * '<S1>'   : 'gm_PID_interface/Controller'
 * '<S2>'   : 'gm_PID_interface/Controller/AXI4SlaveRead'
 * '<S3>'   : 'gm_PID_interface/Controller/AXI4SlaveWrite'
 * '<S4>'   : 'gm_PID_interface/Controller/AXI4SlaveRead/AXI4SlaveRead_u'
 * '<S5>'   : 'gm_PID_interface/Controller/AXI4SlaveWrite/AXI4SlaveWrite_Feedback'
 * '<S6>'   : 'gm_PID_interface/Controller/AXI4SlaveWrite/AXI4SlaveWrite_SetPoint'
 */
#endif                                 /* gm_PID_interface_h_ */

/*
 * File trailer for generated code.
 *
 * [EOF]
 */
