---- MODULE Contract ----
\* sync: 4383e160576129ab3619a80fd43fa5a0c5ef9966
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4383e16
\* anchor accepted: verification/model.k:5@4383e16
\* anchor post: verification/model.k:5@4383e16
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,5,6,11,12}
Observed == {2,3,5,6,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4383e16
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
