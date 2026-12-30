import Teorema202Normalized7

/-!
# Verificación estructural del Teorema #202 de MILO (`normalized7`)
Lean 4.36.0 + Mathlib (import mínimo `Mathlib.Data.ZMod.Basic`), 0 `sorry`, 0 `sorryAx`, sin `native_decide`.
-/

namespace MILO.Teorema202

open MILO.CierreFamilia_5a_17_661.Bloque1

/-- Teorema #202 del Índice Maestro de MILO (`normalized7`). -/
theorem teorema_202_normalized7 :
    gm h5_7 (25, 0) = gp (1, 2) 4 ∧
    gm h17_7 (289, 0) = gp (1, 4) 4 ∧
    gm hr_7 (436921, 0) = gp (6, 25) 4 :=
  normalized7

/-- Motor 1: normas enteras exactas de los tres primos gaussianos (`5, 17, 661`) y sus cuadrados (`25, 289, 436921`). -/
theorem motor1_normas_gaussianas_5_17_661 :
    (1 ^ 2 + 2 ^ 2 = 5 ∧ 5 ^ 2 = 25) ∧
    (1 ^ 2 + 4 ^ 2 = 17 ∧ 17 ^ 2 = 289) ∧
    (6 ^ 2 + 25 ^ 2 = 661 ∧ 661 ^ 2 = 436921) := by
  decide

/-- Motor 2: evaluación explícita en `G (ZMod 7)` de las tres cuartas potencias y sus normas unitarias mod `7`. -/
theorem motor2_evaluacion_explicita_mod7 :
    gp ((1, 2) : G (ZMod 7)) 4 = (0, 4) ∧
    gp ((1, 4) : G (ZMod 7)) 4 = (0, 5) ∧
    gp ((6, 25) : G (ZMod 7)) 4 = (0, 2) ∧
    (h5_7.1 ^ 2 + h5_7.2 ^ 2 = 1 ∧ h17_7.1 ^ 2 + h17_7.2 ^ 2 = 1 ∧ hr_7.1 ^ 2 + hr_7.2 ^ 2 = 1) := by
  decide

/-- Motor 3: periodicidad exacta de orden `4` de las tres fases en `G (ZMod 7)` (`h^2 = (-1, 0)`, `h^4 = (1, 0)`). -/
theorem motor3_periodicidad_orden4_mod7 :
    (gp h5_7 2 = (-1, 0) ∧ gp h5_7 4 = (1, 0)) ∧
    (gp h17_7 2 = (-1, 0) ∧ gp h17_7 4 = (1, 0)) ∧
    (gp hr_7 2 = (-1, 0) ∧ gp hr_7 4 = (1, 0)) := by
  decide

/-- Motor 4: colapso algebraico `h5_7 = hr_7 = (0, 1)` y `h17_7 = (0, -1)` (conjugado opuesto) y multiplicación exacta `h5_7 * h17_7 = (1, 0)`. -/
theorem motor4_colapso_y_cancelacion_mod7 :
    h5_7 = hr_7 ∧
    h17_7 = (0, -1) ∧
    gm h5_7 h17_7 = (1, 0) ∧
    gm (gm h5_7 h17_7) hr_7 = (0, 1) := by
  decide

/-- Teorema Maestro del Teorema #202 de MILO. -/
theorem teorema_maestro_202 :
    (gm h5_7 (25, 0) = gp (1, 2) 4 ∧
     gm h17_7 (289, 0) = gp (1, 4) 4 ∧
     gm hr_7 (436921, 0) = gp (6, 25) 4) ∧
    (1 ^ 2 + 2 ^ 2 = 5 ∧ 1 ^ 2 + 4 ^ 2 = 17 ∧ 6 ^ 2 + 25 ^ 2 = 661) ∧
    (gp h5_7 4 = (1, 0) ∧ gp h17_7 4 = (1, 0) ∧ gp hr_7 4 = (1, 0)) ∧
    (gm h5_7 h17_7 = (1, 0) ∧ gm (gm h5_7 h17_7) hr_7 = (0, 1)) := by
  exact ⟨teorema_202_normalized7,
         ⟨motor1_normas_gaussianas_5_17_661.1.1,
          motor1_normas_gaussianas_5_17_661.2.1.1,
          motor1_normas_gaussianas_5_17_661.2.2.1⟩,
         ⟨motor3_periodicidad_orden4_mod7.1.2,
          motor3_periodicidad_orden4_mod7.2.1.2,
          motor3_periodicidad_orden4_mod7.2.2.2⟩,
         ⟨motor4_colapso_y_cancelacion_mod7.2.2.1,
          motor4_colapso_y_cancelacion_mod7.2.2.2⟩⟩

#print axioms teorema_202_normalized7
#print axioms motor1_normas_gaussianas_5_17_661
#print axioms motor2_evaluacion_explicita_mod7
#print axioms motor3_periodicidad_orden4_mod7
#print axioms motor4_colapso_y_cancelacion_mod7
#print axioms teorema_maestro_202

end MILO.Teorema202
