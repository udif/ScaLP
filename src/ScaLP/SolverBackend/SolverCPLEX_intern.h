
#pragma once
// Magic tricks to have CPLEX behave well:
#ifndef IL_STD
#define IL_STD
#endif
#include <cstring>
#include <ilcplex/ilocplex.h>
ILOSTLBEGIN
// End magic tricks

#include <map>
#include <vector>

#include <ScaLP/SolverBackend.h>

namespace ScaLP
{
  class SolverCPLEX : public ScaLP::SolverBackend
  {
    public:
      SolverCPLEX();
      ~SolverCPLEX() override;


      // basic functions
      bool addVariable(const ScaLP::Variable& v) override;
      bool addConstraints(const std::vector<ScaLP::Constraint>& cons) override;
      bool setObjective(ScaLP::Objective o) override;
      std::pair<ScaLP::status,ScaLP::Result> solve() override;
      void reset() override;
      void setConsoleOutput(bool verbose) override;
      void setTimeout(long timeout) override;
      void presolve(bool presolve) override;
      void setThreads(unsigned int t) override;
      void setRelativeMIPGap(double d) override;
      void setAbsoluteMIPGap(double d) override;
      void setStartValues(const ScaLP::Result& start) override;

      IloEnv env;
      IloModel model;
      std::map<ScaLP::Variable,IloNumVar> variables;
      bool verbose=true;
      long timeout=0;
      bool presolving=false;
      unsigned int threads=0;

      IloConstraint createRange(double d, ScaLP::relation rel,const ScaLP::Term& t);
      IloConstraint createRange(const ScaLP::Term& t, ScaLP::relation rel,double d);
      IloConstraint createConstraint3(const ScaLP::Constraint& c);
      IloExpr mapTerm(const ScaLP::Term& t);
      IloConstraint convertConstraint(const ScaLP::Constraint &c);

      double relMIPGap=-1;
      double absMIPGap=-1;

      IloNumVarArray* startVar=nullptr;
      IloNumArray* startVal=nullptr;
  };
}
