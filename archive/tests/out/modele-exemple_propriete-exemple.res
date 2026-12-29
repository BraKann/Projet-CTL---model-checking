(************************************************************
 * Result by: IMITATOR 3.4.1 "Cheese Durian" (build HEAD/3ee8d66)
 * Model    : 'archive/tests/modeles/modele-exemple.imi'
 * Generated: Tue Dec 29, 2026 22:21:03
 * Command  : imitator archive/tests/modeles/modele-exemple.imi archive/tests/proprietes/propriete-exemple.imiprop -no-var-autoremove -output-prefix archive/tests/out/modele-exemple_propriete-exemple
 ************************************************************)


------------------------------------------------------------
Number of IPTAs                         : 2
Number of clocks                        : 0
Has invariants?                         : false
Has clocks with rate <>1?               : false
Has complex updates?                    : false
L/U subclass                            : not L/U
Bounded parameters?                     : true
Has silent actions?                     : true
Is strongly deterministic?              : true
Number of parameters                    : 0
Number of discrete variables            : 1
Number of actions                       : 3
Total number of locations               : 3
Average locations per IPTA              : 1.5
Total number of transitions             : 4
Average transitions per IPTA            : 2.0
------------------------------------------------------------

------------------------------------------------------------
Property                                : unavoidability synthesis
Algorithm                               : AF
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
Number of transitions                   : 3
Number of computed states               : 4
Total computation time                  : 0.000 second
States/second in state space            : 19691.5 (4/0.000 second)
Computed states/second                  : 19691.5 (4/0.000 second)
Estimated memory                        : 2.912 MiB (i.e., 381709 words of size 8)
------------------------------------------------------------

------------------------------------------------------------
 Statistics: Algorithm counters
------------------------------------------------------------
main algorithm + parsing                : 0.003 second
main algorithm                          : 0.000 second
------------------------------------------------------------
 Statistics: Parsing counters
------------------------------------------------------------
model parsing and converting            : 0.002 second
------------------------------------------------------------
 Statistics: State computation counters
------------------------------------------------------------
number of constraints comparisons       : 0
number of state comparisons             : 0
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
total                                   : 0.003 second
------------------------------------------------------------