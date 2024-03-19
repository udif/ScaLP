#pragma once

#include <ScaLP/SolverBackend.h>

#include <lp_lib.h>

#include <string>
#include <map>

namespace ScaLP
{
  class SolverLPSolve : public SolverBackend
  {
    public:
      SolverLPSolve();
      ~SolverLPSolve() override;

      // basic functions
      bool addVariable(const ScaLP::Variable& v) override;
      bool addConstraint(const ScaLP::Constraint& con) override;
      bool setObjective(ScaLP::Objective o) override;
      std::pair<ScaLP::status,ScaLP::Result> solve() override;
      void reset() override;
      void setConsoleOutput(bool verbose) override;
      void setTimeout(long timeout) override;
      void presolve(bool presolve) override;
      void setRelativeMIPGap(double d) override;
      void setAbsoluteMIPGap(double d) override;

    private:
      lprec* lp;
      std::map<ScaLP::Variable,int> variables;
      int variableCounter=0; // index of the last variable
      bool addConstrH(const ScaLP::Term& t, int rel, double rhs, std::string name);
  };
}
