(************************************************************
 * Result by: IMITATOR 3.4.1 "Cheese Durian" (build HEAD/3ee8d66)
 * Model    : 'archive/tests/modeles/test-positif.imi'
 * Generated: Tue Dec 29, 2026 22:21:03
 * Command  : imitator archive/tests/modeles/test-positif.imi archive/tests/proprietes/test-positif.imiprop -no-var-autoremove -output-prefix archive/tests/out/test-positif_test-positif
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
Number of discrete variables            : 2
Number of actions                       : 3
Total number of locations               : 2
Average locations per IPTA              : 2.0
Total number of transitions             : 3
Average transitions per IPTA            : 3.0
------------------------------------------------------------

------------------------------------------------------------
Property                                : global invariant synthesis
Algorithm                               : AG
------------------------------------------------------------

BEGIN CONSTRAINT
True
END CONSTRAINT

------------------------------------------------------------
Constraint soundness                    : exact
Termination                             : regular termination
Constraint nature                       : good
------------------------------------------------------------
Number of states                        : 4
Number of transitions                   : 4
Number of computed states               : 5
Total computation time                  : 0.001 second
States/second in state space            : 3669.5 (4/0.001 second)
Computed states/second                  : 4586.9 (5/0.001 second)
Estimated memory                        : 2.942 MiB (i.e., 385682 words of size 8)
------------------------------------------------------------

------------------------------------------------------------
 Statistics: Algorithm counters
------------------------------------------------------------
main algorithm + parsing                : 0.004 second
main algorithm                          : 0.001 second
------------------------------------------------------------
 Statistics: Parsing counters
------------------------------------------------------------
model parsing and converting            : 0.002 second
------------------------------------------------------------
 Statistics: State computation counters
------------------------------------------------------------
number of constraints comparisons       : 1
number of state comparisons             : 1
number of new states <= old             : 1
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
total                                   : 0.004 second
------------------------------------------------------------