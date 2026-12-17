================

 NOTE LIBERE 40

================

  "Da vicino nessuno è normale"

----------------
Cassette di mele
----------------

Ci sono nove cassette contenenti mele da 100 g e una cassetta contenente mele da 150 g.
Ogni cassetta contiene fra le 10 e le 20 mele (ma non sappiamo il numero esatto di mele in ogni cassetta).
Abbiamo a disposizione una bilancia elettronica e la possiamo usare una sola volta per trovare l'unica cassetta che contiene le mele più pesanti, cioè la cassetta contenente mele da 150 g.

Soluzione
---------
Prendiamo:
  1 mela dalla prima cassetta
  2 mele dalla seconda cassetta
  3 mele dalla terza cassetta
  ...
  10 mele dalla decima cassetta.

Se le mele prese pesassero tutte 100 g, allora il peso totale sarebbe:

  Peso_totale = Numero_mele_prese * 100 g

Il numero delle mele prese vale:

  1 + 2 + 3 + ... + 10 = n*(n + 1)/2 = 55

Quindi il peso totale sarebbe 5500 g.
Comunque le mele non pesano tutte 100 g, quindi il peso totale delle mele prese deve essere maggiore di 5500 g.
Pesando le mele prese otteniamo un peso pari a X g.
Se la mela da 150 g era nella cassetta 1, allora X vale 5500 + 50 (1 sola mela da 150 g)
Se la mela da 150 g era nella cassetta 2, allora X vale 5500 + 100 (2 sole mele da 150 g)
...
Se la mela da 150 g era nella cassetta 10, allora X vale 5500 + 500 (10 sole mele da 150 g)
Possiamo concludere che la differenza tra X e 5500 è un multiplo di 50.
Quindi il valore del multiplo rappresenta la cassetta con le mele da 150 g.

(define (mele)
  (local (cassette peso100 peso-totale cassetta-150)
    (setq cassette (dup 100 10))
    (setf (cassette (rand 10)) 150)
    (println "Cassette = " cassette)
    (println "Cassetta con mele da 150g = " (+ (find 150 cassette) 1))
    (setq peso100 (mul 55 100))
    (setq peso-totale (apply + (map (fn(x) (* x (+ $idx 1))) cassette)))
    (setq cassetta150 (/ (- peso-totale peso100) 50))
    (println "Cassetta calcolata con mele da 150g = " cassetta150) '>))

Proviamo:

(seed (time-of-day) true)
(mele)
;-> Cassette = (100 100 100 150 100 100 100 100 100 100)
;-> Cassetta con mele da 150g = 4
;-> Cassetta calcolata con mele da 150g = 4


---------------------------------
Il rompicapo logico più difficile
---------------------------------

Questo rompicapo è stato ideato da Raymond Smullyan e John McCarthy.
Secondo il logico matematico George Boolos, è il più difficile di tutti.

Tre oracoli divini A, B, e C sono chiamati, in un qualche ordine, Verace, Mendace e Imprevedibile.
Verace dice sempre il vero, Mendace dice sempre il falso, mentre Imprevedibile decide se essere sincero o meno in modo completamente casuale.
Il problema consiste nel determinare le identità di A, B, e C ponendo loro tre domande a cui è possibile rispondere con un "sì" o con un "no".
Ogni domanda deve essere posta a uno solo degli oracoli, che, pur comprendendo l'italiano, risponderà sempre nella propria lingua con le parole "da" o "ja".
Non si sa quale di questi termini corrisponda a "sì" e quale a "no".

Le tre domande che risolvono il problema sono:

1) Chiedo ad A: Se ti chiedessi "B è Imprevedibile?", risponderesti "ja"?
Con questa domanda si individua l'oracolo che non è Imprevedibile.

2) Chiedo all'oracolo non Imprevedibile: Se ti chiedessi "Sei Verace?", risponderesti "ja"?
Con questa domanda si individua se loracolo che non è imprevedibile è Verace oppure Mendace.

3) Chiedo all'oracolo non Imprevedibile: Se ti chiedessi "A è Imprevedibile?", risponderesti "ja"?
Con questa domanda si individua l'oracolo Imprevedibile: A oppure l'oracolo con cui non abbiamo parlato.

Vediamo il ragionamento logico che conduce alla soluzione.

Il punto fondamentale del rompicapo è la particolare forma delle domande:
  > "Se ti chiedessi P, risponderesti 'ja'?"

Questa costruzione elimina contemporaneamente il problema della lingua (ja = sì oppure no) e, quando l'oracolo è deterministico, il problema della verità o della menzogna.
Vediamo esattamente perchè.

1) Il principio fondamentale
----------------------------
Consideriamo un oracolo che sappiamo essere non Imprevedibile, quindi necessariamente Verace oppure Mendace.
Supponiamo di chiedergli:

  > "Se ti chiedessi P, risponderesti ja?"

Chiamiamo P una qualsiasi proposizione.

a) Se l'oracolo è Verace
Se P è vera, alla domanda diretta P risponderebbe ja se ja significa sì.
Quindi alla domanda:
  > "Risponderesti ja?"
risponde ja.
Se invece P è falsa, alla domanda diretta risponderebbe l'altra parola, quindi alla domanda meta risponde l'altra parola.
Pertanto:
Verace:
P vera  -> ja
P falsa -> non-ja

b) Se l'oracolo è Mendace
Qui avviene qualcosa di interessante.
Se P è vera, alla domanda diretta P il Mendace mentirebbe.
Quindi direbbe ja se ja significa no, e direbbe l'altra parola se ja significa sì.
La domanda meta:
  > "Risponderesti ja?"
viene poi anch'essa falsificata dal Mendace.
Il risultato finale è ancora:
Mendace:
  P vera  -> ja
  P falsa -> non-ja
Quindi, per entrambi gli oracoli deterministici:
  "Risponderesti ja se ti chiedessi P?"
               |
               v
         ja <=> P vera
Questo è il meccanismo fondamentale del rompicapo.
In altre parole, se l'oracolo è Verace o Mendace, possiamo interpretare la sua risposta ja come "P è vera", anche se non sappiamo cosa significhi realmente ja.

2) Prima domanda
----------------
La domanda è:
  > "Se ti chiedessi 'B è Imprevedibile?', risponderesti ja?"
Indichiamo con:
  P = "B è Imprevedibile"
Se A è Verace o Mendace, abbiamo appena dimostrato che:
  A risponde ja <=> B è Imprevedibile
Ma c'è un problema: A potrebbe essere proprio Imprevedibile.
In quel caso la risposta di A non ci dà alcuna informazione.
Ed è proprio qui che entra il trucco.

Caso 1: A è Imprevedibile
Allora B e C sono necessariamente:
  B = Verace/Mendace
  C = Mendace/Verace
Quindi sia B sia C sono non Imprevedibili.
Qualunque sia la risposta di A, possiamo quindi scegliere indifferentemente, per esempio, B come oracolo non Imprevedibile.

Caso 2: A non è Imprevedibile
Allora A è Verace oppure Mendace, quindi la risposta è affidabile nel senso appena dimostrato.
Abbiamo:
ja    -> B è Imprevedibile
non-ja -> B non è Imprevedibile
Quindi:
risposta ja:
    B = Imprevedibile
    C = non Imprevedibile
    -> scegli C
risposta non-ja:
    B = non Imprevedibile
    -> scegli B
Possiamo quindi costruire la regola:
1a risposta   oracolo da scegliere
----------------------------------
ja            C
non-ja        B
E questa scelta è sempre un oracolo non Imprevedibile.
Questo è il vero risultato della prima domanda.
Non abbiamo ancora stabilito chi sia Verace e chi Mendace, ma abbiamo trovato con certezza un oracolo deterministico.

3) Seconda domanda
------------------
Ora abbiamo un oracolo X che sappiamo essere non Imprevedibile.
Gli chiediamo:
  > "Se ti chiedessi 'Sei Verace?', risponderesti ja?"
Qui:
  P = "Sei Verace?"
Poichè X è certamente Verace oppure Mendace, possiamo applicare il principio fondamentale.
Otteniamo:
  risposta ja     -> P vera  -> X è Verace
  risposta non-ja -> P falsa -> X è Mendace
Quindi la seconda domanda determina esattamente l'identità di X.
Per esempio:
ja     -> X = Verace
non-ja -> X = Mendace
A questo punto conosciamo sia X sia l'altro oracolo non Imprevedibile.
Di conseguenza conosciamo anche chi è Imprevedibile: è il terzo oracolo.
Ma la terza domanda serve a determinarlo direttamente rispetto ad A.

4) Terza domanda
----------------
Poniamo nuovamente la domanda allo stesso oracolo X, che sappiamo essere deterministico:
  > "Se ti chiedessi 'A è Imprevedibile?', risponderesti ja?"
Poniamo:
  P = "A è Imprevedibile"
Poichè X è Verace oppure Mendace, il principio fondamentale ci garantisce:
  ja     <=> A è Imprevedibile
  non-ja <=> A non è Imprevedibile
Quindi:
a) Se risponde ja: A = Imprevedibile
b) Se risponde l'altra parola: A != Imprevedibile
Ma sappiamo già che X non è Imprevedibile.
Quindi, se A non è Imprevedibile, l'Imprevedibile deve necessariamente essere il terzo oracolo, quello con cui non abbiamo parlato.

5) Riassunto dell'intera strategia
----------------------------------
DOMANDA 1
A: "B è Imprevedibile?"

        |
        v

Se A è Imprevedibile:
    B e C sono entrambi non Imprevedibili.
    Scegli B.

Se A non è Imprevedibile:
    ja     -> B è Imprevedibile -> scegli C
    non-ja -> B non è Imprevedibile -> scegli B

        |
        v

Abbiamo sicuramente un oracolo X
che non è Imprevedibile.

DOMANDA 2
X: "Sei Verace?"

    ja     -> X = Verace
    non-ja -> X = Mendace

DOMANDA 3
X: "A è Imprevedibile?"

    ja     -> A = Imprevedibile
    non-ja -> A non è Imprevedibile
              -> l'Imprevedibile è il terzo oracolo

A questo punto le identità di tutti e tre sono determinate.

6) Considerazioni finali
------------------------
Le difficoltà del problema sono tre:
1) Non sappiamo chi mente.
2) Non sappiamo quale parola significhi "si'".
3) Uno degli oracoli risponde casualmente.
La domanda
  > "Se ti chiedessi P, risponderesti ja?"
risolve contemporaneamente i primi due problemi, purchè l'oracolo interrogato non sia Imprevedibile.
Infatti per Verace e Mendace vale sempre:
                 P
                 |
                 v
"Risponderesti ja?" 
                 |
                 v
             ja <=> P

La prima domanda serve quindi soprattutto a garantire che dalla seconda domanda in poi interroghiamo un oracolo affidabile.
Ed è questo il passaggio più elegante del rompicapo: non cerchiamo subito di identificare Verace e Mendace, prima costruiamo una procedura che ci garantisce di aver trovato uno dei due.
Solo dopo utilizziamo quell'oracolo per risolvere il resto del rompicapo.


------------
Chuck-a-luck
------------

Nel gioco di fortuna Chuck-a-luck si fa una puntata su un numero da uno a sei e poi lanciano tre dadi.
Se il punteggio scelto esce in k dadi, si vince k volte la puntata.
Altrimenti si perdela puntata (k = 0).
Nota: con k = 1 significa che riprendiamo i soldi della puntata, non si vince niente.

(define (chuck1 iter)
  ; la puntata vale 1
  (let ((totale 0) (k 0) (num 0))
    (for (i 1 iter)
      (setq k 0)
      (setq num (rand 6))
      (if (= num (rand 6)) (++ k))
      (if (= num (rand 6)) (++ k))
      (if (= num (rand 6)) (++ k))
      (if (zero? k)
        (-- totale) ; perde la puntata (1)
        (++ totale k))) ; vince k volte la puntata (k*1)
    ; Restituisce una lista con due valori:
    ; soldi finali
    ; soldi vinti(+) o persi(-) per ogni giocata
    (list totale (div totale iter))))

Proviamo:

(seed (time-of-day) true)
(chuck1 1e7)
;-> (-786343 -0.0786343)

Poichè si perde 0.0786343 per ogni puntata da 1, il gioco è favorevole al banco.


----------------
Poker con i dadi
----------------

Lanciamo 5 dadi equi con facce da 1 a 6.
Vogliamo determinare le seguenti combinazioni:

1) Pokerissimo (cinque numeri uguali)
2) Poker (quattro numeri uguali)
3) Full (tre numeri uguali + due numeri uguali)
4) Scala massima (2 3 4 5 6)
5) Scala minima (1 2 3 4 5)
6) Tris (tre numeri uguali)
7) Doppia coppia (due numeri ugugali + due numeri uguali)
8) coppia (due numeri uguali)
9) numero più alto

Scala dei valori:
  Pokerissimo > Poker > Full > Scala massima > Scala minima > Tris > Doppia coppia > Coppia > Numero più alto

Scriviamo una funzione che prende una lista con 5 valori (ognuno compreso tra 1 a 6) e restituisce la combinazione più alta ottenibile con i valori dati.
Conviene far restituire una lista di due elementi:
  (nome-combinazione valori)
Per esempio:
  ("Tris" (2 2 2))
  ("Doppia coppia" (5 5 3 3))
  ("Poker" (4 4 4 4))
In questo modo il secondo elemento contiene esattamente i dadi che determinano la combinazione.
La scala dei valori viene codificata nei vari rami della funzione 'cond'.

; Determina la combinazione migliore ottenibile con 5 dadi.
; I valori devono essere interi compresi tra 1 e 6.
; Le combinazioni sono ordinate dalla piu' alta alla piu' bassa:
; Pokerissimo, Poker, Full, Scala massima, Scala minima, Tris,
; Doppia coppia, Coppia, Numero piu' alto.
(define (combinazione dadi)
  ; Calcola quante volte compare ciascun valore da 1 a 6.
  (let (freq ordinati max-freq)
    (setq freq (flat (map (fn (x) (count (list x) dadi)) (sequence 1 6))))
    ; Ordina i dadi per verificare le scale.
    (setq ordinati (sort dadi))
    ; Trova la frequenza massima.
    (setq max-freq (apply max freq))
    ; Pokerissimo: cinque valori uguali.
    (cond
      ((= max-freq 5)
        (list "Pokerissimo" ordinati))
      ; Poker: quattro valori uguali.
      ((= max-freq 4)
        (list "Poker" (filter (fn (x) (= ((count (list x) dadi) 0) 4)) dadi)))
      ; Full: tre valori uguali e due valori uguali.
      ((and (= max-freq 3) (find 2 freq))
        (list "Full" ordinati))
      ; Scala massima: 2, 3, 4, 5, 6.
      ((= ordinati '(2 3 4 5 6))
        (list "Scala massima" ordinati))
      ; Scala minima: 1, 2, 3, 4, 5.
      ((= ordinati '(1 2 3 4 5))
        (list "Scala minima" ordinati))
      ; Tris: tre valori uguali.
      ((= max-freq 3)
        (list "Tris" (filter (fn (x) (= ((count (list x) dadi) 0) 3)) dadi)))
      ; Doppia coppia: due valori compaiono due volte.
      ((= (length (filter (fn (x) (= x 2)) freq)) 2)
        (let (coppie '())
          (dolist (x (sequence 1 6))
            (if (= ((count (list x) dadi) 0) 2)
                (extend coppie (list x x))))
          (list "Doppia coppia" coppie)))
      ; Coppia: un valore compare due volte.
      ((find 2 freq)
        (list "Coppia"
              (filter (fn (x) (= ((count (list x) dadi) 0) 2)) dadi)))
      ; Nessuna combinazione: restituisce il dado piu' alto.
      (true
        (list "Numero piu' alto" (list (apply max dadi)))))))

Proviamo:

(combinazione '(2 2 2 5 6))
;-> ("Tris" (2 2 2))
(combinazione '(5 5 3 3 1))
;-> ("Doppia coppia" (3 3 5 5))
(combinazione '(4 4 4 4 2))
;-> ("Poker" (4 4 4 4))
(combinazione '(3 3 3 6 6))
;-> ("Full" (3 3 3 6 6))
(combinazione '(2 3 4 5 6))
;-> ("Scala massima" (2 3 4 5 6))
(combinazione '(1 2 3 4 5))
;-> ("Scala minima" (1 2 3 4 5))
(combinazione '(2 2 3 4 5))
;-> ("Coppia" (2 2))
(combinazione '(1 3 4 5 6))
;-> ("Numero piu' alto" (6))
(combinazione '(2 2 4 5 6))
;-> ("Coppia" (2 2))
(combinazione '(4 4 6 2 2))
;-> ("Doppia coppia" (2 2 4 4))
(combinazione '(2 2 2 4 6))
;-> ("Tris" (2 2 2))
(combinazione '(2 2 2 4 4))
;-> ("Full" (2 2 2 4 4))
(combinazione '(3 3 3 3 5))
;-> ("Poker" (3 3 3 3))
(combinazione '(4 4 4 4 4))
;-> ("Pokerissimo" (4 4 4 4 4))

Calcoliamo la probabilità di ogni combinazione.

(define (probabilita iter)
  (local (freq punteggi dadi c val)
    (setq freq (array 9 '(0)))
    (setq punteggi '("Numero piu' alto" "Coppia" "Doppia coppia"
          "Tris" "Scala minima" "Scala massima" "Full" "Poker" "Pokerissimo"))
    (for (i 1 iter)
      (setq dadi (map (curry + 1) (rand 6 5)))
      (setq c (combinazione dadi))
      (setq val (find (c 0) punteggi))
      (++ (freq val)))
    (map (fn(x y) (list x y
                  (float (format "%3.4f" (div y iter)))))
                  punteggi freq)))

(seed (time-of-day) true)
(time (println (probabilita 1e6)))
;-> (("Numero piu' alto" 61851 0.0619)
;->  ("Coppia" 462446 0.4624)
;->  ("Doppia coppia" 232150 0.2322)
;->  ("Tris" 153870 0.1539)
;->  ("Scala minima" 15494 0.0155)
;->  ("Scala massima" 15573 0.0156)
;->  ("Full" 38658 0.0387)
;->  ("Poker" 19213 0.0192)
;->  ("Pokerissimo" 745 0.0007))
;-> 9841.797000000001

Nota: 'Full' è più frequente delle Scale. 
Se vogliamo che le Scale 'vincano' su 'Full', allora basta cambiare l'ordine dei test nella 'cond'.
      ; Scala massima: 2, 3, 4, 5, 6.
      ((= ordinati '(2 3 4 5 6))
        (list "Scala massima" ordinati))
      ; Scala minima: 1, 2, 3, 4, 5.
      ((= ordinati '(1 2 3 4 5))
        (list "Scala minima" ordinati))
      ; Full: tre valori uguali e due valori uguali.
      ((and (= max-freq 3) (find 2 freq))
        (list "Full" ordinati))
Inoltre bisogna anche cambiare l'ordine della lista punteggi usata da best-roll, altrimenti combinazione e best-roll attribuiscono ranghi diversi alla stessa combinazione:
      '("Numero piu' alto" "Coppia" "Doppia coppia"
        "Tris" " Full" "Scala minima" "Scala massima"
        "Poker" "Pokerissimo")))

Adesso una funzione che prende due lanci e restituisce quello maggiore.
L'algoritmo usato si basa su una semplice idea: trasformare ciascun lancio in una sequenza ordinata che rappresenta completamente il suo punteggio, e poi confrontare le due sequenze.

1) Calcolo delle combinazioni
Per entrambi i lanci viene chiamata 'combinazione'.
Si ottengono quindi:
- il nome della combinazione (Coppia, Tris, Full, ecc.);
- i valori che costituiscono la combinazione.
Per esempio:
  (2 2 4 4 5) -> Doppia coppia -> (2 2 4 4)
  (3 3 4 4 1) -> Doppia coppia -> (3 3 4 4)

2) Confronto del tipo di combinazione
Alle nove combinazioni viene associato implicitamente un ordine:
  Numero piu' alto   0
  Coppia             1
  Doppia coppia      2
  Tris               3
  Scala minima       4
  Scala massima      5
  Full               6
  Poker              7
  Pokerissimo        8
Se i due lanci hanno combinazioni diverse, non serve fare altro: vince quello con il rango maggiore.

3) Caso di combinazioni dello stesso tipo
Se le combinazioni sono dello stesso tipo, bisogna confrontare i valori.
Si parte dai valori restituiti da combinazione e li si ordina in senso decrescente.
Per esempio, per:
  (2 2 4 4 5)
la combinazione è:
  (4 4 2 2)
che viene già trasformata nella sequenza:
(4 4 2 2)

4) Recupero dei valori mancanti
A questo punto si copia il lancio originale.
Per ogni valore presente nella combinazione si elimina una sola occorrenza dalla copia.
Nel caso:
  lancio:       (2 2 4 4 5)
  combinazione: (4 4 2 2)
vengono eliminati:
  4
  4
  2
  2
e rimane:
  (5)
Il valore rimasto è il kicker.

5) Costruzione della sequenza completa
Il kicker viene ordinato in senso decrescente e aggiunto alla sequenza della combinazione.
Quindi:
  (4 4 2 2) + (5)
diventa:
  (4 4 2 2 5)
Per un tris, ad esempio:
  (6 6 6 4 2)
si ottiene:
  (6 6 6 4 2)
Per una coppia:
  (5 5 3 6 3)
si ottiene:
  (5 5 6 3 1)
In pratica, la sequenza contiene prima la combinazione principale, poi tutti i valori secondari, dal maggiore al minore.

6) Confronto finale
Quando entrambe le sequenze sono state costruite, vengono trasformate in stringhe e confrontate.
Per esempio:
  (4 4 2 2 5)
  (4 4 3 3 1)
Il confronto procede implicitamente da sinistra verso destra:
4 = 4
4 = 4
2 < 3
quindi la seconda sequenza è maggiore.

7) Perchè funziona per tutte le combinazioni
Il punto forte dell'algoritmo è che non bisogna scrivere una regola particolare per confrontare i kicker di ogni combinazione.
La stessa procedura funziona automaticamente:
  Coppia: coppia + 3 kicker
  Doppia coppia: coppia maggiore + coppia minore + kicker
  Tris: tris + 2 kicker
  Full: tris + coppia
  Poker: poker + kicker
  Pokerissimo: cinque valori uguali
Anche il Numero piu' alto funziona: la combinazione contiene inizialmente solo il valore massimo, mentre gli altri quattro dadi vengono aggiunti come valori mancanti.
In sostanza, l'algoritmo trasforma ogni lancio in una chiave di confronto ordinata, del tipo:
  tipo di combinazione
          +
  valori significativi in ordine decrescente
          +
  kicker in ordine decrescente
e quindi il confronto finale diventa semplicemente un confronto tra due sequenze.
Il metodo ha il vantaggio che non serve conoscere separatamente le regole di confronto di Coppia e Doppia coppia la struttura di c1 e c2 contiene già i valori prioritari, mentre i valori rimasti sono automaticamente i kicker.
Quando la combinazione è Full, la sequenza s deve essere costruita mettendo prima il tris e poi la coppia, invece di ordinare semplicemente tutti e cinque i dadi in ordine decrescente.

8) Riassunto
Per ciascun lancio:
  1. si prende (c1 1) e lo si ordina decrescente;
  2. si copia il lancio;
  3. per ogni valore presente nella combinazione si elimina una sola occorrenza dal lancio;
  4. ciò che rimane sono i kicker;
  5. i kicker vengono ordinati decrescentemente e aggiunti;
  6. si confrontano le due stringhe.

(define (best-roll dadi1 dadi2)
  ; Calcola le combinazioni dei due lanci.
  (let (c1 c2 r1 r2 s1 s2 tmp tris1 coppia1 tris2 coppia2)
    (setq c1 (combinazione dadi1))
    (setq c2 (combinazione dadi2))
    ; Determina il rango delle combinazioni.
    (setq r1 (find (c1 0)
      '("Numero piu' alto" "Coppia" "Doppia coppia"
        "Tris" "Scala minima" "Scala massima"
        "Full" "Poker" "Pokerissimo")))
    (setq r2 (find (c2 0)
      '("Numero piu' alto" "Coppia" "Doppia coppia"
        "Tris" "Scala minima" "Scala massima"
        "Full" "Poker" "Pokerissimo")))
    ; Se le combinazioni hanno rango diverso, restituisce quella maggiore.
    (cond
      ((> r1 r2) (reverse (sort (copy dadi1))))
      ((< r1 r2) (reverse (sort (copy dadi2))))
      ; A parita' di combinazione costruisce le sequenze di confronto.
      (true
        ; Il Full viene rappresentato prima dal tris e poi dalla coppia.
        (if (= r1 6)
          (begin
            ; Cerca il valore del tris e quello della coppia nel primo lancio.
            (setq tris1 nil)
            (setq coppia1 nil)
            (dolist (x (sequence 1 6))
              (if (= ((count (list x) dadi1) 0) 3)
                  (setq tris1 x))
              (if (= ((count (list x) dadi1) 0) 2)
                  (setq coppia1 x)))
            ; Cerca il valore del tris e quello della coppia nel secondo lancio.
            (setq tris2 nil)
            (setq coppia2 nil)
            (dolist (x (sequence 1 6))
              (if (= ((count (list x) dadi2) 0) 3)
                  (setq tris2 x))
              (if (= ((count (list x) dadi2) 0) 2)
                  (setq coppia2 x)))
            ; Costruisce la sequenza tris + coppia.
            (setq s1 (list tris1 tris1 tris1 coppia1 coppia1))
            (setq s2 (list tris2 tris2 tris2 coppia2 coppia2)))
          (begin
            ; Parte dai valori della combinazione in ordine decrescente.
            (setq s1 (reverse (sort (copy (c1 1)))))
            (setq s2 (reverse (sort (copy (c2 1)))))
            ; Copia il primo lancio.
            (setq tmp (copy dadi1))
            ; Elimina una occorrenza per ogni valore della combinazione.
            (dolist (x (c1 1))
              (pop tmp (find x tmp)))
            ; Aggiunge i valori mancanti in ordine decrescente.
            (extend s1 (reverse (sort tmp)))
            ; Copia il secondo lancio.
            (setq tmp (copy dadi2))
            ; Elimina una occorrenza per ogni valore della combinazione.
            (dolist (x (c2 1))
              (pop tmp (find x tmp)))
            ; Aggiunge i valori mancanti in ordine decrescente.
            (extend s2 (reverse (sort tmp)))))
        ; Se le sequenze sono identiche, i due punteggi sono pari.
        (if (= s1 s2)
            nil
            ; Altrimenti restituisce la sequenza maggiore.
            (if (> (string s1) (string s2))
              s1
              s2))))))

Proviamo:

(best-roll '(2 2 4 4 5) '(3 3 4 4 1))
;-> (4 4 3 3 1)
(best-roll '(4 4 4 4 3) '(4 4 4 4 2))
;-> (4 4 4 4 3)
(best-roll '(2 2 4 4 5) '(3 3 4 4 1))
;-> (4 4 3 3 1)
(best-roll '(2 5 2 4 4) '(2 2 4 4 1))
;-> (4 4 2 2 5)
(best-roll '(2 2 1 6 3) '(4 2 3 4 5))
;-> (4 4 5 3 2)
(best-roll '(1 1 1 1 1) '(2 2 2 2 2))
;-> (2 2 2 2 2)
(best-roll '(1 1 2 1 3) '(3 2 1 2 2))
;-> (2 2 2 3 1)
(best-roll '(4 4 4 1 2) '(4 4 4 1 5))
;-> 4 4 4 5 1
(best-roll '(1 1 3 1 3) '(1 2 1 1 2))
;-> (1 1 1 3 3)
(best-roll '(6 6 2 6 2) '(1 5 1 1 5))
;-> (6 6 6 2 2)
(best-roll '(3 3 3 4 4) '(1 5 1 1 5))
;-> (3 3 3 4 4)
(best-roll '(1 2 3 4 6) '(6 4 3 2 1))
;-> nil
(best-roll '(2 2 4 4 5) '(4 5 2 4 2))
;-> nil
(best-roll '(4 4 2 2 6) '(4 4 3 3 1))
;-> (4 4 3 3 1)
(best-roll '(4 4 2 2 6) '(2 2 4 4 5))
;-> (4 4 2 2 6)
(best-roll '(3 3 3 6 1) '(3 3 3 5 4))
;-> (3 3 3 6 1)
(best-roll '(3 3 3 4 4) '(3 3 3 2 2))
;-> (3 3 3 4 4)
(best-roll '(2 2 2 6 6) '(2 2 2 3 3))
;-> (2 2 2 6 6)
(best-roll '(4 4 4 4 2) '(4 4 4 4 6))
;-> (4 4 4 4 6)
(best-roll '(6 5 4 2 1) '(6 5 3 2 1))
;-> (6 5 4 2 1)
(best-roll '(6 4 3 2 1) '(6 5 4 2 1))
;-> (6 5 4 2 1)
(best-roll '(1 2 3 4 5) '(2 3 4 5 6))
;-> (6 5 4 3 2)
(best-roll '(5 1 4 2 3) '(6 3 5 2 4))
;-> (6 3 5 2 4)


--------------------
Messaggio di Arecibo
--------------------

https://it.wikipedia.org/wiki/Messaggio_di_Arecibo

Il messaggio di Arecibo è un messaggio radio trasmesso nello spazio dal radiotelescopio di Arecibo, in Porto Rico, il 16 novembre 1974.
È stato indirizzato verso l'Ammasso Globulare di Ercole (M13), a 25 000 anni luce di distanza.
La scelta di M13 è legata al fatto che si tratta di ampia costellazione, relativamente stabile e visibile nel cielo al tempo della cerimonia.

Il messaggio è composto da 1679 cifre binarie, numero appositamente scelto in quanto prodotto di due numeri primi (23 e 73).
In questo modo, presupponendo che chiunque lo riceva decida di ordinarlo in un quadrilatero, potrà farlo soltanto ordinandolo in 23 righe e 73 colonne o 73 righe e 23 colonne.
L'informazione così sistemata nella prima disposizione (23 righe, 73 colonne) produce un disegno senza senso, ma nel secondo modo (73 righe, 23 colonne), se correttamente disposto in caratteri e spaziature, forma un'immagine nella quale si possono riconoscere delle informazioni.

Il file dei dati "arecibo.lsp" si trova nella cartella "data".
; Carica una lista di nome 'data'
; con i valori binari del messaggio di Arecibo
(load "arecibo.lsp")

(define (print-grid grid ch0 ch1 coord)
"Print a matrix with only digits (0..9)"
  (local (row col)
    (setq row (length grid))
    (setq col (length (first grid)))
    ; indici di colonna della griglia
    (if coord
        (println "  " (join (map (fn(x) (format "%2d" x)) (sequence 0 (- col 1))))))
    (for (i 0 (- row 1))
      ; indice di riga della griglia
      (if coord (print (format "%2d" i)))
      ; stampa della griglia
      (for (j 0 (- col 1))
        (if (and (!= ch0 "") (!= ch1 ""))
            (begin
              (cond ((= (grid i j) 0) (print ch0))
                    ((= (grid i j) 1) (print ch1))
                    (true
                      (print (format "%2d" (grid i j))))))
            ;else
            (print (format "%2d" (grid i j)))))
      (println))))

(print-grid data " " "█")
(print-grid data " " "■")
(print-grid data " " "*")
;->       * * * *
;->   * *     * *       *
;-> *   *   *   *  * **  *
;-> * * * * * * * *  *  *
;-> 
;->             **
;->           ** *
;->           ** *
;->          * * *
;->          *****
;-> 
;-> **    ***   **    **
;-> *             **  *
;-> ** *   **   **    ** *
;-> ***** ***** ***** *****
;-> 
;->    *                 *
;-> 
;->     *                 *
;-> *****             *****
;-> 
;-> **    **    ***   **
;-> *       *         *
;-> ** *    **   ***  ** *
;-> ***** ***** ***** *****
;-> 
;->    *      **         *
;->           **
;->     *     **          *
;-> *****     **      *****
;->           **
;->   *        *        *
;->    *      **       *
;->     **    **      *
;->       **   *    **
;->           **  **
;->       **   *    **
;->     **    **      *
;->    *      *        *
;->   *       **        *
;->  *        **        *
;->  *         *       *
;->   *       *       *
;->    *            **
;->     **        **
;->   *   *** * **
;->   *       *
;->   *     *****
;->   *    * *** *  * ** **
;->       *  ***  *  ******
;-> * ***    ***     ** ***
;->          * *     *** **
;->   *      * *     ******
;->   *      * *     **
;->   *     ** **
;-> 
;->   ***     *
;->   *** * *   * * * * * *
;->   ***         * * * *
;->               * *
;->         *****
;->       *********
;->     ***       ***
;->    **           **
;->   ** *         * **
;->  **  **       **  **
;->  *   * *     * *   *
;->  *   *  *   *  *   *
;->      *   * *   *
;->      *    *    *
;->      *         *
;->        *  * *
;->  ****  ***** *  ****


---------------------
Sul bordo del burrone
---------------------

Un uomo ubriaco si trova sul bordo di un burrone.
Un solo passo in avanti lo farebbe precipitare.
L'uomo ha una probabilità 'p' di fare un passo indietro e una probabilità '(1 - p)' di fare un passo in avanti.
Se l'uomo fa N passi, qual è la sua probabilità di sopravvivenza (cioè la probabilità di non cadere nel burrone)?

Poniamo l'uomo nella posizione 0 della linea dei numeri naturali.
Finchè la sua posizione è maggiore di 0, l'uomo è sopra il burrone.
Se la sua posizione diventa minore di 0, allora è caduto nel burrone.

     -1    0    1    2    3    4
      +----+----+----+----+----+--...

(define (uomo p N iter)
  (local (morto vivo pos-vivo passi-burrone pos passi burrone)
    (setq morto 0)
    (setq vivo 0)
    (setq pos-vivo 0)
    (setq passi-burrone 0)
    (for (i 1 iter)
      (setq pos 0)
      (setq passi 0)
      (setq burrone nil)
      (while (and (< passi N) (not burrone))
        (if (> (random) p)
            (-- pos)
            (++ pos))
        (++ passi)
        (if (= pos -1) (setq burrone true)))
      (if burrone
        (begin
          (++ passi-burrone passi)
          (++ morto))
        ;else
        (begin
          (++ pos-vivo pos)
          (++ vivo))))
    ;(println "passi-burrone: " passi-burrone)
    (println "media passi-burrone: " (div passi-burrone morto))
    ;(println "pos-vivo: " pos-vivo)
    (println "media pos-vivo: " (div pos-vivo vivo))
    (list (div vivo iter) (div morto iter))))

Proviamo:

(seed (time-of-day) true)

(uomo 0.45 1 1e5)
;-> media passi-burrone: 1
;-> media pos-vivo: 1
;-> (0.45017 0.54983)
(uomo 0.45 10 1e5)
;-> media passi-burrone: 2.251338456495611
;-> media pos-vivo: 2.626240853139713
;-> (0.17629 0.8237100000000001)
(uomo 0.45 100 1e5)
;-> media passi-burrone: 6.674820261105114
;-> media pos-vivo: 7.982241953385127
;-> (0.01802 0.98198)
(uomo 0.45 1000 1e5)
;-> media passi-burrone: 9.968619372387447
;-> media pos-vivo: 16
;-> (2e-005 0.99998)
(uomo 0.45 10000 1e5)
;-> media passi-burrone: 9.87182
;-> media pos-vivo: -1.#IND
;-> (0 1)
(uomo 0.45 100000 1e5)
;-> media passi-burrone: 10.0058
;-> media pos-vivo: -1.#IND
;-> (0 1)

(uomo 0.5 1 1e5)
;-> media passi-burrone: 1
;-> media pos-vivo: 1
;-> (0.50196 0.49804)
(uomo 0.5 100 1e5)
;-> media passi-burrone: 7.641195183653085
;-> media pos-vivo: 11.55096872229961
;-> (0.07897 0.92103)
(uomo 0.5 1000 1e5)
;-> media passi-burrone: 25.29348998182248
;-> media pos-vivo: 38.76284735439665
;-> (0.02627 0.97373)
(uomo 0.5 10000 1e5)
;-> media passi-burrone: 82.65733229879382
;-> media pos-vivo: 124.2128777923785
;-> (0.00761 0.99239)
(uomo 0.5 100000 1e5)
;-> media passi-burrone: 247.3373933616032
;-> media pos-vivo: 390.2672064777328
;-> (0.00247 0.99753)

(uomo 0.666667 1 1e5)
;-> media passi-burrone: 1
;-> media pos-vivo: 1
;-> (0.66467 0.33533)
(uomo 0.666667 100 1e5)
;-> media passi-burrone: 3.019112627986348
;-> media pos-vivo: 35.29758916118749
;-> (0.5019 0.4981)
(uomo 0.666667 1000 1e5)
;-> media passi-burrone: 3.010033444816054
;-> media pos-vivo: 335.1264668059798
;-> (0.49768 0.50232)
(uomo 0.666667 10000 1e5)
;-> media passi-burrone: 3.015092061575611
;-> media pos-vivo: 3335.307862041547
;-> (0.50305 0.49695)

(uomo 0.75 1 1e5)
;-> media passi-burrone: 1
;-> media pos-vivo: 1
;-> (0.74973 0.25027)
(uomo 0.75 100 1e5)
;-> media passi-burrone: 2.000656363744854
;-> media pos-vivo: 51.02144941487921
;-> (0.66482 0.33518)
(uomo 0.75 1000 1e5)
;-> media passi-burrone: 2.005761267478845
;-> media pos-vivo: 500.8978012418634
;-> (0.66674 0.33326)
(time (println (uomo 0.75 10000 1e5)))
;-> passi-burrone: 66518
;-> media passi-burrone: 1.992869554796573
;-> pos-vivo: 333188126
;-> media pos-vivo: 5001.172675692714
;-> (66622 0.66622 33378 0.33378)
;-> 113021.749

(uomo 0.8 1 1e5)
;-> media passi-burrone: 1
;-> media pos-vivo: 1
;-> (0.79836 0.20164)
(uomo 0.8 100 1e5)
;-> media passi-burrone: 1.683722417652702
;-> media pos-vivo: 60.69812226608343
;-> (0.74984 0.25016)
(uomo 0.8 1000 1e5)
;-> media passi-burrone: 1.672666639881072
;-> media pos-vivo: 600.590512707859
;-> (0.7511100000000001 0.24889)


--------------------------
Random-walk in una matrice
--------------------------

Abbiamo una matrice MxN con tutti 0.
Dalla cella (r c) parte un punto che si muove casualmente in una delle quattro direzione Nord, Sud, Est o Ovest.
Il punto si ferma quando è passato almeno una volta su tutte le celle.

Scriviamo una funzione che prende M, N, r, c e restituisce una matrice MxN in cui ogni cella contiene il numero di volte che il punto l'ha occupata (hot-map).

(define (random-walk M N r c)
  ; Crea la matrice MxN inizializzata a zero.
  (letn ((matrice (array M N '(0)))
         (visitati 0)
         (totale (* M N))
         (nr r)
         (nc c)
         (dir '())
         (passi 0))
    ; Conta la cella di partenza.
    (setf (matrice nr nc) 1)
    (setq visitati 1)
    ; Continua finche' tutte le celle sono state visitate almeno una volta.
    (while (< visitati totale)
      ; Costruisce l'elenco delle direzioni che restano nella matrice.
      (setq dir '())
      (if (> nr 0)
          (push 'N dir))
      (if (< nr (- M 1))
          (push 'S dir))
      (if (> nc 0)
          (push 'O dir))
      (if (< nc (- N 1))
          (push 'E dir))
      ; Sceglie casualmente una delle direzioni valide.
      (setq dir (dir (rand (length dir))))
      ; Esegue il movimento.
      (cond
        ((= dir 'N)
          (-- nr))
        ((= dir 'S)
          (++ nr))
        ((= dir 'O)
          (-- nc))
        ((= dir 'E)
          (++ nc)))
      ; Incrementa il numero di passi
      (++ passi)
      ; Incrementa il numero di occupazioni della nuova cella.
      (++ (matrice nr nc))
      ; Se questa e' la prima visita, incrementa il numero di celle visitate.
      (if (= (matrice nr nc) 1)
          (++ visitati)))
    (list passi matrice)))

Proviamo:

(seed (time-of-day) true)

(random-walk 3 4 0 0)
;-> (45 ((5 6 6 2) (6 5 4 2) (2 4 3 1)))
45 sono i passi, mentre le celle occupate sono 46.
Esempio:
A->B->C
Parto da A, per arrivare a C occorrono 2 passi, ma occupo 3 caselle (A, B e C).

(random-walk 10 10 4 4)
;-> (781 ((2 2 4 4 4 9 11 12 12 12)
;->       (3 3 1 2 7 13 17 16 17 15)
;->       (5 5 2 7 10 8 15 20 17 11)
;->       (2 2 4 5 8 11 10 14 9 10)
;->       (9 13 8 8 8 7 4 9 6 5)
;->       (11 11 10 4 4 6 5 6 6 3)
;->       (14 14 15 6 4 4 4 5 5 3)
;->       (19 21 13 8 5 5 3 6 5 4)
;->       (13 14 10 9 8 10 7 6 12 10)
;->       (3 4 4 3 4 4 4 2 4 4)))

; Calcola la media dei passi necessari per visitare casualmente
; una matrice MxN partendo dalla cella (r c).
(define (media-passi M N r c iter)
  (let (totale-passi 0)
    (for (i 1 iter)
      (++ totale-passi ((random-walk M N r c) 0)))
    (div totale-passi iter)))

; 3x3 partendo dal centro
(media-passi 3 3 1 1 1e6)
;-> 33.354145
; 3x3 partendo da uno spigolo
(media-passi 3 3 0 0 1e6)
;-> 31.173233

; 10x10 partendo dal centro
(media-passi 10 10 4 4 1e5)
;-> 1296.96354
; 10x10 partendo da uno spigolo
(media-passi 10 10 0 0 1e5)
;-> 1249.36952


------------------------------
Ritorno a casa in N dimensioni
------------------------------

Abbiamo un punto posizionato a 0 sulla linea dei numeri interi.
Il punto si muove casualmente a destra (+1) o a sinistra (-1) per N passi.
Comunque se il punto ritorna nella posizione 0, si ferma.

Scriviamo una funzione che simula questo random-walk e ritorna il valore dei 'passi' necessari per tornare al punto di partenza (0).
Se il punto non torna a zero entro N passi, allora restituiamo N.
Il valore dei 'passi' vale:
  Numero di passi per tornare a 0
oppure
  N (perchè il punto non è ritornato a 0 in N passi)

; random-walk return (1D)
(define (walk1D N)
  ; Le due possibili mosse del punto.
  (letn ((mosse '(-1 1))
         (pos 0)
         (passi 0)
         (fine nil))
    ; Esegue al massimo N passi.
    (for (i 1 N 1 fine)
      ; Aggiorna la posizione con una mossa casuale.
      (++ pos (mosse (rand 2)))
      ; Memorizza il numero di passi eseguiti.
      (setq passi i)
      ; Interrompe il ciclo quando si torna a 0.
      (if (= pos 0)
        (setq fine true)))
    passi))

Il ritorno a 0 può avvenire solo dopo un numero pari di passi.
Quindi non potrà mai restituire 3, 5, 7, ecc.
Sfruttiamo questo fatto per evitare il caso in cui la funzione restituisce N:
in questo caso non sappiamo se il punto non è ritornato a 0 in N mosse oppure è ritornato a 0 proprio con N mosse.
Passando un numero N dispari siamo sicuri che se la funzione restituisce N, allora il punto non è ritornato a 0.

(seed (time-of-day) true)
(collect (walk1D 1001) 10)
;-> (2 212 6 6 218 64 4 2 2 2)

Per la versione 2D usiamo esattamente la stessa logica, ma ora la posizione è una coppia (riga colonna).
Ad ogni passo scegliamo casualmente una delle quattro direzioni: alto, basso, sinistra, destra.

; random-walk return (2D)
(define (walk2D N)
  ; Le quattro possibili mosse: su, giu', sinistra, destra.
  (letn ((mosse '((-1 0) (1 0) (0 -1) (0 1)))
         (x 0)
         (y 0)
         (passi 0)
         (fine nil))
    ; Esegue al massimo N passi.
    (for (i 1 N 1 fine)
      ; Sceglie casualmente una delle quattro direzioni.
      (let ((mossa (mosse (rand 4))))
        ; Aggiorna la posizione nella direzione scelta.
        (++ x (mossa 0))
        (++ y (mossa 1)))
      ; Memorizza il numero di passi eseguiti.
      (setq passi i)
      ; Se il punto e' tornato all'origine, termina.
      (if (and (= x 0) (= y 0))
        (setq fine true)))
    passi))

(collect (walk2D 1001) 10)
;-> (4 2 2 54 1001 2 1001 1001 40 1001)

Anche in 2D un ritorno all'origine può avvenire soltanto dopo un numero pari di passi.
Quindi possiamo continuare a usare N dispari per eliminare l'ambiguità del risultato N.

La versione 3D segue la stessa struttura: la posizione è (x y z) e ci sono 6 mosse possibili, una per ciascun asse e verso.

(define (walk3D N)
  ; Le sei possibili mosse: destra, sinistra, avanti, indietro, su, giu'.
  (letn ((mosse '((1 0 0) (-1 0 0) (0 1 0) (0 -1 0) (0 0 1) (0 0 -1)))
         (x 0)
         (y 0)
         (z 0)
         (passi 0)
         (fine nil))
    ; Esegue al massimo N passi.
    (for (i 1 N 1 fine)
      ; Sceglie casualmente una delle sei direzioni.
      (let ((mossa (mosse (rand 6))))
        ; Aggiorna la posizione nella direzione scelta.
        (++ x (mossa 0))
        (++ y (mossa 1))
        (++ z (mossa 2)))
      ; Memorizza il numero di passi eseguiti.
      (setq passi i)
      ; Se il punto e' tornato all'origine, termina.
      (if (and (= x 0) (= y 0) (= z 0))
        (setq fine true)))
    passi))

Anche qui, come in 1D e 2D, il ritorno all'origine può avvenire solo dopo un numero pari di passi.
Quindi usando N dispari, N identifica senza ambiguità il caso in cui il punto non è mai tornato all'origine.

(collect (walk3D 1001) 10)
;-> (1001 1001 1001 1001 1001 1001 2 8 1001 1001)

Vediamo quante volte torniamo a 0 con N passi.

(define (ritorno func N prove)
  (let (sim (collect (func N) prove))
    (- prove (length (find-all N sim)))))

Caso 1D
-------
N = 11, prove = 100
(ritorno walk1D 11 100)
;-> 73
N = 101, prove = 100
(ritorno walk1D 101 100)
;-> 88
N = 1001, prove = 100
(ritorno walk1D 1001 100)
;-> 99
N = 10001, prove = 100
(ritorno walk1D 10001 100)
;-> 100

In 1D all'aumentare del numero dei passi N si ritorna a 0 il 100% delle volte. 

Caso 2D
-------
N = 11, prove = 100
(ritorno walk2D 11 100)
;-> 46
N = 101, prove = 100
(ritorno walk2D 101 100)
;-> 56
N = 1001, prove = 100
(ritorno walk2D 1001 100)
;-> 72
N = 10001, prove = 100
(ritorno walk2D 10001 100)
;-> 78
(ritorno walk2D 100001 100)
;-> 79
(ritorno walk2D 1000001 100)
;-> 80
(ritorno walk2D 10000001 100)
;-> 86
(ritorno walk2D 100000001 100)

In 2D all'aumentare del numero dei passi N si ritorna a 0 intorno all'85% delle volte. 

Caso 3D
-------
N = 11, prove = 100
(ritorno walk3D 11 100)
;-> 24
N = 101, prove = 100
(ritorno walk3D 101 100)
;-> 30
N = 1001, prove = 100
(ritorno walk3D 1001 100)
;-> 34
N = 10001, prove = 100
(ritorno walk3D 10001 100)
;-> 31
(ritorno walk3D 100001 100)
;-> 34
(ritorno walk3D 1000001 100)
;-> 33
(ritorno walk3D 10000001 100)
;-> 35

In 3D all'aumentare del numero dei passi N si ritorna a 0 intorno al 30-35% delle volte. 

Caso: dimensione arbitraria 
---------------------------
Possiamo generalizzare direttamente a una dimensione arbitraria D.

(define (walk D N)
  ; Crea le 2*D possibili mosse.
  ; Per ogni dimensione esistono una mossa +1 e una mossa -1.
  (letn ((mosse '())
         (pos (dup 0 D))
         (mossa '())
         (passi 0)
         (fine nil))
    ; Costruisce le mosse per ogni dimensione.
    (for (d 0 (- D 1))
      ; Costruisce la mossa positiva.
      (setq mossa (dup 0 D))
      (setf (mossa d) 1)
      (push mossa mosse -1)
      ; Costruisce la mossa negativa.
      (setq mossa (dup 0 D))
      (setf (mossa d) -1)
      (push mossa mosse -1))
    ; Esegue al massimo N passi.
    (for (i 1 N 1 fine)
      ; Sceglie casualmente una delle 2*D direzioni.
      (setq mossa (mosse (rand (* 2 D))))
      ; Aggiorna tutte le coordinate.
      (for (d 0 (- D 1))
        (++ (pos d) (mossa d)))
      ; Memorizza il numero di passi eseguiti.
      (setq passi i)
      ; Controlla se il punto e' tornato all'origine.
      (if (= pos (dup 0 D))
        (setq fine true)))
    passi))

Proviamo:

(collect (walk 1 11) 10)
;-> (8 6 2 11 2 2 11 11 11 11)

(define (return D N prove)
  (let (sim (collect (walk D N) prove))
    (- prove (length (find-all N sim)))))

Proviamo:

(return 1 100001 100)
;-> 100
(return 2 100001 100)
;-> 85
(return 3 100001 100)
;-> 35


--------------------
Attesa per una carta
--------------------

Abbiamo un mazzo di N carte.
Una certa carta X compare K volte nel mazzo.
Mischiamo il mazzo e poi prendiamo una carta dalla cima.
Quante carte, in media, dobbiamo prendere prima di ottenere una carta X?

A) Soluzione con simulazione

(define (simula N K iter)
  (let ((totale 0)
        (carte (append (dup 0 (- N K)) (dup 1 K))))
    (for (i 1 iter)
      (setq carte (randomize carte true))
      (++ totale (find 1 carte)))
    (div totale iter)))

(seed (time-of-day) true)

(simula 52 4 1e6)
;-> 9.597951

B) Soluzione matematica

Le K carte uguali dividono il mazzo in (K+1) blocchi di carte.
La lunghezza di questi blocchi varia da 0 a (N-K).
Il principio di simmetria dice che (K+1) blocchi hanno una media pari a:

  media = (N - K)/(K + 1)

(define (media N K)
  (div (- N K) (+ K 1)))

(media 52 4)
;-> 9.6

(simula 100 11 1e6)
;-> 7.407334
(media 100 11)
;-> 7.416666666666667


---------------------------------------------
Il gioco del Wari (Awari-Oware-Awele-Mancala)
---------------------------------------------

"How to play Warri" David Chamberlin

Il Wari (noto anche come Awari o Oware o Awèlè) è un antico e diffuso gioco da tavolo astratto della famiglia dei mancala, basato sulla logica e sul calcolo senza alcuna componente di fortuna.

Struttura del Gioco
-------------------
a) Il tabellone: È composto da due file di sei piccole cavità chiamate case (o buche) e due grandi cavità alle estremità chiamate granai (o depositi).
Ciascun giocatore controlla la fila di sei case dal proprio lato e il granaio alla propria destra.

b) I pezzi: Si usano 48 semi (o sassolini), disposti inizialmente in numero di 4 in ciascuna delle 12 case.

c) Obiettivo: Catturare più semi dell'avversario.
Poichè i semi in totalità sono 48, vince chi per primo ne raccoglie 25 o più nel proprio granaio.

Come si Gioca
-------------
1. Il turno: I giocatori si alternano muovendo uno alla volta.
Nel proprio turno, un giocatore sceglie una qualsiasi delle proprie sei case e prende tutti i semi contenuti all'interno.

2. La semina: Il giocatore distribuisce i semi uno alla volta nelle case successive procedendo in senso antiorario.
Se il giro è lungo e supera il numero di case, la casa di partenza (da cui sono stati presi i semi) viene saltata e lasciata vuota.

3. La cattura (raccolta): La cattura avviene se l'ultimo seme seminato cade in una casa dell'avversario che, dopo l'inserimento, contiene un totale di 2 o 3 semi. In questo caso, il giocatore raccoglie quei semi e li mette nel proprio granaio.

4. Catena di cattura: Se la casa immediatamente precedente (sempre andando a ritroso in senso orario) contiene anch'essa 2 o 3 semi, anche questi vengono catturati e così via, finchè si incontrano case con un numero diverso di semi o case del proprio lato.

Regole Speciali
---------------
a) La carestia: Se un giocatore rimane senza semi nelle proprie case, l'avversario ha l'obbligo (se possibile) di effettuare una mossa che gli restituisca almeno un seme.
Se non è possibile, la partita finisce e i semi rimasti sul tabellone vengono presi dal giocatore che li possiede.

b) Fine della partita:
Il gioco termina quando:
a) un giocatore raggiunge i 25 semi.
b) la posizione si ripete (ciclo). Ciascun giocatore prende i semi rimasti sul proprio lato.
c) Quando un giocatore non ha più semi. L'altro giocatore prende i semi del proprio lato.

Notazione del Wari
------------------
    a   b   c   d   e   f
  +---+---+---+---+---+---+
  |   |   |   |   |   |   |
  +---+---+---+---+---+---+
  |   |   |   |   |   |   |
  +---+---+---+---+---+---+
    F   E   D   C   B   A

Rappresentazione della tavola del Wari
--------------------------------------
       a        b        c        d        e        f      --> lettere
      11       10        9        8        7        6      --> indici
  +--------+--------+--------+--------+--------+--------+
  |        |        |        |        |        |        | ---> Case Nord (Y)
  |        |        |        |        |        |        |   0 --> Granaio Nord
  |        |        |        |        |        |        |
  +--------+--------+--------+--------+--------+--------+

  +--------+--------+--------+--------+--------+--------+
  |        |        |        |        |        |        | ---> Case Sud (X)
  |        |        |        |        |        |        |   0 --> Granaio Sud
  |        |        |        |        |        |        |         (X)
  +--------+--------+--------+--------+--------+--------+
       0        1        2        3        4        5      --> indici
       F        E        D        C        B        A      --> lettere

Vediamo alcune funzioni che ci permettono di giocare a Wari in modo interattivo.

; Inizia una nuova partita
(define (setup lst g1 g2)
  ; Inizializza la tavola del gioco
  (setq board (if lst lst (dup 4 12)))
  ; Memorizza la tavola corrente (for undo)
  (setq old-board board)
  ; Inizializza i granai
  (if lst 
    (begin
      ; Granaio del giocatore Sud (0 1 2 3 4 5)
      (setq granaio1 (or g1 0))
      ; Granaio del giocatore Nord (6 7 8 9 7 6)
      (setq granaio2 (or g2 0)))
    ;else
    (begin
      (setq granaio1 0)
      (setq granaio2 0)))
  ; Memorizza il granaio 1 (for undo)
  (setq old-granaio1 granaio1)
  ; Memorizza il granaio 2 (for undo)
  (setq old-granaio2 granaio2)
  ; Giocatore corrente
  (setq player nil)
  ; Stampa della tavola iniziale
  (print-board board granaio1 granaio2))

; Converte la lettera della casa in indice della casa
(define (lettera-indice lettera)
  ; 11 10 9 8 7 6
  ;  a  b c d e f
  ; 0 1 2 3 4 5
  ; F E D C B A
  (lookup lettera '(("A" 5) ("B" 4) ("C" 3) ("D" 2) ("E" 1) ("F" 0)
                    ("a" 11) ("b" 10) ("c" 9) ("d" 8) ("e" 7) ("f" 6)
                    (A 5) (B 4) (C 3) (D 2) (E 1) (F 0)
                    (a 11) (b 10) (c 9) (d 8) (e 7) (f 6))))

; Converte l'indice della casa in lettera della casa
(define (indice-lettera indice)
  ; 11 10 9 8 7 6
  ;  a  b c d e f
  ; 0 1 2 3 4 5
  ; F E D C B A
  (lookup indice '((5 "A") (4 "B") (3 "C") (2 "D") (1 "E") (0 "F")
                  (11 "a") (10 "b") (9 "c") (8 "d") (7 "e") (6 "f")
                  (5 A) (4 B) (3 C) (2 D) (1 E) (0 F)
                  (11 a) (10 b) (9 c) (8 d) (7 e) (6 f))))

; Annulla l'ultima mossa (solo una)
; (utilizzabile dopo la 'semina' o dopo la 'raccolta')
(define (undo)
  (setq granaio1 old-granaio1)
  (setq granaio2 old-granaio2)
  (setq board old-board)
  (print-board board granaio1 granaio2))

; Stampa la posizione corrente della tavola
(define (print-board board g1 g2)
  (let ((border "  +---+---+---+---+---+---+")
        (top    "    a   b   c   d   e   f  ")
        ;(top    "   11  10   9   8   7   6")
        ;(bottom "    0   1   2   3   4   5  "))
        (bottom "    F   E   D   C   B   A  "))
  (println top) (println border)
  (println "  "
           (join (reverse (slice (map (fn(x) (format "|%2d " x)) board) 6)))
           (format "|%4d" g2))
  (println border)
  (println "  "
           (join (slice (map (fn(x) (format "|%2d " x)) board) 0 6))
           (format "|%4d" g1))
  (println border) (println bottom) '>))

; Effettua l'operazione di semina
(define (semina lettera)
  (setq idx-casa (lettera-indice lettera))
  (if (zero? (board idx-casa))
    (begin
      (println "Semina impossibile: la casa " lettera " non ha semi.")
      (print-board board granaio1 granaio2)'>)
  ;else
    (let ((semi (board idx-casa)) ; numeri di semi nella casa di partenza
          (k 1) ; contatore
          (indice 0)) ; indice corrente
      ; giocatore corrente (1 o 2)
      (setq player (if (< idx-casa 6) 1 2))
      (println "Semina del giocatore: " (if (= player 1) "Sud" "Nord"))
      (println "Casa: " lettera ", Semi: " semi)
      ; Memorizza la tavola corrente (for undo)
      (setq old-board board)
      ; Azzera il numero di semi della casa di partenza
      (setf (board idx-casa) 0)
      ; Spostamento dei semi:
      ; posiziona i semi nelle case successive (1 per ogni casa)
      ; in senso antiorario (saltando sempre la casa di partenza)
      (setq k 1)
      (until (zero? semi)
        (setq indice (% (+ idx-casa k) 12))
        (when (!= indice idx-casa)
            (++ (board (% (+ idx-casa k) 12)))
            (-- semi))
        (++ k))
      (print-board board granaio1 granaio2)
      ; 'indice' è l'ultima casa visitata
      ; (dove è stato posto l'ultimo seme della semina)
      (check-raccolta (indice-lettera indice)))))

; Controlla se esiste un giocatore che può effettuare la raccolta
(define (check-raccolta lettera)
  (let (idx-casa (lettera-indice lettera))
    (cond ((and (= player 2) (< idx-casa 6)
                (or (= (board idx-casa) 2) (= (board idx-casa) 3)))
            (println "Il giocatore Nord può effettuare la raccolta dalla casa: " lettera))
          ((and (= player 1) (> idx-casa 5)
                (or (= (board idx-casa) 2) (= (board idx-casa) 3)))
            (println "Il giocatore Sud può effettuare la raccolta dalla casa: " lettera))
          (true (println "Nessuna raccolta possibile dalla casa: " lettera "."))) '>))

; Controlla se esiste un giocatore in carestia
(define (check-carestia)
  (if (zero? (apply + (slice board 0 6)))
        (println "Il giocatore Sud è in carestia."))
  (if (zero? (apply + (slice board 6)))
        (println "Il giocatore Nord è in carestia.")) '>)

; Controlla se uno dei giocatori ha vinto
(define (game-over?)
  (cond ((> granaio1 24)
          (println "Il giocatore Sud ha vinto: " granaio1 " - "granaio2))
        ((> granaio2 24)
          (println "Il giocatore Nord ha vinto: " granaio2 " - "granaio1))) '>)

; Effettua l'operazione di raccolta
(define (raccolta lettera)
  (setq idx-casa (lettera-indice lettera))
  (println "Raccolta del giocatore: " (if (= player 1) "Sud" "Nord"))
  (setq old-granaio1 granaio1)
  (setq old-granaio2 granaio2)
  (cond ((and (= player 2) (< idx-casa 6)
              (or (= (board idx-casa) 2) (= (board idx-casa) 3)))
              ; operazione di cattura del giocatore Nord
              (let (stop nil)
                (for (idx idx-casa 0 -1 stop)
                  (if (or (= (board idx) 2) (= (board idx) 3))
                    (begin
                      (++ granaio2 (board idx))
                      (setq (board idx) 0))
                    ;else
                    (setq stop true)))))
        ((and (= player 1) (> idx-casa 5)
              (or (= (board idx-casa) 2) (= (board idx-casa) 3)))
              ; operazione di cattura del giocatore Sud
              (let (stop nil)
                (for (idx idx-casa 6 -1 stop)
                  (if (or (= (board idx) 2) (= (board idx) 3))
                    (begin
                      (++ granaio1 (board idx))
                      (setq (board idx) 0))
                    ;else
                    (setq stop true)))))
        (true (println "Nessuna raccolta possibile.")))
  (print-board board granaio1 granaio2)
  (check-carestia)
  (game-over?))

Proviamo:

(setup)
;->     a   b   c   d   e   f
;->   +---+---+---+---+---+---+
;->   | 4 | 4 | 4 | 4 | 4 | 4 |   0
;->   +---+---+---+---+---+---+
;->   | 4 | 4 | 4 | 4 | 4 | 4 |   0
;->   +---+---+---+---+---+---+
;->     F   E   D   C   B   A

(semina 'F)
;-> Semina del giocatore: Sud
;-> Casa: F, Semi: 4
;->     a   b   c   d   e   f
;->   +---+---+---+---+---+---+
;->   | 4 | 4 | 4 | 4 | 4 | 4 |   0
;->   +---+---+---+---+---+---+
;->   | 0 | 5 | 5 | 5 | 5 | 4 |   0
;->   +---+---+---+---+---+---+
;->     F   E   D   C   B   A
;-> Nessuna raccolta possibile dalla casa: B.

(semina 'a)
;-> Semina del giocatore: Nord
;-> Casa: a, Semi: 4
;->     a   b   c   d   e   f
;->   +---+---+---+---+---+---+
;->   | 0 | 4 | 4 | 4 | 4 | 4 |   0
;->   +---+---+---+---+---+---+
;->   | 1 | 6 | 6 | 6 | 5 | 4 |   0
;->   +---+---+---+---+---+---+
;->     F   E   D   C   B   A
;-> Nessuna raccolta possibile dalla casa: C.

(undo)
;->     a   b   c   d   e   f
;->   +---+---+---+---+---+---+
;->   | 4 | 4 | 4 | 4 | 4 | 4 |   0
;->   +---+---+---+---+---+---+
;->   | 0 | 5 | 5 | 5 | 5 | 4 |   0
;->   +---+---+---+---+---+---+
;->     F   E   D   C   B   A

(setup '(1 2 3 4 5 6 2 2 2 2 2 2))
;->     a   b   c   d   e   f
;->   +---+---+---+---+---+---+
;->   | 2 | 2 | 2 | 2 | 2 | 2 |   0
;->   +---+---+---+---+---+---+
;->   | 1 | 2 | 3 | 4 | 5 | 6 |   0
;->   +---+---+---+---+---+---+
;->     F   E   D   C   B   A

(semina 'A)
;-> Semina del giocatore: Sud
;-> Casa: A, Semi: 6
;->     a   b   c   d   e   f
;->   +---+---+---+---+---+---+
;->   | 3 | 3 | 3 | 3 | 3 | 3 |   0
;->   +---+---+---+---+---+---+
;->   | 1 | 2 | 3 | 4 | 5 | 0 |   0
;->   +---+---+---+---+---+---+
;->     F   E   D   C   B   A
;-> Il giocatore Sud può effettuare la raccolta dalla casa: a

(raccolta 'a)
;-> Raccolta del giocatore: Sud
;->     a   b   c   d   e   f
;->   +---+---+---+---+---+---+
;->   | 0 | 0 | 0 | 0 | 0 | 0 |   0
;->   +---+---+---+---+---+---+
;->   | 1 | 2 | 3 | 4 | 5 | 0 |  18
;->   +---+---+---+---+---+---+
;->     F   E   D   C   B   A
;-> Il giocatore Nord è in carestia.

(setup '(1 1 1 1 1 1 1 1 1 1 1 22))
;->     a   b   c   d   e   f
;->   +---+---+---+---+---+---+
;->   |22 | 1 | 1 | 1 | 1 | 1 |   0
;->   +---+---+---+---+---+---+
;->   | 1 | 1 | 1 | 1 | 1 | 1 |   0
;->   +---+---+---+---+---+---+
;->     F   E   D   C   B   A

(semina 'a)
;-> Semina del giocatore: Nord
;-> Casa: a, Semi: 22
;->     a   b   c   d   e   f
;->   +---+---+---+---+---+---+
;->   | 0 | 3 | 3 | 3 | 3 | 3 |   0
;->   +---+---+---+---+---+---+
;->   | 3 | 3 | 3 | 3 | 3 | 3 |   0
;->   +---+---+---+---+---+---+
;->     F   E   D   C   B   A
;-> Nessuna raccolta possibile dalla casa: b.

(setup '(1 2 3 4 5 6 2 2 2 2 0 2))
(semina 'A)
(raccolta 'a)

; Stampa la posizione corrente della tavola (più grande)
(define (print-board board g1 g2)
  (let ((border "  +--------+--------+--------+--------+--------+--------+")
        (inside "  |        |        |        |        |        |        |")
        ;(top    "      11       10        9        8        7        6")
        (top    "       a        b        c        d        e        f")
        ;(bottom "       0        1        2        3        4        5"))
        (bottom "       F        E        D        C        B        A")
        (center "  +=====================================================+"))
  (println top) (println border) (println inside)
  (println "  "
           (join (reverse (slice (map (fn(x) (format "|%5d   " x)) board) 6)))
           (format "|%4d" g2))
  (println inside) (println center) (println inside)
  (println "  "
           (join (slice (map (fn(x) (format "|%5d   " x)) board) 0 6))
           (format "|%4d" g1))
  (println inside) (println border) (println bottom) '>))


------------------------
Numeri che si incontrano
------------------------

Date due liste A e B ognuna con N interi da 0 a (N-1) disposti casualmente, determinare:
a) il numero medio di occorrenze per cui risulta a(i) = b(i)
b) la probabilità di avere esattamente 0, 1, 2, 3,..,N occorrenze per cui risulta a(i) = b(i).

(define (simula N iter)
  (let ((A (array N (sequence 0 (- N 1))))
        (B (array N (sequence 0 (- N 1))))
        (coppie (array (+ N 1) '(0)))
        (totale 0)
        (probs '()))
    (for (i 1 iter)
      (setq conta 0)
      (setq A (array N (randomize (array-list A) true)))
      (setq B (array N (randomize (array-list B) true)))
      ; calcola le occorrenze di numeri uguali con lo stesso indice
      (for (i 0 (- N 1))
        (if (= (A i) (B i)) (++ conta)))
      (++ (coppie conta))
      ; aggiorna il numero totale di occorrenze
      (++ totale conta))
    ; calcola le probabilità delle occorrenze 1,2,3,..N
    (println coppie)
    (setq probs (map (fn(x) (float (format "%2.4f" (div x iter)))) coppie))
    (list (div totale iter) probs)))

Proviamo:

(seed (time-of-day) true)

(simula 2 1e6)
;-> (499642 0 500358)
;-> (1.000716 (0.4996 0 0.5004))

(simula 20 1e6)
;-> (367901 367162 184701 61300 15272 3082 503 71 7 1 0 0 0 0 0 0 0 0 0 0 0)
;-> (1.000542 (0.3679 0.3672 0.1847 0.0613 0.0153 0.0031 0.0005 0.0001
;->  0 0 0 0 0 0 0 0 0 0 0 0 0))

Per N=20 abbiamo una volta 9 coincidenze su un milione di prove.
È perfettamente plausibile: la probabilità teorica è circa 7.6x10^-7, quindi ci si aspetta circa 0.76 casi su un milione.

Confronto con la distribuzione limite di Poisson(1):
  k     simulazione    Poisson(1)
  0     0.3679         0.367879
  1     0.3672         0.367879
  2     0.1847         0.183940
  3     0.0613         0.061313
  4     0.0153         0.015328
  5     0.0031         0.003066
  6     0.0005         0.000511
  7     0.0001         0.000073

Quindi la funzione sta simulando correttamente il numero di punti fissi della composizione di due permutazioni casuali.


-------------------------------
Zebra Puzzle (Soluzione logica)
-------------------------------

The following version of the puzzle appeared in Life International in 1962:

 1. There are five houses.
 2. The Englishman lives in the red house.
 3. The Spaniard owns the dog.
 4. Coffee is drunk in the green house.
 5. The Ukrainian drinks tea.
 6. The green house is immediately to the right of the ivory house.
 7. The Old Gold smoker owns snails.
 8. Kools are smoked in the yellow house.
 9. Milk is drunk in the middle house.
10. The Norwegian lives in the first house.
11. The man who smokes Chesterfields lives in the house next to the man with the fox.
12. Kools are smoked in the house next to the house where the horse is kept.
13. The Lucky Strike smoker drinks orange juice.
14. The Japanese smokes Parliaments.
15. The Norwegian lives next to the blue house.
Now, who drinks water? Who owns the zebra?

In the interest of clarity, it must be added that each of the five houses is painted a different color, and their inhabitants are of different national extractions, own different pets, drink different beverages and smoke different brands of American cigarets.
One other thing: in statement 6, right means your right.

— Life International, December 17, 1962
 
Versione italiana:

In una strada ci sono 5 case dipinte di 5 colori diversi. In ogni casa vive una persona di differente nazionalità e ciascuno dei padroni di casa beve una bevanda diversa, fuma una marca di sigarette diversa, tiene un animaletto diverso.

 1. Ci sono cinque case.
 2. L'inglese vive nella casa rossa.
 3. Lo spagnolo è proprietario del cane.
 4. Il caffè è bevuto nella casa verde.
 5. Il tè è bevuto dall'ucraino.
 6. La casa verde è immediatamente alla (tua) destra della casa avorio
 7. Il fumatore Old Gold possiede lumache.
 8. Le Kool sono fumate nella casa gialla.
 9. Il latte è bevuto nella casa in mezzo.
10. Il norvegese vive nella prima casa.
11. L'uomo che fuma Chesterfield vive nella casa accanto all'uomo con la volpe.
12. Le Kool sono fumate nella casa vicino a quella dove si tiene il cavallo.
13. Chi fuma le Lucky Strike beve succo d'arancia.
14. Il giapponese fuma Parliament.
15. Il norvegese vive vicino alla casa blu.

Nelle definizioni quando si parla di prima casa, non si specifica se partendo da sinistra o da
destra. Prendiamo le case come numerate da 1 a 5 partendo da sinistra ed andando verso destra.
Inoltre non è specificato come sono disposte le case, per ipotesi supponiamo che siano tutte in fila una dietro l'altra, altrimenti la soluzione diventerebbe complicatissima o forse impossibile.

La traduzione corretta della regola 6 originale:
"The green house is immediately to the right of the ivory house."
"La casa verde è immediatamente alla (tua) destra della casa avorio."
Perchè la precisazione "right means your right" indica che si deve intendere la destra di chi osserva le case, non una destra relativa a un eventuale personaggio che si trovi di fronte alle abitazioni.
Numerando le case da sinistra verso destra, la regola diventa:
- Casa avorio: posizione n.
- Casa verde: posizione n+1, cioè immediatamente a destra.

Soluzione
---------
Assumiamo che le case siano disposte in fila e numerate da sinistra verso destra: 1, 2, 3, 4, 5.

La soluzione finale è la seguente:

  +-------+-------------+--------+---------+--------------+---------+
  |  Casa | Nazionalità | Colore | Bevanda | Sigarette    | Animale |
  +-------+-------------+--------+---------+--------------+---------+
  |   1   | Norvegese   | Gialla | Acqua   | Kool         | Volpe   |
  |   2   | Ucraino     | Blu    | Tè      | Chesterfield | Cavallo |
  |   3   | Inglese     | Rossa  | Latte   | Old Gold     | Lumache |
  |   4   | Spagnolo    | Avorio | Succo   | Lucky Strike | Cane    |
  |   5   | Giapponese  | Verde  | Caffè   | Parliament   | Zebra   |
  +-------+-------------+--------+---------+--------------+---------+

Vediamo come ci si arriva con un ragionameto logico.

1) Partiamo dalle informazioni più forti
----------------------------------------
Abbiamo:
9. Il latte è bevuto nella casa in mezzo.
Essendoci 5 case, quella centrale è la 3.
Quindi: "Casa 3 = latte"
Abbiamo poi:
10. Il norvegese vive nella prima casa.
Quindi: "Casa 1 = norvegese"
E:
15. Il norvegese vive vicino alla casa blu.
Il norvegese è nella casa 1, quindi la casa blu deve essere necessariamente la 2.
Quindi: "Casa 2 = blu"
Abbiamo già:
  +------+-------------+--------+---------+
  | Casa | Nazionalità | Colore | Bevanda |
  +------+-------------+--------+---------+
  |    1 | Norvegese   | ?      | ?       |
  |    2 | ?           | Blu    | ?       |
  |    3 | ?           | ?      | Latte   |
  |    4 | ?           | ?      | ?       |
  |    5 | ?           | ?      | ?       |
  +------+-------------+--------+---------+

2) Utilizziamo il vincolo verde/avorio
--------------------------------------
La regola originale dice:
La casa verde è immediatamente a destra della casa avorio.
Le uniche coppie possibili sono quindi:
- avorio 1 -> verde 2
- avorio 2 -> verde 3
- avorio 3 -> verde 4
- avorio 4 -> verde 5
Ma sappiamo già che (casa 2 = blu) quindi la casa 2 non può essere verde.
Pertanto la prima possibilità è eliminata:
  !avorio 1 -> verde 2!
Inoltre la casa 3 è quella del latte, mentre:
4. Il caffè è bevuto nella casa verde.
Quindi la casa verde non può essere la 3, perchè nella 3 c'è il latte.
Eliminiamo quindi:
  !avorio 2 -> verde 3!
Rimangono:
- casa 3 -> avorio, casa 4 -> verde
- casa 4 -> avorio, casa 5 -> verde
Ora osserviamo che la casa verde contiene il caffè.

3) L'inglese vive nella casa rossa
----------------------------------
Regola 2: L'inglese vive nella casa rossa.
La casa 1 non può essere rossa perchè è occupata dal norvegese.
La casa 2 è blu.
Quindi la casa rossa non può essere 1 o 2.
Può essere 3, 4 oppure 5.

4) Consideriamo Kool e il cavallo
---------------------------------
Regola 8: Le Kool sono fumate nella casa gialla.
Regola 12: Le Kool sono fumate nella casa vicino a quella dove si tiene il cavallo.
Quindi:
casa gialla = casa delle Kool = casa adiacente al cavallo
La casa gialla non può essere 2, perchè la 2 è blu.
E non può essere la casa verde.
Quindi la casa gialla deve essere distinta da verde, rosso, blu e avorio.
Poichè abbiamo esattamente cinque colori, questo permette di restringere fortemente le posizioni.

5) Una deduzione importante sulla casa verde
--------------------------------------------
Supponiamo per un momento che:
- casa 4 = avorio
- casa 5 = verde
Allora:
- casa 5 = verde
- casa 5 = caffè
Ma l'inglese deve stare nella casa rossa.
Le case 1 e 2 sono già norvegese/gialla o blu, quindi l'inglese dovrebbe trovarsi nella 3 o nella 4.

Il punto fondamentale è che non bisogna ragionare isolatamente sulle singole regole: i vincoli diventano molto più forti quando vengono incrociati.

6) Incrociamo nazionalità, colori e bevande
-------------------------------------------
La situazione finale che soddisfa tutti i vincoli è:
Nella Casa 1 sappiamo già: Norvegese.
Inoltre la casa 1 deve essere gialla.
Perchè?
La casa 2 è blu e le altre combinazioni di colori devono rispettare la coppia avorio/verde.
Otteniamo quindi: "Casa 1 = gialla"
Dalla regola 8: "Casa 1 = Kool"

7) Kool vicino al cavallo
-------------------------
La casa 1 contiene le Kool.
La regola 12 dice che le Kool sono fumate nella casa vicino al cavallo.
L'unica casa vicina alla 1 è la 2.
Quindi: "Casa 2 = cavallo"
Abbiamo così:
  +------+-------------+--------+---------+-----------+---------+
  | Casa | Nazionalità | Colore | Bevanda | Sigarette | Animale |
  +------+-------------+--------+---------+-----------+---------+
  |    1 | Norvegese   | Gialla | ?       | Kool      | ?       |
  |    2 | ?           | Blu    | ?       | ?         | Cavallo |
  |    3 | ?           | ?      | Latte   | ?         | ?       |
  |    4 | ?           | ?      | ?       | ?         | ?       |
  |    5 | ?           | ?      | ?       | ?         | ?       |
  +------+-------------+--------+---------+-----------+---------+

8) Il tè appartiene all'ucraino
-------------------------------
Regola 5: Il tè è bevuto dall'ucraino.
Il norvegese è nella casa 1, quindi l'ucraino non può essere lì.
Il latte è nella casa 3, quindi l'ucraino non può essere nella 3.
Il caffè sarà nella casa verde.
Rimane la possibilità che l'ucraino sia nella casa 2 oppure 4/5, ma gli altri vincoli restringeranno ulteriormente la posizione.
La configurazione che rimane è: "Casa 2 = ucraino = tè"

9) Casa verde e casa avorio
---------------------------
A questo punto la disposizione dei colori diventa:
  +------+--------+
  | Casa | Colore |
  +------+--------+
  |    1 | Gialla |
  |    2 | Blu    |
  |    3 | Rossa  |
  |    4 | Avorio |
  |    5 | Verde  |
  +------+--------+
Ed è esattamente ciò che richiede la regola 6:
la verde è immediatamente a destra dell'avorio.
perchè:
4 = avorio -> 5 = verde
La regola 4 aggiunge:
casa verde = caffè
Quindi: "Casa 5 = caffè"

10) Inglese nella casa rossa
----------------------------
La casa rossa è la 3.
Regola 2: inglese = casa rossa
Quindi:
"Casa 3 = inglese"
E dato che la casa 3 è già quella del latte: "Casa 3 = inglese + rossa + latte".

11) Lucky Strike e succo d'arancia
----------------------------------
Regola 13: Chi fuma Lucky Strike beve succo d'arancia.
La casa 3 contiene il latte, quindi non può contenere le Lucky Strike.
La casa 5 contiene il caffè, quindi nemmeno la 5 può avere Lucky Strike.
La configurazione rimasta porta a:
Casa 4 = Lucky Strike + succo d'arancia
Quindi: "Casa 4 = succo d'arancia"

12) Giapponese e Parliament
---------------------------
Regola 14: Il giapponese fuma Parliament.
La casa 4 è già Lucky Strike, quindi non può essere giapponese.
La casa 3 è Old Gold.
La casa 1 è Kool.
La casa 2 è Chesterfield.
Rimane: "Casa 5 = giapponese"
e quindi: "Casa 5 = Parliament"

13) Spagnolo e cane
-------------------
Regola 3: Lo spagnolo è proprietario del cane.
La casa 3 è inglese.
La casa 1 è norvegese.
La casa 2 è ucraina.
La casa 5 è giapponese.
Resta quindi: "Casa 4 = spagnolo"
e dunque: "Casa 4 = cane"

14) Old Gold e lumache
----------------------
Regola 7: Il fumatore Old Gold possiede lumache.
Abbiamo:
- casa 1 -> Kool
- casa 4 -> Lucky Strike
- casa 5 -> Parliament
- casa 2 -> Chesterfield
Quindi l'unica posizione rimasta per Old Gold è: "Casa 3 = Old Gold"
Di conseguenza: "Casa 3 = lumache"

15) Chesterfield e volpe
------------------------
Regola 11: Il fumatore Chesterfield vive accanto all'uomo con la volpe.
Abbiamo: "Casa 2 = Chesterfield"
Quindi la volpe deve essere nella casa 1 oppure nella casa 3.
Ma la casa 3 contiene già le lumache.
Quindi: "Casa 1 = volpe"

16) Rimane l'animale misterioso
-------------------------------
Gli animali sono:
- cane
- lumache
- volpe
- cavallo
- zebra
Abbiamo già:
  +------+---------+
  | Casa | Animale |
  +------+---------+
  |    1 | Volpe   |
  |    2 | Cavallo |
  |    3 | Lumache |
  |    4 | Cane    |
  |    5 | ?       |
  +------+---------+
L'unico animale rimasto è Zebra.
Quindi: "Casa 5 = zebra"
Ed ecco il puzzle completato:

            +-----------+--------------+----------+--------------+------------+
            | Casa 1    | Casa 2       | Casa 3   | Casa 4       | Casa 5     |
+-----------+-----------+--------------+----------+--------------+------------+
| Nazione   | Norvegese | Ucraino      | Inglese  | Spagnolo     | Giapponese |
| Colore    | Gialla    | Blu          | Rossa    | Avorio       | Verde      |
| Bevanda   | Acqua     | Tè           | Latte    | Succo        | Caffè      |
| Sigarette | Kool      | Chesterfield | Old Gold | Lucky Strike | Parliament |
| Animale   | Volpe     | Cavallo      | Lumache  | Cane         | Zebra      |
+-----------+-----------+--------------+----------+--------------+------------+

La scelta di numerare le case da sinistra verso destra è perfettamente ragionevole.
In questo modo la regola inglese:
'The green house is immediately to the right of the ivory house.'
diventa semplicemente (pos(verde) = pos(avorio) + 1) e la soluzione è univoca.
Se invece si usa 'la casa verde è immediatamente a sinistra della casa avorio', non stiamo facendo una semplice variazione linguistica: stiamo modificando il problema.
In pratica si ottiene la disposizione speculare rispetto a quella della versione inglese, e cambiano le associazioni casa-per-casa.


----------------------------------
Zebra Puzzle (Soluzione algoritmo)
----------------------------------

Algoritmo per la soluzione dello 'Zebra puzzle'
-----------------------------------------------
Per risolvere il problema usiamo un risolutore generico a permutazioni, usando le 5 categorie (nazionalità, colori, bevande, sigarette, animali) e le condizioni come vincoli.
In questo modo la funzione non "conosce" la soluzione e possiamo anche verificare automaticamente che sia unica.
Comunque applicando direttamente questo metodo abbiamo un problema di efficienza, infatti dovremmo potenzialmente analizzare: 120^5 = 24.883.200.000 combinazioni.
Quindi filtriamo progressivamente le permutazioni, applicando prima i vincoli più forti e generando solo combinazioni compatibili.

Vediamo prima il codice e poi la spiegazione dettagliata del metodo di soluzione usato.

(define (perm lst)
"Generate all permutations without repeating from a list of items"
  (local (i indici out)
    (setq indici (dup 0 (length lst)))
    (setq i 0)
    ; aggiungiamo la lista iniziale alla soluzione
    (setq out (list lst))
    (while (< i (length lst))
      (if (< (indici i) i)
          (begin
            (if (zero? (% i 2))
              (swap (lst 0) (lst i))
              (swap (lst (indici i)) (lst i)))
            (push lst out -1)
            (++ (indici i))
            (setq i 0))
          (begin
            (setf (indici i) 0)
            (++ i))))
    out))

(define (zebra)
  ; Genera tutte le permutazioni delle cinque categorie.
  ; L'indice 0..4 rappresenta la posizione della casa 1..5.
  (letn ((naz (perm '("norvegese" "inglese" "spagnolo" "ucraino" "giapponese")))
         (sig (perm '("Kool" "Chesterfield" "Old Gold" "Lucky Strike" "Parliament")))
         (ani (perm '("volpe" "cavallo" "lumache" "cane" "zebra")))
         (col (perm '("gialla" "blu" "rossa" "avorio" "verde")))
         (bev (perm '("acqua" "te" "latte" "succo" "caffe")))
         (filtro-sig '())
         (filtro-ani '())
         (filtro-naz '())
         (filtro-col '())
         (filtro-bev '())
         (sol '()))
    ; Regola 13: il giapponese fuma Parliament.
    ; Manteniamo solo le permutazioni compatibili con questa regola.
    (dolist (n naz)
      (dolist (s sig)
        (if (= (find "giapponese" n) (find "Parliament" s))
          (push (list n s) filtro-sig -1))))
    ; Regola 3: lo spagnolo possiede il cane.
    ; Manteniamo solo le permutazioni compatibili con questa regola.
    (dolist (ns filtro-sig)
      (dolist (a ani)
        (if (= (find "spagnolo" (ns 0)) (find "cane" a))
          (push (list (ns 0) (ns 1) a) filtro-ani -1))))
    ; Regola 10: il norvegese vive nella prima casa.
    ; Regola 2: l'inglese vive nella casa rossa.
    ; La posizione del rosso viene quindi fissata successivamente.
    (dolist (n filtro-ani)
      (if (= (find "norvegese" (n 0)) 0)
        (push n filtro-naz -1)))
    ; Genera i colori e applica subito i vincoli indipendenti.
    (dolist (n filtro-naz)
      (dolist (c col)
        ; Regola 15: il norvegese vive vicino alla casa blu.
        ; Regola 2: l'inglese vive nella casa rossa.
        ; Regola 6: verde immediatamente a destra dell'avorio.
        (if (and (= (abs (- (find "norvegese" (n 0))
                            (find "blu" c))) 1)
                 (= (find "inglese" (n 0))
                    (find "rossa" c))
                 (= (find "verde" c)
                    (+ (find "avorio" c) 1)))
          (push (list (n 0) (n 1) (n 2) c) filtro-col -1))))
    ; Genera le bevande e applica tutti i vincoli rimasti.
    (dolist (n filtro-col)
      (dolist (b bev)
        ; Regola 9: il latte e' nella casa centrale.
        ; Regola 5: il te e' bevuto dall'ucraino.
        ; Regola 4: il caffe' e' nella casa verde.
        (if (and (= (find "latte" b) 2)
                 (= (find "te" b)
                    (find "ucraino" (n 0)))
                 (= (find "caffe" b)
                    (find "verde" (n 3))))
          (push (list (n 0) (n 1) (n 2) (n 3) b) filtro-bev -1))))
    ; Controlla gli ultimi vincoli che coinvolgono piu' categorie.
    (dolist (x filtro-bev)
      (letn ((n (x 0))
             (s (x 1))
             (a (x 2))
             (c (x 3))
             (b (x 4)))
        ; Regola 7: Old Gold -> lumache.
        ; Regola 8: Kool -> casa gialla.
        ; Regola 10: Chesterfield vicino alla volpe.
        ; Regola 11: Kool vicino al cavallo.
        ; Regola 12: Lucky Strike -> succo d'arancia.
        (if (and (= (find "Old Gold" s) (find "lumache" a))
                 (= (find "Kool" s) (find "gialla" c))
                 (= (abs (- (find "Chesterfield" s)
                            (find "volpe" a))) 1)
                 (= (abs (- (find "Kool" s)
                            (find "cavallo" a))) 1)
                 (= (find "Lucky Strike" s)
                    (find "succo" b)))
          (push x sol -1))))
    sol))

(time (println (zebra)))
;-> ((("norvegese" "ucraino" "inglese" "spagnolo" "giapponese")
;->   ("Kool" "Chesterfield" "Old Gold" "Lucky Strike" "Parliament")
;->   ("volpe" "cavallo" "lumache" "cane" "zebra")
;->   ("gialla" "blu" "rossa" "avorio" "verde")
;->   ("acqua" "te" "latte" "succo" "caffe")))
;-> 2689.915

Il metodo è quello del constraint solving tramite permutazioni filtrate:
invece di costruire tutte le combinazioni possibili delle cinque categorie, generiamo le permutazioni di una categoria alla volta e scartiamo immediatamente quelle che violano una regola già verificabile.
L'idea fondamentale è questa:
ogni permutazione rappresenta l'ordine dei cinque elementi nelle cinque case.
Per esempio:
  ("norvegese" "inglese" "spagnolo" "ucraino" "giapponese")
significa:
  casa 1 = norvegese
  casa 2 = inglese
  casa 3 = spagnolo
  casa 4 = ucraino
  casa 5 = giapponese
La posizione viene quindi ottenuta con:
  (find "giapponese" n)
che restituisce 4 se il giapponese è nella casa 5.

1) Non generiamo il prodotto completo
------------------------------------
Il metodo esaustivo sarebbe:
  nazionalità x colori x bevande x sigarette x animali
con 120 permutazioni per ciascuna categoria:
  120 x 120 x 120 x 120 x 120 = 24.883.200.000 (decisamente troppo).
Nel programma invece facciamo:

nazionalità + sigarette
        |
        v
    filtro 1
        |
        v
     + animali
        |
        v
    filtro 2
        |
        v
     + colori
        |
        v
    filtro 3
        |
        v
     + bevande
        |
        v
    filtro 4
        |
        v
    soluzione

Quindi ogni nuovo gruppo viene combinato solo con ciò che è già sopravvissuto ai filtri precedenti.

2) Primo filtro: Giapponese -> Parliament
-----------------------------------------
Partiamo da: Il giapponese fuma Parliament.
Generiamo una permutazione delle nazionalità: n
e una delle sigarette: s
Poi confrontiamo le posizioni:
(= (find "giapponese" n)
   (find "Parliament" s))
Se sono uguali, le due permutazioni sono compatibili.
Per esempio:
  nazionalità: N N G U I
e: 
  sigarette:K C O L P
Il giapponese è in posizione 5 e Parliament è in posizione 5.
Quindi questa coppia passa.
Se invece Parliament fosse in posizione 2:
  giapponese = 5
  Parliament = 2
la coppia viene immediatamente eliminata.
Questo è il primo vantaggio del metodo: non ci interessa ancora quale sia il colore, la bevanda o l'animale.

3) Secondo filtro: Spagnolo -> cane
-----------------------------------
Prendiamo soltanto le coppie sopravvissute al primo filtro.
Per ciascuna proviamo le 120 permutazioni degli animali.
La regola: Lo spagnolo è proprietario del cane.
diventa:
  (= (find "spagnolo" naz)
     (find "cane" ani))
Ancora una volta, non guardiamo i valori degli altri quattro elementi.
Ci interessa soltanto che:
  posizione(spagnolo) = posizione(cane)
Questo elimina immediatamente moltissime possibilità.

4) Terzo filtro: il Norvegese è nella prima casa
------------------------------------------------
A questo punto abbiamo già:
  nazionalità
  sigarette
  animali
ma non tutti i possibili ordini delle nazionalità sono ancora interessanti.
La regola: Il norvegese vive nella prima casa.
diventa semplicemente:
  (= (find "norvegese" n) 0)
Quindi:
  indice 0 -> casa 1
  indice 1 -> casa 2
  indice 2 -> casa 3
  indice 3 -> casa 4
  indice 4 -> casa 5

5) Introduciamo i colori
------------------------
Ora cominciamo a combinare le configurazioni sopravvissute con le 120 permutazioni dei colori.
Qui possiamo applicare tre regole contemporaneamente.
Regola 15: Norvegese vicino alla casa blu.
  (= (abs (- (find "norvegese" n)
             (find "blu" c))) 1)
Se il norvegese è nella casa 1, per esempio, il blu deve essere nella casa 2.
Regola 2: Inglese nella casa rossa.
  (= (find "inglese" n)
     (find "rossa" c))
Regola 6: Verde immediatamente a destra dell'avorio.
  (= (find "verde" c)
     (+ (find "avorio" c) 1))
Questa è particolarmente potente perchè non dice semplicemente che verde e avorio sono diversi: impone una relazione spaziale precisa.
Per esempio: avorio = 2, verde  = 3 è valido.
Mentre: avorio = 2, verde  = 4 non lo è.

6) Introduciamo le bevande
--------------------------
Ora abbiamo una struttura contenente:
  nazionalità
  sigarette
  animali
  colori
e proviamo le 120 permutazioni delle bevande.
Qui possiamo applicare altre tre regole.
a) Latte nella casa centrale
  (= (find "latte" b) 2)
Perchè l'indice 2 è la casa 3.
b) Tè -> Ucraino
  (= (find "te" b)
     (find "ucraino" n))
c) Caffè -> Verde
  (= (find "caffe" b)
     (find "verde" c))
A questo punto abbiamo una configurazione che soddisfa già una grossa parte del problema.

7) Ultimo filtro
----------------
Rimangono alcune regole che coinvolgono contemporaneamente più categorie.
Le verifichiamo tutte insieme:
a) Old Gold -> lumache
  (= (find "Old Gold" s)
     (find "lumache" a))
b) Kool -> gialla
 (= (find "Kool" s)
    (find "gialla" c))
c) Chesterfield vicino alla volpe
  (= (abs (- (find "Chesterfield" s)
             (find "volpe" a))) 1)
d) Kool vicino al cavallo
  (= (abs (- (find "Kool" s)
             (find "cavallo" a))) 1)
e) Lucky Strike -> succo
  (= (find "Lucky Strike" s)
     (find "succo" b))
Se tutte sono vere, la configurazione viene inserita in sol.

8) Il concetto fondamentale
---------------------------
Il programma non ragiona così:
"Provo a indovinare chi possiede la zebra."
Ragiona invece così:
"Creo una configurazione possibile e la sottopongo a una serie di test. Ogni test elimina tutte le configurazioni incompatibili."
È quindi una specie di setaccio:

24.883.200.000
        |
        | Giapponese = Parliament
        v
      molto meno
        |
        | Spagnolo = cane
        v
      ancora meno
        |
        | Norvegese = casa 1
        v
      ancora meno
        |
        | colori
        v
      ancora meno
        |
        | bevande
        v
      pochissime
        |
        | ultimi vincoli
        v
        1

Ed è proprio questo che rende il metodo delle permutazioni praticabile.
La parte più importante, però, è l'ordine dei filtri.
Non tutte le regole hanno la stessa capacità di ridurre lo spazio delle possibilità.
Regole come Giapponese -> Parliament, Spagnolo -> cane, Norvegese -> casa 1 e Latte -> casa 3 sono molto economiche da verificare e restringono rapidamente il problema.


----------------------------------
Quadrati il cui inverso è quadrato
----------------------------------

Determinare la sequenza dei numeri positivi per cui risulta:
1) N quadrato perfetto
2) reverse(N) quadrato perfetto

Sequenza OEIS A061457:
Squares whose reversal is also a square.
  0, 1, 4, 9, 100, 121, 144, 169, 400, 441, 484, 676, 900, 961, 1089, 9801,
  10000, 10201, 10404, 10609, 12100, 12321, 12544, 12769, 14400, 14641,
  14884, 16900, 40000, 40401, 40804, 44100, 44521, 44944, 48400, 48841,
  67600, 69696, 90000, 90601, ...

(define (square? num)
"Check if an integer is a perfect square"
  (let (isq (int (sqrt num)))
    (= num (* isq isq))))

(define (seq num)
  (let ((out '()) (conta 0) (k 0))
    (while (< conta num)
      (when (square? (int (reverse (string (* k k))) 0 10))
        (push (* k k) out -1)
        (++ conta))
      (++ k))
    out))

(seq 40)
;-> (0 1 4 9 100 121 144 169 400 441 484 676 900 961 1089 9801
;->  10000 10201 10404 10609 12100 12321 12544 12769 14400 14641
;->  14884 16900 40000 40401 40804 44100 44521 44944 48400 48841
;->  67600 69696 90000 90601)


--------------------------
Cubi il cui inverso è cubo
--------------------------

Determinare la sequenza dei numeri positivi per cui risulta:
1) N cubo perfetto
2) reverse(N) cubo perfetto

Sequenza OEIS A061458:
Cubes whose digit reversal is also a cube.
  0, 1, 8, 343, 1000, 1331, 8000, 343000, 1000000, 1030301, 1331000, 1367631,
  8000000, 343000000, 1000000000, 1003003001, 1030301000, 1033364331,
  1331000000, 1334633301, 1367631000, 8000000000, 10662526601,
  343000000000, 1000000000000, 1000300030001, 1003003001000, ...

(define (cube? num)
"Check if an integer is a perfect cube"
  (let ((cr (int (pow num (div 3)))))
    (cond ((= (* cr cr cr) num) true)
          ((= (* (+ cr 1) (+ cr 1) (+ cr 1)) num) true)
          ((= (* (- cr 1) (- cr 1) (- cr 1)) num) true)
          (true nil))))

(define (seq num)
  (let ((out '()) (conta 0) (k 0))
    (while (< conta num)
      (when (cube? (int (reverse (string (* k k k))) 0 10))
        (push (* k k k) out -1)
        (++ conta))
      (++ k))
    out))

(seq 27)
;-> (0 1 8 343 1000 1331 8000 343000 1000000 1030301 1331000 1367631
;->  8000000 343000000 1000000000 1003003001 1030301000 1033364331
;->  1331000000 1334633301 1367631000 8000000000 10662526601
;->  343000000000 1000000000000 1000300030001 1003003001000)


----------
Snail Sort
----------

Lo Snail Sort (o ordinamento a chiocciola) è un problema in cui l'obiettivo non è ordinare i numeri dal più piccolo al più grande, bensì attraversare una matrice bidimensionale (MxN) seguendo un percorso a spirale in senso orario, dall'esterno verso l'interno, restituendo gli elementi in una lista unidimensionale.

Esempio:
           1 2 3
matrice =  4 5 6
           7 8 9
output = (1 2 3 6 9 8 7 4 5)

Vediamo prima la funzione e poi la spiegazione dell'algoritmo usato.

; Ordina una matrice MxN in modo snail
; Attraversamento a spirale in senso orario partendo da (0 0)
(define (snail matrix)
  (local (res top bottom left right)
    (setq res '())
    (setq top 0)
    (setq bottom (- (length matrix) 1))
    (setq left 0)
    (setq right (- (length (matrix 0)) 1))
    (while (and (<= top bottom) (<= left right))
      ; 1. Traverse from left to right across the top row
      (setq l left)
      (while (<= l right)
        (push (matrix top l) res -1)
        (++ l))
      ; Move top boundary down
      (++ top)
      ; 2. Traverse down the rightmost column
      (setq t top)
      (while (<= t bottom)
        (push (matrix t right) res -1)
        (++ t))
      ; Move right boundary left
      (-- right)
      (when (<= top bottom)
        ; 3. Traverse from right to left across the bottom row
        (setq r right)
        (while (>= r left)
          (push (matrix bottom r) res -1)
          (-- r))
        ; Move bottom boundary up
        (-- bottom))
      (when (<= left right)
        ; 4. Traverse up the leftmost column
        (setq b bottom)
        (while (>= b top)
          (push (matrix b left) res -1)
          (-- b))
        ; Move left boundary right
        (++ left)))
    res))

Proviamo:

(setq m1 '((1 2 3) (4 5 6) (7 8 9)))
(snail m1)
;-> (1 2 3 6 9 8 7 4 5)

(setq m2 '((1 2 3 4) (5 6 7 8) (9 10 11 12) (13 14 15 16)))
(snail m2)
;-> (1 2 3 4 8 12 16 15 14 13 9 5 6 7 11 10)

1   2   3   4   5
6   7   8   9  10
11 12  13  14  15
16 17  18  19  20
(setq m3 '((1 2 3 4 5) (6 7 8 9 10) (11 12 13 14 15) (16 17 18 19 20)))
(snail m3)
;-> (1 2 3 4 5 10 15 20 19 18 17 16 11 6 7 8 9 14 13 12)

(setq m4 '((1 2 3 4 5)
           (6 7 8 9 10)
           (11 12 13 14 15)))
(snail m4)
;-> (1 2 3 4 5 10 15 14 13 12 11 6 7 8 9)

(setq m5 '(( 1  2  3)
           ( 6  7  8)
           (11 12 13)
           (16 17 18)))
(snail m5)
;-> (1 2 3 8 13 18 17 16 11 6 7 12)

L'algoritmo percorre la matrice a spirale, partendo dall'angolo superiore sinistro e procedendo verso destra.
Quando raggiunge un bordo, cambia direzione e restringe progressivamente il rettangolo ancora da percorrere.
L'idea fondamentale è quella di modificare i quattro confini top, bottom, left e right, restringendo progressivamente il rettangolo della matrice ancora da percorrere.

1) Definizione dei quattro limiti
I quattro indici delimitano la parte di matrice che non è ancora stata visitata:
  top       = prima riga
  bottom    = ultima riga
  left      = prima colonna
  right     = ultima colonna
Per esempio, per una matrice 4 x 5:
          left            right
            |               |
            v               v
  top ->    1   2   3   4   5
            6   7   8   9  10
           11  12  13  14  15
  bottom-> 16  17  18  19  20
Il ciclo continua finchè esiste almeno una riga e una colonna da percorrere:
  (while (and (<= top bottom) (<= left right))

2) Percorrere la riga superiore
Si percorre la riga top da left a right:
  (setq l left)
  (while (<= l right)
    (push (matrix top l) res -1)
    (++ l))
Per esempio:
  1 -> 2 -> 3 -> 4 -> 5
Una volta completata la riga, essa non deve più essere considerata:
  (++ top)
Il limite superiore viene quindi spostato verso il basso.

3) Percorrere la colonna destra
Si percorre la colonna right dall'alto verso il basso:
  (setq t top)
  (while (<= t bottom)
    (push (matrix t right) res -1)
    (++ t))
Per esempio:
  5
  |
  10
  |
  15
  |
  20
Terminato il percorso, la colonna destra viene esclusa:
(-- right)
4) Percorrere la riga inferiore
Se esiste ancora una riga da percorrere:
  (when (<= top bottom)
si percorre la riga bottom da destra verso sinistra:
  (setq r right)
  (while (>= r left)
    (push (matrix bottom r) res -1)
    (-- r))
Per esempio:
  20 -> 19 -> 18 -> 17 -> 16
Poi si elimina quella riga dal rettangolo ancora disponibile:
  (-- bottom)

5) Percorrere la colonna sinistra
Se esiste ancora una colonna:
  (when (<= left right)
si percorre la colonna left dal basso verso l'alto:
  (setq b bottom)
  (while (>= b top)
    (push (matrix b left) res -1)
    (-- b))
Per esempio:
  16
  |
  11
  |
  6
Infine la colonna viene esclusa:
  (++ left)

6) Il rettangolo si restringe
Dopo un giro completo, i quattro limiti sono avanzati:
         left       right
           |          |
           v          v
  top ->   +----------+
           |          |
           |          |
           |          |
  bottom-> +----------+
Il rettangolo residuo è quindi più piccolo.
L'algoritmo ripete gli stessi quattro passi:
  destra -> basso
              |
              v
           sinistra
              |
              v
             alto
              |
              +----> nuovo giro
fino a quando:
  top > bottom
  left > right
A quel punto non rimangono più elementi da visitare.

Esempio:
Matrice = 
  1   2   3   4   5
  6   7   8   9  10
  11 12  13  14  15
  16 17  18  19  20

Percorso = 1 -> 2 -> 3 -> 4 -> 5
                               |
                              10
                               |
                              15
                               |
      16 <- 17 <- 18 <- 19 <- 20
      |
      11
      |
      6 -> 7 -> 8 -> 9
                     |
                     14 -> 13 -> 12

Quindi l'ordine finale è:
(1 2 3 4 5 10 15 20 19 18 17 16 11 6 7 8 9 14 13 12)


--------------
Sequenze brevi
--------------

Determinare le sequenze dei numeri N per cui risulta:
1) somma delle radici digitali dei divisori di N uguale a N
2) prodotto delle radici digitali dei divisori di N uguale a N

Esempio 1:
  N = 15
  divisori = 1 3 5 15
  radici digitali = 1 3 5 6
  somma = 1 + 3 + 5 + 6 = 15 --> Uguale a N

Esempio 2:
  N = 10
  divisori = 1 2 5 1
  radici digitali = 1 2 5 1
  prodotto = 1 * 2 * 5 * 1 = 10 --> Uguale a N

(define (factor-group num)
"Factorize an integer number"
  (if (= num 1) '((1 1))
    (letn ( (fattori (factor num))
            (unici (unique fattori)) )
      (transpose (list unici (count unici fattori))))))

(define (divisors num)
"Generate all the divisors of an integer number"
  (local (f out)
    (cond ((= num 1) '(1))
          (true
           (setq f (factor-group num))
           (setq out '())
           (divisors-aux 0 1)
           (sort out)))))
; auxiliary function
(define (divisors-aux cur-index cur-divisor)
  (cond ((= cur-index (length f))
         (push cur-divisor out -1))
        (true
         (for (i 0 (f cur-index 1))
           (divisors-aux (+ cur-index 1) cur-divisor)
           (setq cur-divisor (* cur-divisor (f cur-index 0)))))))

(define (digit-root num)
"Calculate the repeated sum of the digits of an integer"
    (+ 1 (% (- (abs num) 1) 9)))

(define (check-mul? num)
  (= num (apply * (map digit-root (divisors num)))))

(define (check-add? num)
  (= num (apply + (map digit-root (divisors num)))))

(define (seq check limite)
  (let (out '())
    (for (num 1 limite)
      ;(print num { } (check num)) (read-line)
      (if (check num)
          (push num out -1)))
    out))

Proviamo:

(time (println (seq check-add? 1e7)))
;-> (1 15)
;-> 156487.876

(time (println (seq check-mul? 1e7)))
;-> (1 2 3 5 7 10)
;-> 157089.141


-------------------------
Borse di stoffa e palline
-------------------------

Abbiamo N borse di stoffa e un numero sufficiente di palline.
Vogliamo mettere in ogni borsa un numero diverso di palline.

Soluzione 1
-----------
Contando lo 0 come numero, mettiamo:
  0 palline nella borsa 1
  1 pallina nella borsa 2
  2 palline nella borsa 3
  ...
  N-1 palline nella borsa N

Totale palline = 0 + 1 + 2 + 3 + ... + N-1
Somma(N) = N*(N + 1)/2
Somma(N-1) = (N-1)*N/2
Per N = 10, --> Totale palline = (10 - 1)*10/2 = 45

Soluzione 2
-----------
Le borse di stoffa possono essere messe una dentro l'altra.
Quindi mettiamo 0 palline sulla borsa 1 e una pallina in ognuna delle altre (N-1) borse.
Poi inseriamo le borse una dentro l'altra (come una matrioska):
Per N = 10
Mettiamo 0 palline nella borsa 1.
Poi mettiamo una pallina in tutte le altre borse ((N - 1) palline in tutto).
Infine inseriamo le borse una dentro l'altra:
  la borsa 9 nella 10
  la borsa 8 nella 9
  la borsa 7 nella 8
  ...
  la borsa 2 nella 3.
  la borsa 1 nella 2.
In questo modo ogni borsa contiene un numero diverso di palline e abbiamo usato (N - 1) palline.

(define (bags N)
  (let (bag '(0))
    (for (i 1 (- N 1)) (setq bag (cons bag '(1))))
    bag))

(bags 10)
;-> ((((((((((0) 1) 1) 1) 1) 1) 1) 1) 1) 1)


---------------------------------------
Probabilità di incontrarsi in un torneo
---------------------------------------

In un torneo ad eliminazione diretta partecipano N giocatori.
Supponendo che i giocatori siano tutti più o meno allo stesso livello, qual è la probabilità che due giocatori a caso si incontrino durante il torneo?

Soluzione con simulazione
-------------------------

(define (torneo N iter)
  (local (t1 t2 conta plys stop coppie))
    ; giocatore 1 = 1
    ; giocatore 1 = 2
    ; Non ha importanza quale coppia di numeri si sceglie,
    ; basta che siano diversi tra loro e minori di N (0,..,N-1).
    ; Tipi di incontri
    (setq t1 (list 1 2))
    (setq t2 (list 2 1))
    ; Contatore degli incontri tra 1 e 2
    (setq conta 0)
    ; Ciclo per 'iter' tornei...
    (for (i 1 iter)
      ; Generazione dei giocatori
      (setq plys (randomize (sequence 0 (- N 1)) true))
      (setq stop nil)
      ; Simulazione del torneo corrente
      (until stop
        ; generazione degli accoppiamenti
        (setq coppie (explode plys 2))
        ; Se i giocatori 1 e 2 si incontrano...
        (if (or (find t1 coppie) (find t2 coppie))
            ; Allora fermiamo il torneo corrente e aggiorniamo il contatore
            (setq stop true conta (+ conta 1))
            ;else
            ; Altrimenti generiamo la nuova lista di giocatori
            ; facendo vincere sempre il secondo di ogni coppia.
            ; Non ha importanza chi vince perchè la lista è casuale.
            (setq plys (select plys (sequence 1 (length plys) 2))))
        ; Controllo della fine del torneo corrente
        ; (plys contiene il vincitore del torneo)
        (if (= (length plys) 1) (setq stop true))))
    (div conta iter))

Proviamo:

(seed (time-of-day) true)

(torneo 8 1e6)
;-> 0.250504
(time (println (torneo 64 1e6)))
;-> 0.031056
;-> 6379.729
(time (println (torneo 512 1e6)))
;-> 0.003985
;-> 43065.367

Soluzione matematica
--------------------

Ci sono binom(N,2) coppie di giocatori, di cui (N - 1) si incontreranno (poichè devono essere eliminati (N - 1) giocatori per decretare il vincitore).
Quindi la probabilità che una specifica coppia si incontri vale:

                  (N - 1)
  P(incontro) = ------------
                 binom(N,2)

Poichè: (binom N,2) = N*(N-1)/2 

                  (N - 1)      2  
  P(incontro) = ----------- = ---
                 N*(N-1)/2     N 

(define (prob N) (div 2 N))

(map prob '(8 64 512))
;-> (0.25 0.03125 0.00390625)


--------------------------------
Incontri lungo una circonferenza
--------------------------------

Abbiamo due punti casuali p1=(x1,y1) e p2=(x2,y2) su una circonferenza di raggio unitario con centro in (0,0).
Adesso p1 compie N giri in senso orario e p2 compie M giri in senso antiorario.
Quante volte si incontrano p1 e p2?

Soluzione
---------
Il numero di incontri è semplicemente: N+M.
Indichiamo con alpha1 e alpha2 gli angoli iniziali dei due punti.
Durante un intervallo di tempo normalizzato (t in [0,1]):

- p1 compie N giri in senso orario:
  theta1(t) = alpha1 - 2*pi*N*t

- p2 compie M giri in senso antiorario:
  theta2(t) = alpha2 + 2*pi*M*t

La formula della velocità angolare è:

  vel = Delta(theta)/Delta(t)
dove:
  vel = velocità angolare, in rad/s
  Delta(theta) = angolo percorso, in radianti
  Delta(t) = intervallo di tempo.

Per un giro completo:

  Delta(theta) = 2*pi

quindi, se un punto compie N giri nel tempo T:

 vel = 2*pi*N/T

Prendendo T=1:

 vel1 = -2*pi*N
 vel2 = +2*pi*M

dove il segno indica il verso di rotazione.

La formula della velocità relativa angolare è:

  Vrel = v2 - v1

Nel nostro caso:
- p1 gira in senso orario:     v1 = -2*pi*N
- p2 gira in senso antiorario: v2 = +2*pi*M
  
Quindi:

  Vrel = 2*pi*M - (-2*pi*N) = 2*pi*(M+N)

Se invece i due punti girassero nello stesso senso, avremmo:

  Vrel = 2*pi|N-M|

La velocità angolare relativa vale:

  2*pi*M - (-2*pi*N) = 2*pi*(N+M)

In altre parole, rispetto a p1, p2 compie N+M giri relativi.
Poichè ogni giro relativo produce esattamente un incontro abbiamo:

  incontri = N + M 

Se i due punti iniziano esattamente nella stessa posizione, il conteggio cambia a seconda che si consideri l'istante iniziale e/o quello finale.
Con due punti scelti casualmente e indipendentemente, questa situazione ha probabilità zero, quindi il risultato usuale rimane N+M.


--------------
Dadi al casinò
--------------

Il croupier di un casinò propone il gioco seguente:
1) lanciare 6 dadi (1..6)
2) Se escono 4 numeri diversi, allora il giocatore vince 1, altrimenti perde 1.
Il gioco è equo?

(define (simula iter)
  (let ((win 0) (lose 0))
    (for (i 1 iter)
      (setq dado (rand 6 6)) ; 6 dadi da (0..5)
      (if (= (length (unique dado)) 4)
        (++ win)
        (++ lose)))
    (list win lose (div win lose))))

Proviamo:

(seed (time-of-day) true)
(simula 1e5)
;-> (50254 49746 1.010211876331765)
(simula 1e6)
;-> (501590 498410 1.006380289320038)
(time (println (simula 1e7)))
;-> 7902.62
(time (println (simula 1e8)))
;-> (50158399 49841601 1.006356095984959)
;-> 79124.171

Il gioco è leggermente favorevole al giocatore (circa il 50.15% di probabilità di vittoria per ogni lancio).


------------------------------
Dividere una pila di N oggetti
------------------------------

Abbiamo una pila con N oggetti.
Ogni volta che dividiamo una pila in due pile, otteniamo tanti punti quanto vale il prodotto del numero di oggetti di ogni pila.
Per esempio, partendo con una pila di 8 oggetti e dividendola in due pile da 3 e 5 oggetti, otteniamo 3 x 5 = 15 punti. Se invece la dividiamo in due pile da 4 oggetti l'una, allora otteniamo 4 x 4 = 16 punti.
Continuando la divisione fino ad ottenere N pile con un solo oggetto, qual è il metodo per ottenere il maggior numero di punti?

Esempio
  N = 5
  divisione 1 (5) = 2 e 3
  punteggio = 2 * 3 = 6
  lista = (2 3)
  
  divisione 2 (2) = 1 e 1
  punteggio = 1 * 1 = 1
  lista = 1 1 3
  
  divisione 3 (3) = 1 e 2
  punteggio = 1 * 2 = 2
  lista = 1 1 1 2
  
  divisione 4 (2) = 1 e 1
  punteggio = 1 * 1 = 1
  lista = 1 1
  
  punteggio totale = 6 + 1 + 2 + 1 = 10

Scriviamo una funzione che simula la divisione casuale di una pila di N oggetti fino ad ottenere N pile da 1.

(define (divide N show)
  (local (p1 p2 pile unos punti stop parte)
  ; Prima divisione casuale della pila iniziale
  (setq p1 (+ 1 (rand (- N 1))))
  (setq p2 (- N p1))
  ; lista delle pile da dividere
  (setq pile (list p1 p2))
  ; lista degli 1
  (setq unos '())
  ; punteggio
  (setq punti (* p1 p2))
  ; ciclo sulla lista delle pile da dividere
  (setq stop nil)
  (until stop 
    (if show (println "pile: " pile " " unos))
    (setq parte (pop pile))
    (if (= parte 1) 
        (push 1 unos)
        ;else
        (begin
          ; divisione pila corrente
          (setq p1 (+ 1 (rand (- parte 1))))
          (setq p2 (- parte p1))
          (if show (println "parte: " parte " --> (" p1 " " p2 ")"))
          ; aggiornamento della lista delle pile da dividere
          ; e della lista degli uno
          (if (= p1 1)
            (push p1 unos) 
            ;else
            (push p1 pile))
          (if (= p2 1)
            (push p2 unos) ; 
            ;else
            (push p2 pile))
          ; aggiornamento punteggio
          (setq punti (+ punti (* p1 p2)))))
    ; fine delle divisioni?
    (if (= (count '(1) unos) (list N)) (setq stop true)))
    (if show (println unos))
  punti))

Proviamo:

(seed (time-of-day) true)

(divide 7 true)
;-> pile: (6 1) ()
;-> parte: 6 --> (1 5)
;-> pile: (5 1) (1)
;-> parte: 5 --> (1 4)
;-> pile: (4 1) (1 1)
;-> parte: 4 --> (1 3)
;-> pile: (3 1) (1 1 1)
;-> parte: 3 --> (2 1)
;-> pile: (2 1) (1 1 1 1)
;-> parte: 2 --> (1 1)
;-> pile: (1) (1 1 1 1 1 1)
;-> (1 1 1 1 1 1 1)
;-> 21

(divide 3)
;-> 3
(divide 5)
;-> 10
(divide 10)
;-> 45

Vediamo cosa accade eseguendo 20 volte la funzione con N = 10:

(collect (divide 10) 20)
;-> (45 45 45 45 45 45 45 45 45 45 45 45 45 45 45 45 45 45 45 45)

Questo vuol dire che qualunque metodo di divisione porta sempre allo stesso risultato.
Infatti il risultato è sempre binom(N,2) indipendentemente dalle divisioni effettuate.
Questo perchè ogni coppia (non ordinata) di oggetti guadagna 1.

(define (binom num k)
"Calculate the binomial coefficient (n k) = n!/(k!*(n - k)!) (combinations of k elements without repetition from n elements)"
  (cond ((> k num) 0L)
        ((zero? k) 1L)
        ((< k 0) 0L)
        (true
          (let (r 1L)
            (for (d 1 k)
              (setq r (/ (* r num) d))
              (-- num))
          r))))

Verifica:

(map (fn(x) (binom x 2)) (sequence 2 10))
;-> (1L 3L 6L 10L 15L 21L 28L 36L 45L)

(map divide (sequence 2 10))
(1 3 6 10 15 21 28 36 45)

Inoltre (divide N) è uguale alla somma dei primi (N - 1) numeri naturali:

(define (sum x) (/ (* x (+ x 1)) 2))
;-> (1 3 6 10 15 21 28 36 45)

Verifica:

(= (divide 10) (sum 9))
;-> true


------------------
Coltura di batteri
------------------

Abbiamo una coltura che contiene una colonia di batteri (N batteri femmina e M batteri maschi).
La riproduzione tra due batteri che si incontrano in modo casuale funziona nel modo seguente:
1) se sono di sesso diverso, allora nasce una femmina e i genitori muoiono.
2) se sono di sesso uguale, altrimenti nasce un maschio e i genitori muoiono.
In questo modo il numero di batteri diminuisce ad ogni accoppiamento.
Qual è la probabilità che l'ultimo batterio rimasto sia femmina?

Soluzione
---------
                                | 1, se N è dispari
  Probabilità(Ultimo=Femmina) = |
                                | 0, se N è pari

Spiegazione
-----------

Vediamo cosa accade alla colonia durante ogni riproduzione:

  +-------------+--------------+-----------+----------------------------+
  | Batterio 1  |  Batterio 2  |  Nascita  |  Risultato totale colonia  |
  +-------------+--------------+-----------+----------------------------+
  | Maschio     |  Maschio     |  Maschio  |  -1 Maschio                |
  | Femmina     |  Femmina     |  Maschio  |  +1 Maschio, -2 Femmine    |
  | Maschio     |  Femmina     |  Femmina  |  -1 Maschio                |
  +-------------+--------------+-----------+----------------------------+

Notiamo che le femmine della colonia possono solo diminuire di 2.
Quindi se sono in numero dispari ne rimarra sempre una, l'ultimo batterio della colonia.
Mentre se sono in numero pari, allora non potranno mai essere l'ultimo batterio della colonia.
Infatti ragionando al limite:
1) Caso Femmine dispari
l'ultima femmina si riproduce ad ogni ogni accoppiamento fino alla scomparsa di tutti i maschi.
2) Caso Femmine pari
le ultime due femmine si riproducono fino alla scomparsa di tutti i maschi e poi si accoppiano generando un maschio.

Simulazione
-----------

(define (simula N M iter)
  (local (conta femmine maschi all coppie len)
    (setq conta 0)
    ; ciclo di 'iter' simulazioni...
    (for (i 1 iter)
      ; lista di batteri femmine
      (setq femmine (dup 'f N))
      ; lista di batteri maschi
      (setq maschi (dup 'm M))
      ; creazione della lista casuale di tutti i batteri
      (setq all (randomize (append femmine maschi) true))
      ; Simulazione di un ciclo di accoppiamenti
      ; (fino ad 1 solo batterio rimasto)
      (until (= (length all) 1)
        ;(println "Femmine: " (length (find-all 'f all)))
        ; creazione della lista delle coppie
        (setq coppie (explode all 2))
        (setq all '())
        ; Accoppiamento...
        (dolist (c coppie)
          (setq len (length c))
          (if (= len 1) ; caso (N+M dispari)
              (extend all c)
              ;else
              (if (apply = c)
                  (push 'm all)    ; sesso uguale
                  (push 'f all)))) ; sesso diverso
      )
      ; se al termine di un ciclo di accoppiamenti rimane una femmina,
      ; allora aggiorna il contatore
      (if (= 'f (all 0)) (++ conta)))
    ; Restituisce:
    ; (Numero di volte che è rimasta una femmina,
    ;  Probabilità che rimanga una femmina)
    (list conta (div conta iter))))

Proviamo:

(seed (time-of-day) true)
Femmine (N) dispari:
(simula 3 100 1e4)
;-> (10000 1)
(simula 11 101 1e4)
;-> (10000 1)

Femmine (N) pari:
(simula 100 2 1e4)
;-> (0 0)
(simula 2 101 1e4)
;-> (0 0)

La simulazione conferma i valori teorici.


---------------------
Colonia di camaleonti
---------------------

Una colonia di camaleonti consiste in R esemplari rossi, B blu e V verdi.
Quando due camaleonti di colori diversi si incontrano, ciascuno di essi cambia il proprio colore nel terzo colore.
È possibile che, dopo un sufficiente numero di incontri, la colonia sia formata solo da camaleonti dello stesso colore?

Soluzione
---------
Dopo ogni incontro tra due camaleonti, la differenza tra il numero di individui di due qualsiasi colori rimane invariata modulo 3.
Tali differenze rimangono invariate modulo 3 indefinitamente.
Quindi:
Se la differenza tra due colori (es. R - B) è un multiplo di 3, allora è possibile ottenere una colonia di un solo colore.
Se la differenza tra due colori (es. R - B) non è un multiplo di 3, allora è non possibile ottenere una colonia di un solo colore.

Notiamo che se due differenze sono multipli di 3 allora lo deve essere anche la terza:
Quindi possiamo concludere:
- Se tutte e tre le differenze sono multipli di 3, allora qualsiasi colore può conquistare la colonia (raggiungendo la parità)
- Se una sola delle differenze è un multiplo di 3, allora il colore rimanente è l'unico in grado di conquistare la colonia
- Se nessuna delle differenze è un multiplo di 3, la colonia non potrà mai diventare monocromatica.

Esempio:
  R = 5
  B = 2
  V = 1
  (r r r r r b b v)
  (R - B) = 3 (multiplo di 3)
  (R - V) = 1 (non multiplo di 3)
  (B - V) = 1 (non multiplo di 3)
  Possono diventare solo tutti Verdi.
  Incontri:
  (r b) -> (v v)
  (r b) -> (v v)
  Camaleonti:
  (r r r v v v v v)
  
  Incontri:
  (r v) -> (b b)
  (r v) -> (b b)
  (r v) -> (b b)
  Camaleonti:
  (b b b b b b v v)
  
  Incontri:
  (b v) -> (r r)
  (b v) -> (r r)
  Camaleonti:
  (b b b b r r r r)
  
  Incontri:
  (b r) -> (v v)
  (b r) -> (v v)
  (b r) -> (v v)
  (b r) -> (v v)
  Camaleonti:
  (v v v v v v v v)

Vediamo un algoritmo che, in base a valori dati di R, B e V, genera gli incontri necessari per far diventare i camaleonti dello stesso colore (oppure restituisce che questo non è possibile).
Non possiamo effettuare gli incontri in modo casuale, ma dobbiamo costruire la sequenza direttamente dalla proprietà matematica modulo 3.

; Restituisce i colori di dua camaleonti che si incontrano
(define (cambia x y values)
  (if (= x y)
    (list x y)
    (let ((z (first (difference values (list x y)))))
      (list z z))))

(cambia 'v 'b '(r b v))
;-> (r r)
(cambia 'v 'v '(r b v))
;-> (v v)
(cambia 'b 'v '(r b v))
;-> (r r)

; Calcola la sequenza degli incontri per far diventare
; i camaleonti tutti dello stesso colore (se possibile)
(define (camaleonti R B V)
  (local (colori conta diff-rb diff-rv diff-bv target x y z
          ix iy iz n i)
    (setq colori '(r b v))
    (setq conta (list R B V))
    (setq diff-rb (mod (- R B) 3))
    (setq diff-rv (mod (- R V) 3))
    (setq diff-bv (mod (- B V) 3))
    ; Determina il colore finale.
    ; Se tutte le differenze sono multiple di 3,
    ; possiamo scegliere arbitrariamente R.
    (cond
      ((and (= diff-rb 0)
            (= diff-rv 0)
            (= diff-bv 0))
        (setq target 'r))
      ; Se R-B è multipla di 3, il colore finale è V.
      ((= diff-rb 0)
        (setq target 'v))
      ; Se R-V è multipla di 3, il colore finale è B.
      ((= diff-rv 0)
        (setq target 'b))
      ; Se B-V è multipla di 3, il colore finale è R.
      ((= diff-bv 0)
        (setq target 'r))
      ; Nessuna differenza è multipla di 3.
      (true
        (println "Impossibile ottenere una colonia monocromatica.")
        (setq target nil)))
    (if target
      (begin
        ; x e y sono i colori che devono scomparire.
        (setq x (first (difference colori (list target))))
        (setq y (first (difference colori (list target x))))
        (setq z target)
        (setq ix (find x colori))
        (setq iy (find y colori))
        (setq iz (find z colori))
        ; Prima fase: facciamo incontrare x e y
        ; fino a esaurire uno dei due colori.
        (while (and (> (conta ix) 0)
                    (> (conta iy) 0))
          (println "(" x " " y ") -> "
                   (cambia x y colori))
          (-- (conta ix))
          (-- (conta iy))
          (++ (conta iz) 2))
        ; Seconda fase: eliminiamo x a gruppi di tre.
        ; Ogni gruppo di tre viene trasformato in tre z.
        (if (> (conta ix) 0)
          (begin
            (setq n (/ (conta ix) 3))
            (for (i 1 n)
              ; x z -> y y
              (println "(" x " " z ") -> "
                       (cambia x z colori))
              (-- (conta ix))
              (-- (conta iz))
              (++ (conta iy) 2)
              ; x y -> z z
              (println "(" x " " y ") -> "
                       (cambia x y colori))
              (-- (conta ix))
              (-- (conta iy))
              (++ (conta iz) 2)
              ; x y -> z z
              (println "(" x " " y ") -> "
                       (cambia x y colori))
              (-- (conta ix))
              (-- (conta iy))
              (++ (conta iz) 2))))
        ; Seconda fase: eliminiamo y a gruppi di tre,
        ; se è y il colore rimasto.
        (if (> (conta iy) 0)
          (begin
            (setq n (/ (conta iy) 3))
            (for (i 1 n)
              ; y z -> x x
              (println "(" y " " z ") -> "
                       (cambia y z colori))
              (-- (conta iy))
              (-- (conta iz))
              (++ (conta ix) 2)
              ; y x -> z z
              (println "(" y " " x ") -> "
                       (cambia y x colori))
              (-- (conta iy))
              (-- (conta ix))
              (++ (conta iz) 2)
              ; y x -> z z
              (println "(" y " " x ") -> "
                       (cambia y x colori))
              (-- (conta iy))
              (-- (conta ix))
              (++ (conta iz) 2))))
        (println "Risultato: " conta)
        conta))))

Proviamo:

(camaleonti 5 2 1)
;-> (r b) -> (v v)
;-> (r b) -> (v v)
;-> (r v) -> (b b)
;-> (r b) -> (v v)
;-> (r b) -> (v v)
;-> Risultato: (0 0 8)
;-> (0 0 8)

(camaleonti 10 8 6)
;-> Impossibile ottenere una colonia monocromatica.
;-> nil

(camaleonti 9 6 3)
;-> (b v) -> (r r)
;-> (b v) -> (r r)
;-> (b v) -> (r r)
;-> (b r) -> (v v)
;-> (b v) -> (r r)
;-> (b v) -> (r r)
;-> Risultato: (18 0 0)
;-> (18 0 0)

(camaleonti 9 6 1)
;-> (r b) -> (v v)
;-> (r b) -> (v v)
;-> (r b) -> (v v)
;-> (r b) -> (v v)
;-> (r b) -> (v v)
;-> (r b) -> (v v)
;-> (r v) -> (b b)
;-> (r b) -> (v v)
;-> (r b) -> (v v)
;-> Risultato: (0 0 16)
;-> (0 0 16)

L'algoritmo si basa direttamente sull'invariante modulo 3 e costruisce esplicitamente una sequenza di incontri.
I tre colori sono: (r b v)
e 'conta' contiene il numero attuale di camaleonti: (R B V)
La funzione 'cambia' determina il risultato di un incontro:
  (r b) -> (v v)
  (r v) -> (b b)
  (b v) -> (r r)
Se i due colori sono uguali, non cambia nulla.

1) Determinazione del colore finale
-----------------------------------
Calcoliamo:
  R - B
  R - V
  B - V
modulo 3.
Ci sono tre possibilità:
a) Tutte e tre multiple di 3
Possiamo scegliere arbitrariamente il colore finale. Il programma sceglie 'R'.
Per esempio:
  (4 1 1)
  R-B = 3
  R-V = 3
  B-V = 0
Quindi può diventare tutta rossa, blu oppure verde.
b) Una sola differenza multipla di 3
Il colore che non compare nella differenza multipla è il colore finale.
Per esempio:
  (5 2 1)
  R-B = 3
  R-V = 4
  B-V = 1
L'unica differenza multipla di 3 è (R - B).
Quindi il colore finale è 'V'.
c) Nessuna differenza multipla di 3
Non esiste alcun colore che possa conquistare la colonia.
La funzione termina immediatamente:
Impossibile ottenere una colonia monocromatica.

2) Prima fase: eliminare due colori a coppie
--------------------------------------------
Supponiamo che 'Z' sia il colore finale.
Gli altri due colori sono 'X' e 'Y'.
Finchè esistono entrambi, facciamo:
  (X Y) -> (Z Z)
Quindi ogni incontro:
  X -= 1
  Y -= 1
  Z += 2
Per '(5 2 1)' e colore finale 'V':
  R B V
  5 2 1
  (R B) -> (V V)
  4 1 3
  (R B) -> (V V)
  3 0 5
A questo punto 'B' è esaurito.
È qui che entra in gioco l'invariante modulo 3.
Dato che (R - B) era multiplo di 3, anche il numero rimasto di 'R' è multiplo di 3:
  R = 3

3) Seconda fase: eliminare tre camaleonti del colore rimasto
------------------------------------------------------------
Ora abbiamo:
  X = 3
  Y = 0
  Z = 5
Non possiamo semplicemente far incontrare due 'X', perchè camaleonti dello stesso colore non cambiano.
Usiamo invece una sequenza di tre incontri:
  (X Z) -> (Y Y)
  (X Y) -> (Z Z)
  (X Y) -> (Z Z)
Vediamo cosa succede ai conteggi:
inizio:
  X = 3
  Y = 0
  Z = 5
Primo incontro:
  X Z -> Y Y
  X = 2
  Y = 2
  Z = 4
Secondo:
  X Y -> Z Z
  X = 1
  Y = 1
  Z = 6
Terzo:
  X Y -> Z Z
  X = 0
  Y = 0
  Z = 8

Quindi i tre 'X' sono stati trasformati in tre 'Z', mentre il numero totale di camaleonti è rimasto invariato.
In forma compatta:
  3 X + 1 Z  ->  3 Z + 1 Z
cioè:
  3 X + Z -> 4 Z

4) Come funziona
----------------
Dopo la prima fase, uno dei due colori 'X' o 'Y' è zero.
Il colore rimasto è necessariamente un multiplo di 3.
Questo deriva proprio dalla condizione modulo 3 che ci ha permesso di scegliere 'Z' come colore finale.
Perciò possiamo ripetere il blocco:
  (X Z) -> (Y Y)
  (X Y) -> (Z Z)
  (X Y) -> (Z Z)
esattamente 'X/3' volte, oppure analogamente con 'Y/3'.
Alla fine:
  X = 0
  Y = 0
  Z = R+B+V
e la colonia è monocromatica.

L'algoritmo ha quindi questa struttura:
             R B V
              │
              v
     Controllo modulo 3
              │
       +------+------+
       │      │      │
     tutte   una     nessuna
      mod 3  mod 3    mod 3
       │      │        │
       v      v        v
   scegli    trova   impossibile
   un colore colore
       |     finale
       │      │
       +------+
              │
              v
     Incontri X-Y
     fino a esaurirne uno
              │
              v
     rimane un multiplo
          di 3 di X o Y
              │
              v
       blocchi da 3:
        X-Z -> Y-Y
        X-Y -> Z-Z
        X-Y -> Z-Z
              │
              v
          tutti Z

; Simulazione casuale
; Effettua gli incontri in modo casuale (praticamente inutile)
(define (simula R B V cicli)
  (local (conta rossi blu verdi all coppie len)
    ; camaleonti rossi
    (setq rossi (dup 'r R))
    ; camaleonti blu
    (setq blu (dup 'b B))
    ; camaleonti verdi
    (setq verdi (dup 'v V))
    ; creazione della lista casuale di tutti i batteri
    (setq all (randomize (append rossi blu verdi) true))
    ; Simulazione di un ciclo di incontri
    ; (fino a che tutti i camaleonti sono dello stesso colore)
    ; (oppure raggiunto limite di massimo numero di cicli di incontri)
    (setq conta 0)
    (until (or (apply = all) (> conta cicli))
      ; creazione della lista degli incontri
      (setq coppie (explode all 2))
      (setq all '())
      ; Incontri...
      (++ conta)
      (dolist (c coppie)
        (setq len (length c))
        (if (= len 1) ; caso (R+B+V dispari)
            (extend all c)
            ;else
            (extend all (cambia (c 0) (c 1)))))
    )
    ; Controllo:
    ; al termine di un ciclo di incontri sono tutti dello stesso colore?
    (if (apply = all)
        ; tutti dello stesso colore
        (list true (length all) conta all)
         ; colori diversi
        (list nil  (length all) conta all))))


---------------------------------------
Rettangoli con area uguale al perimetro
---------------------------------------

Trovare tutti i rettangoli con lati interi aventi area e perimetro uguali.

Soluzione Brute-Force (non esaustiva)

(define (trova max-h max-w)
  (let (out '())
    (for (h 1 max-h)
      (for (w 1 max-w)
        (if (= (* w h) (+ w w h h))
            (push (list h w) out -1))))
    out))

(trova 1e3 1e3)
;-> ((3 6) (4 4) (6 3))

(time (println (trova 1e4 1e4)))
;-> ((3 6) (4 4) (6 3))
;-> 8610.15

Soluzione algebrica
 xy = 2x + 2y
 xy - 2x - 2y = 0
 (x - 2)(y - 2) = xy - 2x - 2y + 4
 (x - 2)(y - 2) - 4 = 0
 (x - 2)(y - 2) = 4
Due numeri a e b danno come prodotto 4 solo se:
  1) a = 2, b = 2
  oppure
  2) a = 1, b = 4 oppure a = 4 e b = 1
Quindi (x - 2) può valere 2, 1 o 4 con x = 4, 3 e 6.
Mentre (y - 2) può valere 2, 1 o 4 con y = 4, 3 e 6.
Quando x = 4, allora y = 4 (o viceversa).
Quando x = 3, allora y = 6 (o viceversa).
Quando x = 6, allora y = 3 (o viceversa).
Soluzioni: (3 6) (4 4) (6 3)


----------------
Coppia alternata
----------------

Abbiamo una lista con due elementi, per esempio (x y).
x, y possono assumere solo tre valori (es. "A" o "B" o "C").
Adesso:
1) se x = y allora x rimane x e y rimane y (non cambiano il loro valore)
2) se x != y allora x e y cambiano entrambi valore e prendono il valore del terzo.
Esempi:
  Se x="A" e Y="B", allora x e y diventano "C".
  Se x="C" e Y="B", allora x e y diventano "A".
  Se x="A" e Y="A", allora x e y rimangono "A".

Scriviamo una funzione che prende x e y e restituisce i nuovi valori di x e y.

(define (cambia x y values)
  (if (= x y)
    (list x y)
    (let ((z (first (difference values (list x y)))))
      (list z z))))

Proviamo:

(cambia 'A 'B '(A B C))
;-> (C C)
(cambia 'C 'B '(A B C))
;-> (A A)
(cambia 'A 'A '(A B C))
;-> (A A)

(cambia 1 2 '(1 2 3))
;-> (3 3)
(cambia 1 1 '(1 2 3))
;-> (1 1)
(cambia 3 1 '(1 2 3))
;-> (2 2)


--------------------------------------------------------
Probabilità di sequenze predefinite nel lancio di monete
--------------------------------------------------------

Calcolare la probabilità che lanciando ripetutamente una moneta appaia una sequenza predefinita.
Per esempio, qual è la probabilità che appaia la sequenza 'CCTCCT'?

La probabilità è indipendente dai valori della sequenza.
Per esempio la probabilità della sequenza 'CCT' è uguale a quella della sequenza 'TTT'.
Conta solo la lunghezza della sequenza, infatti per ogni carattere la probabilità va moltiplicata per 1/2.
Per esempio:
  sequenza = 'CCT'
  P1 = Probabilità 'C' = 1/2
  P2 = Probabilità 'C' = 1/2
  P3 = Probabilità '5' = 1/2
  Probabilità-Totale = P1*P2*P3 = (1/2)*(1/2)*(1/2) = 1/8 = 0.125

Quindi la formula generale vale:

  Probabilità('sequenza') = (1/2)^(lunghezza-sequenza)

(define (prob seq)
  (pow 0.5 (length seq)))
(div 8)

(prob '(1))
;-> 0.5
(prob '(1 0))
;-> 0.25
(prob '(1 0 1))
;-> 0.125
(prob '(0 0 0))
;-> 0.125
(prob '(1 0 1 0))
;-> 0.0625

; Calcolo della probabilità (simulazione a blocchi)
; Testa -> 1, Croce -> 0
(define (simula seq lanci)
  (let ((conta 0) (len (length seq)))
    (for (i 1 lanci)
      (if (= seq (rand 2 len)) (++ conta)))
    (div conta lanci)))

(seed (time-of-day) true)
(simula '(1) 1e6)
;-> 0.499493
(simula '(1 0) 1e6)
;-> 0.249974
(simula '(1 0 1) 1e6)
;-> 0.124975
(simula '(0 0 0) 1e6)
;-> 0.125024
(simula '(1 0 1 0) 1e6)
;-> 0.062885

; Calcolo della probabilità (simulazione continua)
; Testa -> 1, Croce -> 0
(define (simula1 seq lanci)
  (let ((conta 0) (len (length seq)))
    (setq L (rand 2 len))
    ;(println L)
    (if (= L seq) (++ conta))
    (for (i 1 (- lanci 1))
      (pop L)
      (push (rand 2) L -1)
      (if (= L seq) (++ conta)))
      ;(print L) (read-line))
    (div conta lanci)))

(simula1 '(1) 1e6)
;-> 0.499493
(simula1 '(1 0) 1e6)
;-> 0.249974
(simula1 '(1 1) 1e6)
;-> 0.249409
(simula1 '(1 0 1) 1e6)
;-> 0.124975
(simula1 '(0 0 0) 1e6)
;-> 0.125024
(simula1 '(1 0 1 0) 1e6)
;-> 0.062885


-----------------
Dadi di Sicherman
-----------------

I dadi di Sicherman sono due dadi a sei facce con i seguenti valori:

 Dado A: 1, 2, 2, 3, 3, 4
 Dado B: 1, 3, 4, 5, 6, 8
 
La cosa sorprendente è che, pur avendo facce diverse da quelle dei dadi normali, la distribuzione della somma è esattamente la stessa:

  +-------+--------------+--------------+
  | Somma | Modi con A+B | Dadi normali |
  +-------+--------------+--------------+
  |     2 |            1 |            1 |
  |     3 |            2 |            2 |
  |     4 |            3 |            3 |
  |     5 |            4 |            4 |
  |     6 |            5 |            5 |
  |     7 |            6 |            6 |
  |     8 |            5 |            5 |
  |     9 |            4 |            4 |
  |    10 |            3 |            3 |
  |    11 |            2 |            2 |
  |    12 |            1 |            1 |
  +-------+--------------+--------------+

Possiamo rappresentare ogni dado con un polinomio, dove l'esponente è il valore della faccia.
Per i dadi di Sicherman:

  A(x)=x+2x^2+2x^3+x^4
  B(x)=x+x^3+x^4+x^5+x^6+x^8

Il prodotto è A(x)B(x) e, facendo i conti, si ottiene esattamente:

  A(x)B(x) = (x + x^2 + x^3 + x^4 + x^5 + x^6)^2

che è il polinomio corrispondente a due dadi normali.
Quindi non è soltanto che hanno la stessa probabilità di ottenere 7: hanno la stessa distribuzione per ogni possibile somma.
I dadi di Sicherman sono l'unica coppia di dadi con sei facce e numeri interi positivi che riproduce esattamente la distribuzione dei due dadi standard.

Vediamo come sono stati si trovano A(x) e B(x).

Un dado normale è rappresentato da: x + x^2 + x^3 + x^4 + x^5 + x^6
Quando sommiamo due dadi, i polinomi si moltiplicano. Quindi:
  P(x) = (x + x^2 + x^3 + x^4 + x^5 + x^6)^2
Raccogliendo x:
  P(x) = x^2 (1 + x + x^2 + x^3 + x^4 + x^5)^2
Ora usiamo:
  1 + x + x^2 + x^3 + x^4 + x^5 = (x^6 - 1)/(x - 1)
e quindi:
P(x) = x^2 (x^6 - 1)^2 / (x - 1)^2
Adesso fattorizziamo.
Abbiamo:
  x^6 - 1 = (x - 1)(x + 1)(x^2 + x + 1)(x^2 - x + 1)
Pertanto:
  P(x) =
  x^2
  (x + 1)^2
  (x^2 + x + 1)^2
  (x^2 - x + 1)^2
Questo è il punto fondamentale.
Per costruire i due nuovi dadi dobbiamo dividere questi fattori tra A(x) e B(x).
Facciamo una scelta.
Prendiamo per A(x):
  A(x) = x (x + 1) (x^2 + x + 1)
Sviluppiamo:
  (x + 1)(x^2 + x + 1) = x^3 + 2x^2 + 2x + 1
quindi:
  A(x) = x + 2x^2 + 2x^3 + x^4
I coefficienti ci dicono direttamente le facce:
  1, 2, 2, 3, 3, 4
Calcoliamo B(x).
Poichè deve valere:
  A(x) B(x) = P(x)
possiamo semplicemente dividere:
  B(x) = P(x) / A(x)
Dalla fattorizzazione:
  B(x) =
  x (x + 1)
  (x^2 + x + 1)
  (x^2 - x + 1)^2
Ora sviluppiamo.
Prima:
  (x^2 + x + 1)(x^2 - x + 1) = x^4 + x^2 + 1
Quindi:
  B(x) =
  x (x + 1)
  (x^4 + x^2 + 1)
  (x^2 - x + 1)
Facendo il prodotto si ottiene:
  B(x) = x + x^3 + x^4 + x^5 + x^6 + x^8
e quindi il secondo dado è:
  1, 3, 4, 5, 6, 8
La verifica è immediata:
  A(x) B(x) =
  [x (x + 1)(x^2 + x + 1)]
  [x (x + 1)(x^2 + x + 1)(x^2 - x + 1)^2]
Raggruppando:
  = x^2
    (x + 1)^2
    (x^2 + x + 1)^2
    (x^2 - x + 1)^2
che è esattamente P(x).
Quindi abbiamo costruito due dadi la cui somma ha esattamente la stessa distribuzione dei due dadi normali.
Come scegliere il fattore da assegnare?
Non basta prendere una fattorizzazione qualsiasi.
Dobbiamo cercare una suddivisione dei fattori che produca, per entrambi i dadi:
1) coefficienti interi;
2) coefficienti non negativi;
3) somma dei coefficienti uguale a 6, perchè ogni dado ha sei facce;
4) nessun termine con coefficiente negativo;
5) esponenti positivi, perchè le facce devono contenere numeri positivi.
Il fattore
  x (x + 1)(x^2 + x + 1)
è particolarmente interessante perchè produce:
  x + 2x^2 + 2x^3 + x^4
I coefficienti sono:
  1 + 2 + 2 + 1 = 6
quindi rappresentano perfettamente sei facce.
Il fattore complementare produce invece:
  x + x^3 + x^4 + x^5 + x^6 + x^8
con coefficienti:
  1 + 1 + 1 + 1 + 1 + 1 = 6
anche questo quindi rappresenta perfettamente un dado.
In altre parole, la ricerca dei dadi di Sicherman diventa una ricerca tra le possibili distribuzioni dei fattori di P(x): è proprio questo che rende possibile trovare la soluzione senza provare a caso le facce.

Vedi anche "Analisi di lanci di dadi" su "Note libere 39".


---------------------------------------------------
Ricerca di sequenze di elementi uguali in una lista
---------------------------------------------------

Abbiamo una lista di elementi.
Vogliamo una funzione che cerca nella lista le sequenze di elementi uguali di una data lunghezza.
I parametri della funzione sono:
  lst -> lista di elementi
  x   -> elemento della sequenza
  k   -> lunghezza della sequenza
  idx -> indice di partenza della ricerca
  all -> flag per la ricerca della prima o di tutte le sequenze
Le sequenze che hanno lunghezze diverse da k non contano.

Esempio:
  lst = (2 1 1 1 4 1 1 1 1 3 1 1 1 0)
  x = 1
  k = 3
(setq lst '(2 1 1 1 4 1 1 1 1 3 1 1 1 0))
; cerca la prima sequenza di esattamente tre 1 (1 1 1)
; nella lista partendo dall'indice 0
(func lst 1 3 0 nil)
;-> (1) ; primo indice della sequenza (1 1 1)

; cerca la prima sequenza di esattamente tre 1 (1 1 1)
; nella lista partendo dall'indice 9
(func lst 1 3 9 nil)
;-> (10)

; cerca tutte le sequenze di esattamente tre 1 (1 1 1)
; nella lista partendo dall'indice 0
(func lst 1 3 0 true)
;-> (1 10) ; la sequenza (1 1 1 1) non è lunga 3

; cerca tutte le sequenze di esattamente tre 1 (1 1 1)
; nella lista partendo dall'indice 6
(func lst 1 3 6 true)
;-> (10) ; la sequenza (1 1 1 1) non è lunga 3 

; Versione con commenti
(define (first-k lst x k idx all)
  ; Calcola la lunghezza della lista, inizializza la lista
  ; dei risultati e imposta l'indice iniziale della ricerca.
  (letn ((len (length lst)) (res '()) (i idx))
    ; Continua la ricerca finche' esistono abbastanza elementi
    ; a partire dall'indice corrente per formare una sequenza di k elementi.
    (while (<= (+ i k) len)
      ; Verifica che:
      ; 1. L'indice corrente non sia negativo.
      ; 2. L'elemento in posizione i sia uguale a x.
      ; 3. I successivi k-1 elementi siano tutti uguali a x.
      ; 4. L'elemento precedente, se esiste, sia diverso da x.
      ; 5. L'elemento successivo alla sequenza, se esiste,
      ;    sia diverso da x.
      ; Queste condizioni garantiscono una sequenza di esattamente k elementi.
      (if (and (>= i 0)
               (= (lst i) x)
               (for-all (fn (j) (= (lst j) x))
                        (sequence (+ i 1) (+ i k -1)))
               (or (= i 0) (!= (lst (- i 1)) x))
               (or (= (+ i k) len)
                   (!= (lst (+ i k)) x)))
        (begin
          ; Aggiunge alla fine della lista res l'indice iniziale
          ; della sequenza trovata.
          (push i res -1)
          ; Se all e' true, prosegue dopo la sequenza trovata,
          ; evitando che le sequenze restituite abbiano elementi in comune.
          ; Altrimenti termina la ricerca impostando i a len.
          (if all
              (++ i k)
              (setq i len)))
        ; Se la sequenza non e' valida, passa all'indice successivo.
        (++ i)))
    ; Se all e' true, restituisce tutti gli indici trovati.
    ; Altrimenti restituisce una lista contenente il primo indice,
    ; oppure nil se non e' stata trovata alcuna sequenza valida.
    (if all res (if res (list (res 0)) nil))))

; Versione senza commenti
(define (first-k lst x k idx all)
  (letn ((len (length lst)) (res '()) (i idx))
    (while (<= (+ i k) len)
      (if (and (>= i 0)
               (= (lst i) x)
               (for-all (fn (j) (= (lst j) x))
                        (sequence (+ i 1) (+ i k -1)))
               (or (= i 0) (!= (lst (- i 1)) x))
               (or (= (+ i k) len)
                   (!= (lst (+ i k)) x)))
        (begin
          (push i res -1)
          (if all
              (++ i k)
              (setq i len)))
        (++ i)))
    (if all res (if res (list (res 0)) nil))))

Proviamo:

(first-k '(a x x a x x b) 'x 2 0 nil)
;-> (1)
(first-k '(a x x a x x b) 'x 2 0 true)
;-> (1 4)
(first-k '(x x x x a x x x) 'x 3 0 true)
;-> (5)
(first-k '(x x x x a x x x) 'x 3 0 nil)
;-> (5)
(first-k '(x x x x a x x x) 'x 3 0 true)
;-> (5)
(first-k '(x x x x a x x x) 'x 3 4 nil)
;-> (5)
(first-k '(x x x x a x x x) 'x 3 1 true)
;-> (5)

La seguente funzione verifica se esistono esattamente 3 elementi di fila in una lista.
(4 o più contigui non valgono come tris).

(define (only-tris? lst x)
  (letn ((len (length lst)) (trovato nil))
    (if (< len 3)
        nil
        (begin
          (for (i 0 (- len 3) 1 trovato)
            (if (and (= (lst i) x)
                     (= (lst (+ i 1)) x)
                     (= (lst (+ i 2)) x)
                     (or (= i 0) (!= (lst (- i 1)) x))
                     (or (= (+ i 3) len) (!= (lst (+ i 3)) x)))
              (setq trovato true)))
          trovato))))

(only-tris? '(a x x x b) 'x)
;-> true
(only-tris? '(x x x a x) 'x)
;-> true
(only-tris? '(a x x x) 'x)
;-> true
(only-tris? '(a x x a x x b) 'x)
;-> nil
(only-tris? '(a x x x x b) 'x)
;-> nil
(only-tris? '(x x x x x x) 'x)
;-> nil
(only-tris? '(x x x x a x x x) 'x)
;-> true


---------------
Numeri powKfree
---------------

I numeri 'powKfree' sono definiti come:
tutti i numeri N non divisibili per una potenza a^k (con a, k interi positivi) maggiore di 1.
In altre parole, un numero è powKfree se la sua fattorizzazione in primi contiene al massimo (k - 1) copie di ciascun numero primo).
Per k = 2, abbiamo i numeri 'squarefree'
Per k = 3, abbiamo i numeri 'cubefree'
ecc.

(define (factor-group num)
"Factorize an integer number"
  (if (= num 1) '((1 1))
    (letn ( (fattori (factor num))
            (unici (unique fattori)) )
      (transpose (list unici (count unici fattori))))))

(define (powkfree k limite)
  (let (out '(1))
    (for (num 2 limite)
      (setq fac (factor-group num))
      (if (for-all (fn(x) (> k (x 1))) fac)
          (push num out -1)))
    out))

Sequenza OEIS A005117
Squarefree numbers: numbers that are not divisible by a square greater than 1.
  1, 2, 3, 5, 6, 7, 10, 11, 13, 14, 15, 17, 19, 21, 22, 23, 26, 29, 30, 31,
  33, 34, 35, 37, 38, 39, 41, 42, 43, 46, 47, 51, 53, 55, 57, 58, 59, 61,
  62, 65, 66, 67, 69, 70, 71, 73, 74, 77, 78, 79, 82, 83, 85, 86, 87, 89,
  91, 93, 94, 95, 97, 101, 102, 103, 105, 106, 107, 109, 110, 111, 113, ...

; squarefree
(powkfree 2 113)
;-> (1 2 3 5 6 7 10 11 13 14 15 17 19 21 22 23 26 29 30 31
;->  33 34 35 37 38 39 41 42 43 46 47 51 53 55 57 58 59 61
;->  62 65 66 67 69 70 71 73 74 77 78 79 82 83 85 86 87 89
;->  91 93 94 95 97 101 102 103 105 106 107 109 110 111 113)

Sequenza OEIS A004709:
Cubefree numbers: numbers that are not divisible by any cube > 1.
  1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 21, 22, 23
  25, 26, 28, 29, 30, 31, 33, 34, 35, 36, 37, 38, 39, 41, 42, 43, 44, 45, 46,
  47, 49, 50, 51, 52, 53, 55, 57, 58, 59, 60, 61, 62, 63, 65, 66, 67, 68, 69,
  70, 71, 73, 74, 75, 76, 77, 78, 79, 82, 83, 84, 85, ...

; cubefree
(powkfree 3 85)
;-> (1 2 3 4 5 6 7 9 10 11 12 13 14 15 17 18 19 20 21 22 23
;->  25 26 28 29 30 31 33 34 35 36 37 38 39 41 42 43 44 45 46
;->  47 49 50 51 52 53 55 57 58 59 60 61 62 63 65 66 67 68 69
;->  70 71 73 74 75 76 77 78 79 82 83 84 85)

Sequenza OEIS A046100:
Biquadratefree numbers: numbers that are not divisible by any 4th power greater than 1.
  1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 21, 22,
  23, 24, 25, 26, 27, 28, 29, 30, 31, 33, 34, 35, 36, 37, 38, 39, 40, 41,
  42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60,
  61, 62, 63, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, ...

; biquadratefree
(powkfree 4 76)
;-> (1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 17 18 19 20 21 22
;->  23 24 25 26 27 28 29 30 31 33 34 35 36 37 38 39 40 41
;->  42 43 44 45 46 47 49 50 51 52 53 54 55 56 57 58 59 60
;->  61 62 63 65 66 67 68 69 70 71 72 73 74 75 76)

Vedi anche "Numeri non-square, non-cube, squarefree e cubefree" su "Note libere 34".


-----------------
Il gioco del Wali
-----------------

Scacchiera del wali:

      Coordinate algebriche                 Coordinate matriciali

                                            0   1   2   3   4   5
    +---+---+---+---+---+---+             +---+---+---+---+---+---+
  5 |   |   |   |   |   |   |           0 |   |   |   |   |   |   |
    +---+---+---+---+---+---+             +---+---+---+---+---+---+
  4 |   |   |   |   |   |   |           1 |   |   |   |   |   |   |
    +---+---+---+---+---+---+             +---+---+---+---+---+---+
  3 |   |   |   |   |   |   |           2 |   |   |   |   |   |   |
    +---+---+---+---+---+---+             +---+---+---+---+---+---+
  2 |   |   |   |   |   |   |           3 |   |   |   |   |   |   |
    +---+---+---+---+---+---+             +---+---+---+---+---+---+
  1 |   |   |   |   |   |   |           4 |   |   |   |   |   |   |
    +---+---+---+---+---+---+             +---+---+---+---+---+---+
      a   b   c   d   e   f

Pedine del Wali:

  12 Bastoncini -> / / / / / / / / / / / /
  12 Ciottoli   -> O O O O O O O O O O O O

  +---+---+
  | / | O |
  +---+---+

Questo gioco viene praticato nel Mali ed è diffuso anche in altre regioni africane con nomi diversi (Dara in Nigeria) e con alcune variazioni nelle regole.
Si gioca nelle caselle di una scacchiera 5 x 6.
Ogni giocatore dispone di dodici pedine.
I pezzi non sono contrapposti per colore (bianco contro nero, secondo l'uso occidentale), ma per forma.
Bastoncini contro oggetti sferodiali (ciottoli, conchiglie, semi).
I bastoncini spettano di diritto al più anziano o al vincitore della partita precedente.

A) Fase di Disposizione dei pezzi (Fase strategica)
---------------------------------------------------
Si tira a sorte per decidere chi inizia, poi si piazzano le pedine una ad una nelle caselle libere, a turno.
Il posizionamento termina quando entrambi hanno terminato i propri pezzi, oppure non è più possibile posizionare ulteriori pezzi nella scacchiera.
È proibito sistemare un tris orizzontale o verticale durante la disposizione.
Caso particolare:
Se un giocatore si blocca e non può più posizionare pezzi (perchè non ha più spazi liberi che rispettino la regola del tris), entra in gioco la regola del 'Passo' obbligatorio.
Ecco esattamente come funziona lo svolgimento:
1) Il giocatore bloccato passa il turno: Chi non ha mosse legali è costretto a dichiarare 'passo'. Non perde la partita e non subisce penalità immediate.
2) L'altro giocatore continua a posizionare: il giocatore che ha ancora pezzi e mosse legali a disposizione continua a posizionare le proprie pedine, una alla volta, a ogni turno consecutivo.
3) Fino a quando si va avanti? L'altro giocatore può continuare a piazzare i suoi pezzi rimanenti finchè:
- Non finisce tutti i suoi pezzi della riserva.
- Oppure non si blocca a sua volta perchè finiscono i punti validi sulla griglia.
4) Cosa succede ai pezzi avanzati? Se la griglia si riempie del tutto e l'altro giocatore ha ancora dei pezzi in mano che non è fisicamente possibile posizionare, quei pezzi rimangono fuori dal tabellone (nella riserva) per tutta la partita. Non possono più essere inseriti.
Una volta che entrambi i giocatori si trovano nell'impossibilità di posizionare altri pezzi (o perchè li hanno finiti o perchè sono entrambi bloccati), la Fase di Disposizione è conclusa e si passa alla Fase di Movimento.

B) Fase di Movimento dei pezzi (Fase tattica)
---------------------------------------------
Terminata la prima fase, si possono spostare le pedine, ad una ad una, di un solo passo in orizzontale o in verticale (se la casella scelta sia libera).
Il movimento in diagonale è vietato.
Il primo giocatore a spostare le pedine è quello che non ha collocato l'ultima pedina nella scacchiera, cioè vale il principio dell'alternanza dei giocatori per ogni azione (posizionamento o movimento).
I giocatori tentano di realizzare un tris in orizzontale o in verticale (in diagonale non valgono).
Ogni tris ottenuto, si ha il diritto di togliere dal gioco una pedina avversaria a scelta, quindi si passa la mano all'avversario.
Comunque, allineando più di tre pezzi contigui lungo una stessa orizzontale o verticale non da diritto di catturare una pedina avversaria.
Ogni mossa comporta al massimo la presa di un solo pezzo nemico.
Vince chi mangia tutti i pezzi nemici.
Se il vincitore non ha perduto neppure una pedina, la vittoria vale il doppio.
È permesso (e anzi, costituisce quasi l'essenza stessa del gioco) muovere avanti e indietro una pedina per disfare e riformare il tris.
Una configurazione di questo tipo si chiama 'cavallo'.
Se il pezzo mosso dal tris ne va a completare un altro, si ha il 'cavallo doppio'.

Esempio di cavallo e cavallo doppio:

    +---+---+---+---+---+---+
  5 |   | / |   |   |   | O |
    +---+---+---+---+---+---+
  4 |   | / |   |   | O |   |
    +---+---+---+---+---+---+
  3 |   |   | / | / | / | O |
    +---+---+---+---+---+---+
  2 |   |   |   |   |   |   |
    +---+---+---+---+---+---+
  1 |   |   |   |   |   |   |
    +---+---+---+---+---+---+
      a   b   c   d   e   f

Cavallo: facendo oscillare il ciottolo tra e4 e f4 si cattura un pezzo nemico ogni due mosse.
Cavallo doppio: facendo oscillare il bastoncino da c3 a b3 si cattura un pezzo nemico ad ogni mossa.
Questa posizione è vinta dal giocatore con i bastoncini con o senza il tratto.

La fase della collocazione, che in termini scacchistici potremmo chiamare 'apertura', presuppone strategie raffinate.
Dopo, nella fase del movimento, entriamo nella tattica pura, cioè nello sfruttamento posizionale della situazione
fissata.
Ad alti livelli, la partita è (quasi sempre) già decisa dopo la collocazione, basta saper sfruttare il vantaggio.
I campioni del Wali sono tutti africani, detentori di strategie segrete tramandate di padre in figlio da generazioni e
generazioni.

Scriviamo alcune funzioni per giocare a Wali in modo interattivo.

; Inizia una nuova partita
(define (new-game lst g1 g2)
  ; Inizializza la tavola del gioco
  (setq board (if lst lst (dup (dup " " 6 true) 5)))
  ; Inizializza i punteggi dei giocatori (pedine catturate)
  (if lst
    (begin
      ; punteggio 1
      (setq p1 (or p1 0))
      ; punteggio 2
      (setq p2 (or p2 0)))
    ;else
    (begin
      (setq p1 0)
      (setq p2 0)))
  ; Giocatore corrente
  (setq player nil)
  ; Stampa della tavola iniziale
  (print-board board p1 p2))

; Stampa la posizione corrente della tavola
(define (print-board board p1 p2)
  (let ((border "   +---+---+---+---+---+---+")
        (chars  "     a   b   c   d   e   f  "))
    (println " (/ " p1 ") - " "(O " p2 ")")
    (println chars) (println border)
    (for (row 0 4)
      (print " " (- 5 row) " ")
      (for (col 0 5)
        (print (format "|%2s " (string (board row col)))))
      (println "| " (- 5 row))
      (println border))
    (println chars) '>))

; Converte da coordinate algebriche a coordinate matriciali
; Es. "a4" -> (0 1)
(define (alg-matrix alg)
  (list
    ; indice di riga (dal numero algebrico)
    (lookup (alg 1) '(("1" 4) ("2" 3) ("3" 2) ("4" 1) ("5" 0)))
    ; indice di colonna (dalla lettera algebrica)
    (lookup (alg 0) '(("a" 0) ("b" 1) ("c" 2) ("d" 3) ("e" 4) ("f" 5)))))

(alg-matrix "a4")
;-> (1 0)
(alg-matrix "d2")
;-> (3 3)
(alg-matrix "e4")
;-> (1 4)

; Converte da coordinate matriciali a coordinate algebriche
; Es. (3 3) -> "d2"
(define (matrix-alg matrix)
  (join (list
    ; lettera algebrica (da indice di colonna)
    (lookup (matrix 1) '((0 "a") (1 "b") (2 "c") (3 "d") (4 "e") (5 "f")))
    ; numero algebrico (da indice di riga)
    (lookup (matrix 0) '((4 "1") (3 "2") (2 "3") (1 "4") (0 "5"))))))

(matrix-alg '(1 0))
;-> "a4"
(matrix-alg '(3 3))
;-> "d2"
(matrix-alg '(1 4))
;-> 'e4

; Verifica se una casa è libera
(define (free? board idx)
  (= " " (board idx)))

; Verifica se, mettendo un pezzo su una casa, si forma un tris.
(define (tris? board idx pezzo)
  (local (pad r c row col)
    ; 'pad' serve ad evitare i controlli di inizio e fine lista
    (setq pad '(" " " "))
    (setq r (idx 0)) ; indice di riga
    (setq c (idx 1)) ; indice di colonna
    (setq row (board r)) ; riga
    (setq col ((transpose board) c)) ; colonna
    (setq row (append pad row pad)) ; nuova riga
    (setq col (append pad col pad)) ;
    (++ r 2) ; nuovo indice iniziale di riga
    (++ c 2) ; nuovo indice iniziale di colonna
    (or ; controllo tris sulle righe
       (and (= (row (+ c 1)) pezzo) (= (row (+ c 2)) pezzo))
       (and (= (row (- c 1)) pezzo) (= (row (- c 2)) pezzo))
       (and (= (row (- c 1)) pezzo) (= (row (+ c 1)) pezzo))
       ; controllo tris sulle colonne
       (and (= (col (+ r 1)) pezzo) (= (col (+ r 2)) pezzo))
       (and (= (col (- r 1)) pezzo) (= (col (- r 2)) pezzo))
       (and (= (col (- r 1)) pezzo) (= (col (+ r 1)) pezzo)))))

; Posizionamento di un pezzo (con regole)
; Es. (drop "/" "e2")
(define (drop pezzo casa)
  (let (idx (alg-matrix casa))
    (cond
      ((not (find pezzo '(/ O)))
        (println "Errore: pezzo " pezzo " non valido (solo '/ e 'O)."))
      ((not (free? board idx))
        (println "Errore: la casa " casa " è già occupata."))
      ((tris? board idx pezzo)
        (println "Errore: " pezzo " in " casa " genera un tris (riga o colonna)."))
      (true
        (setf (board idx) pezzo)
        (print-board board p1 p2))) '>))

; Posizionamento di un pezzo (senza regole)
; Es. (place "/" "e2")
(define (place pezzo casa)
  (if (not (find pezzo '(/ O " ")))
      (println "Errore: pezzo " pezzo " non valido (solo '/ , 'O e \" \").")
      ;else
      (setf (board (alg-matrix casa)) pezzo)) '>)

; Verifica se da una casa si forma un tris.
; 4 o 5 pezzi uguali in sequenza non contano come tris.
(define (tris-drop? board idx pezzo)
  (local (pad r c row col)
    ; 'pad' serve ad evitare i controlli di inizio e fine lista
    (setq pad '(" " " "))
    (setq r (idx 0)) ; indice di riga
    (setq c (idx 1)) ; indice di colonna
    (setq row (board r)) ; riga
    (setq col ((transpose board) c)) ; colonna
    (setq row (append pad row pad)) ; nuova riga
    (setq col (append pad col pad)) ;
    (++ r 2) ; nuovo indice iniziale di riga
    (++ c 2) ; nuovo indice iniziale di colonna
    (or ; controllo tris sulle righe
       (and (= (row (+ c 1)) pezzo) (= (row (+ c 2)) pezzo)
            (!= (row (- c 1)) pezzo) (!= (row (+ c 3)) pezzo))
       (and (= (row (- c 1)) pezzo) (= (row (- c 2)) pezzo)
            (!= (row (+ c 1)) pezzo) (!= (row (- c 3)) pezzo))
       (and (= (row (- c 1)) pezzo) (= (row (+ c 1)) pezzo)
            (!= (row (- c 2)) pezzo) (!= (row (+ c 2)) pezzo))
       ; controllo tris sulle colonne
       (and (= (col (+ r 1)) pezzo) (= (col (+ r 2)) pezzo)
            (!= (col (- r 1)) pezzo) (!= (col (+ r 3)) pezzo))
       (and (= (col (- r 1)) pezzo) (= (col (- r 2)) pezzo)
            (!= (col (+ r 1)) pezzo) (!= (col (- r 3)) pezzo))
       (and (= (col (- r 1)) pezzo) (= (col (+ r 1)) pezzo)
            (!= (col (- r 2)) pezzo) (!= (col (+ r 2)) pezzo)))))

; Verifica se due celle sono adiacenti (alto, basso, destra, sinistra)
(define (adiacenti? idx1 idx2)
  (let ((x1 (idx1 0)) (y1 (idx1 1))
        (x2 (idx2 0)) (y2 (idx2 1)))
    (= (+ (abs (- x1 x2)) (abs (- y1 y2))) 1)))

(adiacenti? '(2 3) '(2 4))
;-> true (destra/sinistra)
(adiacenti? '(2 3) '(3 3))
;-> true (alto/basso)
(adiacenti? '(2 3) '(3 4))
;-> nil (diagonale)
(adiacenti? '(2 3) '(2 3))
;-> nil (stessa cella)
(adiacenti? '(1 1) '(4 1))
;-> nil (distanti)

; Muove un pezzo da una casa ad un altra
(define (move from to)
  (let ((idx1 (alg-matrix from)) (idx2 (alg-matrix to)))
    ; verifica adiacenza
    (cond ((not (adiacenti? idx1 idx2))
            (println "Errore: le case from " " e " to " non sono adiacenti."))
          ((free? board idx1)
            (println "Errore: la casa " from " è vuota."))
          ((not (free? board idx2))
            (println "Errore: la casa " to " è già occupata."))
          (true
            (setf (board idx2) (board idx1))
            (setf (board idx1) " ")
            (print-board board p1 p2)
            (when (tris-drop? board idx2 (board idx2))
              (println "I pezzi " (board idx2) " hanno creato un tris da " to)))) '>))

; Rimuove un pezzo da una casa
(define (pick casa)
  (let ((idx (alg-matrix casa)) (pezzo (board (alg-matrix casa))))
    (if (= pezzo " ")
        (println "Errore: la casa " casa " è vuota.")
        ;else
        (begin
          (setf (board idx) " ")
          (if (= pezzo '/) (++ p2) (++ p1)))
          (print-board board p1 p2)) '>))

Proviamo:

(new-game)
(drop '/ "b1")
(drop 'O "b1")
(drop 'O "c1")
(drop '/ "b2")
(drop 'O "d1")
(drop '/ "b3")
(drop '/ "c3")
(drop 'O "e1")
(drop 'O "e2")
(drop 'O "e4")
(move "a1" "b1")
(move "b1" "c1")
(move "c3" "b3")
(pick "a2")
(pick "e4")
(move "e2" "e1")
;->  (/ 1) - (O 0)
;->      a   b   c   d   e   f
;->    +---+---+---+---+---+---+
;->  5 |   |   |   |   |   |   | 5
;->    +---+---+---+---+---+---+
;->  4 |   |   |   |   |   |   | 4
;->    +---+---+---+---+---+---+
;->  3 |   | / |   |   |   |   | 3
;->    +---+---+---+---+---+---+
;->  2 |   | / |   |   |   |   | 2
;->    +---+---+---+---+---+---+
;->  1 |   | / | O | O | O |   | 1
;->    +---+---+---+---+---+---+
;->      a   b   c   d   e   f
;-> I pezzi O hanno creato un tris da e1


---------
Shift Sum
---------

Dato un numero intero positivo calcolare la sua Shift-Sum nel modo seguente:

 Shift       Somma          Moltiplicazione
 123         12300 +        123*100 +
  123         1230 +        123*10  +
   123         123 =        123*1   =
 -----      --------       ----------
 13653       13653          13653

 123*100 + 123*10 + 123*1 = 123 * (100 + 10 + 1) = 123 * 111 = 13653

Shift-Sum(num) = num * (numero formato da length(num) cifre 1)

(define (shift-sum num)
  (* num (int (dup "1" (length num)))))

Proviamo:

(shift-sum 123)
;-> 13653
(shift-sum 4815162342)
;-> 5350180379464981962

(map shift-sum (sequence 1 20))
;-> (1 2 3 4 5 6 7 8 9 110 121 132 143 154 165 176 187 198 209 220)


----------------------------
Somma ciclica dei successori
----------------------------

Data una lista di interi positivi, sostituire ogni intero X con la somma degli X numeri successori di X (lista ciclica).
Esempi:
  lista = (1 2 3 4)
  output = ((2) (3+4) (4+1+2) (1+2+3+4)) = (2 7 7 10)
  lista = (4 3 2 1)
  output = ((3+2+1+4) (2+1+4) (1+4) (4)) = (10 7 5 4)

(define (cyclic-sum lst)
  (let ((out '()) (len (length lst)))
    (dolist (el lst)
      (setq sum 0)
      (for (i 1 el)
        (++ sum (lst (% (+ $idx i) len))))
      (push sum out -1))
    out))

Proviamo:

(cyclic-sum '(1 2 3 4))
;-> (2 7 7 10)
(cyclic-sum '(4 3 2 1))
;-> (10 7 5 4)
(cyclic-sum '(1 2))
;-> (2 3)
(cyclic-sum '(1 2 3))
;-> (2 4 6)

(map (fn(x) (apply + (cyclic-sum (sequence 1 x)))) (sequence 1 45))
;-> (1 5 12 26 45 75 112 164 225 305 396 510 637 791 960 1160
;->  1377 1629 1900 2210 2541 2915 3312 3756 4225 4745 5292 5894
;->  6525 7215 7936 8720 9537 10421 11340 12330 13357 14459 15600
;->  16820 18081 19425 20812 22286 23805)

Sequenza OEIS A199771:
Row sums of the triangle in A199332.
  1, 5, 12, 26, 45, 75, 112, 164, 225, 305, 396, 510, 637, 791, 960, 1160,
  1377, 1629, 1900, 2210, 2541, 2915, 3312, 3756, 4225, 4745, 5292, 5894,
  6525, 7215, 7936, 8720, 9537, 10421, 11340, 12330, 13357, 14459, 15600,
  16820, 18081, 19425, 20812, 22286, 23805, ...


--------------------------
Concatenazione di sequenze
--------------------------

Sequenza OEIS A004738:
Concatenation of sequences (1,2,...,n-1,n,n-1,...,2) for n >= 2.
  1, 2, 1, 2, 3, 2, 1, 2, 3, 4, 3, 2, 1, 2, 3, 4, 5, 4, 3, 2, 1, 2, 3, 4, 5,
  6, 5, 4, 3, 2, 1, 2, 3, 4, 5, 6, 7, 6, 5, 4, 3, 2, 1, 2, 3, 4, 5, 6, 7, 8,
  7, 6, 5, 4, 3, 2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 8, 7, 6, 5, 4, 3, 2, 1, 2, 3,
  4, 5, 6, 7, 8, 9, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10,
  11, 10, 9, ...

Pattern: (12)(1232)(123432)(12345432)...
Formula: a(n) = floor(sqrt(n) + 1/2) + 1 - abs(n - 1 - (floor(sqrt(n) + 1/2))^2)

(define (a n)
  (add (floor (add (sqrt n) 0.5)) 1 
       (- (abs (sub n 1 (pow (floor (add (sqrt n) 0.5)) 2))))))

(map a (sequence 1 100))
;-> (1 2 1 2 3 2 1 2 3 4 3 2 1 2 3 4 5 4 3 2 1 2 3 4 5
;->  6 5 4 3 2 1 2 3 4 5 6 7 6 5 4 3 2 1 2 3 4 5 6 7 8
;->  7 6 5 4 3 2 1 2 3 4 5 6 7 8 9 8 7 6 5 4 3 2 1 2 3
;->  4 5 6 7 8 9 10 9 8 7 6 5 4 3 2 1 2 3 4 5 6 7 8 9 10)


------------
Tabula recta
------------

In crittografia, la 'tabula recta' è una disposizione cifrata di una serie di righe dell'alfabeto a quadrato, queste righe vengono costruite sfalsandole di una lettera (verso destra o verso sinistra).

Data una stringa costruire la relativa tabula recta.
Esempio:
  str = "ABCD"
  tabula recta = "ABCD"
                 "BCDA"
                 "CDAB"
                 "DABC"

(define (tabula str dir)
  (let (out '())
    (for (i 1 (length str))
      (push str out -1)
      (rotate str dir))
    out))

(tabula "ABCD" -1)
;-> ("ABCD" "BCDA" "CDAB" "DABC")

(tabula "ABCD" 1)
;-> ("ABCD" "DABC" "CDAB" "BCDA")


-----------------------
N compare (N + 1) volte
-----------------------

Dato un intero positivo N in input, restituire o stampare il numero massimo di interi positivi distinti la cui somma è pari a N.

Sequenza OEIS A003056:
n appears n+1 times.
Also the array A(n,k) = n+k (n >= 0, k >= 0) read by antidiagonals.
Also inverse of triangular numbers.
  0, 1, 1, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 6, 6, 6,
  6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 9, 9, 9,
  9, 9, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 11,
  11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 12, 12, 12, 12, 12, 12, 12, 12,
  12, 12, 12, 12, 12, ...

Formula: a(n+1) = a(n-a(n)) + 1, a(0) = 0
Formula: a(n) = floor((sqrt(1+8*n)-1)/2)

(define (a n)
  (if (zero? n) 0
      (floor (div (sub (sqrt (add 1 (mul 8 n))) 1) 2))))

(a 8)
;-> 3
(a 1e9)
;-> 44720

(map a (sequence 1 50))
;-> (1 1 2 2 2 3 3 3 3 4 4 4 4 4 5 5 5 5 5 5 6 6 6
;->  6 6 6 6 7 7 7 7 7 7 7 7 8 8 8 8 8 8 8 8 8 9 9
;->  9 9 9 9)

Scriviamo un algoritmo che non usa formule dirette, ma sfrutta proprio il numero di occorrenze di ciascun intero.
Procediamo in modo incrementale:
Generiamo i numeri (1,2,3,...) e, per ciascun numero N, lo inseriamo nella sequenza (N+1) volte.
Quando abbiamo raggiunto la posizione n, restituiamo l'elemento corrispondente.

(define (aa n)
  (letn ((v 0) (pos n))
    (while (>= pos (+ v 1))
      (setq pos (- pos (+ v 1)))
      (++ v))
    v))

Spiegazione:
La funzione non usa alcuna formula matematica: attraversa i blocchi di occorrenze, sottraendone progressivamente le lunghezze, fino a individuare quello che contiene l'indice richiesto.
- v è il valore che stiamo considerando, inizialmente 0.
- pos è l'indice n da raggiungere.
- Poichè v compare v+1 volte, sottraiamo v+1 da pos.
- Quando pos è minore del numero di occorrenze del valore corrente, abbiamo trovato il valore cercato.

Per esempio, calcoliamo a(8):
  +---+------------+-------------------------+
  | v | Occorrenze | pos dopo la sottrazione |
  +---+------------+-------------------------+
  | 0 | 1          | 7                       |
  | 1 | 2          | 5                       |
  | 2 | 3          | 2                       |
  | 3 | 4          | —                       |
  +---+------------+-------------------------+
A questo punto pos = 2 è minore di v+1 = 4, quindi restituiamo 3.

(aa 8)
;-> 3

(map aa (sequence 0 15))
;-> (0 1 1 2 2 2 3 3 3 3 4 4 4 4 4 5)

(= (map a (sequence 0 50)) (map aa (sequence 0 50)))
;-> true

(time (println (a 1e9)))
;-> 44720
;-> 0
(time (println (aa 1e9)))
;-> 44720
;-> 15.587


-----------------------
Prime embedded in prime
-----------------------

Generare la seguente sequenza:
Per ogni numero primo:
a) generare la lista delle permutazioni delle cifre
b) calcolare il numero di primi nella lista delle permutazioni

Esempio:
  primo = 719
  lista delle permutazioni = (719 179 971 791 197 917))
  numeri primi = 719 179 971 197
  output = 4

Sequenza OEIS A039998:
Primes embedded in prime(n).
  1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 1,
  2, 2, 3, 4, 2, 3, 2, 3, 3, 2, 4, 1, 3, 3, 3, 3, 4, 2, 2, 2, 4, 3, 1, 1,
  1, 1, 1, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 2, 3, 2, 3, 2, 2, 1, 3,
  2, 3, 4, 1, 3, 4, 2, 1, 4, 2, 1, 1, 2, 1, 1, 2, 2, 2, 2, 2, 1, 4, 1, 2,
  2, 2, 1, 1, 2, 1, 2, 2, 3, ...

(define (perm lst)
"Generate all permutations without repeating from a list of items"
  (local (i indici out)
    (setq indici (dup 0 (length lst)))
    (setq i 0)
    ; aggiungiamo la lista iniziale alla soluzione
    (setq out (list lst))
    (while (< i (length lst))
      (if (< (indici i) i)
          (begin
            (if (zero? (% i 2))
              (swap (lst 0) (lst i))
              (swap (lst (indici i)) (lst i)))
            (push lst out -1)
            (++ (indici i))
            (setq i 0))
          (begin
            (setf (indici i) 0)
            (++ i))))
    out))

(define (prime? num)
"Check if a number is prime"
   (if (< num 2) nil
       (= 1 (length (factor num)))))

(define (primes-to num)
"Generate all prime numbers less than or equal to a given number"
  (cond ((= num 1) '())
        ((= num 2) '(2))
        (true
          (let ((lst '(2)) (arr (array (+ num 1))))
            (for (x 3 num 2)
              (when (not (arr x))
                (push x lst -1)
                (for (y (* x x) num (* 2 x) (> y num))
                  (setf (arr y) true)))) lst))))

(define (int-list num)
"Convert an integer to a list of digits"
  (if (zero? num) '(0)
  (let (out '())
    (while (!= num 0)
      (push (% num 10) out)
      (setq num (/ num 10))) out)))

(define (list-int lst)
"Convert a list of digits to integer"
  (let (num 0)
    (dolist (el lst) (setq num (+ el (* num 10))))))

; Restituisce la sottolista che ha il valore minimo all'indice dato
(define (min-list lst idx)
  (let ( (min-el (lst 0)) (min-val (lst 0 idx)) )
    (dolist (el lst)
      (if (< (el idx) min-val)
          (setq min-el el min-val (el idx))))
    min-el))

; Restituisce la sottolista che ha il valore più massimo all'indice dato
(define (max-list lst idx)
  (let ( (max-el (lst 0)) (max-val (lst 0 idx)) )
    (dolist (el lst)
      (if (> (el idx) max-val)
          (setq max-el el max-val (el idx))))
    max-el))

; Genera una lista con elementi del tipo:
; (numero primo, numero di primi nelle sue permutazioni)
; (memorizza anche quali sono i primi di ogni permutazione)
(define (calc limite)
  (local (all primi lst cur permute num))
  (setq all '())
  (setq primi (primes-to limite))
  (dolist (p primi)
    (setq lst (int-list p))
    (setq cur '())
    (setq permute (perm lst))
    (dolist (el permute)
      (setq num (list-int el))
      (if (prime? num) (push num cur -1)))
    (push (unique cur) all -1))
  (map (fn(x) (list (x 0) (length x))) all))

; Genera una lista con elementi del tipo:
; (numero primo, numero di primi nelle sue permutazioni)
(define (calc1 limite)
  (local (out primi lst conta permute num)
    (setq out '())
    (setq primi (primes-to limite))
    (dolist (p primi)
      (setq lst (int-list p))
      (setq conta 0)
      (setq permute (unique (perm lst)))
      (dolist (el permute)
        (setq num (list-int el))
        (if (prime? num) (++ conta)))
      (push (list p conta) out -1))
  out))

Proviamo:

(calc1 50)
;-> ((2 1) (3 1) (5 1) (7 1) (11 1) (13 2) (17 2) (19 1) (23 1)
;->  (29 1) (31 2) (37 2) (41 1) (43 1) (47 1))

Generiamo la sequenza:
(map (fn(x) (first (rest x))) (calc1 500))
;-> (1 1 1 1 1 2 2 1 1 1 2 2 1 1 1 1 1 1 1 2 2 2 1 1
;->  2 2 3 4 2 3 2 3 3 2 4 1 3 3 3 3 4 2 2 2 4 3 1 1
;->  1 1 1 2 2 2 1 1 1 2 2 2 2 2 3 3 2 3 2 3 2 2 1 3
;->  2 3 4 1 3 4 2 1 4 2 1 1 2 1 1 2 2 2 2 2 1 4 1)

Calcoliamo il primo numero primo che ha il maggiore numero di primi nelle sue permutazioni (fino ad un dato limite):

(time (println (max-list (calc1 1e3) 1)))
;-> (107 4)
;-> 1.995
(time (println (max-list (calc1 1e4) 1)))
;-> (1237 11)
;-> 40.38
(time (println (max-list (calc1 1e5) 1)))
;-> (13789 39)
;-> 1550.592
(time (println (max-list (calc1 1e6) 1)))
;-> (107839 160)
;-> 100625.861


------------------------------------------
Numero di rotazioni per comporre un numero
------------------------------------------

Abbiamo una lista composta da cifre.
Il selettore contiene le cifre da 0 a 9 in ordine ed è circolare (cioè, lo 0 e il 9 sono adiacenti).
Inizialmente, l'indicatore punta sullo 0.
Per comporre in ordine ciascuna cifra della lista, si ruota l'indicatore finchè non punta alla cifra desiderata.
Ogni rotazione sposta l'indicatore su una cifra adiacente ed è possibile ruotare in entrambe le direzioni.
Non è necessaria alcuna rotazione se l'indicatore punta già sulla cifra da comporre.
Restituire il numero totale minimo di rotazioni necessarie per comporre tutte le cifre della lista.

(define (dist-min a b)
  (let (d (abs (- b a)))
    (min d (- 10 d))))

(dist-min 0 4)
;-> 4
(dist-min 1 8)
;-> 3
(dist-min 0 9)
;-> 1
(dist-min 3 3)
;-> 0

(define (moves lst)
  (push 0 lst) ; all'inizio l'indicatore punta a 0 
  (let (L (map dist-min (rest lst) (chop lst)))
    (list (apply + L) L)))

Proviamo:

(moves '(0 1 9 2 8 3 7 4 6 5))
;-> (25 (0 1 2 3 4 5 4 3 2 1))
(moves '(1 2 0 0 2 1 0 2 0 0))
;-> (12 (1 1 2 0 2 1 1 2 2 0))
(moves '(4 1 2))
;-> (8 (4 3 1))
(moves '(4 9))
;-> (9 (4 5))
(moves '(5 0))
;-> (10 (5 5))
(moves '(4 9 4 9 4 9 4 9))
;-> (39 (4 5 5 5 5 5 5 5))
(moves '(5 0 5 0 5 0 5 0))
;-> (40 (5 5 5 5 5 5 5 5))


-----------------------------------------------
Cani e gatti lungo una linea e lungo un cerchio
-----------------------------------------------

Disposizione lungo una linea
----------------------------
Ci sono m cani e n gatti seduti su m+n posti lungo una linea.
Se un cane e un gatto sono seduti l'uno accanto all'altro, possono scambiarsi di posto.
Data una configurazione iniziale fissata, determinare il numero di configurazioni raggiungibili tramite una sequenza di scambi.
Nota: le rotazioni e le riflessioni di una configurazione sono considerate distinte.

Se m cani e n gatti sono disposti in fila, vi sono binom(m+n,m) configurazioni possibili, poichè gli m cani occupano posizioni relative fisse tra loro e lo stesso vale per gli n gatti.
Il problema si riduce quindi a scegliere le m posizioni per i cani tra le m+n posizioni totali.
(Tutte queste configurazioni sono raggiungibili: spostando ripetutamente le cani verso sinistra tramite scambi, si arriva a una situazione in cui tutte le m cani si trovano alla sinistra di tutti gli n gatti e, dato che gli scambi sono reversibili, ciò dimostra la raggiungibilità).

Perchè non se ne possono ottenere di più.
Uno scambio avviene sempre tra un cane e un gatto, quindi due cani non si scavalcano mai, e lo stesso vale per due gatti. L'ordine relativo dei cani tra loro e quello dei gatti tra loro resta invariato. Una configurazione è allora determinata solo da quali m posti, tra gli m+n, sono occupati dai cani. Le configurazioni possibili sono al più binom(m+n,m), sia che gli animali dello stesso tipo siano distinguibili sia che non lo siano.

Perchè le raggiungono tutte.
Gli scambi sono reversibili, quindi basta mostrare che da qualsiasi configurazione si arriva a quella canonica 'tutti i cani a sinistra, tutti i gatti a destra'. Si ottiene con un bubble sort: finchè c'è un gatto immediatamente a sinistra di un cane, li si scambia. Ogni scambio elimina una 'inversione' (coppia gatto-cane con il gatto a sinistra), quindi il processo termina nella configurazione canonica. Da questa, invertendo i passi, si arriva a qualunque altra.

La nota su rotazioni e riflessioni non influisce sul conteggio, perchè la configurazione è già una sequenza ordinata di posti lungo una linea.


Disposizione lungo un cerchio
-----------------------------
In questo caso gli m cani e gli n gatti si trovano seduti su m+n posti lungo una cerchio.
Sul cerchio i cani possono ancora non scavalcarsi, ma ora l'ordine ciclico dei cani resta fisso, non quello lineare. Lo stesso vale per i gatti. Una configurazione è quindi descritta da tre dati:

1) l'insieme dei posti occupati dai cani: binom(m+n,m) scelte;
2) uno sfasamento a in Zm che dice quale cane sta nel primo posto-cane, leggendo da un punto di partenza fissato;
3) uno sfasamento b in Zn, analogo per i gatti.

Gli scambi che non attraversano il "taglio" tra il posto m+n e il posto 1 cambiano solo l'insieme dei posti. Uno scambio che attraversa il taglio sposta un cane dall'ultimo al primo posto-cane e un gatto in senso opposto. Questo cambia (a, b) in (a−1, b+1) oppure in (a+1, b−1).

Quindi la coppia (a, b) si muove solo lungo il sottogruppo di Z_m * Z_n generato da (1, −1), che ha ordine mcm(m, n).
Dentro ciascun valore di (a, b) tutti gli insiemi di posti sono raggiungibili con scambi lungo la linea.

  configurazioni raggiungibili = binom(m+n,m) * mcm(m,n)

Esempio:
Con m=1, n=2.
Con un cane D e due gatti c1, c2 ci sono 3·2 = 6 disposizioni totali, e la formula dà 3·mcm(1,2) = 6.
Da D c1 c2 si arriva a c1 D c2, poi a c1 c2 D, poi (scambiando i posti 3 e 1) a D c2 c1.
Tutte e 6 sono raggiungibili.

Se m = 0 o n = 0 non ci sono scambi possibili e la configurazione è una sola.


--------------------------
Quadrati e cubi geometrici
--------------------------

Un numero quadrato puo essere disposto come un quadrato:

Es. 4^2 = 16

  * * * *
  * * * *
  * * * *
  * * * *

Possiamo ottenere il quadrato di 4 sommando i pallini di ogni riga:

  4 + 4 + 4 + 4 = 16

Oppure sommando le diagonali:

  1 + 2 + 3 + 4 + 3 + 2 + 1 = 16

Infatti:

  Sum[x=1..n](x) + Sum[x=n-1,..1] = 2*Sum[x=1..n-1](x) + n = 
  = 2*(n-1)*n/2 + n n^n = (n-1)*n + n =
  = n^2

(define (quadrato n)
  (+ (apply + (sequence 1 n)) (apply + (sequence (- n 1) 1))))
  
(map quadrato (sequence 1 10))
;-> (2 4 9 16 25 36 49 64 81 100)

Possiamo scrivere una formula simile anche nel caso del cubo di un numero, considerando la disposizione geometrica di un cubo.

  n^3 = Sum[s=3..3n]C(s)

dove:

  C(s) = binom(s-1,2) - 3*binom(s-n-1,2) + 3*binom(s-2n-1,2) - binom(s-3n-1,2)

(define (binom num k)
"Calculate the binomial coefficient (n k) = n!/(k!*(n - k)!) (combinations of k elements without repetition from n elements)"
  (cond ((> k num) 0L)
        ((zero? k) 1L)
        ((< k 0) 0L)
        (true
          (let (r 1L)
            (for (d 1 k)
              (setq r (/ (* r num) d))
              (-- num))
          r))))

(define (cubo n show)
  (let (lst '())
    (for (s 3 (* 3 n))
      (push (+ (binom (- s 1) 2) (* -3 (binom (- s n 1) 2))
               (* 3 (binom (- s (* 2 n) 1) 2)) (* -1 (binom (- s (* 3 n) 1) 2)))
            lst -1))
    (if show (println lst))
    (apply + lst)))

(cubo 3 true)
;-> (1L 3L 6L 7L 6L 3L 1L)
;-> 27L

(map cubo (sequence 1 10))
;-> (1L 8L 27L 64L 125L 216L 343L 512L 729L 1000L)

I coefficienti (1,3,6,10,15,...) rappresentano il numero di pallini contenuti in ciascun piano diagonale del cubo, quando raggruppiamo i pallini in base alla somma delle loro tre coordinate.
Consideriamo i primi coefficienti di un cubo di lato 4:

Somma delle coordinate = 3
Un solo pallino: (1,1,1)
Coefficiente: 1

Somma delle coordinate = 4
Tre pallini: (2,1,1), (1,2,1), (1,1,2)
Coefficiente: 3

Somma delle coordinate = 5
Sei pallini: le permutazioni di (3,1,1) e (2,2,1)
Coefficiente: 6.

Vicino a un vertice del cubo, i piani diagonali contengono pochi pallini.
Man mano che ci avviciniamo al centro, i piani intercettano un numero crescente di punti della griglia.
Prima di incontrare i limiti del cubo, i coefficienti sono i numeri triangolari:
  1, 3, 6, 10, 15,...
e il termine k-esimo è:
  k(k+1)/2
Nel cubo di lato 4, tuttavia, la sequenza completa è:
  1,3,6,10,12,12,10,6,3,1
Perchè nel cubo di lato 4 le coordinate possono assumere soltanto i valori 1,2,3,4.
Quando la somma delle coordinate è 7, alcune delle 15 combinazioni che conteremmo senza limiti non sono più ammesse.
Vediamolo concretamente nel caso del 15:
Cerchiamo le terne di interi positivi tali che:
  x + y + z = 7
Senza limiti superiori, abbiamo:
  binom(6 2) = 15
Ma alcune terne contengono un valore maggiore di 4.
Le tre terne da escludere sono quelle che non appartengono al cubo:
 (5,1,1) (1,5,1) (1,1,5)
Non ci sono altre terne non ammesse: se una coordinata è almeno 5, le altre due devono essere entrambe 1 per ottenere somma 7.
Quindi:
  15 - 3 = 12
Le 12 terne ammesse sono tutte le permutazioni di queste forme:
- (1,2,4): 6 permutazioni;
- (1,3,3): 3 permutazioni;
- (2,2,3): 3 permutazioni.
In totale:
  6 + 3 + 3 = 12
Ecco perchè il coefficiente è 12 anzichè 15: tre punti del conteggio teorico si trovano fuori dal cubo.
I coefficienti raggiungono un massimo di 12, poi diminuiscono simmetricamente.

La differenza rispetto al quadrato è che nel quadrato le diagonali sono segmenti e i conteggi crescono di uno alla volta.
Nel cubo, invece, consideriamo piani diagonali e i conteggi iniziali sono numeri triangolari.


--------------------------------
Affermazioni di verità e falsità
--------------------------------

In un foglio troviamo le seguenti quattro affermazioni:

1) Almeno una di queste affermazioni è vera.
2) Almeno due di queste affermazioni sono vere.
3) Almeno due di queste affermazioni sono false.
4) Almeno una di queste affermazioni è falsa.

Ogni affermazione è vera oppure falsa.
Quante affermazioni false ci sono nel foglio?

Spiegazione 1
-------------
Notiamo che l'affermazione 4 deve essere vera, poichè risulterebbe contraddittoria se fosse falsa.
Analogamente, anche l'affermazione 1 deve essere vera: se fosse falsa, infatti, tutte le altre affermazioni dovrebbero essere false, il che creerebbe una contraddizione dato che l'affermazione 4 è vera.
Poichè sia la 1 che la 4 sono vere, anche l'affermazione 2 deve essere vera.
Di conseguenza, l'affermazione 3 è l'unica falsa.
Quindi esiste solo 1 affermazione falsa (la numero 3).

Spiegazione 2
-------------
Usiamo una variabile che rappresenta il numero di affermazioni vere.
Indichiamo con V il numero totale di affermazioni vere.
Poichè le affermazioni sono quattro, V può assumere soltanto i valori 0,1,2,3,4.

1) Analizziamo le quattro affermazioni
Affermazione 1: "Almeno una di queste affermazioni è vera".
Questa affermazione è vera se e solo se (V >= 1). Pertanto, se fosse falsa, avremmo V = 0.
Ma in tal caso sarebbe falsa anche la stessa affermazione 1, coerentemente con V = 0, mentre l'affermazione 4 sarebbe falsa soltanto se nessuna affermazione fosse falsa, il che è impossibile quando tutte sono false.
Più direttamente, se tutte fossero false, la 4 sarebbe falsa e direbbe che non esiste alcuna affermazione falsa: contraddizione.
Quindi l'affermazione 4 è necessariamente vera e, di conseguenza, almeno un'affermazione è vera: la 1 è vera.

Affermazione 2: "Almeno due di queste affermazioni sono vere".
Dato che le affermazioni 1 e 4 sono entrambe vere, esistono già almeno due affermazioni vere. Quindi anche la 2 è vera.

Affermazione 3: "Almeno due di queste affermazioni sono false".
Abbiamo stabilito che le affermazioni 1, 2 e 4 sono vere.
Rimane soltanto la 3, che non può essere vera: se lo fosse, tutte e quattro sarebbero vere, ma la 3 affermerebbe che almeno due sono false.
Pertanto, la 3 è falsa.

2) Verifica
  +--------------+--------+------------------------------------------- |
  | Affermazione | Valore | Motivo                                     |
  +--------------+--------+------------------------------------------- |
  | 1            | Vera   | Esistono affermazioni vere                 |
  | 2            | Vera   | Le affermazioni 1 e 4 sono vere            |
  | 3            | Falsa  | Non esistono almeno due affermazioni false |
  | 4            | Vera   | Esiste almeno un'affermazione falsa        |
  +--------------+--------+------------------------------------------- |
Il risultato è coerente con tutte e quattro le definizioni: ci sono tre affermazioni vere e una falsa.
Risposta: esattamente 1 affermazione falsa, la numero 3.

Spiegazione 3
-------------
Possiamo scriverei una simulazione che prova tutte le 2^4=16 possibili assegnazioni di vero e falso alle quattro affermazioni, contando quante sono coerenti con il significato delle frasi.

Algoritmo
- v conta le affermazioni dichiarate vere nell'assegnazione esaminata.
- a1 ... a4 calcolano i valori che le quattro frasi devono avere in base a quel conteggio.
- La condizione and verifica che i valori calcolati coincidano con quelli dell'assegnazione esaminata (b1 ... b4).
- Ogni soluzione valida viene salvata come una lista di coppie (numero-affermazione valore-booleano),
  per esempio ((1 true) (2 true) (3 nil) (4 true)).
La funzione restituisce quindi una lista di soluzioni coerenti, ciascuna delle quali specifica quali affermazioni sono vere e quali false.

(define (simula)
  (local (soluzioni n v a1 a2 a3 a4 b1 b2 b3 b4)
    (setq soluzioni '())
    (for (n 0 15)
      ; Conta le affermazioni assegnate come vere.
      (setq v 0)
      (for (i 0 3)
        (if (!= (& n (<< 1 i)) 0)
            (++ v)))
      ; Calcola i valori richiesti dal significato delle frasi.
      (setq a1 (>= v 1))
      (setq a2 (>= v 2))
      (setq a3 (>= (- 4 v) 2))
      (setq a4 (>= (- 4 v) 1))
      ; Estrae i valori dell'assegnazione esaminata.
      (setq b1 (!= (& n 1) 0))
      (setq b2 (!= (& n 2) 0))
      (setq b3 (!= (& n 4) 0))
      (setq b4 (!= (& n 8) 0))
      ; Accetta soltanto le assegnazioni coerenti.
      (if (and (= a1 b1)
               (= a2 b2)
               (= a3 b3)
               (= a4 b4))
          (push (list (list 1 b1)
                      (list 2 b2)
                      (list 3 b3)
                      (list 4 b4))
                soluzioni -1)))
    soluzioni))

(simula)
;-> (((1 true) (2 true) (3 nil) (4 true)))


---------------
Interi solitari
---------------

Un intero positivo N si dice 'solitario' se, per ogni coppia di interi non negativi a e b tali che a + b = N, almeno uno tra a e b contiene la cifra 1.

Esempi:
  N = 10
  1 + 9 --> true
  2 + 8 --> nil (2 e 8 non contengono la cifra 1)
  10 -> nil (non è solitario)

  N = 19
  1 + 18 --> true
  2 + 17 --> true
  3 + 16 --> true
  4 + 15 --> true
  5 + 14 --> true
  6 + 13 --> true
  7 + 12 --> true
  8 + 11 --> true
  9 + 10 --> true
  10 + 9 --> true
  11 + 8 --> true
  12 + 7 --> true
  13 + 6 --> true
  14 + 5 --> true
  15 + 4 --> true
  16 + 3 --> true
  17 + 2 --> true
  18 + 1 --> true
  19 + 0 --> true
  19 -> true (è solitario)

I numeri pari non possono essere solitari.
Supponiamo che x sia pari.
Scegliamo k tale che 2k = x e poniamo k1 = k e k2 = k.
Per ogni cifra uguale a 1 in k, sostituiamo tale cifra con 0 in k1 e con 2 in k2.
In tal modo si mantiene la relazione k1 + k2 = x, ma né k1 né k2 contengono più la cifra 1.
Di conseguenza, x non può essere solitario.

(define (solo? num)
  (and (odd? num)
    (let ((stop nil) (a 0) (b 0))
      (for (i 1 num 1 stop)
        (setq a i)
        (setq b (- num i))
        ;(println a { } b)
        (if-not (or (find "1" (string a)) (find "1" (string b)))
            (setq stop true)))
      ;(println (list a b))
      (not stop))))

Proviamo:

(solo? 10)
;-> nil
(solo? 19)
;-> true

(setq res3 (filter solo? (sequence 1 1e3)))
;-> (1 19 21 199 201 219 221)
(length res3)
;-> 7
(setq res4 (filter solo? (sequence 1 1e4)))
;-> (1 19 21 199 201 219 221 1999 2001 2019 2021 2199 2201 2219 2221)
(length res4)
;-> 15
(time (setq res5 (filter solo? (sequence 0 1e5))))
;-> 68659.801
(length res5)
;-> 31

Il numero di solitari fino a 10^k vale: 2^k - 1

Esiste una relazione tra i numeri della serie?
Cioè possiamo costruire la serie con un algoritmo piu veloce?
Vediamo se esiste un pattern nei numeri.
Prendiamo i solitari a k cifre e sottraiamo il più piccolo:
1 cifra: 1
2 cifre: 19 + (0, 2)
3 cifre: 199 + (0, 2, 20, 22)
4 cifre: 1999 + (0, 2, 20, 22, 200, 202, 220, 222)
Gli addendi sono tutte le somme dei sottoinsiemi di (2, 20, 200, ...).
Quindi ogni solitario ha la forma:
  N = 2·B − 1, dove B è un numero scritto solo con le cifre 0 e 1 (e B > 0).
Per esempio:
  B = 1, 10, 11, 100, 101, 110, 111 dà 1, 19, 21, 199, 201, 219, 221.
Quindi:
  "N è solitario se e solo se N è dispari e (N+1)/2 contiene solo cifre 0 e 1"
Questo spiega anche il conteggio:
i numeri 0/1 con al massimo k cifre (escluso lo zero) sono 2^k − 1.

(define (solo2? n)
  (and (odd? n)
       (not (find "[2-9]" (string (/ (+ n 1) 2)) 0))))

Proviamo:

(solo2? 10)
;-> nil
(solo2? 19)
;-> true

(= (filter solo? (sequence 0 1e4)) (filter solo2? (sequence 0 1e4)))
;-> true

(time (setq r (filter solo2? (sequence 1 1e5))))
;-> 60.168
(length r)
;-> 31

(filter solo2? (sequence 1 1e5))
;-> (1 19 21 199 201 219 221 1999 2001 2019 2021 2199 2201 2219 2221 19999
;->  20001 20019 20021 20199 20201 20219 20221 21999 22001 22019 22021 22199
;->  22201 22219 22221)

Questa sequenza non esiste in OEIS (ottobre 2026).


------------------------
Crittografia a frequenza
------------------------

Metodo di crittografia basato sulla frequenza delle lettere
La stringa dda codificare è composta solo da lettere minuscole e spazi.

; CODIFICA
; stringa da crittografare (codificare)
(setq str "domani andremo al mare e faremo il bagno")
; stringa trasformata in lista di caratteri
(setq lst (explode str))
; caratteri unici della stringa
(setq unici (unique lst))
; numero di caratteri unici
(setq num-chars (length unici))
; frequenza dei caratteri unici
(setq freq (count unici lst))
; lista con coppie (frequenza carattere)
; ordinata per frequenza crescente e caratteri crescenti
(setq table (sort (map list freq unici)))
; alfabeto delle minuscole + spazio
(setq lower "abcdefghijklmnopqrstuvwxyz ")
; estrazione dei caratteri necessari dall'alfabeto 
; (tanti quanti sono i caratteri unici della stringa) 
(setq alfa (slice (explode lower) 0 num-chars))
; creazione tabella di lookup:
; (carattere-stringa carattere-alfabeto)
(setq link (map list (map last table) alfa))
; creazione della stringa di codifica
; (sostituisce ogni carattere della stringa
;  con il relativo carattere dell'alfabeto)
(setq encode "")
(dolist (ch lst) (extend encode (lookup ch link)))
;-> "dkjlgemlgdhijkmlfmjlhimimblhijkmefmalcgk"

; DECODIFICA
; ; creazione tabella di lookup:
; (carattere-alfabeto carattere-stringa)
(setq knil (map (fn(x) (list (x 1) (x 0))) link))
; creazione della stringa di codifica
; (sostituisce ogni carattere della stringa codificata 'encode'
;  con il relativo carattere dell'alfabeto)
(setq decode "")
(dolist (ch (explode encode))
 (extend decode (lookup ch knil)))
;-> "domani andremo al mare e faremo il bagno"

Questo metodo è facilmente decifrabile utilizzando l'analisi delle frequenze.


-------------------------------
Forward and backward difference
-------------------------------

Forward difference
------------------

delta_A(n) = A(n+1) - A(n)
delta(k)_A(n) = delta(k-1)_A(n+1) - delta(k-1)_A(n)

(define (forward-diff lst)
    (until (or (apply = lst) (= (length lst) 1))
      (println lst)
      (setq lst (map - (rest lst) (chop lst))))
    lst)

(forward-diff (map (fn(x) (* x x)) (sequence 1 10)))
;-> (1 4 9 16 25 36 49 64 81 100)
;-> (3 5 7 9 11 13 15 17 19)
;-> (2 2 2 2 2 2 2 2)

(forward-diff '(10 18 -12 4 8 -3 -5 67 9 14))
;-> (10 18 -12 4 8 -3 -5 67 9 14)
;-> (8 -30 16 4 -11 -2 72 -58 5)
;-> (-38 46 -12 -15 9 74 -130 63)
;-> (84 -58 -3 24 65 -204 193)
;-> (-142 55 27 41 -269 397)
;-> (197 -28 14 -310 666)
;-> (-225 42 -324 976)
;-> (267 -366 1300)
;-> (-633 1666)
;-> (2299)

Backward difference
-------------------

delta_A(n) = A(n) - A(n+1)
delta(k)_A(n) = delta(k-1)_A(n) - delta(k-1)_A(n+1)

(define (backward-diff lst)
    (until (or (apply = lst) (= (length lst) 1))
      (println lst)
      (setq lst (map - (chop lst) (rest lst))))
    lst)

(backward-diff (map (fn(x) (* x x)) (sequence 1 10)))
;-> (1 4 9 16 25 36 49 64 81 100)
;-> (-3 -5 -7 -9 -11 -13 -15 -17 -19)
;-> (2 2 2 2 2 2 2 2)
(backward-diff '(10 18 -12 4 8 -3 -5 67 9 14))
;-> (10 18 -12 4 8 -3 -5 67 9 14)
;-> (-8 30 -16 -4 11 2 -72 58 -5)
;-> (-38 46 -12 -15 9 74 -130 63)
;-> (-84 58 3 -24 -65 204 -193)
;-> (-142 55 27 41 -269 397)
;-> (-197 28 -14 310 -666)
;-> (-225 42 -324 976)
;-> (-267 366 -1300)
;-> (-633 1666)
;-> (-2299)


------------------
Selezione booleana
------------------

Abbiamo due liste di lunghezza uguale.
La prima lista è formata da elementi qualsiasi.
L'altra lista è composta solo da valori 1 e 0.
Dobbiamo selezionare dalla prima lista tutti gli elementi in cui il relativo indice vale 1 nell'altra lista.
In altre parole la seconda lista funge da 'maschera' per selezionare gli elementi della prima lista.
Esempio:
  L1 = (1 8 5 6 2 5 4)
  L2 = (0 1 0 1 1 1 0)
  output = (8 6 2 5)

(define (select-mask lst1 lst2)
  (select lst1 (index (fn(x) (= x 1)) lst2)))

(select-mask '(1 8 5 6 2 5 4) '(0 1 0 1 1 1 0))
;-> (8 6 2 5)


------------------------------
Sequenze Take/Skip e Skip/Take
------------------------------

Costruire le seguenti due sequenze:

1) Take/Skip
------------
  Partire da 1,
  tenere 1,
  saltare i successivi 2, tenere i successivi 2,
  saltare i successivi 3, tenere i successivi 3,
  ... e così via.

Sequenza OEIS A064801:
Take 1, skip 2, take 2, skip 3, take 3, etc.
  1, 4, 5, 9, 10, 11, 16, 17, 18, 19, 25, 26, 27, 28, 29, 36, 37, 38, 39, 40,
  41, 49, 50, 51, 52, 53, 54, 55, 64, 65, 66, 67, 68, 69, 70, 71, 81, 82, 83,
  84, 85, 86, 87, 88, 89, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109,
  121, 122, 123, 124, 125, 126, 127, 128, ...

(define (ts limite)
  (setq out '(1))
  (setq step 2)
  (setq num 1)
  (while (< step (+ limite 1))
    ; skip step numeri
    (++ num step)
    ; take step numeri
    (extend out (sequence (+ num 1) (++ num step)))
    ;(++ num step)
    (++ step))
  out)

(ts 11)
;-> (1 4 5 9 10 11 16 17 18 19 25 26 27 28 29 36 37 38 39 40
;->  41 49 50 51 52 53 54 55 64 65 66 67 68 69 70 71 81 82 83
;->  84 85 86 87 88 89 100 101 102 103 104 105 106 107 108 109
;->  121 122 123 124 125 126 127 128 129 130 131)

2) Skip/Take
------------
  Partire da 1,
  saltare 1,
  tenere i successivi 2, saltare i successivi 2,
  tenere i successivi 3, saltare i successivi 3,
  ... e così via.

Sequenza OEIS A004202:
Skip 1, take 1, skip 2, take 2, skip 3, take 3, etc.
  2, 5, 6, 10, 11, 12, 17, 18, 19, 20, 26, 27, 28, 29, 30, 37, 38, 39, 40, 41,
  42, 50, 51, 52, 53, 54, 55, 56, 65, 66, 67, 68, 69, 70, 71, 72, 82, 83, 84,
  85, 86, 87, 88, 89, 90, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110,
  122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, ...

(define (st limite)
  (setq out '(2))
  (setq step 2)
  (setq num 2)
  (while (< step (+ limite 1))
    ; skip step numeri
    (++ num step)
    ; take step numeri
    (extend out (sequence (+ num 1) (++ num step)))
    ;(++ num step)
    (++ step))
  out)

(st 11)
;-> (2 5 6 10 11 12 17 18 19 20 26 27 28 29 30 37 38 39 40 41
;->  42 50 51 52 53 54 55 56 65 66 67 68 69 70 71 72 82 83 84
;->  85 86 87 88 89 90 101 102 103 104 105 106 107 108 109 110
;->  122 123 124 125 126 127 128 129 130 131 132)


-----------------------------------
Numero di primi minori o uguali a N
-----------------------------------

Sequenza OEIS A000720:
pi(n), the number of primes <= n. Sometimes called PrimePi(n) to distinguish it from the number 3.14159...
  0, 1, 2, 2, 3, 3, 4, 4, 4, 4, 5, 5, 6, 6, 6, 6, 7, 7, 8, 8, 8, 8, 9, 9, 9,
  9, 9, 9, 10, 10, 11, 11, 11, 11, 11, 11, 12, 12, 12, 12, 13, 13, 14, 14,
  14, 14, 15, 15, 15, 15, 15, 15, 16, 16, 16, 16, 16, 16, 17, 17, 18, 18,
  18, 18, 18, 18, 19, 19, 19, 19, 20, 20, 21, 21, 21, 21, 21, 21, ...


Metodo 1
--------
Calcoliamo tutti i primi fino a N
Ciclo per ogni primo
  Inseriamo in output il valore del numero di primi fino a (p - 1)
  Aggiorniamo il numero-di primi

(define (primes-to num)
"Generate all prime numbers less than or equal to a given number"
  (cond ((= num 1) '())
        ((= num 2) '(2))
        (true
          (let ((lst '(2)) (arr (array (+ num 1))))
            (for (x 3 num 2)
              (when (not (arr x))
                (push x lst -1)
                (for (y (* x x) num (* 2 x) (> y num))
                  (setf (arr y) true)))) lst))))

(define (seq N)
  (local (out primi prev-primo num-primi)
    (setq out '())
    (setq primi (primes-to N))
    (setq prev-primo 1)
    (setq num-primi 0)
    (dolist (p primi)
      ;(println prev-primo { } p { } num-primi)
      (for (k prev-primo (- p 1))
        (push num-primi out -1))
      (++ num-primi)
      (setq prev-primo p))
    out))

Proviamo:

(seq 80)
;-> (0 1 2 2 3 3 4 4 4 4 5 5 6 6 6 6 7 7 8 8 8 8 9 9 9
;->  9 9 9 10 10 11 11 11 11 11 11 12 12 12 12 13 13 14 14
;->  14 14 15 15 15 15 15 15 16 16 16 16 16 16 17 17 18 18
;->  18 18 18 18 19 19 19 19 20 20 21 21 21 21 21 21)

Metodo 2
--------
Il fattoriale di n è divisibile per tutti gli interi da 1 a n (in particolare, per i numeri primi p <= n) e per nessun altro numero primo q > n, dato che non può essere espresso come prodotto di numeri più piccoli.
Quindi, la scomposizione in fattori primi di n! contiene tutti i primi minori p uguali a n.
Poi bisogna prendere solo i primi univoci della scomposizione.

In newLISP possiamo arrivare fino a N=20, infatti:
  (fact-i 21) > Int64 (2^64 - 1)
e 'factor' non supporta i big integer.

(define (fact-i num)
"Calculate the factorial of an integer number"
  (if (zero? num)
      1
      (let (out 1L)
        (for (x 1L num)
          (setq out (* out x))))))

(define (primi N)
  (if (= N 1) 0
    (length (unique (factor (fact-i N))))))

(map primi (sequence 1 20))
;-> (0 1 2 2 3 3 4 4 4 4 5 5 6 6 6 6 7 7 8 8)


------------------------
Memoria dei numeri primi
------------------------

La memoria di un numero primo è: il numero di primi distinti (precedenti) contenuti come sottostringhe in prime(n).

Sequenza OEIS A079066:
"Memory" of prime(n): the number of distinct (previous) primes contained as substrings in prime(n).
  0, 0, 0, 0, 0, 1, 1, 0, 2, 1, 1, 2, 0, 1, 1, 2, 1, 0, 1, 1, 2, 1, 1, 0, 1,
  0, 1, 1, 0, 3, 2, 3, 4, 2, 0, 1, 2, 1, 2, 4, 3, 0, 1, 2, 3, 1, 2, 3, 2, 2,
  3, 3, 2, 2, 3, 2, 1, 3, 2, 1, 3, 3, 2, 3, 3, 4, 2, 3, 3, 1, 3, 3, 3, 4, 4,
  2, 2, 3, 0, 0, 2, 1, 3, 2, 2, 2, 0, 2, 1, 1, 2, 3, 1, 0, 0, 2, 1, 2, 4, 2,
  3, 2, 2, 1, 3, ...
(slice primi 0 30)

(define (primes-to num)
"Generate all prime numbers less than or equal to a given number"
  (cond ((= num 1) '())
        ((= num 2) '(2))
        (true
          (let ((lst '(2)) (arr (array (+ num 1))))
            (for (x 3 num 2)
              (when (not (arr x))
                (push x lst -1)
                (for (y (* x x) num (* 2 x) (> y num))
                  (setf (arr y) true)))) lst))))

(define (slice-all obj)
"Generate all the slice of a list or a string"
  (let ( (out '()) (len (length obj)) )
    (for (i 0 (- len 1))
      (for (j 1 (- len i))
        (push (slice obj i j) out -1)))
    out))

(define (prime? num)
"Check if a number is prime"
   (if (< num 2) nil
       (= 1 (length (factor num)))))

(define (memory limite)
  (local (out primi nums conta)
    (setq out '())
    (setq primi (primes-to limite))
    (dolist (p primi)
      ; crea una lista con tutti i numeri unici delle sottostringhe di p
      (setq nums (unique (map (fn(x) (int x 0 10)) (slice-all (string p)))))
      (setq conta -1) ; p non viene contato come primo
      (dolist (k nums)
        (if (prime? k) (++ conta)))
      (push conta out -1))
    out))

(memory 1e3)
;-> (0 0 0 0 0 1 1 0 2 1 1 2 0 1 1 2 1 0 1 1 2 1 1 0 1
;->  0 1 1 0 3 2 3 4 2 0 1 2 1 2 4 3 0 1 2 3 1 2 3 2 2
;->  3 3 2 2 3 2 1 3 2 1 3 3 2 3 3 4 2 3 3 1 3 3 3 4 4
;->  2 2 3 0 0 2 1 3 2 2 2 0 2 1 1 2 3 1 0 0 2 1 2 4 2
;->  3 2 2 1 3 2 2 3 2 0 1 3 3 2 2 1 2 2 3 2 1 4 2 2 0
;->  1 1 3 2 3 3 3 2 2 2 1 3 1 3 0 1 1 3 2 2 2 3 2 2 1
;->  1 0 2 1 1 1 1 2 3 1 2 3 2 3 2 2 0 2)

Adesso calcoliamo la sequenza dei numeri primi più piccoli che hanno memoria n.
Esempio:
113 è il più piccolo numero primo con memoria = 3.
I numeri primi più piccoli 3, 11 e 13 sono sottostringhe di 113.
Pertanto, a(3) = 113.

Sequenza OEIS A079397:
Smallest prime with memory = n.
  2, 13, 23, 113, 137, 1237, 1733, 1373, 12373, 11317, 23719, 111317,
  113171, 211373, 1131379, 1113173, 1317971, 2313797, 11131733, 11373379,
  23931379, 113193797, 52313797, 129733313, 113733797, 523137971, 1113179719,
  1317971939, ...

(define (trim-trailing value lst)
"Removes all final occurrences of an element in a list"
  (let (rev (reverse lst))
    (reverse (slice rev (find value rev !=)))))

(define (memory-first limite)
  (local (out primi mem nums conta)
    (setq out '())
    (setq primi (primes-to limite))
    (setq mem (array 100 '(0)))
    (dolist (p primi)
      ; crea una lista con tutti i numeri unici delle sottostringhe di p
      (setq nums (unique (map (fn(x) (int x 0 10)) (slice-all (string p)))))
      (setq conta -1) ; p non viene contato come primo
      (dolist (k nums)
        (if (prime? k) (++ conta)))
      (if (zero? (mem conta)) (setf (mem conta) p)))
    (trim-trailing 0 (array-list mem))))

(time (println (memory-first 1e7)))
;-> (2 13 23 113 137 1237 1733 1373 12373 11317 23719 111317
;->  113171 211373 1131379 1113173 1317971 2313797)
;-> 22111.132

(time (println (memory-first 1e8)))
;-> (2 13 23 113 137 1237 1733 1373 12373 11317 23719 111317
;->  113171 211373 1131379 1113173 1317971 2313797 11131733 11373379
;->  23931379 0 52313797)
;-> 341408.188


-------------
Moneta spessa
-------------

Quanto deve essere spessa una moneta per avere le stesse probabilità di Testa, Croce o Bordo (moneta in verticale) quando viene lanciata?

Murray e Teare, modellando urto e attrito, trovano che per una moneta da 5 centesimi di dollaro americano (rapporto spessore/diametro ~= 0.1) la probabilità del Bordo è circa 1/6000.

Se si pensa alla moneta come a un cilindro e si chiede quale frazione della superficie di una sfera circoscritta sia "coperta" dalle direzioni che portano a ciascuna faccia, le tre probabilità sono uguali quando lo spessore vale

  h = d/(sqrt(2) ~= 0.707*d

dove d è il diametro. 
Il ragionamento: la sfera circoscritta ha raggio R = sqrt(r^2 + h^2/4).
La fascia equatoriale che corrisponde al bordo ha un'estensione angolare che dipende da h/d.
Imponendo che occupi 1/3 dell'area totale (cioè altezza della fascia = 2*R/3) si ottiene la relazione sopra.

Questa è un'approssimazione, perchè una moneta reale non ha urti perfettamente anelastici né rotazione isotropa, quindi la soglia cambia.
Infatti con il rimbalzo e la dissipazione di energia reali, il bordo diventa meno probabile del modello puro, quindi serve una moneta ancora un pò più spessa per arrivare a 1/3.


-----------------
Bersaglio colpito
-----------------

Ci sono due tiratori: A e B
Il tiratore A colpisce il bersaglio il 75% delle volte.
Il tiratore B colpisce il bersaglio il 25% delle volte.
Entrambi sparano simultaneamente al bersaglio.
Un proiettile va a segno.
Qual è la probabilità che provenga da A?

Soluzione
---------
Si potrebbe pensare che, poiché A è un tiratore tre volte più abile di B, vi sia una probabilità tre volte maggiore che sia stato lui a colpire il bersaglio (con una probabilità del 75%).
Tuttavia, qui entrano in gioco due eventi: colpire e mancare il bersaglio.
La probabilità che A colpisca e B manchi il bersaglio vale:
  P(AB) = 3/4 * 3/4 = 9/16
La probabilità che B colpisca e A manchi il bersaglio vale:
  P(BA) = 1/4 * 1/4 = 1/16.
Quindi la probabilità che il proiettile andato a segno sia quello di A vale:
  P(A) = 9 / (9+1) = 0.9 = 90%
Quindi la probabilità che il proiettile andato a segno sia quello di B vale:  
  P(B) = 1 / (9+1) = 0.1 = 10%

Quando entrambi colpiscono il bersaglio non conta come prova valida.

; Simulazione del processo
(define (bullet iter)
  (local (A B k sparoA sparoB)
    (setq A 0)
    (setq B 0)
    (setq k 0)
    (while (< k iter)
      (setq sparoA (if (> 0.75 (random)) 1 0)) ; A bullet
      (setq sparoB (if (> 0.25 (random)) 1 0)) ; B bullet
      (cond ((and (= sparoA 1) (= sparoB 1)) nil) ; Two bullet hits (nil)
            ((and (= sparoA 1) (= sparoB 0)) (++ A) (++ k))   ; A hits
            ((and (= sparoA 0) (= sparoB 1)) (++ B) (++ k)))) ; B hits
    (list (div A iter) (div B iter))))

(seed (time-of-day) true)
(time (println (bullet 1e7)))
;-> (0.9000083 0.0999917)
;-> 5328.831


---------------------------------------------
Divisioni intere di numeri con tutte le cifre
---------------------------------------------

Trovare tutte le coppie di numeri N,M che hanno le seguenti proprietà:
1) N e M hanno 5 cifre ognuno
2) l'unione delle cifre di N e M danno le 10 cifre (0..9)
(in altre parole: le cifre di N sono tutte diverse, le cifre di M sono tutte diverse, N e M non hanno cifre in comune)
3) N / M = numero intero che vale 2 o 3 o 4 o 5 o 6 o 7 o 8 o 9

(define (perm lst)
"Generate all permutations without repeating from a list of items"
  (local (i indici out)
    (setq indici (dup 0 (length lst)))
    (setq i 0)
    ; aggiungiamo la lista iniziale alla soluzione
    (setq out (list lst))
    (while (< i (length lst))
      (if (< (indici i) i)
          (begin
            (if (zero? (% i 2))
              (swap (lst 0) (lst i))
              (swap (lst (indici i)) (lst i)))
            (push lst out -1)
            (++ (indici i))
            (setq i 0))
          (begin
            (setf (indici i) 0)
            (++ i))))
    out))

(define (findNM)
  (local (out vec cifre permute N M idx)
    (setq out '())
    ; vettore di liste
    (setq vec (array 10 '(())))
    ; lista delle cifre
    (setq cifre '(0 1 2 3 4 5 6 7 8 9))
    ; calcola tutte le permutazioni delle 10 cifre
    (setq permute (perm (sequence 0 9)))
    ; ciclo per ogni permutazione
    (dolist (el permute)
      ; primo numero
      (setq N (int (join (map string (slice el 0 5))) 0 10))
      ; secondo numero
      (setq M (int (join (map string (slice el 5))) 0 10))
      ; controllo delle cifre (5 per ogni numero)
      (when (and (= (length N) 5) (= (length M) 5))
        ; Ciclo che controlla se N/M è un intero (2..9)
        (for (num 9 2 -1)
          (setq idx (find (div N M) cifre))
          ; se la divisione N/M produce un intero,
          ; allora questo intero si trova nella lista delle cifre
          ; quindi aggiungiamo (N M) alla lista contenuta in 'vec[intero]'
          (if idx (setf (vec idx) (push (list N M) (vec idx))))
        )))
    ; crea la lista di output:
    ; (num1 (N1 M1) (N2 M2) ...) (num2 (N1 M1) (N2 M2) ...) ...
    (for (num 9 2 -1)
      (if (null? (vec num))
        ; il 'num' corrente non ha alcuna divisione valida
        (push (list num '()) out -1)
        ; else
        (push (list num (unique (sort (vec num)))) out -1)))
    out))

(findNM)
;-> ((9 ((95742 10638) (95823 10647) (97524 10836)))
;->  (8 ((83672 10459) (83752 10469) (84296 10537) (84632 10579) (84736 10592)
;->      (85392 10674) (85432 10679) (85936 10742) (86352 10794) (87456 10932)
;->      (87536 10942) (87624 10953) (87632 10954) (96584 12073) (98456 12307)
;->      (98760 12345)))
;->  (7 ((98532 14076)))
;->  (6 ())
;->  (5 ((67290 13458) (67920 13584) (69270 13854) (72690 14538) (72930 14586)
;->      (73290 14658) (76920 15384) (79230 15846) (79320 15864) (92670 18534)
;->      (92730 18546) (93270 18654)))
;->  (4 ((60948 15237) (68940 17235) (69408 17352) (81576 20394) (81756 20439)
;->      (86940 21735) (94068 23517) (94860 23715)))
;->  (3 ((50382 16794) (53082 17694) (61749 20583) (69174 23058) (91746 30582)
;->      (96174 32058)))
;->  (2 ((26970 13485) (27096 13548) (27690 13845) (29076 14538) (29370 14685)
;->      (29670 14835) (29706 14853) (29730 14865) (30972 15486) (32970 16485)
;->      (37092 18546) (37290 18645) (41358 20679) (41538 20769) (41586 20793)
;->      (46158 23079) (53418 26709) (53814 26907) (54138 27069) (54186 27093)
;->      (54618 27309) (58134 29067) (58146 29073) (58614 29307) (61458 30729)
;->      (61584 30792) (61854 30927) (62970 31485) (64158 32079) (65418 32709)
;->      (65814 32907) (69702 34851) (70296 35148) (70962 35481) (76290 38145)
;->      (76902 38451) (90276 45138) (90372 45186) (90762 45381) (92370 46185)
;->      (93702 46851) (96270 48135) (96702 48351) (97026 48513) (97032 48516)
;->      (97062 48531) (97230 48615) (97302 48651))))
 
(time (findNM))
;-> 21736.829


----------------
Problemi storici
----------------

Problema 1
----------
Due fratelli avevano insieme 40 soldi e se li divisero.
Il primo con 20 soldi compera delle uova ad 1 soldo l'uno e le vende a 2 soldi.
Il secondo compra delle uova a 2 soldi l'uno e li rivende a 1 soldo.
Poi rimettono insieme i loro soldi. Hanno guadagnato?
Risposta: Guadagnarono 10 soldi.
"General Trattato di numeri et misure" di Tartaglia (nato a Brescia nel 1506, morto a Venezia nel 1557).

Problema 2
----------
Due viaggiatori, uno dei quali ha 5 pani e l'altro 7 pani, ne incontrano un terzo affamato, che li invita a dividere
se con lui la loro provvista.
I tre viaggiatori mangiano assieme ed il terzo sopraggiunto, accomiatandosi dalla compagnia, lascia come retribuzione di quanto è stato a lui ceduto, 12 monete.
Come dovranno essere divise le monete fra i due compagni?
Risposta: Le monete si dovranno ripartire in parti proporzionali ai numeri 1 e 3.
"Liber Abaci" di Leonardo Pisano (Fibonacci), filio Bonacii.

Problema 3
----------
Le tre Grazie, che portano ognuna lo stesso numero di pomi, incontrano le nove Muse, e con loro dividono i pomi, sicché tutte hanno lo stesso numero di pomi.
Quanti erano i pomi?
Risposta: 12 o un suo multiplo.
Dall' "Antologia greca", Metrodoro di Bisanzio (VI secolo d.C.)

Problema 4
----------
Le nove Muse, che portano ognuna lo stesso numero di corone, incontrano le tre Grazie, e con loro dividono le corone, sicché tutte hanno lo stesso numero di corone.
Quante erano le corone?
Risposta: Un multiplo di 9 e di 12, cioè di 36.
Dall' "Antologia greca", Metrodoro di Bisanzio (VI secolo d.C.)

Problema 5
----------
Una contadina porta delle uova al mercato.
Sa che contandole a 2 a 2 ne avanzava 1, contandole a 3 a 3 ne avanzava 1, a 4 a 4 ne avanzava 1, a 5 a 5 ne avanzava 1,
a 6 a 6 ne avanzava 1 e contandole a 7 a 7 aveva un numero esatto.
Quante uova?
Risposta: 301, ovvero 301 più un multiplo di 420. Cosi
"Liber Abaci" di Leonardo Pisano (Fibonacci), filio Bonacii.

Problema 6
----------
Due persone hanno una botte con 8 litri di vino e due botti vuote capaci di 5 e 3 litri.
Vogliono dividere gli 8 litri in parti eguali.
Risposta:
Nelle tre botti, capaci di litri: 8 5 3
Sonvi all'inizio litri di vino    8 O O
Verso il 1° nel 3°:      ho litri 5 O 3
Verso il 3° nel 2°:               5 3 O
Verso il 1° nel 3°:               2 3 3
Verso il 3° nel 2°:               2 5 1
Verso il 2° nel lO:               7 O 1
Verso il 3° nel 2°:               7 1 O
Verso il 1° nel 3°:               4 1 3
Verso il 3° nel 2°:               4 4 O
"General Trattato di numeri et misure" di TARTAGLIA.

Problema 7
----------
Un topo generò 7 topi, ognuno di questi altri 7 topi, ognuno di questi altri 7, e ognuno di questi altri 7.
Quanti topi in tutto?
Risposta: 1 + 7 + 72 + 73 + 74 = 2801.
Papiro egiziano di AHMES (4000 anni fa).

Problema 8
----------
Pensa un numero, moltiplica per 2, aggiungi 5, moltiplica per 5, aggiungi 1O, e moltiplica per 1O, e dimmi il risultato.
Se da questo sottraggo 350, e divido per 100, ho il numero pensato.
Se esso è n:
  (((n * 2 + 5) * 5 + 1O) * 1O - 350 ) / 100 = n.
LEONARDO, "de divinationibus".

Problema 9
----------
In un cortile sonvi galline e conigli, in tutto 40 teste e 100 gambe.
Quante galline e quanti conigli?
Leonardo risolve problemi simili colla regola araba della doppia falsa posizione: "Elchataim quidem arabice, latine
duarum falsarum positionum regula interpretatur, per quam fere omnium quaestionum solutio invenitur".
Poniamo 0 conigli, le galline sono 40, le gambe 80, mancano 20 per arrivare a 100.
Aumento di 1 il numero dei conigli: il numero delle galline diminuisce di 1, e le gambe aumentano di 4 - 2 = 2.
Divido 20 per 2, ottengo 10, dunque 10 sono i conigli, e 30 le galline.

Problema 10
-----------
Avendosi 15 pedine (o carte) bianche, e 15 nere, disporle in circolo, in modo tale che contandole da un punto determinato, e levando ogni nona pedina, si tolgano tutte le pedine nere.
Tartaglia da la soluzione indicata colla frase:
  Populemn virgam mater regina tenebat.
Le vocali a, e, i, o, u valgono 1,2,3,4,5 e le consonanti non contano.
Quella frase indica la successione dei numeri 4, 5, 2, 1, 3, 1, 1, 2, 2, 3, 1, 2, 2, 1.
Disponendo 4 bianche, 5 nere, 2 bianche, ecc., si avrà la soluzione richiesta.
"General Trattato di numeri et misure" di Tartaglia


------------------------
Stesso numero di capelli
------------------------

È vero che a Tokio vi sono sempre due o più persone che hanno esattamente lo stesso numero di capelli?

Si stima che la superficie del capo umano portante capelli è di 775 cmq e che ogni cmq contiene al massimo 165 capelli.
Quindi il massimo numero di capelli che può avere una persona è 775 x 165 = 123875.
Per il principio della piccionaia (un posto, un piccione), possiamo affermare che ogni città che ha più di 150000 abitanti (per eccesso rispetto a 123875), esistono almeno due persone con lo stesso numero di capelli.


--------------
Numeri sferici
--------------

I numeri sferici sono quelli i cui quadrati trerminano con le stesse cifre.
Questi numeri vengono chiamati anche automorfici o curiosi.

Esempi:
  5 -> 5^2 = 25
  6 -> 6^2 = 36

Sequenza OEIS A003226:
Automorphic numbers: m^2 ends with m.
  0, 1, 5, 6, 25, 76, 376, 625, 9376, 90625, 109376, 890625, 2890625, 7109376,
  12890625, 87109376, 212890625, 787109376, 1787109376, 8212890625,
  18212890625, 81787109376, 918212890625, 9918212890625, 40081787109376,
  59918212890625, 259918212890625, 740081787109376, ...

(define (sferico? num)
  (ends-with (string (* num num)) (string num)))

(time (println (filter sferico? (sequence 1 1e6))))
;-> (1 5 6 25 76 376 625 9376 90625 109376 890625)
;-> 1040.196


-----------------------
Divisione delle risorse
-----------------------

Nel libro L'uomo che sapeva contare (edito in Italia da Salani), il problema si trova nel Capitolo 4, intitolato "Pane e pensiero".
I protagonisti sono il narratore (il bagdadì Hank Tade-Maià, che ha 3 pani), il protagonista Beremiz Samir ("l'Uomo che Contava", che ha 5 pani) e lo sceicco Salem Nasair, un ricco mercante soccorso nel deserto dopo essere stato derubato dai predoni.

1. L'incontro nel deserto e l'accordo
Dopo essere stato derubato nel deserto, lo sceicco Salem Nasair chiede del cibo ai due viandanti, i quali condividono con lui le proprie provviste (3 pagnotte il narratore, 5 Beremiz Samir) in cambio di 8 monete d'oro da riscuotere a Baghdad.

2. L'arrivo a Baghdad e la contestazione
Arrivati a destinazione, lo sceicco decide di pagare i pani suddividendo le monete in base al numero di pagnotte possedute in origine (5 monete a Beremiz e 3 al narratore).
Beremiz, tuttavia, solleva un'obiezione sostenendo che la divisione non sia matematicamente corretta e che a lui spettino 7 monete e al compagno soltanto 1.

3. La spiegazione di Beremiz Samir
Beremiz dimostra il suo ragionamento al Visir spiegando che le 8 pagnotte totali (divise in tre parti ciascuna) corrispondono a 24 porzioni complessive.
Poiché ognuno dei tre uomini ha consumato 8 porzioni, il suo contributo netto allo sceicco è stato di 7 parti (su 15), mentre quello del compagno è stato di 1 parte (su 9).

4. Il finale morale della storia
Riconosciuta la validità del calcolo 7 a 1, Beremiz stupisce tutti dividendo equamente le 8 monete in parti uguali (4 a testa), dimostrando che la saggezza va oltre la matematica e si fonda sull'amicizia e sulla fratellanza.

Vediamo la versione generalizzata del problema.

Ci sono N persone che hanno un certo numero di risorse (r1 r2 ... rN).
Arriva una nuova persona con cui bisogna dividere tutte le risorse.
Per ogni persona abbiamo un numero di risorse pari a:

 (r1 + r2 + ... + rN)/(N + 1)

La persona nuova paga le N persone con X euro.
Come vanno divisi gli X euro tra le N persone?

La divisione più equa consiste nel distribuire gli X euro in proporzione alle risorse che ciascuna delle N persone possedeva inizialmente.

Indichiamo con:

  R = r1 + r2 + ... + rN

Ogni persona deve cedere:

  R/(N+1)

Quindi la persona i cede una quota delle proprie risorse pari a:

  r(i) - R/(N + 1)

Se vogliamo che il pagamento sia proporzionale al valore effettivamente ceduto, la somma spettante alla persona i è:

              r(i) - (R/(N+1))         r(i)*(N+1) - R
  X(i) = X * ------------------ = X * ----------------
                 (R/(N+1))                   R

Questa formula distribuisce esattamente X solo se la somma delle quote cedute è uguale alla quantità di risorse che riceve la nuova persona, cioè R/(N+1).
In questo modo:
- Chi possedeva più risorse riceve più soldi.
- Chi possedeva meno risorse riceve meno soldi.
- La somma di tutti i pagamenti è esattamente X.
Questa soluzione presuppone che le risorse siano divisibili e che il pagamento sia proporzionale al valore ceduto da ciascuno.

Cosa accade se per qualche 'i' risulta: r(i) < (R/(N + 1))?
In questo caso la persona i possiede inizialmente meno risorse di quelle che dovrebbe avere dopo la divisione.
Infatti, se: r(i) < R/(N+1), allora: r(i) - R/(N+1) < 0
La formula precedente attribuirebbe quindi un pagamento negativo, che non ha senso se la nuova persona deve pagare le altre persone.
Una soluzione è distribuire gli X euro soltanto tra le persone che effettivamente cedono risorse.

Definiamo:

  C = (i:r(i) > R/(N+1))

Per ogni persona appartenente a C, calcoliamo la quantità di risorse cedute:

  d(i) = r(i) - R/(N+1)

La quantità totale di risorse cedute da queste persone è:

  D = Sum[i in C](r(i) - R/(N+1))

La distribuzione degli X euro diventa:

              r(i) - R/(N+1)
  X(i) = X * ----------------
                    D

Per le persone che hanno r(i) <= R/(N+1) assegniamo invece X(i) = 0.

Questa soluzione garantisce che:
- Nessuno riceva un pagamento negativo.
- Chi cede più risorse riceva più denaro.
- La somma dei pagamenti sia esattamente X.
Questa è una regola di ripartizione economica, non necessariamente l'unica soluzione equa.
Presuppone che chi non cede risorse non debba ricevere compensi.

(define (distribuisci lst x)
  (letn ((n (length lst))
         (r (apply add lst))
         (t (div r (add n 1)))
         ; evita di sommare quantità negative
         (d (apply add (map (fn (v) (max 0 (sub v t))) lst))))
    ;(println n { } r { } t { } d { })
    (if (= d 0)
        (dup 0 n)
        ; else
        (map (fn (v) (if (> v t)
                         (mul x (div (sub v t) d))
                         0)) lst))))

(distribuisci '(10 20 30) 600)
;-> (0 150 450)

Problema originale:
(distribuisci '(3 5) 8)
;-> (1 7)


--------------
Pecora al palo
--------------

Leghiamo una pecora ad un palo con una corda di lunghezza tale che può nutrirsi per un giorno.
Quale lunghezza dovrà avere la corda nei 10 giorni successivi se vogliamo che la pecora mangi la stessa quantità d'erba ogni giorno?
Poniamo la lunghezza iniziale uguale a R.

Il primo giorno la pecora mangia una superfice d'erba pari a pi*R^2.

Il secondo giorno deve risultare:
  pi*R^2 = (pi*R2^2 - pi*R^2)
  2*pi*R^2 = pi*R2^2
  2*R^2 = R2^2
  R2 = sqrt(2*R^2) = R*sqrt(2)

Il terzo giorno deve risultare:
  pi*R^2 = (pi*R3^2 - pi*R2^2)
  pi*R^2 = (pi*R3^2 - pi*(R*sqrt(2))^2)
  pi*R^2 = (pi*R3^2 - pi*2*R^2)
  3*pi*R^2 = pi*R3^2
  R3 = sqrt(3*R^2) = R*sqrt(3)

Analogamente il quarto giorno deve risultare: R4 = R*sqrt(4)

Quindi la formula generale della lunghezza della corda in funzione del numero dei giorni 'g' vale:

  R = R*sqrt(g)

(setq R 1)
(setq g 0)
(collect (begin (++ g) (mul R (sqrt g))) 10)
;-> (1 1.414213562373095 1.732050807568877 2 2.23606797749979
;->  2.449489742783178 2.645751311064591 2.82842712474619 3 3.16227766016838)


----------------
21 botti di vino
----------------

Un mercante di vino lascia in eredità ai suoi tre figli 21 botti tutte uguali:
- 7 botti piene di vino fino all'orlo
- 7 botti piene a metà
- 7 botti completamente vuote
La condizione dell'eredità è la seguente: i tre fratelli devono dividersi sia le botti sia il vino in parti perfettamente uguali, ma senza travasare il vino da una botte all'altra.
In pratica, ogni figlio deve ricevere esattamente 7 botti e la stessa identica quantità di vino senza aprire i recipienti.

Calcoliamo il totale spettante a ciascuno: essendoci 21 botti in totale, ogni fratello deve avere 7 botti. Per quanto riguarda il liquido, 7 botti piene più 7 mezze botti equivalgono a 10 botti e mezza di vino in totale, quindi a ciascuno spettano 3 botti e mezza di vino.

Per ogni figlio consideriamo tre variabili:
  p: numero di botti piene.
  m: numero di botti a metà.
  v: numero di botti vuote.

Le condizioni che ogni figlio deve rispettare sono:
  Numero di botti:  p + m + v = 7
  Quantità di vino: p + m/2 = 3.5

Moltiplicando la seconda equazione per 2:
  2p + m = 7

Quindi dobbiamo trovare tutte le terne di interi non negativi che soddisfano le seguenti due espressioni:
  1) p + m + v = 7
  2) 2*p + m = 7

Ricerca delle combinazioni possibili
Possiamo ricavare:
  m = 7 - 2*p
  v = p

Pertanto, le possibili distribuzioni per un singolo figlio sono:
  +-------+------+-------+
  | Piene | Metà | Vuote |
  +-------+------+-------+
  | 0     | 7    | 0     |
  | 1     | 5    | 1     |
  | 2     | 3    | 2     |
  | 3     | 1    | 3     |
  +-------+------+-------+
Queste sono tutte le combinazioni possibili.

Distribuzione fra i tre figli
Adesso dobbiamo combinare le quattro possibilità, rispettando anche le disponibilità complessive:
- 7 botti piene
- 7 botti a metà
- 7 botti vuote
In altre parole abbiamo i seguenti vincoli:
  1) p1 + p2 + p3 = 7
  2) m1 + m2 + m3 = 7
  3) v1 + v2 + v3 = 7

Possiamo quindi provare tutte le combinazioni delle quattro distribuzioni e conservare quelle che soddisfano questi tre vincoli.
Usiamo un algoritmo di ricerca esaustiva con vincoli, cercando tutte le possibili distribuzioni delle botti e scartando quelle che non rispettano le condizioni.
L'algoritmo è generale, infatti se cambiamo il numero delle botti, il numero dei figli o le quantità iniziali di vino, possiamo mantenere lo stesso principio di ricerca, modificando soltanto i vincoli.

(define (distribuisci)
  (letn ((possibilita '())
         (soluzioni '()))
    ; Genera tutte le distribuzioni possibili
    ; per un singolo figlio
    (for (p 0 3)
      (let ((m (- 7 (* 2 p)))
            (v p))
        (push (list p m v) possibilita -1)))
    ; Prova tutte le combinazioni per i tre figli
    (dolist (a possibilita)
      (dolist (b possibilita)
        (dolist (c possibilita)
          (if (and
                (= (+ (a 0) (b 0) (c 0)) 7)
                (= (+ (a 1) (b 1) (c 1)) 7)
                (= (+ (a 2) (b 2) (c 2)) 7))
              (push (list a b c) soluzioni -1)))))
    soluzioni))

(distribuisci)
;-> (((1 5 1) (3 1 3) (3 1 3))
;->  ((2 3 2) (2 3 2) (3 1 3))
;->  ((2 3 2) (3 1 3) (2 3 2))
;->  ((3 1 3) (1 5 1) (3 1 3))
;->  ((3 1 3) (2 3 2) (2 3 2))
;->  ((3 1 3) (3 1 3) (1 5 1)))

Le sei soluzioni ottenute rappresentano soltanto due distribuzioni distinte: le altre differiscono esclusivamente per l'ordine dei figli.

Le due soluzioni sono:
Prima soluzione
Erede     Botti piene   Botti a metà   Botti vuote   Totale botti   Totale vino
Figlio 1  3             1              3             7              3.5
Figlio 2  3             1              3             7              3.5
Figlio 3  1             5              1             7              3.5

Seconda soluzione
Erede     Botti piene   Botti a metà   Botti vuote   Totale botti   Totale vino
Figlio 1  2             3              2             7              3.5
Figlio 2  2             3              2             7              3.5
Figlio 3  3             1              3             7              3.5


----------------
Dadi rossi e blu
----------------

Abbiamo due gruppi (uno rosso e uno blu) di n dadi a n facce, ciascuno dei quali riporta i numeri da 1 a n.
Lanciamo contemporaneamente tutti i 2n dadi.
Dimostrare che deve esistere un sottoinsieme non vuoto dei dadi rossi e un sottoinsieme non vuoto dei dadi blu che hanno la stessa somma.

Vediamo alcuni risultati utilizzando una simulazione che restituisce tutte le somme uguali dei sottoinsiemi del lancio di 2n dadi.

(define (powerset lst)
"Generate all sublists of a list"
  (if (empty? lst)
      (list '())
      (let ((element (first lst))
            (p (powerset (rest lst))))
         (extend (map (fn (subset) (cons element subset)) p) p))))

(define (simula n)
  (local (L1 L2 V1 V2 res)
    (setq L1 (rand n n))
    (setq L2 (rand n n))
    (setq V1 (map (fn(x) (apply + x)) (powerset L1)))
    (setq V2 (map (fn(x) (apply + x)) (powerset L2)))
    (setq res (intersect V1 V2))
    (if (> (length res) 1)
        res
        nil)))

(seed (time-of-day) true)
(simula 5)
;-> (9 6 7 4 5 2 3 0)

(filter nil? (map simula (dup 10 100)))
;-> ()

Dimostrazione matematica
------------------------
Siano r1,...,rn i risultati dei dadi rossi e b1,...,bn quelli dei dadi blu, tutti compresi tra 1 e n.
Poniamo:
  R = r1 + ... + rn
  B = b1 + ... + bn
Scambiando i colori, possiamo supporre R <= B.
Definiamo le somme parziali:
  X_i = r1 + ... + r_i    (0 <= i <= n)
  Y_j = b1 + ... + b_j    (0 <= j <= n)
  con X_0 = Y_0 = 0.
Entrambe le successioni sono strettamente crescenti, perchè ogni dado vale almeno 1.

Caso 1: R = B
Basta prendere tutti i dadi rossi e tutti i dadi blu: le loro somme sono uguali.

Caso 2: R < B
Per ogni i = 0,1,...,n, sia j(i) il piu' grande indice j tale che:
  Y_j <= X_i
Questo indice esiste perchè Y_0 = 0 <= X_i.
Poniamo:
  f(i) = X_i - Y_j(i) >= 0
Poichè X_i <= R < B = Y_n, si ha necessariamente:
  j(i) < n
Per la massimalita' di j(i) vale quindi:
  Y_(j(i)+1) > X_i
e dunque:
  f(i) < Y_(j(i)+1) - Y_j(i)
  f(i) < b_(j(i)+1) <= n
Pertanto:
  f(i) appartiene a {0,1,...,n-1}
I valori f(0), f(1),...,f(n) sono n+1 numeri che possono assumere soltanto n valori distinti.
Per il principio dei cassetti, esistono quindi due indici i < i' tali che:
  f(i) = f(i')
Sviluppando l'uguaglianza:
  X_i - Y_j(i) = X_i' - Y_j(i')
da cui:
  X_i' - X_i = Y_j(i') - Y_j(i)
Il membro sinistro è:
  r_(i+1) + ... + r_i'
ed è strettamente positivo, perchè i' > i.
Di conseguenza anche:
  Y_j(i') - Y_j(i) > 0
e quindi:
  j(i') > j(i)
Abbiamo dunque trovato due sottoinsiemi non vuoti:
  {r_(i+1),...,r_i'} e {b_(j(i)+1),...,b_j(i')}
le cui somme sono uguali.
Questo conclude la dimostrazione.

Il passaggio decisivo è la costruzione della funzione:
  f(i) = X_i - Y_j(i)
Questa funzione trasforma il problema in un'applicazione immediata del principio dei cassetti.

Punti essenziali:
1) Esistenza di j(i): è garantita da Y_0 = 0 <= X_i.
2) Limite superiore di j(i): poichè X_i <= R < B = Y_n, necessariamente j(i) < n.
3) Intervallo dei valori di f: dalla massimalita' di j(i) otteniamo:
   0 <= f(i) < b_(j(i)+1) <= n
   Essendo f(i) intero, appartiene a {0,1,...,n-1}.
4) Principio dei cassetti: abbiamo n+1 valori di f e soltanto n valori possibili. Quindi almeno due devono coincidere.
5) Non vacuita' dei sottoinsiemi: l'uguaglianza delle differenze, insieme a i < i', garantisce che anche j(i) < j(i').

Il punto piu' interessante è che non occorre confrontare tutte le 2^n - 1 somme dei sottoinsiemi: è sufficiente considerare soltanto n+1 somme parziali per ciascun colore.
Inoltre, la dimostrazione è costruttiva: una volta individuati due indici i,i' con lo stesso valore di f, i due sottoinsiemi cercati sono immediatamente determinati.
L'idea fondamentale consiste nel confrontare progressivamente le somme parziali rosse con quelle blu, misurando ogni volta lo scarto rispetto alla piu' grande somma blu che non supera quella rossa.
Lo scarto puo' assumere soltanto n valori, mentre le somme rosse considerate sono n+1: da qui nasce necessariamente l'uguaglianza cercata.

Adesso vediamo una possibile implementazione della dimostrazione.

(define (lanci n)
  (let (lst '())
    (dotimes (i n)
      (push (+ 1 (rand n)) lst -1))
    lst))

(define (somme-parziali lst)
  (let ((s 0) (res '(0)))
    (dolist (x lst)
      (++ s x)
      (push s res -1))
    res))

(define (indice-j x Y n)
  (let ((j 0))
    (while (and (< j n)
                (<= (nth (+ j 1) Y) x))
      (++ j))
    j))

(define (sottoinsiemi-uguali n)
  (local (rossi blu R B X Y ris i j f k jj ff s)
    ; Verifica che il numero di dadi sia positivo.
    (if (< n 1)
        nil
        (begin
          ; Genera i risultati dei due gruppi di dadi.
          ; Ogni dado assume un valore casuale compreso tra 1 e n.
          (setq rossi (lanci n))
          (setq blu (lanci n))
          ; Calcola le somme complessive dei due gruppi.
          (setq R (apply + rossi))
          (setq B (apply + blu))
          ; Per la dimostrazione assumiamo che la somma dei rossi
          ; sia minore o uguale a quella dei blu.
          ; Se non è così, scambiamo i due gruppi.
          (if (> R B)
              (begin
                (setq s rossi)
                (setq rossi blu)
                (setq blu s)
                (setq s R)
                (setq R B)
                (setq B s)
              )
          )
          ; Calcola le somme parziali dei due gruppi.
          ; X e Y contengono n+1 elementi e iniziano entrambi da 0.
          ; Per esempio, con (2 3 1), si ottiene (0 2 5 6).
          (setq X (somme-parziali rossi))
          (setq Y (somme-parziali blu))
          (setq ris nil)
          ; Se le somme totali sono uguali, i due gruppi interi
          ; costituiscono già una soluzione.
          (if (= R B)
              (setq ris (list rossi blu))
              ; Altrimenti, per ogni somma parziale X[i],
              ; individua il massimo indice j tale che Y[j] <= X[i].
              ; La differenza f = X[i] - Y[j] è un intero
              ; compreso tra 0 e n-1.
              ;
              ; Ci sono n+1 valori di f, ma soltanto n valori
              ; possibili: per il principio dei cassetti,
              ; almeno due di essi devono essere uguali.
              (begin
                (setq i 0)
                (while (and (<= i n) (not ris))
                  (setq j (indice-j (nth i X) Y n))
                  (setq f (- (nth i X) (nth j Y)))
                  ; Confronta f con tutti i valori precedenti.
                  (setq k 0)
                  (while (and (< k i) (not ris))
                    (setq jj (indice-j (nth k X) Y n))
                    (setq ff (- (nth k X) (nth jj Y)))
                    ; Se le due differenze coincidono, allora:
                    ; X[i] - X[k] = Y[j] - Y[jj].
                    ; Abbiamo quindi trovato due sottoinsiemi
                    ; non vuoti con la stessa somma.
                    (if (= f ff)
                        (setq ris
                          (list
                            ; I dadi rossi compresi tra k e i-1.
                            (slice rossi k (- i k))
                            ; I dadi blu compresi tra jj e j-1.
                            (slice blu jj (- j jj))
                          )
                        )
                    )
                    (++ k)
                  )
                  (++ i)
                )
              )
          )
          ; Restituisce i gruppi originali e i due sottoinsiemi
          ; trovati, insieme alla loro somma comune.
          (if ris
              (list
                (list "Rossi" rossi)
                (list "Blu" blu)
                (list "Sottoinsieme rosso" (nth 0 ris))
                (list "Sottoinsieme blu" (nth 1 ris))
                (list "Somma" (apply + (nth 0 ris)))
              )
              nil
          )
        )
    )
  )
)

Proviamo:

(seed (time-of-day) true)

(sottoinsiemi-uguali 8)
;-> (("Rossi" (2 2 5 6 5 3 4 1)) ("Blu" (6 5 5 6 7 2 5 7))
;->  ("Sottoinsieme rosso" (5 6)) ("Sottoinsieme blu" (6 5))
;->  ("Somma" 11))

(sottoinsiemi-uguali 8)
;-> (("Rossi" (3 2 1 7 7 6 2 3)) ("Blu" (8 5 6 1 6 8 3 5))
;->  ("Sottoinsieme rosso" (3 2 1 7)) ("Sottoinsieme blu" (8 5))
;->  ("Somma" 13))

(sottoinsiemi-uguali 100)
;-> (("Rossi" (14 85 87 60 73 86 2 13 71 62 22 7 17 63 35 32 37 67 81 81 53
;->    62 80 91 15 64 41 26 14 86 7 43 58 31 55 23 32 12 81 14 29 79 90 79
;->    75 62 37 86 23 87 23 25 55 99 6 9 53 43 10 26 90 24 15 13 94 9 5 6
;->    34 92 40 44 95 84 54 85 70 40 26 1 53 96 40 25 59 26 69 95 44 90 1
;->    95 61 79 58 15 23 39 1 42))
;->  ("Blu" (59 36 50 9 75 62 63 70 81 15 58 87 92 62 73 5 67 98 32 57 31 18
;->    11 87 86 75 16 33 8 8 65 83 55 45 41 30 47 51 16 33 74 32 83 96 88 73
;->    31 95 13 7 79 53 61 96 8 88 66 33 11 51 23 30 92 56 67 12 50 38 50 80
;->    51 39 69 54 61 40 1 71 11 63 87 50 75 50 39 79 56 36 96 64 18 38 14
;->    75 96 62 3 33 6 64))
;->  ("Sottoinsieme rosso" (87 60 73 86 2 13 71 62 22 7))
;->  ("Sottoinsieme blu" (50 9 75 62 63 70 81 15 58))
;->  ("Somma" 483))
(apply + '(87 60 73 86 2 13 71 62 22 7))
;-> 483
(apply + '(50 9 75 62 63 70 81 15 58))
;-> 483


------------------------------------
Solitario con palline bianche e nere
------------------------------------

Abbiamo una scatola che contiene un certo numero di palline Bianche e Nere (almeno una pallina per colore).
Il solitario ha le seguenti regole:
1) Si estrae una pallina a caso e si annota il colore.
2) Si continua ad estrarre palline a caso fino a che non si estre una pallina di colore diverso dalla prima.
3) Quest'ultima pallina viene reinserita nella scatola.
4) Si continua il solitario ripetendo i passi 1, 2 e 3.
5) Il gioco termina quando la scatola diventa vuota: se l'ultima pallina estratta è Bianca, allora il solitario è riuscito.

(define (simula M show)
  ; palline Bianche
  (setq B (dup "b" (+ (rand M) 1) true))
  ; palline Nere
  (setq N (dup "n" (+ (rand M) 1) true))
  ; creazione della scatola con le palline
  (setq box (append B N))
  ; ciclo fino al termine del solitario...
  (until (= (length box) 1)
    ; Mischia le palline della scatola
    (setq box (randomize box true))
    (if show (println "box: " box))
    (setq eq nil)
    ; Colore della prima pallina estratta di ogni turno
    (setq color (pop box))
    (if show (println "colore base: " color))
    ; ciclo di estrazione fino a che non si estrae una pallina di colore diverso
    ; oppure la scatola contiene una sola pallina...
    (until (or eq (= (length box) 1))
      ; pallina corrente estratta
      (setq cur (pop box))
      (if show (println "colore estratto: " cur))
      ; se il colore della pallina corrente è diverso
      ; da quello della prima pallina estratta, allora il turno è finito
      (if-not (= color cur)
        (begin
          (setq eq true)
          (push cur box))))
    (if show (read-line))
  )
  ; verifica se il solitario è riuscito
  (if (= (box 0) "b") 1 0))

Proviamo:

(seed (time-of-day) true)

(simula 5 true)
;-> box: ("n" "n" "b" "b")
;-> colore base: n
;-> colore estratto: n
;-> colore estratto: b
;-> box: ("b" "b")
;-> colore base: b
;-> 1

Al massimo 10 palline per ogni colore:
(count '(1) (collect (simula 10) 1e6))
;-> 500019

Al massimo 100 palline per ogni colore:
(count '(1) (collect (simula 100) 1e6))
;-> (500179)

Quindi la probabilità di riuscita del solitario vale 1/2 (indipendentemente dal numero di palline Bianche e Nere).

Dimostrazione
Prima di ogni turno di gioco, le palline rimanenti vengano disposte in un ordine casuale le scegliamo procedendo da sinistra.
In questo modo nel penultimo turno, tutte le palline rimaste risultano essere dello stesso colore.
Poco prima del penultimo turno, invece, sono presenti palline di entrambi i colori: tutte quelle Bianche si trovano a sinistra e tutte quelle Nere a destra, o viceversa.
Indipendentemente dal numero di palline di ciascun colore in questa fase (o inizialmente), queste due configurazioni sono equiprobabili.
Poiché la prima porta a una vittoria e la seconda a una sconfitta, la probabilità di vincere è pari a 1/2 (indipendentemente dal numero di palline Nere e Bianche).


---------------------------------------
Somma di quadrati di numeri consecutivi
---------------------------------------

Se prendiamo 8 numeri consecutivi, possiamo costruire due gruppi di 4 numeri che hanno la stessa somma dei quadrati?
Esempio:
Numeri consecutivi: 6, 7, 8, 9, 10, 11, 12, 
In questo caso i quadrati di questi otto numeri possono essere organizzati in parti uguali:
  6^2 + 9^2 + 11^2 + 12^2 = 382 = 7^2 + 8^2 + 10^2 + 13^2.

Vediamo di risolvere il problema con la forza bruta.

(define (perm lst)
"Generate all permutations without repeating from a list of items"
  (local (i indici out)
    (setq indici (dup 0 (length lst)))
    (setq i 0)
    ; aggiungiamo la lista iniziale alla soluzione
    (setq out (list lst))
    (while (< i (length lst))
      (if (< (indici i) i)
          (begin
            (if (zero? (% i 2))
              (swap (lst 0) (lst i))
              (swap (lst (indici i)) (lst i)))
            (push lst out -1)
            (++ (indici i))
            (setq i 0))
          (begin
            (setf (indici i) 0)
            (++ i))))
    out))

(define (gruppi start)
  (local (out numeri permute nums1 nums2)
    (setq out '())
    ; creazione degli 8 numeri in sequenza partendo da 'start'
    (setq numeri (sequence start (+ start 7)))
    ; calcolo di tutte le permutazioni
    (setq permute (perm numeri))
    ; ciclo per ogni permutazione...
    (dolist (p permute)
      ; primo gruppo di 4 numeri
      (setq nums1 (map (fn(x) (* x x)) (slice p 0 4)))
      ; secondo gruppo di 4 numeri
      (setq nums2 (map (fn(x) (* x x)) (slice p 4)))
      ; controllo somma dei quadrati
      (if (= (apply + nums1) (apply + nums2))
          (push (list (sort nums1)  (sort nums2)) out -1)))
    ; creazione dell'output
    (if out 
        (list (apply + (out 0 1)) (unique out))
        nil)))

Proviamo:

(gruppi 6)
;-> (382 (((36 81 121 144) (49 64 100 169))
;->       ((49 64 100 169) (36 81 121 144))))
382 = 6^2 + 9^2 + 11^2 + 12^2 = 7^2 + 8^2 + 10^2 + 13^2 

(gruppi 1)
;-> (102 (((1 16 36 49) (4 9 25 64)) ((4 9 25 64) (1 16 36 49))))
102 = 1^2 + 4^2 + 6^2 + 7^2 = 2^2 + 3^2 + 5^2 + 8^2

Notiamo che dati i numeri in sequenza:

  n, n+1 n+2, n+3, n+4, n+5, n+6, n+7

I gruppi sono formati da:

  n^2 + (n+3)^2 + (n+5)^2 (n+6)^2 = (n+1)^2 + (n+2)^2 + (n+4)^2 + (n+7)^2

Infatti risulta:

  n^2 + (n+3)^2 + (n+5)^2 (n+6)^2       = 4n^2 + 28^n + 70
  (n+1)^2 + (n+2)^2 + (n+4)^2 + (n+7)^2 = 4n^2 + 28^n + 70
 
Quindi la funzione finale è più semplice.

(define (gruppi2 start)
  (local (n nums1 nums2)
    (setq n start)
    (setq nums1 (map (fn(x) (* x x)) (list n (+ n 3) (+ n 5) (+ n 6))))
    (setq nums2 (map (fn(x) (* x x)) (list (+ n 1) (+ n 2) (+ n 4) (+ n 7))))
    (if (= (apply + nums1) (apply + nums2))
        (list (apply + nums1) nums1 nums2)
        nil)))

Proviamo:

(gruppi2 6)
;-> (382 (36 81 121 144) (49 64 100 169))
(gruppi2 1)
;-> (102 (1 16 36 49) (4 9 25 64))
(gruppi2 100)
;-> (42870 (10000 10609 11025 11236) (10201 10404 10816 11449))


----------------------
Percentuali in cascata
----------------------

Abbiamo un valore iniziale N a cui applichiamo delle percentuali in cascata.
Per esempio, prima togliamo x1% da N e poi x2% da quello che resta ... e infine xk%.
Calcolare la percentuale complessiva che abbiamo applicato a N (sia come sconto che come aumento).

Esempio:
  N = 100
  x1% = 20%
  x2% = 10%
  Applico/tolgo il 20% a 100:
  20% di 100 = 20
  100 - 20 = 80
  Applico/tolgo il 10% a 80:
  10% di 80 = 8
  80 - 8 = 72
  Calcolo la percentuale complessiva:
  100 - 72 = 28%
Quindi applicare il 20% di sconto e poi il 10% di sconto è equivalente ad applicare unicamente il 28% di sconto.

Algoritmo
---------
1) Convertire ciascuna delle percentuali in forma decimale:
  0.20 e 0.10
2) Sottrarre ciascuno di questi valori decimali da 1.00:
  0.80 e 0.90 (nel caso di un incremento percentuale, aggiungi invece a 1.00)
3) Moltiplicare questi valori decimali:
  Se il risultato è superiore a 1.00, sottrarre 1.00 dal valore ottenuto per determinare la percentuale di incremento.
  0.80 * 0.90 = 0.72
4) Sottrare questo numero da 1.00:
  1.00 − 0.72 = 0.28,
  che in percentuale corrisponde al 28% e rappresenta lo sconto complessivo.

(define (calc-value perc N) (mul N (div perc 100)))

; Funzione che prende una lista di percentuali
; e restituisce lo sconto complessivo e l'aumento complessivo
(define (perc lst)
  (local subs adds prod1 prod2 perc-tot1 perc-tot2)
    (setq subs (map (fn(x) (sub 1.0 x)) (map (fn(x) (div x 100)) lst)))
    (setq adds (map (fn(x) (add 1.0 x)) (map (fn(x) (div x 100)) lst)))
    (setq prod1 (apply mul subs))
    (if (> prod1 1.0) (sub 1.0 prod1))
    (setq prod2 (apply mul adds))
    (if (> prod2 1.0) (sub 1.0 prod2))
    (setq perc-tot1 (mul 100.0 (sub 1.0 prod1)))
    (setq perc-tot2 (mul 100.0 (sub prod2 1.0)))
    (list (round perc-tot1 -4) (round perc-tot2 -4)))

Proviamo:

(perc '(20 10))
;-> (28 32)
(perc '(10 20))
;-> (28 32)

(perc '(90 90))
;-> (99 261)
(perc '(50 50))
;-> (75 125)
(perc '(50 50 50 50 50))
;-> (96.875 659.375)

Formula:

  Perc-totale = (Prod[i=1,k]f(i) - 1)*100
  dove: f(i) = 1 + x(i)/100

Se Perc-totale è negativo, abbiamo uno sconto.
Se Perc-totale è positivo, abbiamo un aumento.

(define (percentuale-cumulativa lst aumento)
  (let (fattore 1)
    (dolist (x lst)
      (setq fattore
        (mul fattore
          (add 1 (mul aumento (div x 100))))))
    (round (mul (sub fattore 1) 100) -4)))

Proviamo:

(percentuale-cumulativa '(10 20) 1)
;-> 32
(percentuale-cumulativa '(20 10) -1)
;-> -28
(percentuale-cumulativa '(90 90) 1)
;-> 261
(percentuale-cumulativa '(90 90) -1)
;-> -99
(percentuale-cumulativa '(50 50) 1)
;-> 125
(percentuale-cumulativa '(50 50) -1)
;-> -75
(percentuale-cumulativa '(50 50 50 50 50) -1)
;-> -96.875


----------------------------------------
Quadrato della somma e unione dei numeri
----------------------------------------

Determinare le coppie di numeri per cui risulta che il quadrato della loro somma è uguale all'unione dei due numeri.

Esempi:
  (5288 + 1984)^2 = 52881984
  "5288" Unione "1984" = "52881984"
  Quindi 5288 e 1984 sono una coppia valida.

  (472 + 123)^2 = 354025
  "472" Unione "123" = "472123"
  Quindi 472 e 123 non sono una coppia valida.

(define (coppie limite)
  (for (n1 1 limite)
    (for (n2 1 limite)
      (setq val (* (+ n1 n2) (+ n1 n2)))
      (if (= (string val) (string n1 n2))
          (println n1 { } n2 { } val)))))

(time (coppie 10000))
;-> 8 1 81
;-> 20 25 2025
;-> 30 25 3025
;-> 88 209 88209
;-> 494 209 494209
;-> 494 1729 4941729
;-> 744 1984 7441984
;-> 2450 2500 24502500
;-> 2550 2500 25502500
;-> 5288 1984 52881984
;-> 6048 1729 60481729
;-> 108603.607


----------------------------------------------------
Numeri con radice digitale uguale al numero di cifre
----------------------------------------------------

Determinare la sequenza dei numeri naturali che hanno la radice digitale uguale al numero di cifre.
Esempio:
  N = 354 
  radice digitale = 3 + 5 + 4 = 12 --> 1 + 2 = 3
  numero di cifre = 3
  Quindi 354 appartiene alla sequenza.

La radice digitale di un numero può valere al massimo 9, quindi tutti i numeri con più di 9 cifre non appartengono alla sequenza: l'ultimo termine della sequenza è a(111111111) =  999999999

Sequenza OEIS A302563:
Numbers whose digital root is equal to their number of digits.
  1, 11, 20, 29, 38, 47, 56, 65, 74, 83, 92, 102, 111, 120, 129, 138, 147,
  156, 165, 174, 183, 192, 201, 210, 219, 228, 237, 246, 255, 264, 273,
  282, 291, 300, 309, 318, 327, 336, 345, 354, 363, 372, 381, 390, 399,
  408, 417, 426, 435, 444, ...

(define (digit-root num)
"Calculate the repeated sum of the digits of an integer"
    (+ 1 (% (- (abs num) 1) 9)))

(define (seq limite)
  (let (out '())
    (for (num 1 limite)
      (if (= (digit-root num) (length num)) (push num out -1)))
  out))

(seq 1e3)
;-> (1 11 20 29 38 47 56 65 74 83 92 102 111 120 129 138 147 156 165 174
;->  183 192 201 210 219 228 237 246 255 264 273 282 291 300 309 318 327
;->  336 345 354 363 372 381 390 399 408 417 426 435 444 453 462 471 480
;->  489 498 507 516 525 534 543 552 561 570 579 588 597 606 615 624 633
;->  642 651 660 669 678 687 696 705 714 723 732 741 750 759 768 777 786
;->  795 804 813 822 831 840 849 858 867 876 885 894 903 912 921 930 939
;->  948 957 966 975 984 993)


--------------------------------------
Moltiplicazione e inversione di numeri
--------------------------------------

Dato un numero intero positivo con N cifre, determinare (se esiste) la cifra (1..9) che moltiplicata per il numero dato restituisce il numero con le cifre invertite:

  a(1)a(2)...a(n) * cifra = a(n)...a(2)a(1)

Esempio:
  numero = 1089
  cifra = 9
  1089 * 9 = 9801
  Quindi 1089 e 9 moltiplicati invertono 1089 (9801).

(define (coppie limite)
  (let ((out '()) )
    (for (num 1 limite)
      (for (cifra 2 9)
        (if (= (string (* num cifra)) (reverse (string num)))
            (push (list num cifra) out -1))))
    out))

Proviamo:

(coppie 1e4)
;-> ((1089 9) (2178 4))
(coppie 1e5)
;-> ((1089 9) (2178 4) (10989 9) (21978 4))
(coppie 1e6)
;-> ((1089 9) (2178 4) (10989 9) (21978 4) (109989 9) (219978 4))

Soluzione generale:

  cifra = 4
  numero = 21 99...99 78
Esempi:
  4 * 2178 = 8712
  4 * 21978 = 87912
  4 * 219978 = 879912
  4 * 2199978 = 8799912
  ...

  cifra = 9
  numero = 10 99...99 89
Esempi:
  9 * 1089 = 9801
  9 * 10989 = 98901
  9 * 109989 = 989901
  9 * 1099989 = 9899901

Vedi anche "X*Y = reverse(Y)" su "Note libere 35".


---------------------------------------------
Cubi come somma di numeri dispari consecutivi
---------------------------------------------

I numeri dispari possono essere disposti in modo da generare cubi di numeri:

  1 = 1 = 1^3
  3 + 5 = 8 = 2^3
  7 + 9 + 11 = 27 = 3^3
  13 + 15 + 17 + 19 = 64 = 4^3
  21 + 23 + 25 + 27 + 29 = 125 = 5^3
  31 + 33 + 35 + 37 + 39 + 41 = 216 = 6^3

Dove i numeri dispari necessari per costruire il cubo di N iniziano esattamente dopo quelli già utilizzati per costruire il cubo di N-1.

Dato un numero N vogliamo calcolare la sequenza di numeri da sommare per ottenere il cubo di N.
Questo si può fare direttamente con una formula.
Per ottenere N^3 dobbiamo sommare N numeri dispari consecutivi.
Il primo numero dispari della sequenza è:

  a1 = N*(N-1) + 1

Gli altri si ottengono aggiungendo 2 ogni volta.
Quindi la sequenza è:

 N*(N-1)+1,N*(N-1)+3,...N(N+1)-1

Esempio
  N = 5
  Primo numero: 5*4 + 1 = 21
  Ultimo numero: 5*6 - 1 = 29
  Quantità di numeri: 5
  Numeri: (21+23+25+27+29) = 125 = 5^3

La somma di una progressione aritmetica è:

  S = (N/2)*(a(1) + a(N))

Sostituendo primo e ultimo termine:

  S = (N/2)*(N*(N-1) + 1 + N*(N+1) - 1) =
    = (N/2)*(2*N^2) = N^3

(define (cubo-dispari N)
  (let (inizio (+ (* N (- N 1)) 1))
    (map (fn (x) (+ inizio (* 2 x)))
         (slice (sequence 0 N) 0 N))))

(define (cubo-dispari N)
  ; Calcola il primo numero dispari della sequenza.
  ; I numeri dispari da sommare sono N e iniziano da N*(N-1)+1.
  (let (inizio (+ (* N (- N 1)) 1))
    ; MAP applica una funzione a ciascun elemento della lista ricevuta.
    ; (sequence 0 N) genera la lista (0 1 2 ... N).
    ; SLICE estrae i primi N elementi, eliminando l'ultimo elemento N.
    ; Si ottiene quindi la lista degli indici (0 1 2 ... N-1).
    ; La funzione anonima:
    ;   (fn (x) (add inizio (mul 2 x)))
    ; trasforma ogni indice x nel corrispondente numero dispari:
    ;   x = 0  -> inizio
    ;   x = 1  -> inizio + 2
    ;   x = 2  -> inizio + 4
    ;   ...
    ;   x = N-1 -> inizio + 2*(N-1)
    ; MAP restituisce la lista dei numeri dispari così ottenuti.
    ; MAP non modifica la lista originale:
    ; ne costruisce una nuova applicando la funzione a ogni elemento.
    ; In questo caso trasforma una lista di indici in 
    ; una lista di numeri dispari consecutivi.
    (map (fn (x) (+ inizio (* 2 x)))
         (slice (sequence 0 N) 0 N))))

(cubo-dispari 5)
; (21 23 25 27 29)

(apply add (cubo-dispari 5))
; 125

(cubo-dispari 101)
;-> (10101 10103 10105 10107 10109 10111 10113 10115 10117 10119 10121
;->  10123 10125 10127 10129 10131 10133 10135 10137 10139 10141 10143
;->  ...
;->  10277 10279 10281 10283 10285 10287 10289 10291 10293 10295 10297
;->  10299 10301)
(apply add (cubo-dispari 101))
;-> 1030301


---------
Sempre 22
---------

Scegliere un numero casuale di 3 cifre con tutte cifre diverse.
Creare tutti i numeri di due cifre usando le cifre del numero scelto.
Calcolare la somma di tutti questi numeri.
Dividere la somma ottenuta per la somma delle cifre del numero scelto.
Il risultato è sempre 22.

(define (q22 a b c)
  (letn ((n1 (int (string a b) 0 10))
         (n2 (int (string b a) 0 10))
         (n3 (int (string a c) 0 10))
         (n4 (int (string c a) 0 10))
         (n5 (int (string b c) 0 10))
         (n6 (int (string c b) 0 10))
         (somma (+ n1 n2 n3 n4 n5 n6)))
  ;(println n1 { } n2 { } n3 { } n4 { } n5 { } n6)
  (div somma (+ a b c))))

(q22 1 2 3)
;-> 22
(q22 1 5 9)
;-> 22

Dimostrazione
  100a + 10b + c = 
  = (10a + b) + (10b + a) + (10a + c) + (10c + a) + (10b + c) + (10c + b) =
  = 10(2a + 2b + 2c) + (2a + 2b + 2c) =
  = 11(2a + 2b + 2c) =
  = 22(a + b + c)

------------------------
Espressione sorprendente
------------------------

 123789^2 + 561945^2 + 642864^2 − 242868^2 − 761943^2 − 323787^2 = 0

Togliendo ripetutamente una cifra da destra (unità):
  12378^2 + 56194^2 + 64286^2 − 24286^2 − 76194^2 − 32378^2 = 0
  1237^2 + 5619^2 + 6428^2 − 2428^2 − 7619^2 − 3237^2 = 0
  123^2 + 561^2 + 642^2 − 242^2 − 761^2 − 323^2 = 0
  12^2 + 56^2 + 64^2 − 24^2 − 76^2 − 32^2 = 0
  1^2 + 5^2 + 6^2 − 2^2 − 7^2 − 3^2 = 0

Togliendo ripetutamente una cifra da sinistra (100mila):
  23789^2 + 61945^2 + 42864^2 − 42868^2 − 61943^2 − 23787^2 = 0
  3789^2 + 1945^2 + 2864^2 − 2868^2 − 1943^2 − 3787^2 = 0
  789^2 + 945^2 + 864^2 − 868^2 − 943^2 − 787^2 = 0
  89^2 + 45^2 + 64^2 − 68^2 − 43^2 − 87^2 = 0
  9^2 + 5^2 + 4^2 − 8^2 − 3^2 − 7^2 = 0

Togliendo ripetutamente una cifra da sinistra (100mila) e una da destra (unità):
  2378^2 + 6194^2 + 4286^2 − 4286^2 − 6194^2 − 2378^2 = 0
  37^2 + 19^2 + 28^2 − 28^2 − 19^2 − 37^2 = 0

(define (check nums)
  (print (nums 0) "^2 + " (nums 1) "^2 + " (nums 2) "^2 - "
         (nums 3) "^2 - " (nums 4) "^2 - " (nums 5) "^2 = ")
  (setq nums (map (fn(x) (* x x)) nums))
  (println (- (+ (nums 0) (nums 1) (nums 2)) (+ (nums 3) (nums 4) (nums 5)))))

(define (eq)
  (local (nums tmp num)
    (setq nums '(123789 561945 642864 242868 761943 323787))
    (check nums)
    ; Remove from the right
    (println "Rimuove cifre da destra:")
    (for (i 1 5)
      (setq tmp '())
      (dolist (el nums)
        (setq num (int (slice (string el) 0 (- i)) 0 10))
        (push num tmp -1))
      ;(print tmp) (read-line)
      (check tmp))
    ; Remove from the left
    (println "Rimuove cifre da sinistra:")
    (for (i 1 5)
      (setq tmp '())
      (dolist (el nums)
        (setq num (int (slice (string el) i) 0 10))
        (push num tmp -1))
      ;(print tmp) (read-line)
      (check tmp))
    ; Remove from the left and right
    (println "Rimuove cifre da destra e sinistra:")
    (for (i 1 2)
      (setq tmp '())
      (dolist (el nums)
        (setq num (int (slice (string el) 0 (- i)) 0 10))
        (setq num (int (slice (string num) i) 0 10))
        (push num tmp -1))
      ;(print tmp) (read-line)
      (check tmp)) '>))

(eq)
;-> 123789^2 + 561945^2 + 642864^2 - 242868^2 - 761943^2 - 323787^2 = 0
;-> Rimuove cifre da destra:
;-> 12378^2 + 56194^2 + 64286^2 - 24286^2 - 76194^2 - 32378^2 = 0
;-> 1237^2 + 5619^2 + 6428^2 - 2428^2 - 7619^2 - 3237^2 = 0
;-> 123^2 + 561^2 + 642^2 - 242^2 - 761^2 - 323^2 = 0
;-> 12^2 + 56^2 + 64^2 - 24^2 - 76^2 - 32^2 = 0
;-> 1^2 + 5^2 + 6^2 - 2^2 - 7^2 - 3^2 = 0
;-> Rimuove cifre da sinistra:
;-> 23789^2 + 61945^2 + 42864^2 - 42868^2 - 61943^2 - 23787^2 = 0
;-> 3789^2 + 1945^2 + 2864^2 - 2868^2 - 1943^2 - 3787^2 = 0
;-> 789^2 + 945^2 + 864^2 - 868^2 - 943^2 - 787^2 = 0
;-> 89^2 + 45^2 + 64^2 - 68^2 - 43^2 - 87^2 = 0
;-> 9^2 + 5^2 + 4^2 - 8^2 - 3^2 - 7^2 = 0
;-> Rimuove cifre da destra e sinistra:
;-> 2378^2 + 6194^2 + 4286^2 - 4286^2 - 6194^2 - 2378^2 = 0
;-> 37^2 + 19^2 + 28^2 - 28^2 - 19^2 - 37^2 = 0


------------------------------
Punto interno ad un rettangolo
------------------------------

Nella figura seguente abbiamo un rettangolo e un punto M al suo interno.

  A                    D
   +------------------+
   |                  | 
   |  .               |
   |  M               |
   |                  |
   +------------------+
  B                    C

Che relazione esiste tra i segmenti che uniscono i vertici del rettangolo con il punto M (AM, BM, CM e DM) ?

Vedi figura "point-in-rect.jpg" nella cartella "data".

Applichiamo il teorema di Pitagora a ciascuno dei quattro segmenti iniziali:

  a^2 = x^2 + u^2
  b^2 = y^2 + v^2
  c^2 = x^2 + v^2
  d^2 = y^2 + u^2

Una rapida analisi ci mostra che:

  a^2 + b^2 = (x^2 + u^2) + (y^2 + v^2)
e
  c^2 + d^2 = (x^2 + v^2) + (y^2 + u^2),

quindi risulta che:

  a^2 + b^2 = c^2 + d^2.


-------------------
Sacchetti e palline
-------------------

Ci sono due sacchetti identici.
Il sacchetto A contiene 2 palline bianche e 3 palline nere.
Il sacchetto B contiene 3 palline bianche e 4 palline nere.
Viene scelto un sacchetto a caso e da esso viene estratta una pallina.
La pallina estratta è bianca.
Qual è la probabilità che il sacchetto scelto sia il sacchetto A?

(define (simula iter)
  (local (out s0 s1 i s res)
    (setq out '(0 0))
    (setq s0 '(b b n n n))     ; sacchetto A
    (setq s1 '(b b b n n n n)) ; sacchetto B
    (setq i 1)
    (while (< i iter)
      ; selezione casuale di un sacchetto
      (setq s (rand 2))
      ; selezione di una pallina dal sacchetto scelto
      (if (= s 0)
          (setq res (s0 (rand 5)))
          ;else
          (setq res (s1 (rand 7))))
      ; se la pallina scelta è bianca...
      (when (= res 'b)
        ; aggiorna la frequenza del sacchetto corrispondente
        (++ (out s))
        ; passa alla prossima selezione del sacchetto
        (++ i)))
    (div (out 0) iter)))

Proviamo:

(seed (time-of-day) true)

(simula 1e7)
;-> 0.4828567

(div 14 29)
;-> 0.4827586206896552

Dimostrazione
Nella sacchetto A ci sono 5 palline, nella sacchetto B ce ne sono 7.
Dato che il prodotto del numero di palline è 5x7 = 35, immaginiamo di aver estratto 35 palline da ciascuna delle due borse.
Dalla sacchetto A, una pallina bianca verrà estratta 2 volte su 5, ovvero 14 volte su 35 tentativi.
Dalla sacchetto B, una pallina bianca verrà estratta 3 volte su 7, ovvero 15 volte su 35 tentativi.
In totale, una pallina bianca verrà estratta 14 + 15 = 29 volte.
Pertanto, la probabilità che essa sia stata estratta dalla sacchetto A è pari a 14/29.


-------------------------------------
Somma delle cifre dei numeri naturali
-------------------------------------

Sommare tutte le cifre dei numeri da 1 a 1000000.

Metodo 1 (brute-force)
----------------------
(define (digit-sum num)
"Calculate the sum of the digits of an integer"
  (let (out 0)
    (while (!= num 0)
      (setq out (+ out (% num 10)))
      (setq num (/ num 10)))
    out))

(define (calc1 N)
  (let (somma 0)
    (for (num 1 N)
      (++ somma (digit-sum num)))))

(calc1 1e6)
;-> 27000001

Metodo 2 (smart)
----------------
Calcoliamo la somma delle cifre delle seguenti coppie di numeri:

  Num1      Num2        Somma cifre
  ---------------------------------
  0         999999      54
  1         999998      54
  2         999997      54
  3         999996      54
  ...                   54
  999996    3           54
  999997    2           54
  999998    1           54
  999999    0           54

Poiché ogni coppia di numeri ha una somma delle cifre pari a 54, il milione di coppie ha una somma delle cifre pari a
54 x 1000000.
Le due colonne contengono gli stessi numeri, pertanto la somma delle cifre in una colonna è pari a 27 x 1.000.000.
A questo valore va aggiunta la cifra 1 del numero 1000000.

(define (calc2)
  (+ (* 27 1000000) 1))

(calc2)
;-> 27000001

Comunque questo metodo funziona soltanto per numeri che sono potenze di 10.

Metodo 3 (posizioni decimali)
-----------------------------
Possiamo generalizzare il calcolo senza dover esaminare tutti i numeri con un metodo basato sulle posizioni decimali.
Consideriamo tutti i numeri da 0 a N-1.
Per ogni posizione decimale (unità, decine, centinaia...), calcoliamo quanto contribuisce quella posizione alla somma complessiva.
Indichiamo con p il peso della posizione:
  unità: 1
  decine: 10
  centinaia: 100
  migliaia: 1000
Per ogni posizione, dividiamo N per 10*p:
  q = numero di cicli decimali completi;
  r = parte residua.
Ogni ciclo completo contribuisce con:
 45*p 
perché le cifre da 0 a 9 compaiono ciascuna esattamente p volte.
Per la parte residua poniamo:

  a = r div p 
  b = r mod p 

Il contributo residuo è:

     a*(a-1)
  p*--------- + ab
        2

Quindi il contributo totale della posizione è:

                     a*(a-1) 
  C(p) = 45*p*q + p*---------
                        2

Ripetiamo il calcolo per tutte le posizioni e infine aggiungiamo la somma delle cifre di N.

(define (calc3 N)
  (let ((p 1) (tot 0) (q 0) (r 0) (a 0) (b 0))
    ; Calcola il contributo di ogni posizione decimale
    (while (< p N)
      ; Numero di cicli completi e parte residua
      (setq q (/ N (* 10 p)))
      (setq r (% N (* 10 p)))
      ; Scomposizione della parte residua
      (setq a (/ r p))
      (setq b (% r p))
      ; Contributo della posizione
      (setq tot (+ tot
        (* 45 p q)
        (* p (/ (* a (- a 1)) 2))
        (* a b)))
      ; Passa alla posizione decimale successiva
      (setq p (* p 10)))
    ; Aggiunge le cifre di N
    (+ tot (digit-sum N))))

Proviamo:

(calc1 1000000)
;-> 27000001
(calc3 1000000)
;-> 27000001

(calc1 99)
;-> 900
(calc3 99)
;-> 900

(calc1 98)
;-> 882
(calc3 98)
;-> 882

(calc1 100)
;-> 901
(calc3 100)
;-> 901

(calc1 999)
;-> 13500
(calc3 999)
;-> 13500

(calc1 1000)
;-> 13501
(calc3 1000)
;-> 13501

Il metodo è particolarmente efficiente perché il numero di iterazioni dipende dal numero di cifre di N, non dal valore di N.

  +-------------+------------+
  | N           | Iterazioni |
  +-------------+------------+
  | 100         | 2          |
  | 1000        | 3          |
  | 1000000     | 6          |
  | 1000000000  | 9          |
  +-------------+------------+

Quindi la complessità è O(log10(N)).


----------
Aritmagoni
----------

Aritmagono: figura a forma di poligono in cui, in corrispondenza di ogni vertice, è presente un numero racchiuso in un cerchio, mentre su ogni lato si trova un numero racchiuso in un riquadro.
Questo numero riquadrato è pari alla somma dei due numeri cerchiati (addendi) situati alle estremità del lato stesso.
Gli addendi (i numeri cerchiati) devono essere tutti maggiori di 0.

Esempio:

  Addendo (vertice)     Somma (lato)
      Cerchio             Quadrato
       /----\              +----+
       |    |              |    |
       \----/              +----+

Aritmagono quadrato/rettangolo (4 vertici (a,c,e,g) e 4 lati (b,d,f,h)):

      a           b           c
    /----\      +----+      /----\
    |    |------| 25 |------|    |
    \----/      +----+      \----/
      |                       |
      |                       |
    +----+                  +----+
  h | 18 |                  | 20 | d
    +----+                  +----+
      |                       |
      |                       |
    /----\      +----+      /----\
    |    |------| 13 |------|    |
    \----/      +----+      \----/
      g           f           e

  a + c = b = 25
  a + g = h = 18
  c + e = d = 20
  g + e = f = 13

Una possibile soluzione: g = 6, e = 7, c = 13, a = 12

; Funzione che crea un aritmagono
; vertex: numero di vertici del poligono
; max-val: valore massimo per gli addendi
; Restituisce una lista con due elementi:
; 1) aritmagono completo
; 2) aritmagono senza addendi (quiz)
(define (make vertex max-val)
  (local (addendi somme arit quiz)
    ; creazione degli addendi (uno per ogni vertice)
    (setq addendi (map (curry + 1) (rand max-val vertex)))
    ;(println addendi)
    ; creazione delle somme (una per ogni lato)
    (setq somme '())
    (for (i 0 (- vertex 2))
      (push (+ (addendi i) (addendi (+ i 1))) somme -1))
    ; aggiunge l'ultima somma (ultimo addendo + primo addendo))
    (push (+ (addendi -1) (addendi 0)) somme -1)
    ;(println somme)
    ; creazione dell'aritmagono (lista di addendi e somme alternati)
    (setq arit (flat (transpose (list addendi somme))))
    (setq quiz (flat (transpose (list (dup '+ vertex) somme))))
    (list arit quiz)))

Proviamo:

(seed (time-of-day) true)

(setq a1 (make 4 10))
;-> ((10 18 8 12 4 6 2 12) (+ 18 + 12 + 6 + 12))

(setq a2 (make 3 10))
;-> ((7 12 5 6 1 8) (+ 12 + 6 + 8))

(setq a3 (make 10 50))
;-> ((35 61 26 34 8 56 48 56 8 54 46 81 35 51 16 38 22 26 4 39)
;->  (+ 61 + 34 + 56 + 56 + 54 + 81 + 51 + 38 + 26 + 39))

; Funzione che risolve un quiz aritmagono
; Input:  
; quiz = quiz aritmagono (es: '(+ 25 + 20 + 13 + 18))
; show = true o nil (true mostra tutte le soluzioni costruite)
; Output: lista delle soluzioni (es. '((6 25 19 20 1 13 12 18) ...))
(define (solve quiz show)
  (local (sol somme max-val cur-sol cur-add)
    ; lista delle soluzioni
    (setq sol '())
    ; lista delle somme
    (setq somme (filter integer? quiz))
    (setq max-val (apply max somme))
    ; Ciclo che costruisce le possibili soluzioni... 
    ; (da 1 al valore massimo delle somme)
    (for (k 1 max-val)
      ; addendo corrente
      (setq cur-add k)
      (setq cur-sol (list cur-add))
      ; ciclo per ogni somma...
      (dolist (el somme)
        ; inserisce la somma in cur-sol
        (push el cur-sol -1)
        ; inserisce il relativo addendo in cur-sol
        (push (- el cur-add) cur-sol -1)
        ; addendo corrente
        (setq cur-add (- el cur-add)))
      (if show (println cur-sol))
      ; la soluzione corrente è valida solo se:
      ; 1) tutti i numeri sono maggiori di 0
      ; 2) il primo e l'ultimo numero di cur-sol sono uguali
      (when (and (for-all (fn(x) (> x 0)) cur-sol)
                 (= (cur-sol 0) (cur-sol -1)))
            ; l'ultimo addendo serve solo per verificare
            ; la validità della soluzione corrente
            (pop cur-sol -1)
            (push cur-sol sol -1)))
    sol))

Proviamo:

(setq a '(+ 25 + 20 + 13 + 18))
(solve a true)
;-> (1 25 24 20 -4 13 17 18 1)
;-> (2 25 23 20 -3 13 16 18 2)
;-> ...
;-> (24 25 1 20 19 13 -6 18 24)
;-> (25 25 0 20 20 13 -7 18 25)
;-> ((6 25 19 20 1 13 12 18)
;->  (7 25 18 20 2 13 11 18)
;->  (8 25 17 20 3 13 10 18)
;->  (9 25 16 20 4 13 9 18)
;->  (10 25 15 20 5 13 8 18)
;->  (11 25 14 20 6 13 7 18)
;->  (12 25 13 20 7 13 6 18)
;->  (13 25 12 20 8 13 5 18)
;->  (14 25 11 20 9 13 4 18)
;->  (15 25 10 20 10 13 3 18)
;->  (16 25 9 20 11 13 2 18)
;->  (17 25 8 20 12 13 1 18))

(solve (a1 1))
;-> ((7 18 11 12 1 6 5 12) (8 18 10 12 2 6 4 12) (9 18 9 12 3 6 3 12)
;->  (10 18 8 12 4 6 2 12) (11 18 7 12 5 6 1 12))

(solve (a2 1))
;-> ((7 12 5 6 1 8))

(solve (a3 1))
;-> ((28 61 33 34 1 56 55 56 1 54 53 81 28 51 23 38 15 26 11 39)
;->  (29 61 32 34 2 56 54 56 2 54 52 81 29 51 22 38 16 26 10 39)
;->  (30 61 31 34 3 56 53 56 3 54 51 81 30 51 21 38 17 26 9 39)
;->  (31 61 30 34 4 56 52 56 4 54 50 81 31 51 20 38 18 26 8 39)
;->  (32 61 29 34 5 56 51 56 5 54 49 81 32 51 19 38 19 26 7 39)
;->  (33 61 28 34 6 56 50 56 6 54 48 81 33 51 18 38 20 26 6 39)
;->  (34 61 27 34 7 56 49 56 7 54 47 81 34 51 17 38 21 26 5 39)
;->  (35 61 26 34 8 56 48 56 8 54 46 81 35 51 16 38 22 26 4 39)
;->  (36 61 25 34 9 56 47 56 9 54 45 81 36 51 15 38 23 26 3 39)
;->  (37 61 24 34 10 56 46 56 10 54 44 81 37 51 14 38 24 26 2 39)
;->  (38 61 23 34 11 56 45 56 11 54 43 81 38 51 13 38 25 26 1 39))

(setq a4 (make 3 30))
;-> ((1 29 28 37 9 10) (+ 29 + 37 + 10))
(solve (a4 1))
;-> ((1 29 28 37 9 10))

Comunque non tutti gli aritmagoni sono risolvibili se scegliamo le somme in modo casuale.
Per esempio l'aritmagono (+ 30 + 38 + 22 + 10) non ha soluzioni:

(setq b '(+ 30 + 38 + 22 + 10))
(solve b)
;-> ()

; Funzione che verifica la correttezza di un aritmagono
; Input: arit (es: '(15 25 10 20 10 13 3 18))
(define (check arit)
  ; copia il primo addendo alla fine dell'aritmagono
  (push (arit 0) arit -1)
  (setq len (length arit))
  (setq error nil)
  (for (i 1 (- len 1) 2 error)
    (if (!= (arit i) (+ (arit (- i 1)) (arit (+ i 1))))
        (setq error true)))
  (not error))

Proviamo:

(setq s '(6 25 19 20 1 13 12 18))
(check s)
;-> true

(setq s '(5 25 19 20 1 13 12 18))
(check s)
;-> nil


----------------
Trovare l'errore
----------------

Determinare l'errore algebrico che commettiamo nei seguenti passaggi:

                  2 = 2
              3 - 1 = 6 - 4
              1 - 3 = 4 - 6
        1 - 3 + 9/4 = 4 - 6 + 9/4
  1 - 2*(3/2) + 9/4 = 4 - 4*(3/2) + 9/4
        (1 - 3/2)^2 = (2 - 3/2)^2
            1 - 3/2 = 2 - 3/2
                  1 = 2

L'errore si trova nel passaggio in cui abbiamo estratto la radice quadrata di entrambi i membri della seguente equazione:

  (1 - 3/2)^2 = (2 - 3/2)^2

arrivando a scrivere:

  1 - 3/2 = 2 - 3/2

un'operazione che ha trascurato i segni negativi, i quali devono invece essere presi in considerazione.
Avremmo dovuto considerare i valori assoluti, in questo modo:

  abs((1 - 3/2)^2) = abs((2 - 3/2)^2)

il che ci avrebbe condotto a:

  abs(1/2) = abs(-1/2)

 giungendo a un risultato del tutto ragionevole (e corretto):

  1/2 = 1/2

Ignorare la corretta estrazione della radice quadrata può portare a risultati errati e assurdi.


-----------------------------
Piramide di frazioni unitarie
-----------------------------

Consideriamo una piramide con la seguente configurazione:

                           +---------+
                           |   1/1   |
                      +----+----+----+----+
                      |   1/2   |         |
                 +----+----+----+----+----+----+
                 |   1/3   |         |         |
            +----+----+----+----+----+----+----+----+
            |   1/4   |         |         |         |
       +----+----+----+----+----+----+----+----+----+----+
       |   1/5   |         |         |         |         |
  +----+----+----+----+----+----+----+----+----+----+----+----+
  ...

Riempire la piramide con frazioni unitarie in modo che il numero in ogni blocco è dato dalla somma dei numeri dei due blocchi sottostanti:

                           +---------+
                           |   1/1   |
                      +----+----+----+----+
                      |   1/2   |   1/2   |
                 +----+----+----+----+----+----+
                 |   1/3   |   1/6   |   1/3   |
            +----+----+----+----+----+----+----+----+
            |   1/4   |   1/12  |   1/12  |   1/4   |
       +----+----+----+----+----+----+----+----+----+----+
       |   1/5   |   1/20  |   1/30  |   1/20  |   1/5   |
  +----+----+----+----+----+----+----+----+----+----+----+----+
  ...

Formula:

            (m - 1)!*(n - 1)!
  a(m,n) = -------------------
              (m + n - 1)!

(define (fact-i num)
"Calculate the factorial of an integer number"
  (if (zero? num)
      1L
      (let (out 1L)
        (for (x 1L num)
          (setq out (* out x))))))

(define (a m n)
  (letn ( (a (* (fact-i (- m 1)) (fact-i (- n 1))))
          (b (fact-i (+ m n -1)))
          (g (gcd a b)) )
    (list (div a g) (div b g))))

Riga 1:
(a 1 1)
;-> (1 1)

Riga 2:
(a 1 2)
;-> (1 2)
(a 2 1)
;-> (1 2)

Riga 3:
(a 1 3)
;-> (1 3)
(a 2 2)
;-> (1 6)
(a 3 1)
;-> (1 3)

Riga 4:
(a 1 4)
;-> (1 4)
(a 2 3)
;-> (1 12)
(a 3 2)
;-> (1 12)
(a 4 1)
;-> (1 4)

Riga 5:
(a 5 1)
;-> (1 5)
(a 4 2)
;-> (1 20)
(a 3 3)
;-> (1 30)
(a 2 4)
;-> (1 20)
(a 1 5)
;-> (1 5)

; Funzione che genera i valori della piramide con n livelli
(define (pyra n)
  (for (i 1 n)
      (for (j 1 i)
        (print (a j (- i j -1)) {  }))
    (println)))

(pyra 6)
;-> (1 1)
;-> (1 2)  (1 2)
;-> (1 3)  (1 6)  (1 3)
;-> (1 4)  (1 12)  (1 12)  (1 4)
;-> (1 5)  (1 20)  (1 30)  (1 20)  (1 5)
;-> (1 6)  (1 30)  (1 60)  (1 60)  (1 30)  (1 6)

Vediamo come vengono impostati gli indici m e n della piramide e come si dimostra la formula a(m,n).
La formula si dimostra osservando che la piramide ha una struttura simile al triangolo di Pascal, con le somme al posto delle combinazioni e con una proprieta' particolare: tutti i valori sono frazioni unitarie.
Vediamo prima come si definiscono gli indici e poi come si ricava la formula.

1) Come si impostano gli indici m e n
-------------------------------------
La piramide ha questa disposizione:

                    (1,1)
                 (1,2) (2,1)
              (1,3) (2,2) (3,1)
           (1,4) (2,3) (3,2) (4,1)
        (1,5) (2,4) (3,3) (4,2) (5,1)

Gli indici (m,n) identificano la posizione di un blocco.
- m indica la posizione contando da sinistra verso destra.
- n indica la posizione contando da destra verso sinistra.

Più precisamente, nella riga r vale:

                 m + n = r + 1

Ad esempio, nella quinta riga:

  Posizione     m     n
  -----------------------
      1         1     5
      2         2     4
      3         3     3
      4         4     2
      5         5     1

Quindi la prima posizione di ogni riga ha m=1, mentre l'ultima ha n=1.
Questa scelta degli indici è particolarmente utile perchè consente di esprimere la relazione tra un blocco e i due blocchi
sottostanti in modo molto semplice.
Infatti:

             a(m,n) = a(m,n+1) + a(m+1,n), per m,n > 1.

Ai bordi della piramide abbiamo invece:

  a(1,n) = 1/n
  a(m,1) = 1/m

Queste sono le condizioni iniziali del problema.

2) Ricaviamo la formula
-----------------------
La formula che vogliamo dimostrare è:

            (m-1)! * (n-1)!
  a(m,n) = -----------------
               (m+n-1)!

Possiamo dimostrarla per induzione, sfruttando proprio la relazione ricorsiva della piramide.
Primo caso: i bordi.
Se m=1, la formula diventa:

            0! * (n-1)!
  a(1,n) = -------------
                n!

Semplificando:

  a(1,n) = 1/n

che corrisponde esattamente al bordo sinistro.

Analogamente, se n=1:

            (m-1)! * 0!
  a(m,1) = -------------
                m!

  a(m,1) = 1/m

Anche il bordo destro è quindi verificato.

Secondo caso: i blocchi interni.
Supponiamo che la formula sia valida per i due blocchi sottostanti:

              (m-1)! * n!
  a(m,n+1) = -------------
                (m+n)!

              m! * (n-1)!
  a(m+1,n) = -------------
                (m+n)!

Per la regola di costruzione della piramide:

  a(m,n) = a(m,n+1) + a(m+1,n)

Sostituiamo le due espressioni:

            (m-1)! * n!     m! * (n-1)!
  a(m,n) = ------------- + -------------
               (m+n)!          (m+n)!

Raccogliamo il fattore comune:

            (m-1)! * (n-1)!
  a(m,n) = ----------------- * (n + m)
                (m+n)!

Poichè:

  (m+n)! = (m+n) * (m+n-1)!

otteniamo:

            (m-1)! * (n-1)!
  a(m,n) = -----------------
               (m+n-1)!

La formula è dunque dimostrata.
La formula si può anche scrivere come:

                        1
    a(m,n) = ------------------------
              (m+n-1) * C(m+n-2,m-1)

dove C indica il coefficiente binomiale.
Quindi il denominatore della frazione unitaria è legato ai coefficienti binomiali del triangolo di Pascal.

Ad esempio, per la riga 5:

    a(1,5) = 1/5
    a(2,4) = 1/20
    a(3,3) = 1/30
    a(4,2) = 1/20
    a(5,1) = 1/5

La simmetria della piramide deriva direttamente dalla simmetria della formula rispetto a m e n.

Gli indici m e n rappresentano le distanze dai due bordi della piramide, e la formula fattoriale nasce dalla relazione di somma
tra i blocchi sottostanti.
Nel codice:
    (a j (- i j -1))
è corretto: identifica proprio il blocco in posizione j della riga i.


-------------------------------------------
Area dei triangoli interni ad un rettangolo
-------------------------------------------

Nella figura seguente abbiamo un rettangolo e un punto M al suo interno.

  A                    D
   +------------------+
   |                  |
   |   .              |
   |   M              |
   |                  |
   +------------------+
  B                    C

La larghezza del rettangolo (AD e BC) vale x.
L'altezza del rettangolo (AB e DC) vale y.
Il vertice B del rettangolo si trova al punto (0,0) del piano cartesiano.
Il punto M si trova alle coordinate (x1,y1).
Trovare l'area dei quattro triangoli: AMB, AMD, BMC e CMD.

Poichè il vertice B si trova nell'origine (0,0), le coordinate
dei quattro vertici sono:

  A = (0,y)
  B = (0,0)
  C = (x,0)
  D = (x,y)

Il punto interno M ha coordinate (x1,y1).

L'area di un triangolo con base b e altezza h è:

  Area = (b * h) / 2

1) Triangolo AMB
----------------
La base AB misura y e la distanza di M dalla retta AB è x1.

  AMB = (x1 * y) / 2

2) Triangolo AMD
----------------
La base AD misura x e la distanza di M dalla retta AD è y-y1.

  AMD = (x * (y-y1)) / 2

3) Triangolo BMC
----------------
La base BC misura x e la distanza di M dalla retta BC è y1.

  BMC = (x * y1) / 2

4) Triangolo CMD
----------------
La base DC misura y e la distanza di M dalla retta DC è x-x1.

  CMD = ((x-x1) * y) / 2

Verifica
--------
La somma delle aree dei quattro triangoli deve essere uguale all'area del rettangolo:

  AMB + AMD + BMC + CMD = x * y

Sostituendo:

  (x1*y)/2 + (x*(y-y1))/2 + (x*y1)/2 + ((x-x1)*y)/2

Raccogliendo:

  = (x*y)/2 + (x*y)/2

  = x*y

La verifica è quindi soddisfatta.

Considerando sempre la stessa figura (rettangolo con punto interno) supponiamo di conoscere soltanto il valore dell'area di tre triangoli. 
Come calcolare l'area del quarto triangolo?
Esempio: 
Date le aree AMD = 25, CMD = 28, BMC = 15, quanto vale l'area di AMB?

  A                    D
   +------------------+
   |                  |
   |   .              |
   |   M              |
   |                  |
   +------------------+
  B                    C

Vedi figura "area-tri-in-rect.jpg" nella cartella "data".

Tracciamo un segmento che passa per M ed è parallelo ai lati AD e BC.
Il segmento interseca il lato AB in un punto E e il lato CD in un punto F.
L'area del rettangolo EFCB vale il doppio dell'area del triangolo BMC:
  area(EFCB) = 2*15 = 30
L'area del rettangolo EFDA vale il doppio dell'area del triangolo AMD:
  area(EFDA) = 2*25 = 50
Quindi l'area totale del rettangolo vale:

   area(ABCD) = area(EFCB) + area(EFDA) = 30 + 50 = 80

Adesso possiamo calcolare l'area del triangolo AMB che vale:

   area(AMB) = area(ABCD) - area(BMC) - area(CMD) - area(AMD) =
             = 80 - 15 - 28 - 25 = 12


---------------------
La sequenza Screaming
---------------------

La sequenza screaming è costruita con tutti i numeri decimali che in esadecimale hanno una rappresentazione costituita soltanto dalla lettera A.

Esempio:
A, AA, AAA, AAAA, ecc...

Sequenza OEIS A325911:
Screaming numbers in base 16: numbers whose hexadecimal representation is AAAAAAA...
  10, 170, 2730, 43690, 699050, 11184810, 178956970, 2863311530,
  45812984490, 733007751850, 11728124029610, 187649984473770,
  3002399751580330, 48038396025285290, 768614336404564650,
  12297829382473034410, 196765270119568550570, 3148244321913096809130, ...

Invece di convertire ogni numero naturale in esadecimale e vedere se la sua rappresentazione contiene solo lettere A, possiamo osservare che ogni numero esadecimale con sole letttere soddisfa la formula:

  a(n) = Sum[i=0,n]10*16^(i)

oppure la formula:

  a(n) = 10 * ((16^n - 1) / 15)

Dimostrazione della formula: a(n) = 10*((16^(n-1))/15)
Vogliamo dimostrare che il numero decimale la cui rappresentazione
esadecimale contiene esclusivamente la lettera A ripetuta n volte
è dato da:

    a(n) = 10 * ((16^n - 1) / 15)

1) Rappresentazione esadecimale
--------------------------------
In base 16, ogni cifra ha un valore compreso tra 0 e 15.
La cifra esadecimale A corrisponde al valore decimale 10.
Pertanto, il numero esadecimale composto da n cifre A può essere scritto come:

    (AAA...A) base 16

Applicando la regola di conversione da base 16 a base 10,
otteniamo:

    a(n) = 10*16^(n-1) + 10*16^(n-2) + ... + 10*16^1 + 10*16^0

Raccogliendo il fattore 10:

    a(n) = 10 * (16^(n-1) + 16^(n-2) + ... + 16 + 1)

2) Applicazione della serie geometrica
---------------------------------------
La somma tra parentesi è una serie geometrica finita:

    S = 1 + 16 + 16^2 + ... + 16^(n-1)

Ricordiamo la formula della somma dei primi n termini di una
progressione geometrica:

    S = (q^n - 1) / (q - 1)

dove q è la ragione della progressione.
Nel nostro caso q = 16, quindi:

    S = (16^n - 1) / (16 - 1)
    S = (16^n - 1) / 15

3) Formula finale
------------------

Sostituendo nella precedente espressione:

    a(n) = 10 * ((16^n - 1) / 15)

Quindi la formula cercata è:

    a(n) = 10 * ((16^n - 1) / 15)

Esempi:
   n    Esadecimale    Decimale
  --------------------------------
   1       A               10
   2       AA             170
   3       AAA           2730
   4       AAAA         43690
   5       AAAAA       699050

(define (** num power)
"Calculate the integer power of an integer"
  (if (zero? power) 1L
      (let (out 1L)
        (dotimes (i power)
          (setq out (* out num))))))

(define (scream limite)
  (let (out '())
    (for (num 1 limite)
      (push (* 10L (/ (- (** 16L num) 1L) 15L)) out -1))
    out))

(scream 15)
;-> (10L 170L 2730L 43690L 699050L 11184810L 178956970L 2863311530L
;->  45812984490L 733007751850L 11728124029610L 187649984473770L
;->  3002399751580330L 48038396025285290L 768614336404564650L)


-----------------------
Fax number of the beast
-----------------------

Il numero della Bestia (il Diavolo) vale 666.
In genere i numeri di fax sono formati dal numero del telefono associato + 1.
Quindi il numero di fax della Bestia è 667 (666 + 1).

Sequenza OEIS A138563:
Beastly fax numbers: numbers containing the fax number of the Beast (667, one more than its regular number) in their decimal expansion.
  667, 1667, 2667, 3667, 4667, 5667, 6667, 6670, 6671, 6672, 6673, 6674,
  6675, 6676, 6677, 6678, 6679, 7667, 8667, 9667, 10667, 11667, 12667,
  13667, 14667, 15667, 16667, 16670, 16671, 16672, 16673, 16674, 16675,
  16676, 16677, 16678, ...

(define (fax limite)
  (let (out '())
    (for (num 1 limite)
      (if (find "667" (string num))
          (push num out -1)))
    out))

(fax 16678)
;-> (667 1667 2667 3667 4667 5667 6667 6670 6671 6672 6673 6674
;->  6675 6676 6677 6678 6679 7667 8667 9667 10667 11667 12667
;->  13667 14667 15667 16667 16670 16671 16672 16673 16674 16675
;->  16676 16677 16678)


-----------------------------------------------------------------
Memorizzare pi greco e la costante di Eulero (costante di Nepero)
-----------------------------------------------------------------

PI = 3.141592653589793238...
Ave o Roma o Madre gagliarda di latine virtù che tanto luminoso splendore prodiga spargesti con la tua saggezza...
3   1 4    1 5     9         2  6      5     3   5     8        9         7       9         3   2  3   8
(setq s "Ave o Roma o Madre gagliarda di latine virtù che tanto luminoso splendore prodiga spargesti con la tua saggezza")
(map length (parse s " "))
;-> (3 1 4 1 5 9 2 6 5 3 5 8 9 7 9 3 2 3 8)
(push "." (join (map string (map length (parse s " ")))) 1)
;-> "3.141592653589793238"

E = 2.718281828459...
La fedeltà è promessa
2  7       1 8
La felicità è speranza
2  8        1 8
La gioventù sola resta illusione
2  8        4    5     9
(setq s "La fedeltà è promessa La felicità è speranza La gioventù sola resta illusione")
(map length (parse s " "))
;-> (2 7 1 8 2 8 1 8 2 8 4 5 9)
(push "." (join (map string (map length (parse s " ")))) 1)
;-> "2.718281828459"


-------------------
Nessun numero primo
-------------------

Determinare la sequenza dei numeri che hanno le seguenti proprietà:
  Nessun termine della sequenza è un numero primo.
  Nessuna somma di 2 termini consecutivi è un numero primo.
  Nessuna somma di 3 termini consecutivi è un numero primo.
  Nessuna somma di 4 termini consecutivi è un numero primo.
  ...
  Nessuna somma di k termini consecutivi è un numero primo, e così via...
  Nessun termine si ripete.
  Per ogni termine, si sceglie sempre il più piccolo numero disponibile che
  rispetti le regole suddette.

Sequenza OEIS A254337:
Lexicographically earliest sequence of distinct numbers such that no sum of consecutive terms is prime.
  0, 1, 8, 6, 10, 14, 12, 4, 20, 16, 24, 18, 22, 28, 26, 34, 30, 32, 36, 40,
  42, 46, 38, 44, 52, 48, 54, 50, 58, 56, 62, 64, 60, 66, 68, 72, 70, 74, 80,
  76, 78, 86, 82, 84, 90, 92, 94, 88, 98, 96, 104, 100, 102, 108, 110, 112,
  114, 106, 116, 122, 118, 120, 124, 126, 130, 132, 134, 128, 138, 136, 142,
  140, 144, 146, 148, 150, 154, 152, 156, 158, ...

(define (prime? num)
"Check if a number is prime"
   (if (< num 2) nil
       (= 1 (length (factor num)))))

(define (no-prime-sum cur out)
  (local (stop lst)
    (setq stop nil)
    (setq lst '())
    (dolist (el (reverse out) stop)
      (push el lst -1)
      (if (prime? (+ cur (apply + lst)))
          (setq stop true)))
    (if stop nil cur)))

(define (noprime limite)
  (local (out k found cur) 
    (setq out '(0 1))
    (setq k 2)
    (while (< k limite)
      (setq found nil)
      (setq cur 1)
      (until found
        (if (and (not (prime? cur))
                (not (find cur out))
                (no-prime-sum cur out))
          (begin
            (push cur out -1)
            (setq found true))
          ;else
          (++ cur)))
      (++ k))
    out))

Vediamo le due funzioni riscritte con commenti estesi.
Il punto centrale di 'no-prime-sum' è l'uso di (push el lst -1).
A ogni iterazione viene esteso il blocco di termini consecutivi da verificare:
- Prima iterazione: cur + ultimo
- Seconda iterazione: cur + ultimo + penultimo
- Terza iterazione: cur + ultimo + penultimo + terzultimo
- E così via, fino al primo termine della sequenza.
In questo modo vengono controllate tutte le possibili somme di termini consecutivi che terminano con il candidato 'cur', senza dover generare preventivamente tutte le sottosequenze.

(define (no-prime-sum cur out)
"Check that no sum of consecutive terms ending with cur is prime"
  (local (stop lst)
    ; Inizializza la variabile che segnala la presenza di una somma
    ; prima. Viene utilizzata anche come condizione di interruzione
    ; del ciclo dolist.
    (setq stop nil)
    ; Lista temporanea che conterra' i termini consecutivi da sommare.
    (setq lst '())
    ; Esamina i termini gia' inseriti nella sequenza, partendo
    ; dall'ultimo e procedendo verso il primo.
    (dolist (el (reverse out) stop)
      ; Aggiunge il termine corrente alla lista delle somme parziali.
      ; In questo modo lst contiene sempre un blocco di termini
      ; consecutivi che termina con l'ultimo termine della sequenza.
      (push el lst -1)
      ; Calcola la somma dei termini selezionati e aggiunge cur.
      ; Se il risultato e' primo, la sequenza non rispetta la regola.
      (if (prime? (+ cur (apply + lst)))
          ; Non e' necessario proseguire: e' sufficiente una sola
          ; somma prima per scartare il candidato.
          (setq stop true)))
    ; Se e' stata trovata almeno una somma prima restituisce nil.
    ; Altrimenti restituisce cur, confermando che il candidato
    ; rispetta tutte le condizioni.
    (if stop nil cur)))

(define (noprime limite)
"Generate the lexicographically earliest sequence with no prime consecutive sums"
  (local (out k found cur)
    ; La sequenza comincia con 0 e 1, come previsto dalla definizione.
    (setq out '(0 1))
    ; Il numero di termini gia' presenti nella sequenza.
    (setq k 2)
    ; Continua fino a raggiungere il numero di termini richiesto.
    (while (< k limite)
      ; Indica se e' stato trovato il prossimo termine valido.
      (setq found nil)
      ; Ogni ricerca riparte dal piu' piccolo intero positivo.
      (setq cur 1)
      ; Cerca il piu' piccolo candidato che soddisfi tutte le regole.
      (until found
        ; Un candidato e' accettabile se:
        ; 1) Non e' un numero primo.
        ; 2) Non e' gia' presente nella sequenza.
        ; 3) Non produce somme prime con alcun blocco di termini
        ;    consecutivi precedenti.
        (if (and (not (prime? cur))
                 (not (find cur out))
                 (no-prime-sum cur out))
          (begin
            ; Inserisce il candidato in fondo alla sequenza.
            (push cur out -1)
            ; Segnala che il termine e' stato trovato.
            (setq found true))
          ; Se il candidato non e' valido, prova il successivo.
          (++ cur)))
      ; Aggiorna il numero di termini presenti nella sequenza.
      (++ k))
    ; Restituisce la sequenza completa.
    out))

(noprime 80)
;-> (0 1 8 6 10 14 12 4 20 16 24 18 22 28 26 34 30 32 36 40
;->  42 46 38 44 52 48 54 50 58 56 62 64 60 66 68 72 70 74 80
;->  76 78 86 82 84 90 92 94 88 98 96 104 100 102 108 110 112
;->  114 106 116 122 118 120 124 126 130 132 134 128 138 136 142
;->  140 144 146 148 150 154 152 156 158)


--------------------
Sequenze paradossali
--------------------

The Russell's Paradox Sequence (OEIS A053169)
---------------------------------------------
Definita come: "n appartiene a questa successione se e solo se n NON appartiene alla successione A_n". Ad esempio, il 40 è incluso perché non fa parte della successione OEIS A000040 (quella dei numeri primi).
Il paradosso emerge in corrispondenza di n = 53169: se 53169 appartiene alla successione A053169, allora, per definizione, non può appartenervi.
Se invece non appartiene alla successione A053169, allora deve necessariamente appartenervi.

Sequenza OEIS A053169:
A paradoxical sequence: a positive integer n is in this sequence if and only if n is not in sequence A_n in the database.
  4, 7, 9, 11, 12, 13, 15, 17, 18, 20, 21, 22, 23, 24, 25, 28, 29, 30, 31,
  32, 33, 34, 35, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51,
  53, 54, 55, 56, 57, 58, 60, 61, 63, 64, 65, 66, 67, 68, 70, 71, 73, 74,
  75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92,
  93, 94, 95, 96, 97, 98, 99, 100, ...

Self-Containing Sequences (OEIS A053873)
----------------------------------------
Il complemento al paradosso di cui sopra.
Elenca i numeri n che compaiono effettivamente nella successione A(n) (come, ad esempio, 2808, dato che 2808 è un numero composto presente nella successione OEIS A002808).
Poiché la successione A053169 è indecidibile in corrispondenza di 53169, è parimenti impossibile stabilire se 53169 appartenga o meno a questa successione.

Sequenza A053873
Numbers n such that OEIS sequence A_n contains n.
  1, 2, 3, 5, 6, 8, 10, 14, 16, 19, 26, 27, 36, 37, 52, 59, 62, 69, 72, 115,
  119, 120, 121, 134, 161, 164, 174, 177, 188, 189, 190, 193, 194, 195, 196,
  209, 224, 265, 267, 277, ...


----------------------------
Giorno progressivo dell'anno
----------------------------

Scriviamo una funzione che prende una data in forma (anno mese giorno) e restituisce il numero progressivo del giorno dell'anno.
L'anno serve per calcolare se è bisestile (28 o 29 giorni a febbraio).
Esempi:
  (2001 1 1) -> 1
  (2003 2 1) -> 32

La regola per l'anno bisestile è:
- Divisibile per 400: bisestile.
- Divisibile per 100, ma non per 400: non bisestile.
- Divisibile per 4, ma non per 100: bisestile.

(define (giorno data)
  (letn ((anno (data 0))
         (mese (data 1))
         (giorno (data 2))
         (mesi '(31 28 31 30 31 30 31 31 30 31 30 31)))
    (if (or (= (% anno 400) 0)
            (and (= (% anno 4) 0) (!= (% anno 100) 0)))
        (setf (mesi 1) 29))
    (+ giorno (apply + (slice mesi 0 (- mese 1))))))

Proviamo:

(giorno '(2001 1 1))   
;-> 1
(giorno '(2003 2 1))
;-> 32
(giorno '(2000 3 1))
;-> 61
(giorno '(2001 12 31))
;-> 365
(giorno '(2004 12 31))
;-> 366

15 marzo 1985
Viene registrato il primo dominio internet della storia: www.symbolics.com
(giorno '(1985 3 15))
;-> 74

Il linguaggio Lisp è nato nel 1958, ideato da John McCarthy presso il MIT.
Non esiste un giorno specifico per la concezione del linguaggio nel 1958, ma la data storica più precisa celebrata come "compleanno" ufficiale del Lisp è il 16 aprile (1959).
A seconda della tappa storica presa come riferimento, si distinguono tre momenti chiave:
- Settembre 1958. Avvio ufficiale del progetto di ricerca al MIT da parte di John McCarthy per la creazione del linguaggio (senza un giorno esatto registrato).
- 16 aprile 1959. Prima presentazione pubblica documentata del Lisp su un computer IBM 704.
- 15 maggio 1959. Rilascio del primo interprete funzionante del linguaggio.
(giorno '(1959 4 16))
;-> 106

============================================================================

