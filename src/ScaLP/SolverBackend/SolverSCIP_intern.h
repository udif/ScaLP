
#pragma once

#include <map>
#include <vector>

#include <scip/scip.h>
#include <scip/scipdefplugins.h>
#include <scip/type_paramset.h>

#include <ScaLP/SolverBackend.h>

namespace ScaLP
{
  class SolverSCIP : public ScaLP::SolverBackend
  {
    public:
      SolverSCIP();
      ~SolverSCIP() override;

      // basic functions
      bool addVariable(const ScaLP::Variable& v) override;
      bool addConstraint(const ScaLP::Constraint& con) override;
      bool setObjective(ScaLP::Objective o) override;
      std::pair<ScaLP::status,ScaLP::Result> solve() override;
      void reset() override;
      void setConsoleOutput(bool verbose) override;
      void setTimeout(long timeout) override;
      void presolve(bool presolve) override;
      void setThreads(unsigned int t) override;

      SCIP *scip=nullptr;
      std::map<ScaLP::Variable,SCIP_VAR*> variables;
      std::vector<SCIP_CONS*> constraints;
  };
}
