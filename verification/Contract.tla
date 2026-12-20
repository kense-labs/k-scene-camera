---- MODULE Contract ----
\* sync: 0b0949cdf15741ed56e31b2c827e89bc4bf3845d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0b0949c
\* anchor accepted: verification/model.k:5@0b0949c
\* anchor post: verification/model.k:5@0b0949c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6}
Observed == {6}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0b0949c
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
