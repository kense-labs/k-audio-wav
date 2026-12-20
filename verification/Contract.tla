---- MODULE Contract ----
\* sync: da0d6fc24676de1afad7d083e216f1a69cad375e
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@da0d6fc
\* anchor accepted: verification/model.k:5@da0d6fc
\* anchor post: verification/model.k:5@da0d6fc
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7}
Observed == {7}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@da0d6fc
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
