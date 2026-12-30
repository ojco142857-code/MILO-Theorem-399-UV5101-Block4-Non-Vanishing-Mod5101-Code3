import Teorema399UV5101Bloque4

namespace Teorema399UV5101Bloque4Verificado

open MILO.CierreAmpliado_4080_661.Bloque4

/-- Teorema #399 (`uv5101_4`): no anulación en `m ∈ [340, 424]`. -/
theorem teorema_399_uv5101_4 : ∀ r : Fin 85, checkUV5101 (340 + r.val) :=
  MILO.CierreAmpliado_4080_661.Bloque4.uv5101_4

/-- Motor 1: norma unitaria y orden multiplicativo exacto `425` de `h17_5101` en `ZMod 5101[i]`. -/
theorem motor1_norma_y_orden_425 :
    h17_5101.1 * h17_5101.1 + h17_5101.2 * h17_5101.2 = (1 : ZMod 5101) ∧
    gp h17_5101 425 = (1, 0) ∧
    gp h17_5101 85 ≠ (1, 0) ∧
    gp h17_5101 25 ≠ (1, 0) ∧
    gp h17_5101 17 ≠ (1, 0) := by
  decide

/-- Motor 2: cierre exacto del ciclo en `m = 424` (inverso conjugado `(3160, 2366)` de `h17_5101`). -/
theorem motor2_inverso_conjugado_424 :
    gp h17_5101 424 = (3160, 2366) ∧
    gm (gp h17_5101 424) h17_5101 = (1, 0) ∧
    (2735 : ZMod 5101) + (2366 : ZMod 5101) = 0 := by
  decide

/-- Motor 3: valores exactos en el inicio (`340`), punto medio (`382`) y cierre (`424`) del bloque 4. -/
theorem motor3_extremos_bloque4 :
    gp h17_5101 340 = (1712, 4625) ∧
    gp h17_5101 382 = (3187, 1808) ∧
    gp h17_5101 424 = (3160, 2366) := by
  decide

/-- Motor 4: puente universal `∀ m, 340 ≤ m → m < 425 → checkUV5101 m` y contabilidad `5 * 85 = 425`. -/
theorem motor4_puente_universal_bloque4 :
    5 * 85 = 425 ∧
    ∀ m : ℕ, 340 ≤ m → m < 425 → checkUV5101 m := by
  refine ⟨by decide, ?_⟩
  intro m hlo hhi
  have hlt : m - 340 < 85 := by omega
  have h := teorema_399_uv5101_4 ⟨m - 340, hlt⟩
  have heq : 340 + (m - 340) = m := by omega
  simpa [heq] using h

/-- Teorema Maestro #399. -/
theorem teorema_maestro_399 :
    (∀ r : Fin 85, checkUV5101 (340 + r.val)) ∧
    (h17_5101.1 * h17_5101.1 + h17_5101.2 * h17_5101.2 = (1 : ZMod 5101) ∧ gp h17_5101 425 = (1, 0)) ∧
    (gp h17_5101 424 = (3160, 2366) ∧ gm (gp h17_5101 424) h17_5101 = (1, 0)) ∧
    (∀ m : ℕ, 340 ≤ m → m < 425 → checkUV5101 m) :=
  ⟨teorema_399_uv5101_4, ⟨motor1_norma_y_orden_425.1, motor1_norma_y_orden_425.2.1⟩,
   ⟨motor2_inverso_conjugado_424.1, motor2_inverso_conjugado_424.2.1⟩, motor4_puente_universal_bloque4.2⟩

#print axioms teorema_399_uv5101_4
#print axioms motor1_norma_y_orden_425
#print axioms motor2_inverso_conjugado_424
#print axioms motor3_extremos_bloque4
#print axioms motor4_puente_universal_bloque4
#print axioms teorema_maestro_399

end Teorema399UV5101Bloque4Verificado
