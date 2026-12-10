import BrLaw.Code.A19
import LeanDRO.Source.Citation

/-!
# BrLaw: retrato textual, não vigência jurídica

A fronteira conserva o estado que a compilação imprime. Não fabrica datas
nem converte esse estado em `Temporal.Version` ou em premissa normativa.
Os modelos de sucessão de BrLaw são leituras que se pode comparar, não
uma escolha automática sobre o caso concreto.

Estabilidade: experimental
-/

namespace LeanDRO.Interop.BrLaw

open LeanDRO.Source

def revision : String := "ce16e739e439e5550ac527cfebf26cc8c0b99098"

def civilCode : String := "urn:lex:br:federal:lei:2002-01-10;10406"

/-- Ponte de identidade fechada no recorte de sucessões.
O caminho BrLaw é mantido separado do identificador LexML. -/
inductive SuccessionUnit
  | art1790 | art1790III | art1790IV | art1829 | art1838 | art1844
  deriving Repr, DecidableEq

def SuccessionUnit.label : SuccessionUnit → String
  | .art1790 | .art1790III | .art1790IV => "1.790"
  | .art1829 => "1.829"
  | .art1838 => "1.838"
  | .art1844 => "1.844"

def SuccessionUnit.upstreamPath : SuccessionUnit → String
  | .art1790III => "III"
  | .art1790IV => "IV"
  | _ => ""

def SuccessionUnit.device (s : SuccessionUnit) : DeviceId :=
  ⟨civilCode, match s with
    | .art1790 => "art1790"
    | .art1790III => "art1790_inc3"
    | .art1790IV => "art1790_inc4"
    | .art1829 => "art1829"
    | .art1838 => "art1838"
    | .art1844 => "art1844"⟩

/-- Registro do snapshot, sem início ou fim de vigência inferidos. -/
structure SnapshotEvidence where
  device : DeviceId
  upstreamRevision : String
  articleLabel : String
  unitPath : String
  words : String
  printedStatus : _root_.BrLaw.Status
  amendmentsAsPrinted : List String
  deriving Repr

/-- A ponte usa os valores de artigo gerados pelo BrLaw, sem reprocessar
o HTML ou percorrer o Código inteiro para consultar este recorte. -/
def SuccessionUnit.upstreamArticle : SuccessionUnit → _root_.BrLaw.Art
  | .art1790 | .art1790III | .art1790IV => _root_.BrLaw.Code.art_1_790
  | .art1829 => _root_.BrLaw.Code.art_1_829
  | .art1838 => _root_.BrLaw.Code.art_1_838
  | .art1844 => _root_.BrLaw.Code.art_1_844

def lookupUnit (article : _root_.BrLaw.Art) (path : String) : Option _root_.BrLaw.Unit :=
  article.units.find? (fun u => u.path == path)

def snapshot (s : SuccessionUnit) : Option SnapshotEvidence := do
  let article := s.upstreamArticle
  if article.label != s.label then none else
    let u ← lookupUnit article s.upstreamPath
    pure ⟨s.device, revision, article.label, u.path, u.words, u.status, u.notes⟩

/-- Leituras rivais adaptadas do modelo matemático, no cenário em que
sobrevive companheiro e não há parentes sucessíveis. -/
inductive HistoricalReading
  | caputLimitsIncisoIV
  | incisoIVOverridesCaput
  deriving Repr, DecidableEq

/-- Adaptação de `BrLaw.Logic.Succession.Estate` e das funções
`companionShareCaput` / `companionShareFourth` na revisão fixada.
Copyright (c) 2026 the authors of lean-brazilian-civil-code. MIT;
veja THIRD-PARTY-BrLaw-LICENSE. Mantida pequena para não importar os
linters legados no build estrito do LeanDRO. -/
structure Estate where
  onerousDuringUnion : Nat
  other : Nat
  deriving Repr

def historicalShare (r : HistoricalReading) (e : Estate) : Nat :=
  match r with
  | .caputLimitsIncisoIV => e.onerousDuringUnion
  | .incisoIVOverridesCaput => e.onerousDuringUnion + e.other

end LeanDRO.Interop.BrLaw
