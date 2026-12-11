# Raggi: concentricità ottica

Regole per calcolare i `border-radius` di elementi annidati. Valgono in CSS, in React/Tailwind e in Figma. Ogni valore esce da un calcolo, mai a occhio.

## 1. Formula

Un elemento annidato vicino all'angolo del contenitore è concentrico quando i due archi hanno lo stesso centro:

    R_esterno = R_interno + P + B
    R_interno = max(0, R_esterno - P - B)

- R_esterno: raggio del contenitore (bordo esterno).
- R_interno: raggio del figlio.
- P: distanza tra il bordo interno del contenitore e il figlio (padding, o padding più margine).
- B: spessore del bordo del contenitore. Si sottrae sempre, anche se vale 1 px: il CSS arrotonda il bordo esterno, e il bordo interno del contenitore ha già raggio R - B.

Il gap tra fratelli non conta. Conta solo la distanza tra il figlio e il bordo del genitore.

## 2. Quando la regola si applica

La concentricità serve solo se l'angolo del figlio cade dentro la curva del genitore.

1. Applica la formula quando il figlio tocca un angolo del contenitore, cioè dista meno di R_esterno da entrambi i lati che formano quell'angolo. Esempi: bottoni nel footer di una modale, voce selezionata in un menu, immagine in cima a una card, campo di ricerca in una barra.
2. Se P è maggiore o uguale a R_esterno, gli angoli sono indipendenti: il figlio usa il raggio del proprio componente. Una card con raggio 16 e padding 20 può contenere bottoni da 8 o a pillola. Correzione della regola originale: con P >= R il figlio non va forzato a 0; lo 0 serve solo quando il figlio deve combaciare con un contenitore stretto (vedi punto 5).
3. Un figlio lontano dagli angoli (centrato, a metà di una riga) non segue la regola.
4. Il figlio non è mai più tondo del genitore: R_interno <= R_esterno.
5. Media o contenuti a filo (P = 0): non dare un raggio al figlio. Metti `overflow: clip` sul genitore e lascia che sia il genitore a tagliare. In Figma: Clip content sul frame.

## 3. Scala

Primitivi su griglia da 4, più 6 per gli atomi piccoli:

| Token | Valore | Uso |
|---|---|---|
| --radius-none | 0 | Tabelle dense, divisori, contenuti a filo |
| --radius-xs | 4 | Checkbox, tag compatti, tooltip, indicatori |
| --radius-sm | 6 | Badge, chip piccoli, elementi inline |
| --radius-md | 8 | Input, bottoni rettangolari, select, voci di menu |
| --radius-lg | 12 | Card interne, alert, anteprime immagine, menu |
| --radius-xl | 16 | Card principali, modali, drawer, popover |
| --radius-2xl | 24 | Hero, sezioni in evidenza, card con padding ampio |
| --radius-full | 9999 | Pillole, avatar, switch, badge circolari |

Due valori di supporto, solo come risultato di un calcolo, mai scelti a mano per un atomo:

| Token | Valore | Perché esiste |
|---|---|---|
| --radius-20 | 20 | 8 + 12, 12 + 8, 16 + 4: combinazioni frequenti |
| --radius-32 | 32 | 8 + 24, 16 + 16, 24 + 8: contenitori grandi |

Miglioria rispetto alla scala originale: senza 20 e 32 molte coppie token + padding finiscono fuori scala e vanno arrotondate, e l'arrotondamento rompe la concentricità.

## 4. Coppie che tornano esatte

Raggio esterno al variare di raggio interno e padding (B = 0). In grassetto i risultati sulla scala.

| Interno \ P | 4 | 8 | 12 | 16 | 20 | 24 |
|---|---|---|---|---|---|---|
| 4 | **8** | **12** | **16** | **20** | **24** | 28 |
| 6 | 10 | 14 | 18 | 22 | 26 | 30 |
| 8 | **12** | **16** | **20** | **24** | 28 | **32** |
| 12 | **16** | **20** | **24** | 28 | **32** | 36 |
| 16 | **20** | **24** | 28 | **32** | 36 | 40 |

Conseguenze:
- Il 6 non torna mai esatto: usalo solo per atomi lontani dagli angoli.
- Padding 20 vicino agli angoli funziona solo con interni da 4 o 12.
- Quando progetti un contenitore, scegli prima il raggio del figlio, poi un padding che porti a un valore in grassetto.

## 5. Arrotondamento

Se il calcolo esce dalla scala:

1. Cambia il padding del contenitore, non i raggi. Il padding viene dalla scala degli spazi, quindi c'è quasi sempre un valore che torna esatto.
2. Se il padding è vincolato, arrotonda il raggio interno per difetto al token più vicino. Mai per eccesso: un figlio più tondo del dovuto si stacca dalla curva del genitore.
3. Se il risultato è sotto 3 px, usa 0. Un raggio da 1 o 2 px si legge come un difetto di rendering.

## 6. Pillole e cerchi

- Il raggio massimo utile è metà del lato più corto. Oltre quel valore l'elemento è una pillola: usa --radius-full, mai numeri come 22 o 999 scritti a mano.
- Pillola dentro pillola (campo di ricerca con bottone di invio): entrambi --radius-full, padding uguale su tutti i lati. L'altezza esterna deve essere altezza interna + 2P, altrimenti i centri non coincidono.
- Pillola dentro un contenitore rettangolare: il contenitore non diventa pillola. Se la pillola tocca un angolo, il contenitore deve avere almeno altezza_pillola / 2 + P.
- La formula vale anche per gli elementi circolari: un avatar da 32 in un riquadro con padding 4 vuole un riquadro da 40 con raggio 20 (o --radius-full).

## 7. Padding non uniforme

La concentricità perfetta richiede lo stesso padding sui due lati che formano l'angolo. Se sono diversi (per esempio 12 orizzontale e 8 verticale):
- Prima scelta: rendi uniforme il padding vicino agli angoli.
- Altrimenti usa il padding minore nel calcolo. L'occhio legge il gap più stretto, e così il figlio non risulta più squadrato del genitore.

## 8. Annidamento a più livelli

Ogni livello sottrae il proprio padding. Parti dalla foglia e sali:

    R_livello_0 = R_foglia + P_1 + P_0 (+ bordi)

Esempio: modale con un menu dentro, con voci selezionabili.
- Voce del menu: 8 (--radius-md).
- Menu: padding 4, raggio 12 (--radius-lg).
- Modale: il menu tocca l'angolo con padding 12, raggio 24 (--radius-2xl).

Se un livello intermedio va a 0, fermati: i livelli più interni sono indipendenti.

## 9. Componenti di riferimento

| Contenitore | Raggio | Padding vicino agli angoli | Figlio all'angolo |
|---|---|---|---|
| Menu, dropdown, select aperto | 12 (lg) | 4 | Voce 8 (md) |
| Popover | 16 (xl) | 8 | Voce o bottone 8 (md) |
| Card interna, alert | 12 (lg) | 4 o 8 | Media 8 o 4 |
| Card principale con media in alto | 16 (xl) | 8 | Immagine 8 (md) |
| Card principale con testo e bottoni | 16 (xl) | 16 o 20 | Indipendenti (P >= R) |
| Modale con footer a filo | 24 (2xl) | 16 | Bottoni 8 (md) |
| Modale con padding ampio | 16 (xl) | 24 | Indipendenti |
| Barra di ricerca a pillola | full | 4 | Bottone full |
| Segmented control | full | 2 | Segmento full |
| Tabella | 16 (xl) | 0 | Righe a filo, clip sul contenitore |
| Hero, sezione in evidenza | 24 (2xl) o 32 | 8 o 16 | Card 16 o 8 |

## 10. Dettagli che contano

- Anello di focus: il raggio dell'outline è R + offset + spessore. I browser moderni lo calcolano da soli seguendo il border-radius; in Figma disegna l'anello come bordo esterno con raggio R + offset.
- Ombre e bordi seguono il raggio dell'elemento: non servono raggi diversi per loro.
- Bordo interno del contenitore (stroke inside in Figma): conta come B.
- Angoli continui (squircle): in Figma usa Corner smoothing 60% su tutti i componenti con raggio tra 4 e 32, come in iOS. La formula resta valida se genitore e figlio hanno la stessa smoothing. In SwiftUI usa `RoundedRectangle(cornerRadius:style: .continuous)`. In CSS non usare `corner-shape: squircle`: a parità di raggio la curva visibile è circa la metà (misurato in Chrome: un 16 squircle sembra un 8 tondo), quindi card e campi sembrano squadrati accanto a bottoni e chip che non ce l'hanno. Usa il `border-radius` normale, che è la resa più vicina a Figma.
- Elementi piccoli: un elemento alto H non va oltre H / 4 di raggio, salvo le pillole. Un tag alto 20 sta tra 4 e 6.
- Bottom sheet e drawer: raggio solo sugli angoli liberi (in alto per un sheet, a sinistra per un drawer a destra).

## 11. CSS

Il pattern a un livello con le custom property funziona finché il figlio non è a sua volta un contenitore: se figlio e genitore usano gli stessi nomi di variabile, il figlio legge i propri valori o crea un ciclo. Due soluzioni.

Un livello (il caso più comune):

```css
.nest {
  --nest-r: var(--radius-xl);
  --nest-p: var(--space-12);
  --nest-b: 0px;
  border-radius: var(--nest-r);
  padding: var(--nest-p);
  border-width: var(--nest-b);
  /* calcolato sul genitore, ereditato dai figli */
  --nest-child-r: max(0px, calc(var(--nest-r) - var(--nest-p) - var(--nest-b)));
}
.nest-child { border-radius: var(--nest-child-r); }
```

Più livelli: una scala di livelli con nomi distinti, calcolata una volta in `:root`, senza cicli.

```css
:root {
  --lvl0-r: var(--radius-2xl);  --lvl0-p: var(--space-12);
  --lvl1-r: max(0px, calc(var(--lvl0-r) - var(--lvl0-p)));  --lvl1-p: var(--space-4);
  --lvl2-r: max(0px, calc(var(--lvl1-r) - var(--lvl1-p)));
}
.lvl0 { border-radius: var(--lvl0-r); padding: var(--lvl0-p); }
.lvl1 { border-radius: var(--lvl1-r); padding: var(--lvl1-p); }
.lvl2 { border-radius: var(--lvl2-r); }
```

Tailwind: usa le utility `nest`, `nest-r-*`, `nest-p-*`, `nest-b-*` e `nest-child` di `platforms/tailwind`. Esempio: `nest nest-r-2xl nest-p-3` sul genitore e `nest-child` sul figlio danno 24 e 12.

## 12. Figma

Le variabili Figma non fanno calcoli:
- Usa solo le variabili radius/* della collezione Dimension e calcola a mano con la tabella del punto 4.
- Lega il padding alle variabili space/* così il calcolo resta leggibile nel pannello.
- Corner smoothing 60% sui componenti.
- Clip content sui contenitori con figli a filo.

## 13. Controllo

Per ogni elemento che tocca un angolo del genitore:
1. R_esterno - P - B = R_interno, con tolleranza 1 px.
2. R_interno <= R_esterno.
3. Nessun raggio fuori scala, nessun raggio tra 1 e 2 px.
4. Pillole con --radius-full e padding uniforme.
5. Gli elementi lontani dagli angoli usano il raggio del proprio componente.
