---- MODULE Contract ----
\* sync: 71f0586af5cb598b78bf5800261c99250a9f17f3
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@71f0586
\* anchor accepted: verification/model.k:5@71f0586
\* anchor post: verification/model.k:5@71f0586
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,5,6}
Observed == {3,5,6}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@71f0586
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
