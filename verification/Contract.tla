---- MODULE Contract ----
\* sync: 245f5ae32de3372c1a8a3782f212ec48edd5207c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@245f5ae
\* anchor accepted: verification/model.k:5@245f5ae
\* anchor post: verification/model.k:5@245f5ae
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6}
Observed == {6}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@245f5ae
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
