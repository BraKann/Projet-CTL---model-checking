(************************************************************
 * Result by: IMITATOR 3.4.1 "Cheese Durian" (build HEAD/3ee8d66)
 * Model    : 'tests/modeles/test-negatif.imi'
 * Generated: Wed Dec 2, 2026 11:33:15
 * Command  : ./imitator tests/modeles/test-negatif.imi tests/proprietes/test-negatif.imiprop -no-var-autoremove -output-prefix tests/out/test-negatif_test-negatif
 ************************************************************)


------------------------------------------------------------
Number of IPTAs                         : 1
Number of clocks                        : 0
Has invariants?                         : false
Has clocks with rate <>1?               : false
Has complex updates?                    : false
L/U subclass                            : not L/U
Bounded parameters?                     : true
Has silent actions?                     : true
Is strongly deterministic?              : true
Number of parameters                    : 0
Number of discrete variables            : 0
Number of actions                       : 4
Total number of locations               : 3
Average locations per IPTA              : 3.0
Total number of transitions             : 4
Average transitions per IPTA            : 4.0
------------------------------------------------------------

------------------------------------------------------------
Property                                : unavoidability synthesis
Algorithm                               : AF
------------------------------------------------------------

BEGIN CONSTRAINT
False
END CONSTRAINT

------------------------------------------------------------
Constraint soundness                    : exact
Termination                             : regular termination
Constraint nature                       : good
------------------------------------------------------------
Number of states                        : 3
Number of transitions                   : 3
Number of computed states               : 4
Total computation time                  : 0.000 second
States/second in state space            : 11949.5 (3/0.000 second)
Computed states/second                  : 15932.7 (4/0.000 second)
Estimated memory                        : 2.834 MiB (i.e., 371548 words of size 8)
------------------------------------------------------------

------------------------------------------------------------
 Statistics: Algorithm counters
------------------------------------------------------------
main algorithm + parsing                : 0.000 second
main algorithm                          : 0.000 second
------------------------------------------------------------
 Statistics: Parsing counters
------------------------------------------------------------
model parsing and converting            : 0.000 second
------------------------------------------------------------
 Statistics: State computation counters
------------------------------------------------------------
number of constraints comparisons       : 1
number of state comparisons             : 1
number of new states <= old             : 0
number of new states >= old             : 0
StateSpace.merging attempts             : 0
StateSpace.merges                       : 0
StateSpace.Merge time                   : 0.000 second
StateSpace.Merge (reconstruct state space): 0.000 second
------------------------------------------------------------
 Statistics: Graphics-related counters
------------------------------------------------------------
state space drawing                     : 0.000 second
------------------------------------------------------------
 Statistics: Global counter
------------------------------------------------------------
total                                   : 0.000 second
------------------------------------------------------------