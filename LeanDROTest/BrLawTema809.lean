import LeanDRO.Interop.BrLaw
import LeanDRO.Law.BR.Tema809

open LeanDRO.Interop.BrLaw LeanDRO.Law.BR.Tema809

-- O mesmo dispositivo aparece no snapshot mesmo quando o regime do
-- Tema 809 é o aplicável à situação descrita; não há contradição.
example : ((snapshot .art1790).map SnapshotEvidence.printedStatus) = some .inForce := by
  decide +kernel

example :
    ((snapshot .art1790).map (fun e =>
      e.amendmentsAsPrinted.contains "Vide Recurso Extraordinário nº 878.694")) = some true := by
  decide +kernel
example : ([SuccessionUnit.art1790, .art1790III, .art1790IV, .art1829, .art1838, .art1844].all
    (fun s => (snapshot s).isSome)) = true := by decide +kernel

example : (SuccessionUnit.art1790IV.device).urn =
    "urn:lex:br:federal:lei:2002-01-10;10406!art1790_inc4" := by decide
example : ((snapshot .art1790IV).map SnapshotEvidence.unitPath) = some "IV" := by decide +kernel
example : (lookupUnit SuccessionUnit.art1790.upstreamArticle "inexistente").isNone = true := by decide +kernel

example : scope (.judicial (some true)) = .outsideThisPrecedentByModulation := by decide
example : scope (.judicial (some false)) = .useArt1829UnderTema809 := by decide
example : scope (.judicial none) = .insufficientEvidence := by decide
example : scope (.extrajudicial (some true)) = .outsideThisPrecedentByModulation := by decide
example : scope (.extrajudicial (some false)) = .useArt1829UnderTema809 := by decide
example : scope (.extrajudicial none) = .insufficientEvidence := by decide

-- Exercita a adaptação das duas funções de BrLaw. São leituras
-- históricas, não adjudicação de regime ou quinhão de caso concreto.
example : historicalShare .caputLimitsIncisoIV ⟨2, 3⟩ = 2 := by decide
example : historicalShare .incisoIVOverridesCaput ⟨2, 3⟩ = 5 := by decide

-- Controles paramétricos do recorte matemático, não conclusões jurídicas.
example (e : Estate) (h : 0 < e.other) :
    historicalShare .caputLimitsIncisoIV e + 0 < e.onerousDuringUnion + e.other := by
  simp [historicalShare]
  omega
example (e : Estate) :
    historicalShare .incisoIVOverridesCaput e + 0 = e.onerousDuringUnion + e.other := by
  simp [historicalShare]
