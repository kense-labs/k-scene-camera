---- MODULE Contract ----
\* sync: 64ceecab8ffd9f5d6862183c6299fe9655587556
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@64ceeca
\* anchor accepted: verification/model.k:5@64ceeca
\* anchor post: verification/model.k:5@64ceeca
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6}
Observed == {6}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@64ceeca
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
