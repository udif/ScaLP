#pragma once

#include <ScaLP/SolverBackend.h>

#include "gurobi_c++.h"

#include <string>
#include <map>

namespace ScaLP
{
  class SolverGurobi : public SolverBackend
  {
    public:
      SolverGurobi();

      // basic functions
      bool addVariable(const ScaLP::Variable& v) override;
      bool addVariables(const ScaLP::VariableSet& vs) override;
      bool addConstraint(const ScaLP::Constraint& con) override;
      bool setObjective(ScaLP::Objective o) override;
      std::pair<ScaLP::status,ScaLP::Result> solve() override;
      void reset() override;
      void setConsoleOutput(bool verbose) override;
      void setTimeout(long timeout) override;
      void setIntFeasTol(double intFeasTol) override;
      void presolve(bool presolve) override;
      void setThreads(unsigned int t) override;
      void setRelativeMIPGap(double d) override;
      void setAbsoluteMIPGap(double d) override;
      void setStartValues(const ScaLP::Result& start) override;

    private:
      // map some values
      static char variableType(ScaLP::VariableType t);
      GRBLinExpr mapTerm(ScaLP::Term t);
      static double mapValue(double d);

      GRBEnv environment;
      GRBModel model;

      std::map<ScaLP::Variable,GRBVar> variables;
  };
}
