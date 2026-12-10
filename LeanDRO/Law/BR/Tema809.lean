/-!
# Tema 809 do STF: alcance da modulação no modelo mínimo

O julgamento do RE 878.694 afasta a distinção sucessória e manda aplicar o
regime do art. 1.829 também à união estável. O recorte abaixo representa a
modulação do voto/acórdão, não toda a análise de uma sucessão.

A entrada é o **estado provado no marco da modulação**, não o estado na
data da consulta. A questão de qual marco adotar e a valoração da prova
ficam fora. Acordos, questões não decididas no título e outros efeitos
não são classificados pelo módulo. Preservar uma partilha da incidência
do Tema não é afirmar que o art. 1.790 se aplica ao caso.

Estabilidade: experimental
-/

namespace LeanDRO.Law.BR.Tema809

def stfSource : String :=
  "https://portal.stf.jus.br/jurisprudenciaRepercussao/tema.asp?num=809"

def modulationSource : String :=
  "https://portal.stf.jus.br/constituicao-supremo/artigo.asp?abrirArtigo=226&abrirBase=CF"

inductive ModulationEvidence
  | judicial (partitionFinalAtCutoff : Option Bool)
  | extrajudicial (deedExecutedAtCutoff : Option Bool)
  deriving Repr, DecidableEq

inductive Scope
  | useArt1829UnderTema809
  | outsideThisPrecedentByModulation
  | insufficientEvidence
  deriving Repr, DecidableEq

def scope (e : ModulationEvidence) : Scope :=
  match e with
  | .judicial (some true) | .extrajudicial (some true) => .outsideThisPrecedentByModulation
  | .judicial (some false) | .extrajudicial (some false) => .useArt1829UnderTema809
  | .judicial none | .extrajudicial none => .insufficientEvidence

end LeanDRO.Law.BR.Tema809
