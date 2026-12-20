---- MODULE Contract ----
\* sync: 534ccefee0b201907fcaf85f393e8401e1a470c1
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@534ccef
\* anchor accepted: verification/model.k:5@534ccef
\* anchor post: verification/model.k:5@534ccef
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,5,6,11,12}
Observed == {2,3,5,6,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@534ccef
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
