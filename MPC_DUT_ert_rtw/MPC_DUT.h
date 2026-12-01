/*
 * Academic License - for use in teaching, academic research, and meeting
 * course requirements at degree granting institutions only.  Not for
 * government, commercial, or other organizational use.
 *
 * File: MPC_DUT.h
 *
 * Code generated for Simulink model 'MPC_DUT'.
 *
 * Model version                  : 1.1
 * Simulink Coder version         : 25.2 (R2025b) 28-Jul-2025
 * C/C++ source code generated on : Wed Nov 25 15:12:38 2026
 *
 * Target selection: ert.tlc
 * Embedded hardware selection: Intel->x86-64 (Linux 64)
 * Code generation objectives:
 *    1. Execution efficiency
 *    2. RAM efficiency
 * Validation result: Not run
 */

#ifndef MPC_DUT_h_
#define MPC_DUT_h_
#ifndef MPC_DUT_COMMON_INCLUDES_
#define MPC_DUT_COMMON_INCLUDES_
#include "rtwtypes.h"
#include "math.h"
#endif                                 /* MPC_DUT_COMMON_INCLUDES_ */

/* Macros for accessing real-time model data structure */
#ifndef rtmGetErrorStatus
#define rtmGetErrorStatus(rtm)         ((rtm)->errorStatus)
#endif

#ifndef rtmSetErrorStatus
#define rtmSetErrorStatus(rtm, val)    ((rtm)->errorStatus = (val))
#endif

/* Forward declaration for rtModel */
typedef struct tag_RTM RT_MODEL;

/* Block signals and states (default storage) for system '<Root>' */
typedef struct {
  real32_T theta_reg[4];               /* '<S1>/mpc_core' */
  real32_T u;                          /* '<S1>/mpc_core' */
  real32_T u_reg;                      /* '<S1>/mpc_core' */
  uint32_T exec_cycles;                /* '<S1>/mpc_core' */
  uint32_T cnt;                        /* '<S1>/mpc_core' */
  uint32_T cyc_reg;                    /* '<S1>/mpc_core' */
  uint16_T scan_idx;                   /* '<S1>/mpc_core' */
  uint16_T reg_reg;                    /* '<S1>/mpc_core' */
  boolean_T start_d;                   /* '<S1>/mpc_core' */
  boolean_T busy_reg;                  /* '<S1>/mpc_core' */
  boolean_T scan_on;                   /* '<S1>/mpc_core' */
} DW;

/* External inputs (root inport signals with default storage) */
typedef struct {
  real32_T r_hw;                       /* '<Root>/r' */
  real32_T y_hw;                       /* '<Root>/x1' */
  real32_T x2;                         /* '<Root>/x2' */
  real32_T u_hw;                       /* '<Root>/u_prev' */
  boolean_T start;                     /* '<Root>/start' */
} ExtU;

/* External outputs (root outports fed by signals with default storage) */
typedef struct {
  real32_T u;                          /* '<Root>/u' */
  uint16_T region_idx;                 /* '<Root>/region_idx' */
  boolean_T busy;                      /* '<Root>/busy' */
  uint32_T exec_cycles;                /* '<Root>/exec_cycles' */
} ExtY;

/* Real-time Model Data Structure */
struct tag_RTM {
  const char_T * volatile errorStatus;
};

/* Block signals and states (default storage) */
extern DW rtDW;

/* External inputs (root inport signals with default storage) */
extern ExtU rtU;

/* External outputs (root outports fed by signals with default storage) */
extern ExtY rtY;

/* Model entry point functions */
extern void MPC_DUT_initialize(void);
extern void MPC_DUT_step(void);

/* Real-time Model object */
extern RT_MODEL *const rtM;

/*-
 * The generated code includes comments that allow you to trace directly
 * back to the appropriate location in the model.  The basic format
 * is <system>/block_name, where system is the system number (uniquely
 * assigned by Simulink) and block_name is the name of the block.
 *
 * Note that this particular code originates from a subsystem build,
 * and has its own system numbers different from the parent model.
 * Refer to the system hierarchy for this subsystem below, and use the
 * MATLAB hilite_system command to trace the generated code back
 * to the parent model.  For example,
 *
 * hilite_system('mpc_cl_10k/MPC_DUT')    - opens subsystem mpc_cl_10k/MPC_DUT
 * hilite_system('mpc_cl_10k/MPC_DUT/Kp') - opens and selects block Kp
 *
 * Here is the system hierarchy for this model
 *
 * '<Root>' : 'mpc_cl_10k'
 * '<S1>'   : 'mpc_cl_10k/MPC_DUT'
 * '<S2>'   : 'mpc_cl_10k/MPC_DUT/mpc_core'
 */
#endif                                 /* MPC_DUT_h_ */

/*
 * File trailer for generated code.
 *
 * [EOF]
 */
