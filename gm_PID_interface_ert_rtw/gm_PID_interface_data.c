/*
 * Academic License - for use in teaching, academic research, and meeting
 * course requirements at degree granting institutions only.  Not for
 * government, commercial, or other organizational use.
 *
 * File: gm_PID_interface_data.c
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

/* Block parameters (default storage) */
P_gm_PID_interface_T gm_PID_interface_P = {
  /* Expression: 5
   * Referenced by: '<Root>/Step'
   */
  5.0,

  /* Computed Parameter: Step_Y0
   * Referenced by: '<Root>/Step'
   */
  0.0F,

  /* Computed Parameter: Step_YFinal
   * Referenced by: '<Root>/Step'
   */
  10.0F,

  /* Computed Parameter: DiscreteTransferFcn_NumCoef
   * Referenced by: '<Root>/Discrete Transfer Fcn'
   */
  0.1F,

  /* Computed Parameter: DiscreteTransferFcn_DenCoef
   * Referenced by: '<Root>/Discrete Transfer Fcn'
   */
  { 1.0F, -0.99F },

  /* Computed Parameter: DiscreteTransferFcn_InitialStat
   * Referenced by: '<Root>/Discrete Transfer Fcn'
   */
  0.0F
};

/*
 * File trailer for generated code.
 *
 * [EOF]
 */
