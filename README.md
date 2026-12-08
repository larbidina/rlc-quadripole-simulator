# Simulateur de Circuits RLC & Quadripôles en Cascade (GNU Octave / MATLAB)

Modélisation fréquentielle et temporelle de circuits analogiques linéaires du premier et second ordre, incluant l'analyse de résonance, les régimes d'amortissement et l'effet de charge entre quadripôles passifs.

---

## Fonctionnalités & Modèles Physiques

### 1. Analyse Fréquentielle & Diagramme de Bode (`bode_rlc.m`)
* Calcul de la fonction de transfert complexe $H(j\omega) = \frac{1}{1 - LC\omega^2 + jRC\omega}$ d'un filtre passe-bas RLC série ($R = 100\,\Omega$, $L = 10\,\text{mH}$, $C = 100\,\text{nF}$).
* Identification automatique de la fréquence de coupure à $-3\,\text{dB}$ et visualisation du facteur de surtension à la résonance.

![Diagramme de Bode RLC](bode_rlc.png)

### 2. Réponse Indicielle & Régimes d'Amortissement (`step_response_rlc.m`)
* Résolution analytique et tracé comparatif de la tension aux bornes du condensateur $u_C(t)$ soumis à un échelon de tension $E = 5\,\text{V}$ selon le facteur d'amortissement $\zeta = \frac{R}{2}\sqrt{\frac{C}{L}}$ :
  * **Régime sous-amorti ($\zeta < 1$, $R = 100\,\Omega$)** : oscillations pseudo-périodiques amorties.
  * **Régime critique ($\zeta = 1$, $R \approx 632\,\Omega$)** : convergence la plus rapide sans dépassement.
  * **Régime sur-amorti ($\zeta > 1$, $R = 1500\,\Omega$)** : retour apériodique lent.

![Réponse Indicielle RLC](step_response_rlc.png)

### 3. Mise en Cascade de Quadripôles & Effet de Charge (`cascade_filters.m`)
* Comparaison entre deux cellules passe-bas RC identiques ($R = 1\,\text{k}\Omega$, $C = 159\,\text{nF}$, $f_c \approx 1\,\text{kHz}$) isolées par un étage adaptateur d'impédance (suiveur idéal, $H_{\text{idéal}}(j\omega) = H_1(j\omega)^2$) et connectées directement en cascade ($H_{\text{chargé}}(j\omega)$ via impédance équivalente de Thévenin).

![Filtres RC en Cascade](cascade_filters.png)

---

## Structure & Exécution

* `main.m` : Script maître exécutant l'ensemble des simulations et générant les figures.
* `bode_rlc.m` : Analyse harmonique (gain en dB et phase en degrés).
* `step_response_rlc.m` : Réponse temporelle à un échelon de tension.
* `cascade_filters.m` : Étude de l'adaptation d'impédance sur deux quadripôles RC.

Pour lancer toutes les simulations sous **GNU Octave** ou **MATLAB** :
```matlab
run('main.m')
