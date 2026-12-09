-- trureturing-ref: 52ccbb72a736f62292051cb520fd24eae18eba23
import Target
import D5.S3.ArithSums.ZhangCharacterSumDifferenceRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S3.ArithSums.ZhangCharacterSumDifferenceRefutation.claim
  exact D5.S3.ArithSums.ZhangCharacterSumDifferenceRefutation.result
