//
// Created by JasonYan on 2026/12/26.
//

#ifndef TOY_DIALECT_H
#define TOY_DIALECT_H

/// Include the auto-generated header file containing the declaration of the toy
/// dialect.
#include "toy/Dialect.h.inc"

/// Include the auto-generated header file containing the declarations of the
/// toy operations.
#define GET_OP_CLASSES
#include "toy/Ops.h.inc"

#endif  // TOY_DIALECT_H
