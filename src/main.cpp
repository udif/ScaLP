#include <iostream>
#include <string>
#include <utility>
#include <tuple>

#include "ScaLP/Exception.h"
#include "ScaLP/Solver.h"

#ifdef LP_PARSER
#include "parse.h"
#endif

void printHelp() {
    std::cout << "Usage:" << std::endl << "  $ scalp [-s SolverName] file.lp [output]" << std::endl;
}

std::tuple<std::string, std::string, std::string> parseCommandLine(int argc, char **argv) {
    if (argc < 2) {
        std::cerr << "No arguments given" << std::endl;
        printHelp();
        return std::make_tuple("", "", "");
    }

    if (argc == 2) { // lp-file only
        return std::make_tuple("", argv[1], "");
    }

    if (argc == 4) {
        if (std::string(argv[1]) == "-s") { // solver and lp-file
            return std::make_tuple(argv[2], argv[3], "");
        }
    }
    if (argc == 5) {
        if (std::string(argv[1]) == "-s") { // solver and lp-file
            return std::make_tuple(argv[2], argv[3], argv[4]);
        }
    }

    std::cerr << "Wrong command line arguments" << std::endl;
    printHelp();
    return std::make_tuple("", "", "");
}

void printSolution(ScaLP::status stat, ScaLP::Result &result) {
    std::cout << "The result is " << stat << std::endl;
    std::cout << result << std::endl;
}

void quickExample(std::initializer_list<std::string> ls){
    try {
        ScaLP::Solver s(ls);
        s.quiet = false;

        ScaLP::Variable x1 = ScaLP::newBinaryVariable("x1");
        ScaLP::Variable x2 = ScaLP::newIntegerVariable("x2");
        ScaLP::Variable x3 = ScaLP::newIntegerVariable("x3", 0, ScaLP::INF());
        ScaLP::Variable x4 = ScaLP::newRealVariable("x4");
        ScaLP::Variable x5 = ScaLP::newRealVariable("x5", 12.5, 88);

        s.setObjective(ScaLP::maximize(2 * (x1 + x3 + x4) + 4 * x2 - x5));
        s << (5 * x1 + 4 * x2 + 3 * x3 + 7 * x4 + x5 <= 135);
        s << (x1 + 7 * x2 + 5 * x3 + 4 * x4 + 2 * x5 <= 135);
        s << (8 * x1 + 9 * x2 + 2 * x3 + x4 + 3 * x5 <= 135);

        ScaLP::status r = s.solve();

        if (r == ScaLP::status::OPTIMAL) {
            ScaLP::Result res = s.getResult();
            std::cout << res << std::endl;
        } else {
            std::cout << "No optimal solution" << std::endl;
        }
    }catch (ScaLP::Exception &e ){
        std::cout << e << std::endl;
    }
}

int main(int argc, char **argv) {

    //std::cout << "-------------- GUROBI --------------" << std::endl;
    //quickExample({"Gurobi"});
    //std::cout << "-------------- CPLEX --------------" << std::endl;
    //quickExample({"CPLEX"});
    //std::cout << "-------------- SCIP --------------" << std::endl;
    //quickExample({"SCIP"});
    //std::cout << "-------------- LPSOLVE --------------" << std::endl;
    //quickExample({"LPSolve"});

    auto conf = parseCommandLine(argc, argv);
    if (std::get<1>(conf).empty()) return -1; // command line error (no file)

#ifdef LP_PARSER
    try
    {
      ScaLP::Solver s{std::get<0>(conf)};
      //std::cout << s.getBackendName() << std::endl;

      // disable presolving for LPSolve
      s.presolve = s.getBackendName() != "Dynamic: LPSolve";

      // hide solver output
      s.quiet = true;

      s.load(std::get<1>(conf));

      //std::cout << s.showLP() << std::endl;

      ScaLP::status stat = s.solve();

      if(stat == ScaLP::status::OPTIMAL || stat == ScaLP::status::FEASIBLE)
      {
        auto res = s.getResult();

        if(std::get<2>(conf).empty())
        {
          printSolution(stat,res);
        }
        else if(std::get<2>(conf)=="--")
        {
          std::cout << res.showSolutionVector();
        }
        else
        {
          res.writeSolutionVector(std::get<2>(conf));
        }
      }

    }
    catch(ScaLP::Exception& e)
    {
      std::cerr << "Error: " << e.what() << std::endl;
    }
    catch(std::exception& e)
    {
      std::cerr << "Unknown error: " << e.what() << std::endl;
    }
    catch(...)
    {
      std::cerr << "Unknown error: " << std::endl;
    }
#endif

    return 0;
}
