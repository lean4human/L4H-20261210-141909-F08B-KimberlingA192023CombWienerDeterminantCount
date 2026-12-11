-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S0.Certificates.KimberlingCombWienerDeterminantRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S0.Certificates.KimberlingCombWienerDeterminantRefutation.claim
  exact D5.S0.Certificates.KimberlingCombWienerDeterminantRefutation.result
