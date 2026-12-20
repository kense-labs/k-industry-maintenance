---- MODULE Contract ----
\* sync: 4d606088a761348c08d7ea3e4eb974b19600d8ed
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4d60608
\* anchor accepted: verification/model.k:5@4d60608
\* anchor post: verification/model.k:5@4d60608
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {11,12,13,14,15,16}
Observed == {11,12,13,14,15,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4d60608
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
