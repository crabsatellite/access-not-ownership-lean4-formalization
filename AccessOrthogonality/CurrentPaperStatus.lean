/- Publication root: only live paper objects and their proof ledger. -/

import AccessOrthogonality.CurrentPaperTheoremMap

namespace AccessOrthogonality.CurrentPaper

theorem publication_verification_model_nonempty :
    ∃ (credence : CredenceGoodAssumption) (R : ReputationAggregationAssumption)
      (B : BundledCertificationAssumption) (C : CertifierCompetitionAssumption R)
      (W : WelfareAccessFunctional),
      credence.verificationCost = C.cV ∧
      OperativeUnbundling R 1 ∧
      CertificationRentWelfareIncidence W B R C 1 1 1 1 ∧
      VerificationBindingOutcome credence R B C 1 1 1 ∧
      certificationFee C 1 = 2 ∧ rentReduction B R C 1 1 1 = 3 ∧
      W.Wcred 1 1 1 - W.Wcred 1 1 0 = 3 :=
  verification_joint_model_nonempty

theorem publication_object_count : Ledger.currentPaperEntries.length = 26 := by decide
theorem publication_no_unfinished : Ledger.currentPaperUnfinished.length = 0 := by decide
theorem publication_derived_count : Ledger.currentPaperDerived.length = 11 := by decide

end AccessOrthogonality.CurrentPaper
