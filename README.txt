
= Building

See the Wiki: https://digidev.digi.e-technik.uni-kassel.de/scalp/wiki/DeveloperDocumentation

ScaLP supports 
-Gurobi
-CPLEX
-SCIP
-LPSolve

ScaLP uses CMake, so it can be build with the following commands 

cmake . -DGUROBI_ROOT_DIR=/Path/to/Gurobi -DCPLEX_ROOT_DIR=/PATH/TO/CPLEX_Studio -DSCIP_ROOT_DIR=/path/to/scip -DLPSOLVE_ROOT_DIR=/path/to/LPSolve
make 
make install 

= Migrating

For migrating to a new Revision/Version of ScaLP consider the MIGRATION.txt file.

= Using

After installing, the libraries are found in ./lib/ and the headers are in ./include

= Examples

You can build all examples using
make -C examples build

from the scalp root directory

or you can build and run an specific example with e. g.
make -C examples/simple_gurobi

