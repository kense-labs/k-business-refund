---- MODULE Contract ----
\* sync: 220f5bd5f7f25c043013ea7bf9533355ff878f45
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@220f5bd
\* anchor accepted: verification/model.k:5@220f5bd
\* anchor post: verification/model.k:5@220f5bd
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {11,12,13,15}
Observed == {11,12,13,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@220f5bd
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
