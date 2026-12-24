================

 NOTE LIBERE 41

================

  2 x 78 = 156 = 39 x 4

-----------
Orari primi
-----------

Consideriamo gli orari della forma HH:MM:SS,
dove H (ore) 00<=H<24, MM (minuti) 00<=MM<60 e SS (secondi) 00<SS<60.
In una giornata quanti orari sono numeri primi?
Esempio:
03:40:21 --> 34021 (non primo)
03:24:11 --> 32411 (primo)

Sequenza OEIS A050246:
Digital clock primes.
  2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 101,
  103, 107, 109, 113, 127, 131, 137, 139, 149, 151, 157, 211, 223, 227,
  229, 233, 239, 241, 251, 257, 307, 311, 313, 317, 331, 337, 347, 349,
  353, 359, 401, 409, 419, 421, 431, 433, 439, 443, ...

(define (prime? num)
"Check if a number is prime"
   (if (< num 2) nil
       (= 1 (length (factor num)))))

(define (prime-time)
  (local (out num)
    (setq out '())
    (for (h 0 23)
      (for (m 0 59)
        (for (s 0 59)
          (setq num (int (format "%02d%02d%02d" h m s) 0 10))
          (if (prime? num)
            (push (format "%02d%02d%02d" h m s) out -1)))))
    out))

(setq primi (prime-time))
;-> ("000002" "000003" "000005" "000007" "000011" "000013" "000017"
;->  "000019" "000023" "000029" "000031" "000037" "000041" "000043"
;->  ...
;->  "235559" "235601" "235607" "235621" "235723" "235747" "235751"
;->  "235811" "235813" "235849" "235901" "235919" "235927" "235951")

(length primi)
;-> 7669

Calcoliamo i numeri della sequenza:

(map (fn(x) (int x 0 10)) (slice primi 0 56))
;-> (2 3 5 7 11 13 17 19 23 29 31 37 41 43 47 53 59 101
;->  103 107 109 113 127 131 137 139 149 151 157 211 223 227
;->  229 233 239 241 251 257 307 311 313 317 331 337 347 349
;->  353 359 401 409 419 421 431 433 439 443)

In una giornata abbiamo 24*60*60 = 86400 orari (numeri) nel formato HH:MM:SS.

(div (length primi) (* 24 60 60))
;-> 0.08876157407407408 ; ~8.88% di orari (numeri) primi.

Adesso calcoliamo gli orari in cui sono primi HH, MM, SS e HH:MM:SS.

(define (prime-time-all)
  (local (out num)
    (setq out '())
    (for (h 0 23)
      (for (m 0 59)
        (for (s 0 59)
          (setq num (int (format "%02d%02d%02d" h m s) 0 10))
          (if (and (prime? h) (prime? m) (prime? s) (prime? num))
            (push (format "%02d%02d%02d" h m s) out -1)))))
    out))

(setq primi-all (prime-time-all))
(length primi-all)
;-> 524

(map (fn(x) (int x 0 10)) (slice primi-all 0 56))
;-> (20219 20231 20323 20341 20347 20353 20359 20507 20543 20707 20717 20719
;->  20731 20743 20747 20753 20759 21107 21143 21313 21317 21319 21323 21341
;->  21347 21713 21737 21911 21929 21937 21943 22303 22307 22343 22907 22937
;->  22943 23117 23131 23143 23159 23719 23741 23743 23747 23753 24103 24107
;->  24113 24137 24317 24329 24337 24359 25303 25307)

Questa sequenza non si trova in OEIS (Dicembre 2026).


----------------------
Galileo e i visitatori
----------------------

Questo problema di logica è stato formulato da Galileo Galilei per tenere lontani i troppi visitatori che lo assillavano.
Egli fece mettere davanti alla sua porta un servo con un foglio in cui erano scritti i seguenti numeri: 5 10 2 9 8 4 6 7 3 1.
Chi voleva incontrare Galilei doveva indovinare la regola con cui erano ordinati i numeri.

Soluzione:
  I numeri sono in ordine alfabetico (crescente)
  (Cinque Dieci Due Nove Otto Quattro Sei Sette Tre Uno)

Altro problema
Completare la seguente sequenza: (12 6) (10 5) (8 4) (6 3) (4 ?)

Soluzione: (4 7)
  12 (dodici) è composto da 6 lettere,
  10 (dieci) è composto da 5 lettere,
  8 (otto) è composto da 4 lettere,
  6 (sei) è composto da 3 lettere,
  4 (quattro) è composto da 7 lettere


---------------------
Allacciarsi le scarpe
---------------------

Esistono diversi modi di allacciarsi le scarpe.
Vediamo due metodi e calcoliamo la lunghezza di ogni laccio.

1) Allaccio ad incrocio

  \    /
   |  |
   A  B
    \/
    /\
   O  O
    \/
    /\
   O--Z

2) Allaccio a scala

  \    /
   |  |
   A  B         A
     /           \
    /             \
   O--O    +       \
     /              \
    /                \
   O--Z               Z

Definizioni
  A e B sono gli occhielli in cima alla scarpa.
  O e Z sono gli occhielli in fondo alla scarpa.
  no: Numero di coppie di occhielli
  dh: Distanza tra due occhielli in orizzontale (es. da A a B)
  dv: Distanza tra due occhielli in verticale (es. da O a Z)

Calcoliamo la lunghezza dei lacci che vanno da A a B (non consideriamo quello che serve per annodare i lacci).

1) Incrocio
  numero di incroci = 2 * (no - 1)
  lunghezza tratto diagonale = sqrt(dh^2 + dv^2)
  numero di tratti orizzontali = 1
  lunghezza tratto orizzontale = dh
  L1 =  dh + (2 * (no - 1)) * sqrt(dh^2 + dv^2)

2) Scala
  numero di incroci = (no - 1)
  lunghezza tratto diagonale = sqrt(dh^2 + dv^2)
  numero di tratti orizzontali = 1
  lunghezza tratto orizzontale = dh
  numero di tratti AZ = 1
  lunghezza tratto AZ = sqrt(((no - 1)*dv)^2 + dh^2)
  L2 = dh + AZ + (no - 1) * sqrt(dh^2 + dv^2)

(define (lacci no dh dv)
  (letn ( (n (sub no 1)) (diag (sqrt (add (mul dh dh) (mul dv dv))) )
         (az (sqrt (add (pow (mul n dv) 2) (mul dh dh))))
         (l1 (add dh (mul 2 n diag)))
         (l2 (add dh az (mul n diag))))
    (list l1 l2)))

Proviamo:

(lacci 6 3 1.5)
;-> (36.54101966249685 27.84825704195018)
(lacci 4 2.5 2)
;-> (21.70937271229855 18.60468635614927)


-----------------------------
La chiatta e i lingotti d'oro
-----------------------------

In un lago galleggia una chiatta che contiene dei lingotti d'oro.
Se i lingotti vengono gettati in acqua, la superficie del lago si alzerà o si abbasserà?

Soluzione
---------
L'acqua del lago si abbasserà.
È vero che, quando si butta in acqua l'oro, il volume del lago tende ad aumentare, ma bisogna tenere conto del fatto che la chiatta si è alleggerita, e quindi pescherà di meno, spostando un minor volume di liquido.
Si tratta del Principio di Archimede.
Finché è depositato sulla chiatta l'oro contribuisce al pescaggio con il suo peso e sposta il volume d'acqua che corrisponde al suo peso stesso. Quando viene gettato in acqua, invece, sposta una quantità di liquido in proporzione del suo volume, cioè considerevolmente di meno, visto che si tratta di un materiale di peso specifico elevato (maggiore di quello dell'acqua).


-----------------------------------
N agenti per un lavoro L in tempo T
-----------------------------------

Abbiamo N agenti che svolgono un lavoro L in tempo T.
Analogamente avremo N1 agenti che svolgono un lavoro L1 in tempo T1.

Dati N, L e T vogliamo trovare le formule per calcolare:
1) N1 quando vengono dati anche L1 e T1
2) L1 quando vengono dati anche N1 e T1
3) T1 quando vengono dati anche N1 e L1

Esempio:
  3 orsi mangiano 3 capre in 2 giorni.
  Quanti orsi per mangiare 10 capre in 3 giorni?
  Quanti giorni con 4 orsi e 5 capre?
  Quante capre con 4 orsi e 2 giorni?

Il problema si risolve utilizzando una proporzionalità composta.
La soluzione presuppone che il lavoro sia divisibile e che la produttività degli agenti sia costante, senza dipendenze o interferenze tra agenti.
In altre parole, supponiamo che tutti gli agenti abbiano la stessa produttività e che il lavoro sia svolto a ritmo costante.

La quantità di lavoro svolta è proporzionale:
- Al numero di agenti N.
- Al tempo T.

Possiamo quindi scrivere:

  L = K * N * T

dove K è la produttività' di un singolo agente nell'unità di tempo.

Per il secondo caso:

  L1 = K * N1 * T1

Poichè K è lo stesso, uguagliamo le due espressioni:

  L / (N * T) = L1 / (N1 * T1)

Da questa relazione ricaviamo le tre formule:

  1) N1 = (N * L1 * T) / (L * T1)
  2) L1 = (L * N1 * T1) / (N * T)
  3) T1 = (L1 * N * T) / (L * N1)

Esempio: gli orsi e le capre
Dati iniziali:
  N = 3 orsi
  L = 3 capre
  T = 2 giorni
Quindi:
  K = 3 / (3 * 2) = 0.5
Ogni orso mangia mediamente mezza capra al giorno.
1) Quanti orsi per mangiare 10 capre in 3 giorni?
   N1 = (3 * 10 * 2) / (3 * 3) = 6.67
2) Quanti giorni con 4 orsi e 5 capre?
   T1 = (5 * 3 * 2) / (3 * 4) = 2.5
3) Quante capre con 4 orsi e 2 giorni?
   L1 = (3 * 4 * 2) / (3 * 2) = 4
I risultati sono valori medi matematici.

(define (solve N L T N1 L1 T1)
  (cond ((nil? N1)
          ; N1 = (N * L1 * T) / (L * T1)
          (setq N1 (div (mul N L1 T) (mul L T1))))
        ((nil? L1)
          ; L1 = (L * N1 * T1) / (N * T)
          (setq L1 (div (mul L N1 T1) (mul N T))))
        ((nil? T1)
          ; T1 = (L1 * N * T) / (L * N1)
          (setq T1 (div (mul L1 N T) (mul L N1)))))
  (list N1 L1 T1))

Proviamo:

(solve 3 3 2 nil 10 3)
;-> (6.666666666666667 10 3)
(solve 3 3 2 4 5 nil)
;-> (4 5 2.5)
(solve 3 3 2 4 nil 2)
;-> (4 4 2)

Se invece conosciamo solo una tra N1, L1 e T1, calcoliamo le formule per avere le altre due combinate.
Esempio:
  Sappiamo N, L, T e L1.
  Allora la formula vale: (N1 * T1) = (N * T * L1)/L

Quando conosciamo una sola delle tre variabili, non possiamo determinare separatamente le altre due: possiamo determinarne soltanto il prodotto o il rapporto indicato.

Partiamo dalla relazione fondamentale:

  L = K * N * T

e quindi:

  L1 = K * N1 * T1

Uguagliando ed eliminando K:

  N1 * T1 = (N * T * L1) / L

Possiamo ricavare le tre formule, ciascuna con una sola variabile nota tra N1, L1 e T1.

1) Conosciamo L1: calcolare N1 * T1
  N1 * T1 = (N * T * L1) / L

2) Conosciamo N1: calcolare L1 / T1
  L1 / T1 = (L * N1) / (N * T)

3) Conosciamo T1: calcolare N1 * L1
  N1 * L1 = (N * L * T1) / T


-------------------------
Il re e le mogli adultere
-------------------------

In una città governava un Re che conosceva tutti i segreti dei suoi sudditi.
In particolare conosceva tutte le mogli che avevano tradito il proprio marito e sapeva che erano 10 in totale.
Ogni suddito conosceva i nomi di tutte le donne adultere, ma non sapevano nulla della propria moglie.
Un giorno il Re emanò il seguente editto:

"Nella città ci sono 10 mogli adultere.
Ad ogni marito, che sia cosciente dell'infedeltà della propria sposa, è fatto obbligo, pena la sua stessa vita, di decapitarla e di esporne la testa sulla piazza centrale."

Il giorno dopo l'emanazione dell'editto, però, sulla piazza centrale non c'era alcuna testa mozza.
E così accadde il secondo giorno, il terzo, il quarto...
Invece, la mattina del decimo giorno nella piazza centrale furono trovate le dieci teste mozze delle adultere.
Qual'è la spiegazione di tutto ciò?

Soluzione
---------
Supponiamo che in tutta la città ci fosse una sola sposa infedele.
Il marito, ignorandone l'infedeltà, avrebbe allora pensato che tutte le donne, inclusa la sua, fossero fedeli.
Tuttavia, una volta a conoscenza dell'editto, si sarebbe reso conto che almeno un'adultera ci deve essere, altrimenti il proclama non avrebbe avuto ragione di essere.
Costei non poteva che essere la sua sposa, e quindi la sua testa sarebbe caduta nella prima nottata.
Se invece le spose infedeli fossero state due, i rispettivi mariti (ciascuno dei quali era a conoscenza dell'infedeltà della moglie dell'altro) si sarebbero aspettati di vedere la testa mozza dell'infedele il mattino del giorno successivo alla proclamazione dell'editto.
Non essendo successo nulla, ognuno dei due cornuti avrebbe preso coscienza del fatto che esisteva un'altra adultera oltre a quella di sua conoscenza, che non poteva essere che sua moglie.
Quinadi nel corso della seconda notte sarebbero cadute le due teste delle spose infedeli.
Nel caso in esame, giunti alla nona notte, ognuno dei dieci mariti traditi si aspettava la carneficina: se non era accaduto nulla neanche quella volta, significava che vi era una decima adultera, ed ognuno realizzò che si trattava della propria sposa.
È per questo motivo che, solo alla decima notte, i mariti traditi decapitarono le rispettive mogli.


-----------------------
Tipi di dati in newLISP
-----------------------

Analizzando 'newlisp.h' della versione 10.7.5, troviamo categorie e varianti dei tipi di dati utilizzati da newLISP.
Il valore dei tipi contiene anche dei bit aggiuntivi che identificano sottotipi.
Questa è la classificazione completa delle celle dichiarate nel file:

  +-------------------+-------------------------------+
  | Definizione       | Significato                   |
  +-------------------+-------------------------------+
  | CELL_NIL          | nil                           |
  | CELL_TRUE         | true                          |
  | CELL_INT          | intero                        |
  | CELL_LONG         | intero long                   |
  | CELL_INT64        | intero a 64 bit               |
  | CELL_BIGINT       | intero arbitrariamente grande |
  | CELL_FLOAT        | numero floating point         |
  | CELL_STRING       | stringa                       |
  | CELL_SYMBOL       | simbolo                       |
  | CELL_CONTEXT      | contesto                      |
  | CELL_PRIMITIVE    | primitiva                     |
  | CELL_IMPORT_CDECL | funzione importata CDECL      |
  | CELL_IMPORT_DLL   | funzione importata DLL        |
  | CELL_IMPORT_FFI   | funzione importata FFI        |
  | CELL_QUOTE        | quote                         |
  | CELL_EXPRESSION   | lista                         |
  | CELL_LAMBDA       | lambda                        |
  | CELL_FEXPR        | fexpr                         |
  | CELL_ARRAY        | array                         |
  | CELL_DYN_SYMBOL   | simbolo dinamico              |
  | CELL_FREE         | cella libera                  |
  +-------------------+-------------------------------+

Nota: CELL_INT64 è condizionato da NEWLISP64, mentre CELL_BIGINT dipende dalla compilazione con BIGINT.

Utilizziamo il valore completo restituito da dump per distiguere tutti i tipi e i sottotipi di dati.

(define (type-of x)
  "Get the internal type of a newLISP cell"
  (let (t ((dump x) 1))
    (cond
      ((= t 255)   "free")
      ((= t 256)   "nil")
      ((= t 257)   "true")
      ((= t 2)     "int")
      ((= t 386)   "long")
      ((= t 898)   "int64")
      ((= t 1410)  "bigint")
      ((= t 387)   "float")
      ((= t 260)   "string")
      ((= t 69)    "symbol")
      ((= t 6)     "context")
      ((= t 263)   "primitive")
      ((= t 4360)  "import-cdecl")
      ((= t 8456)  "import-dll")
      ((= t 16649) "import-ffi")
      ((= t 26)    "quote")
      ((= t 59)    "list")
      ((= t 316)   "lambda")
      ((= t 317)   "fexpr")
      ((= t 286)   "array")
      ((= t 79)    "dyn-symbol")
      (true (string "unknown (" t ")")))))

Proviamo:

(type-of dump)
;-> "primitive"
(type-of type-of)
;-> "lambda"
(type-of '(1 2 3))
;-> "list"
(type-of MAIN)
;-> "context"
(type-of abc)
;-> "nil"
(type-of 12)
;-> "long"
(type-of 123456789123456789)
;-> long
(type-of 12L)
;-> bigint

Nota: long, int64 e bigint dipendono dalle opzioni di compilazione.
Non tutte le varianti saranno necessariamente presenti nella propria installazione.


--------------------------
Struttura autoreferenziale
--------------------------

Partendo da una nuova REPL di newLISP inseriamo un oggetto in se stesso:

(setq L (push a a))
;-> (?)

Adesso 'a' e 'L' hanno lo stesso valore:
a
;-> (?)
L
;-> (?)

Questi valori sono delle liste:

(list? a)
;-> true
(list? L)
;-> true
;-> 2

Invece l'elemento '?' delle due liste è un oggetto particolare:

(type-of (L 0))
;-> "free"
(type-of (a 0))
;-> "free"

Nel file newlisp.h troviamo:
#define CELL_FREE 0xFF
Pertanto la cella che stiamo esaminando è 'una cella libera'.
E perchè la cella è libera?
Qui arriviamo alla parte interessante.
Nel codice di newLISP, 'deleteList()' libera le celle delle liste.
Quando una cella viene liberata, viene eseguito:
cell->type = CELL_FREE;
La cella viene poi inserita nella lista delle celle disponibili per il riutilizzo.
Questo significa che il nostro elemento è un riferimento a una cella che è stata liberata, ma che risulta ancora raggiungibile attraverso la struttura della lista.
Si tratta quindi di un riferimento pendente (dangling reference), situazione compatibile con un problema di gestione della memoria provocato dalla struttura autoreferenziale.

Non possiamo cercarlo:

(find '? L)
;-> nil
(find ? L)
;-> nil
(find "?" L)
;-> nil
(find '? a)
;-> nil
(find ? a)
;-> nil
(find "?" a)
;-> nil

Ma possiamo stamparlo:

(dolist (el L) (println el))
;-> ?

Possiamo spiegare questo comportamento analizzando 'printCell()' di newlisp.c:
Il codice di 'printCell()' di 'newlisp.c' contiene:

case CELL_DYN_SYMBOL:
    varPrintf(device, "%s:%s",
        ((SYMBOL*)cell->aux)->name,
        (char*)cell->contents);
    break;

default:
    varPrintf(device,"?");

Poichè la cella ha tipo 255, finisce quindi nel ramo default e viene stampato:
?

La cosa interessante è che abbiamo creato una struttura autoreferenziale.
Non è una normale lista ricorsiva costruita attraverso una definizione simbolica come:
(setq a (list 'a))
È una struttura che contiene un riferimento dinamico alla propria identità.
Questo spiega perché il tipo interno è diverso da quello di un simbolo ordinario.
Nell'esempio, 'push' sta inserendo nella lista un riferimento alla lista stessa.
Quando eseguiamo:
(setq L (push a a))
'push' inserisce un elemento all'inizio della lista e restituisce la lista modificata.
Il risultato è una struttura concettualmente ricorsiva:

a --+
    |
    +--> lista
          |
          +--> riferimento a se stessa

Non si tratta semplicemente di una lista contenente il simbolo '?' come normale simbolo Lisp.
L'elemento iniziale è una cella di tipo 'FREE_CELL'.


-----------
Le tre urne
-----------

Abbiamo tre urne uguali con le seguenti etichette:
"Questa urna contiene solo palline Nere"
"Questa urna contiene solo palline Bianche"
"Questa urna contiene palline Bianche e palline Nere"
Il contenuto delle urne (le palline) viene scambiato in modo che nessuna etichetta indica correttamente il contenuto dell'urna.
Scegliendo una sola pallina da una sola urna, determinare il contenuto di ogni urna.

Soluzione
---------
Scegliamo una pallina dall'urna con etichetta:
"Questa urna contiene palline Bianche e palline Nere".
Questa urna non contiene sicuramente palline Bianche e Nere.
Dopo l'estrazione abbiamo due casi:
1) abbiamo estratto una pallina Bianca
In questo caso l'urna scelta contiene solo palline Bianche.
Di conseguenza l'urna con etichetta:
"Questa urna contiene solo palline Nere", contiene palline Bianche e Nere.
E l'urna con etichetta:
"Questa urna contiene solo palline Bianche", contiene solo palline Nere.
2) abbiamo estratto una pallina Nera
In questo caso l'urna scelta contiene solo palline Nere.
Di conseguenza l'urna con etichetta:
"Questa urna contiene solo palline Bianche", contiene palline Bianche e Nere.
E l'urna con etichetta:
"Questa urna contiene solo palline Nere", contiene solo palline Bianche.


------------------------------------
Numeri più piccoli con somma cifre N
------------------------------------

Determinare la sequenza dei numeri più piccoli che hanno la somma delle cifre pari a n.

Sequenza OEIS A051885:
Smallest number whose sum of digits is n.
  0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 19, 29, 39, 49, 59, 69, 79, 89, 99, 199,
  299, 399, 499, 599, 699, 799, 899, 999, 1999, 2999, 3999, 4999, 5999,
  6999, 7999, 8999, 9999, 19999, 29999, 39999, 49999, 59999, 69999,
  79999, 89999, 99999, 199999, 299999, 399999, 499999, ...

Formula:
  a(n) = ((n mod 9) + 1)*10^floor(n/9) - 1 = a(n-1) + 10^floor((n-1)/9)

(define (digit-sum num)
"Calculate the sum of the digits of an integer"
  (let (out 0)
    (while (!= num 0)
      (setq out (+ out (% num 10)))
      (setq num (/ num 10)))
    out))

(define (seq limite)
  (setq out '())
  (for (num 0 limite)
    (setq ds (digit-sum num))
    (setq el (list ds num))
    (if-not (find (list ds '?) out match)
      (push el out -1)))
  (map last out))

(seq 1e5)
;-> (0 1 2 3 4 5 6 7 8 9 19 29 39 49 59 69 79 89 99 199
;->  299 399 499 599 699 799 899 999 1999 2999 3999 4999 5999
;->  6999 7999 8999 9999 19999 29999 39999 49999 59999 69999
;->  79999 89999 99999)

(define (formula limite)
  (setq out '())
  (for (num 0 limite)
    ;(setq el (mul (add (% num 9) 1) (pow 10 (floor (div num 9)))))
    (setq el (- (* (+ (% num 9) 1) (pow 10 (/ num 9))) 1))
    (push el out -1))
  out)

(formula 50)
;-> (0 1 2 3 4 5 6 7 8 9 19 29 39 49 59 69 79 89 99 199
;->  299 399 499 599 699 799 899 999 1999 2999 3999 4999 5999
;->  6999 7999 8999 9999 19999 29999 39999 49999 59999 69999
;->  79999 89999 99999 199999 299999 399999 499999 599999)


-----------------
Proporzione mista
-----------------

Un gioielliere arriva a Baghdad con un carico di pietre preziose e prende alloggio in un albergo.
Al momento di concordare il prezzo della stanza, fa questa promessa all'albergatore:
- Se riuscirà a vendere tutte le sue pietre per 100 denari, pagherà 20 denari per l'alloggio.
- Se invece riuscirà a venderle per 200 denari, pagherà 35 denari.
Dopo alcuni giorni nei bazar della città, il gioielliere riesce a vendere l'intero lotto di pietre per una cifra intermedia: 140 denari.
Al momento di saldare il conto, i due non riescono a mettersi d'accordo sulla cifra esatta da pagare:
- La tesi del gioielliere (24.5 denari):
Il gioiellere ragiona partendo dal prezzo massimo pattuito (200 denari per 35 di affitto).
Imposta una proporzione diretta: se per 200 denari doveva darne 35, allora per 140 denari deve pagarne 24.5.
(200 : 35 = 140 : x) --> x = 140 * (35/200) = 24.5
(div (mul 140 35) 200)
;-> 24.5

- La tesi dell'albergatore (28 denari):
L'albergatore fa il ragionamento opposto, partendo dal prezzo minimo pattuito (100 denari per 20 di affitto).
Imposta la sua proporzione: se per 100 denari gli spettavano 20, allora per 140 denari gliene spettano 28.
(100 : 20 = 140 : x)  --> x = 140 * (20/100) = 28
(div (mul 140 20) 100)
;-> 28

- Tesi di un passante (26 denari):
Un passante si intromette e spiega loro che non si può applicare una proporzione unica su tutto l'incasso, perché l'accordo prevedeva due fasce distinte:
1) Per i primi 100 denari di vendita, il prezzo dell'alloggio era fisso a 20 denari.
2) Per la parte eccedente i 100 denari (fino ad arrivare a 200, quindi su un aumento di 100 denari), il costo dell'alloggio aumentava di 15 denari (passando da 20 a 35).
Poiché il gioielliere ha incassato 140 denari, ha superato la soglia base di 40 denari.
L'aumento va calcolato solo su questi 40 denari extra:
(40 * 15)/100 = 6
(div (mul 40 15) 100)
;-> 6
Sommando i 20 denari della quota base ai 6 denari dell'eccedenza, il conto risulta esattamente di 26 denari.

Per verificare la correttezza del ragionamento supponiamo che il gioiellere abbia venduto tutte le 200 pietre, ma calcoliamo la cifra da pagare con il ragionamento del passante.
Poiché il gioielliere ha incassato 200 denari, ha superato la soglia base di 100 denari.
L'aumento va calcolato solo su questi 100 denari extra:
(100 * 15)/100 = 15
(div (mul 100 15) 100)
;-> 15
Sommando i 20 denari della quota base ai 15 denari dell'eccedenza, il conto risulta esattamente di 35 denari.


----------------------------------------------------------
Matrice con somma delle righe e delle colonne non negative
----------------------------------------------------------

Supponiamo di avere una matrice MxN di numeri reali e di poter invertire il segno di tutti i numeri in qualsiasi riga o colonna.
È possibile raggiungere una configurazione in cui tutte le somme di riga e di colonna siano non negative?

Soluzione
---------
La matrice ammette solo un numero finito di stati possibili.
Ogni numero nella matrice ha al massimo due stati (positivo o negativo), quindi non possono esserci più di 2^(M*N) stati possibili della matrice.
Inoltre, se una riga o una colonna viene invertita due volte, è come se non fosse mai stata invertita.
Pertanto, lo stato di ogni riga è "invertito un numero dispari di volte" o "invertito un numero pari di volte", e ne consegue che il numero di stati della matrice non può superare 2^(M+N).
L'idea più ovvia è quella di trovare la riga o la colonna con la maggior somma negativa e invertirla.
Questo metodo funziona in base al seguente motivo:
Consideriamo la somma S di tutti gli elementi della matrice.
Se prendiamo una linea (riga o colonna) con somma -x e la invertiamo, allora la somma S aumenta di 2x.
Poiché ci sono solo un numero finito di stati possibili si deve raggiungere un punto in cui nessuna somma di riga e di colonna è negativa.

; Somma degli elementi di una matrice
(define (sum matrix)
  (apply add (flat matrix)))

; Cambia il segno ad una riga di una matrice
(define (change-row-sign matrix row)
  (let (tmp (matrix row))
    (setq tmp (map (fn(x) (mul x -1)) tmp))
    (setf (matrix row) tmp)
    matrix))

; Cambia il segno ad una colonna di una matrice
(define (change-col-sign matrix col)
  (letn ( (tr (transpose matrix)) (tmp (tr col)) )
    (setq tmp (map (fn(x) (mul x -1)) tmp))
    (setf (tr col) tmp)
    (transpose tr)))

; Calcola la riga o la colonna con somma minima
; Se il valore minimo vale 0, allora tutte le righe e le colonne
; hanno somma non negativa (stop)
(define (min-row-col matrix)
  (local (min-val idx t cur-val)
    (setq min-val 0)
    (setq idx -1)
    (setq t "")
    ; calcola l'indice delle righe con somma minima
    (dolist (r matrix)
      (setq cur-val (apply add r))
      (when (< cur-val min-val)
        (setq min-val cur-val)
        (setq idx $idx)
        (setq t "row")))
    ; calcola l'indice delle colonne con somma minima
    (setq tr (transpose matrix))
    (dolist (c tr)
      (setq cur-val (apply add c))
      (when (< cur-val min-val)
        (setq min-val cur-val)
        (setq idx $idx)
        (setq t "col")))
    ; se non esiste riga o colonna con somma negativa...
    (if (>= min-val 0)
        ; restituisce "stop"
        (list "stop" nil min-val)
        ; altrimenti restituisce "row" o "col" con il relativo indice
        (list t idx min-val))))

; Calcola una lista con le somme di ogni riga e di ogni colonna di una matrice
(define (sums-row-col matrix)
  (let (out '())
    ; calcola la somma di ogni riga
    (dolist (r matrix)
      (push (apply add r) out -1))
    ; calcola la somma di ogni colonna
    (setq tr (transpose matrix))
    (dolist (c tr)
      (push (apply add c) out -1))
    out))

Esempio:

(setq M1 '((-1 -2  -3)
          (-2 -3  -4)
          (-3 -2  -1)))

(sums-row-col M1)
;-> (-6 -9 -6 -6 -7 -8)
(sum M1)
;-> -21
(min-row-col M1)
;-> ("row" 1 -9)
(setq M1 (change-row-sign M1 1))
;-> ((-1 -2 -3) (2 3 4) (-3 -2 -1))
(sum M1)
;-> -3   ; -21 + (9*2) = -3
(min-row-col M1)
;-> ("row" 0 -6)
(setq M1 (change-row-sign M1 0))
;-> ((1 2 3) (2 3 4) (-3 -2 -1))
(sum M1)
;-> 9    ; -3 + (6*2) = 9
(min-row-col M1)
;-> ("row" 2 -6)
(setq M1 (change-row-sign M1 2))
;-> ((1 2 3) (2 3 4) (3 2 1))
(min-row-col M1)
;-> ("stop" nil 0)
M1
;-> ((1 2 3) (2 3 4) (3 2 1))
(sums-row-col M1)
;-> (6 9 6 6 7 8)

; Trasforma una matrice data
; in una matrice con somme di righe e colonne non-negative
(define (solve matrix show)
  (let (minimo (min-row-col matrix))
    (when show
        (println (sums-row-col matrix))
        (println "minimo: " minimo))
    (until (= (minimo 0) "stop")
      (if (= "row" (minimo 0))
          (setq matrix (change-row-sign matrix (minimo 1)))
          ;else
          (setq matrix (change-col-sign matrix (minimo 1))))
      (setq minimo (min-row-col matrix))
      (when show
          (println (sums-row-col matrix))
          (println "minimo: " minimo)))
    matrix))

(setq M2 '((-1 -2  -3)
           (-2 -3  -4)
           (-3 -2  -1)))

Proviamo:

(solve M2 true)
;-> (-6 -9 -6 -6 -7 -8)
;-> minimo: ("row" 1 -9)
;-> (-6 9 -6 -2 -1 0)
;-> minimo: ("row" 0 -6)
;-> (6 9 -6 0 3 6)
;-> minimo: ("row" 2 -6)
;-> (6 9 6 6 7 8)
;-> minimo: ("stop" nil 0)
;-> ((1 2 3) (2 3 4) (3 2 1))


----------------------
Anguria che dimagrisce
----------------------

Un anguria pesa P ed è composta al X% di acqua.
Dopo un giorno un pò d'acqua evapora e l'anguria è composta dal Y% di acqua (X > Y).
Quanto pesa adesso l'anguria?

Esempio
  P = 100
  X = 99
  Y = 98
All'inizio:
  pa = peso acqua = 99% di 100 = 99
  ps = peso materia solida = 1% di 100 = 1
Dopo un giorno:
Se l'acqua è il 98% del peso finale, allora la materia solida è il 2%.
Poichè la materia solida è rimasta uguale, adesso il suo peso (1) è il 2% del peso finale.
Possiamo calcolare il nuovo peso dell'acqua (pa1) che vale:
  ps : (100 - Y) = pa1 : Y
  1 : 2 = pa1 : 98
  pa1 = ps*Y/(100 - Y) = 98/2 = 49
Quindi il peso finale dell'anguria vale:
  peso acqua + peso materia solida = 49 + 1 = 50

(define (anguria P X Y)
  (local (pa ps pa1 peso)
    (setq pa (mul P (div X 100)))
    (setq ps (mul P (div (sub 100 X) 100)))
    (setq pa1 (div (mul ps Y) (sub 100 Y)))
    (setq peso (add ps pa1))))

Proviamo:

(anguria 100 99 98)
;-> 50
(anguria 100 99 20)
;-> 1.25
(anguria 200 99 98)
;-> 100
(anguria 200 99 50)
;-> 4


----------------------------
Somma N con K numeri casuali
----------------------------

Dati due numeri interi N e K, scrivere una funzione che genera K numeri casuali interi (maggiori di 0) che sommano a N.
Esempio:
  X = 30
  Y = 3
  Output = (10 12 8) oppure (1 28 1) oppure (20 3 7) ecc.

Algoritmo:
Generare progressivamente gli addendi, assicurandosi che rimanga sempre una quantità sufficiente per assegnare almeno '1' a ciascuno degli addendi successivi.
Il valore massimo per ciascun addendo è:

  valore-massimo = N - S - R + 1
  dove:
  N = somma totale richiesta;
  S = somma degli addendi già generati;
  R = numero degli addendi ancora da generare, compreso quello corrente.

La formula garantisce che, anche scegliendo l'addendo massimo, rimanga almeno 1 per ciascuno degli addendi successivi.
L'aggiornamento (setq max-val (+ (- max-val num) 1)) è proprio la versione ricorsiva di questa formula.

La funzione richiede:
1) N intero positivo
2) K intero positivo
3) N >= K
Altrimenti non è possibile generare K interi strettamente positivi con somma N.

(define (rand-sum N K)
  (local (out max-val num)
    (setq out '())
    ; valore massimo per il primo addendo
    (setq max-val (- N K -1))
    ; Ciclo per creare (K - 1) addendi...
    (for (a 1 (- K 1))
      ; addendo corrente
      (setq num (+ (rand max-val) 1))
      (push num out -1)
      ; nuovo valore massimo
      (setq max-val (+ (- max-val num) 1)))
    ; aggiunge ultimo addendo
    (push (- N (apply + out)) out -1)
    out))

Proviamo:

(seed (time-of-day) true)
(setq res (collect (rand-sum 30 3) 20))
;-> ((25 3 2) (25 1 4) (28 1 1) (23 3 4) (10 6 14) (1 3 26) (22 3 5) (1 4 25)
;->  (17 10 3) (6 19 5) (20 3 7) (2 6 22) (25 2 3) (27 1 2) (6 18 6) (16 7 7)
;->  (16 12 2) (28 1 1) (27 2 1) (1 19 10))
(map (fn(x) (apply + x)) res)
;-> (30 30 30 30 30 30 30 30 30 30 30 30 30 30 30 30 30 30 30 30)

(rand-sum 10 10)
;-> (1 1 1 1 1 1 1 1 1 1)

(rand-sum 10 9)
;-> (1 2 1 1 1 1 1 1 1)

Con N abbastanza grande e K maggiore di 10 otteniamo molti 1:

(rand-sum 1000 20)
;-> (682 197 30 66 2 8 1 1 2 1 1 1 1 1 1 1 1 1 1 1)
(rand-sum 1000 20)
;-> (98 780 23 78 6 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1)

Quindi la distribuizione degli addendi non è uniforme.

La distribuzione non è uniforme e il fenomeno è una conseguenza diretta dell'algoritmo.
Il problema è che scegliamo ogni addendo casualmente tra 1 e il massimo consentito, senza considerare quanti addendi rimangono da generare.
Di conseguenza, le prime estrazioni possono essere molto grandi e lasciano pochissimo spazio agli addendi successivi.
Quando 'max-val' diventa 1, tutti gli addendi rimanenti sono necessariamente uguali a 1.

Per esempio, con N = 1000 e K = 20, la prima estrazione può arrivare fino a 981.
Una soluzione è quella di scegliere le separazioni casualmente.
Immaginiamo di disporre N unità in fila. Ci sono (N-1) posizioni nelle quali possiamo inserire dei separatori.
Per ottenere K addendi dobbiamo scegliere esattamente (K-1) separatori distinti.
Esempio con N = 12, K = 4:

Unità:       1 2 3 | 4 5 | 6 7 8 9 | 10 11 12
Separazioni:        3     5         9
Addendi:     (3 2 4 3)

Se scegliamo uniformemente a caso le posizioni dei separatori, otteniamo una distribuzione uniforme su tutte le possibili combinazioni ordinate di addendi positivi.
Usiamo le posizioni di separazione tra le unita', ma il calcolo corretto richiede di rappresentare i separatori come posizioni cumulative degli addendi.
Possiamo usare l'algoritmo di Floyd per estrarre (K-1) posizioni distinte senza dover effettuare ripetuti tentativi.

(define (rand-sum N K)
  (local (cuts out j candidate prev p)
    (setq cuts '())
    (setq out '())
    ; Verifica dei parametri
    (if (and (>= N K) (> K 0))
      (begin
        ; Estrae K-1 posizioni distinte tra 1 e N-1
        (for (j (- N K) (- N 2))
          (setq candidate (+ (rand (+ j 1)) 1))
          ; Evita eventuali duplicati
          (if (member candidate cuts)
              (setq candidate (+ j 1)))
          (push candidate cuts -1))
        ; Ordina le posizioni estratte
        (setq cuts (sort cuts))
        ; Calcola gli addendi dalle differenze
        (setq prev 0)
        (dolist (p cuts)
          (push (- p prev) out -1)
          (setq prev p))
        ; Ultimo addendo
        (push (- N prev) out -1)
        out)
      nil)))

Proviamo:

Errore:
(setq res (collect (rand-sum 30 3) 20))
;-> ((11 3 16) (3 18 9) (9 2 19) (17 9 4) (12 3 15) (3 22 5) (15 10 5)
;->  (17 10 3) (10 18 2) (12 12 6) (6 2 22) (12 11 7) (19 7 4) (11 5 14)
;->  (3 11 16) (5 9 16) (6 2 22) (2 8 20) (6 22 2) (11 1 18))

(map (fn(x) (apply + x)) res)
;-> (30 30 30 30 30 30 30 30 30 30 30 30 30 30 30 30 30 30 30 30)

(rand-sum 10 10)
;-> (1 1 1 1 1 1 1 1 1 1)

(rand-sum 10 9)
;-> (1 1 1 2 1 1 1 1 1)

(rand-sum 1000 20)
;-> (46 10 31 38 108 189 4 10 25 110 24 136 88 6 7 6 63 1 59 39)
(rand-sum 1000 20)
;-> (21 209 152 5 15 92 123 5 33 56 16 19 33 3 2 127 22 27 18 22)
(apply + (rand-sum 1001 21))
;-> 1001

Questo algoritmo ha i seguenti vantaggi:
- Ogni possibile sequenza di K interi positivi con somma N ha la stessa probabilità.
- Non si producono addendi nulli.
- Non si producono duplicati nelle posizioni di separazione.
- Il numero di estrazioni casuali è sempre esattamente (K-1).

Nota:
Uniforme significa che tutte le combinazioni ordinate complete hanno la stessa probabilità.
Non significa che ciascun singolo addendo abbia una distribuzione uniforme.
Per esempio, con N = 1000 e K = 20, il primo addendo non ha la stessa probabilita di valere 1, 2, 3, ecc.
È proprio questa distinzione che permette di ottenere una distribuzione uniforme delle composizioni senza favorire artificialmente gli addendi iniziali.


-------------------
Numeri autodefiniti
-------------------

Determinare la sequenza dei numeri naturali N che soddisfano la seguente proprietà:
la prima cifra di N è il numero di zeri nella rappresentazione decimale) di N,
la seconda cifra è il numero di unità,
la terza, il numero di due,
la quarta, il numero di tre,
la quinta, il numero di quattro,
la sesta, il numero di cinque,
la settima, il numero di sei,
...
e, infine, l'ultima è il numero totale di cifre distinte di N.

Ogni numero della sequenza deve avere almeno 5 cifre.
Infatti la prima cifra (numero di zeri) deve valere almeno 1 per essere un numero valido (es. 03 non è valido).
Supponiamo che il numero sia: 1a
Al posto di della cifra 'a' mettiamo subito il valore 0.
Ma se 0 fosse l'ultima cifra, dovrebbe rappresentare la lunghezza totale del numero.
Poichè nessun numero ha lunghezza 0, dobbiamo aggiungere un'altra cifra al numero: 10b
Assegniamo a 'b' il valore 3 (che è il numero di cifre distinte del numero): 103
Comunque il numero 103 non appartiene alla sequenza:
  1 zero      --> (corretto)
  0 uno       --> (errato), perchè abbiamo 1 uno.
  3 cifre distinte --> corretto
Quindi numeri che iniziano con 10... non sono possibili.
Neanche i numeri 11... sono possibili (perchè abbiamo 2 uno).
Allora proviamo 12...
Possiamo mettere subito un 1: 121..
Poi uno 0: 1210.
E infine un 4 (numero di cifre distinte): 12104.
Il numero 12104 è il più piccolo numero della serie.
  1 zero  --> (corretto)
  2 uno   --> (corretto)
  1 due   --> (corretto)
  0 tre   --> (corretto)
  4 cifre distinte   --> (corretto)

(define (int-list num)
"Convert an integer to a list of digits"
  (if (zero? num) '(0)
  (let (out '())
    (while (!= num 0)
      (push (% num 10) out)
      (setq num (/ num 10))) out)))

(define (check? num)
  (local (len nums lst unici)
    ; lista delle cifre del numero
    (setq lst (int-list num))
    ; numero di cifre distinte del numero
    (setq unici (length (unique lst)))
    ; lunghezza del numero
    (setq len (length num))
    ; numeri da cercare
    (setq nums (sequence 0 (- len 2)))
    ; verifica della proprietà
    (and (= unici (lst -1)) (= (count nums lst) (chop lst)))))

(define (check? num)
  (let (lst (int-list num))
    (and (= (length (unique lst)) (lst -1))
         (= (count (sequence 0 (- (length num) 2)) lst) (chop lst)))))

(define (seq limite)
  (let (out '())
    (for (num 10000 limite)
      (if (check? num) (push num out -1)))
    out))

(time (println (seq 9999999)))
;-> (12104 122014 130114 3022003 3103003)
;-> 18543.936

(time (println (seq 99999999)))
;-> (12104 122014 130114 3022003 3103003 23110105)
;-> 201294.901

Questa sequenza non si trova su OEIS (dicembre 2026).


--------------------------------
Il gioco delle due pile di carte
--------------------------------

Abbiamo due pile di carte, una con m carte e l'altra con n carte.
Due giocatori A e B iniziano a turno a togliere dalla pila con più carte tante carte quante ce ne sono nella pila minore.
Vince il giocatore che lascia l'avversario con due pile con una carta ciascuna.
Se durante il gioco risulta m = n (con m e n diversi da 1), allora il gioco termina in un pareggio.
Esempio:
  m = 10
  n = 3

  Turno: A, m: 7, n: 3
  Turno: B, m: 4, n: 3
  Turno: A, m: 1, n: 3
  Turno: B, m: 1, n: 2
  Turno: A, m: 1, n: 1
  Vince A

(define (game m n)
  (setq turno 1)
  (setq cur-player "A")
  (until (= m n)
    (cond ((= m n) nil)
          ((> m n) (setq m (- m n)))
          ((< m n) (setq n (- n m))))
    (print "Player: " cur-player {, } "Turno: " turno {, } "m: " m {, } "n: " n)
    (read-line)
    (when (!= m n)
      (if (= cur-player "A")
          (setq cur-player "B")
          (setq cur-player "A"))
      (++ turno)))
  (if (and (= m 1) (= n 1))
      cur-player
      ;else
      nil))

Proviamo:

(game 10 3)
;-> Player: A, Turno: 1, m: 7, n: 3
;-> Player: B, Turno: 2, m: 4, n: 3
;-> Player: A, Turno: 3, m: 1, n: 3
;-> Player: B, Turno: 4, m: 1, n: 2
;-> Player: A, Turno: 5, m: 1, n: 1
;-> "A"
(game 15 5)
;-> Player: A, Turno: 1, m: 10, n: 5
;-> Player: B, Turno: 2, m: 5, n: 5
;-> nil
(game 8 2)
;-> Player: A, Turno: 1, m: 6, n: 2
;-> Player: B, Turno: 2, m: 4, n: 2
;-> Player: A, Turno: 3, m: 2, n: 2
;-> nil
(game 3 1)
;-> Player: A, Turno: 1, m: 2, n: 1
;-> Player: B, Turno: 2, m: 1, n: 1
;-> "B"

Quando m o n sono multipli tra loro (e m e n sono diversi da 1), allora il gioco finisce in parità.
Vediamo cosa accade quando m e n non sono multipli tra loro.

Il gioco è collegato all'algoritmo di Euclide, quello utilizzato per calcolare il massimo comun divisore (MCD).
Non è sufficiente che m e n non siano multipli tra loro per determinare un vincitore.
Bisogna considerare il loro MCD.
Durante il gioco vengono effettuate sempre queste operazioni:
- Se m > n, si sostituisce m con m - n.
- Se n > m, si sostituisce n con n - m.
Queste operazioni non modificano il MCD dei due numeri.
Pertanto, quando si arriva alla situazione m = n, il valore comune è proprio:
  m = n = MCD(m0,n0)
  dove (m0,n0) sono i valori iniziali.
Ne consegue che:
- Se MCD(m,n) > 1, il gioco termina necessariamente in parità.
- Se MCD(m,n) = 1, il gioco termina con due pile da una carta e quindi c'è un vincitore.
Quindi il gioco può avere un vincitore soltanto quando i due numeri iniziali sono coprimi.
Per stabilire chi vince quando MCD = 1 (cioè quando m0 e n0 sono coprimi) dobbiamo determinare il numero totale di mosse:
- Se le mosse sono dispari, vince A.
- Se le mosse sono pari, vince B.
Possiamo calcolare il numero di mosse senza simulare tutte le sottrazioni, utilizzando le divisioni dell'algoritmo di Euclide.
Supponiamo di avere m > n e calcoliamo:

  q = m/n
  r = m mod n

Il numero di sottrazioni da effettuare è:

  q-1, se r = 0
  q  , se r <> 0

La differenza tra i due casi dipende dal fatto che, quando il resto è zero, ci fermiamo appena le due pile diventano uguali.
Esempi:

  +----+---+-----+-------+-----------+
  | m  | n | MCD | Mosse | Risultato |
  +----+---+-----+-------+-----------+
  | 10 | 3 | 1   | 5     | A         |
  | 7  | 3 | 1   | 4     | B         |
  | 13 | 5 | 1   | 5     | A         |
  | 15 | 5 | 5   | -     | Pareggio  |
  | 8  | 2 | 2   | -     | Pareggio  |
  | 12 | 8 | 4   | -     | Pareggio  |
  | 9  | 4 | 1   | 3     | A         |
  | 11 | 7 | 1   | 4     | B         |
  +----+---+-----+-------+-----------+

Notare soprattutto il caso (12, 8): nessuno dei due numeri è multiplo dell'altro, ma il gioco termina comunque in parità perché il loro MCD è 4.
Possiamo riassumere tutto con questo algoritmo:
1) Calcolare MCD(m,n).
2) Se MCD(m,n) > 1, pareggio.
3) Se MCD(m,n) = 1, calcolare il numero totale di sottrazioni.
4) Se il numero di sottrazioni è dispari, vince A, altrimenti vince B.
La cosa interessante è che abbiamo trasformato un gioco apparentemente basato sulla simulazione di tante mosse in un problema matematico risolvibile mediante l'algoritmo di Euclide e la parità di un conteggio.

Scriviamo una funzione che restituisce "A", "B" oppure nil in caso di pareggio.
Quindi possiamo utilizzare direttamente l'algoritmo di Euclide, contando le sottrazioni effettuate e senza simulare ogni singola mossa.
La particolarità è che ogni divisione con resto diverso da zero permette di conteggiare in un'unica operazione più sottrazioni consecutive.

(define (game-math m n)
  (local (mosse q r)
    (setq mosse 0)
    (while (!= m n)
      (if (> m n)
          (begin
            (setq q (/ m n))
            (setq r (% m n))
            (setq mosse (+ mosse (if (= r 0) (- q 1) q)))
            (setq m (if (= r 0) n r)))
          (begin
            (setq q (/ n m))
            (setq r (% n m))
            (setq mosse (+ mosse (if (= r 0) (- q 1) q)))
            (setq n (if (= r 0) m r)))))
    (if (> m 1)
        nil
        (if (odd? mosse) "A" "B"))))

Proviamo:

(game-math 10 3)
;-> "A"
(game-math 7 3)
;-> "B"
(game-math 13 5)
;-> "A"
(game-math 15 5)
;-> nil
(game-math 8 2)
;-> nil
(game-math 12 8)
;-> nil
(game-math 9 4)
;-> "A"
(game-math 11 7)
;-> "B"
(game-math 3 1)
;-> "B"
(game-math 1 1)
;-> "B" ;questo caso non vale nel gioco


-------------------
Il gioco Ruota-Dado
-------------------

In un dado standard a sei facce, i numeri da 1 a 6 (rappresentati da pallini) sono posizionati in modo che le cifre delle facce opposte, sommate, diano sempre 7 (1+6, 2+5, 3+4).
Lo sviluppo piano più comune (a "croce" o "a T") mette una fila centrale di 4 facce e 2 facce laterali ai lati opposti.
Per rispettare la regola del 7 sulle facce opposte:
1) Se nella striscia centrale di 4 quadrati hai 1 – 3 – 6 – 4, allora 1 e 6 sono opposti (si chiudono tra loro) e 2 e 5 sono opposti.
2) Le due facce laterali (a sinistra e a destra del 2, oppure del 6) saranno 3 e 4, che si chiudono l'una sull'altra risultando opposte.

          +---+
          | 5 |
  +---+---+---+---+
  | 1 | 3 | 6 | 4 |
  +---+---+---+---+
          | 2 |
          +---+

Nel gioco Ruota-Dado, due giocatori iniziano lanciando un dado.
Si usa un punteggio globale che all'inizio vale il numero del lancio iniziale.
Ogni turno si svolge nel modo seguente:
a) Il primo giocatore ruota quindi il dado di 90 gradi (avendo così quattro opzioni) e il nuovo valore viene aggiunto al punteggio globale .
b) Il secondo giocatore fa lo stesso e i due giocatori si alternano finché uno di loro non raggiunge un punteggio pari o superiore a N.

Vediamo se esiste una strategia vincente per i giocatori che dipende dal valore iniziale del dado e dalla soglia N.

Indichiamo con:
  s -> punteggio globale corrente;
  d -> valore mostrato dal dado;
  N -> punteggio da raggiungere.

Lo stato è vincente per il giocatore di turno se esiste almeno una mossa che:
1) raggiunge o supera immediatamente N, oppure
2) porta a uno stato perdente per l'avversario.
Le mosse possibili sono quelle indicate nella seguente tabella:

  +--------------------+------------------+
  | Numeri di partenza | Numeri di arrivo |
  +--------------------+------------------+
  | 1, 6               |  2, 3, 4, 5      |
  | 2, 5               |  1, 3, 4, 6      |
  | 3, 4               |  1, 2, 5, 6      |
  +--------------------+------------------+

Indichiamo con R = N - s il punteggio ancora necessario.

Si verifica la seguente situazione:

  +------------------------+------------------+------------+
  | Punteggio necessario R | Faccia corrente  | Situazione |
  +------------------------+------------------+------------+
  | 1..5                   | Qualsiasi faccia | Vincente   |
  | 6 o superiore          | 1 oppure 6       | Perdente   |
  | 6 o superiore          | 2, 3, 4 oppure 5 | Vincente   |
  +------------------------+------------------+------------+

Dimostrazione
Caso 1: R minore o uguale a 5
Qualunque sia la faccia corrente, esiste sempre una mossa che permette di raggiungere o superare N.
Quindi vince il giocatore di turno.

Caso 2: R maggiore o uguale a 6
1) Se il dado mostra 1 oppure 6, tutte le mosse possibili portano a una faccia compresa tra 2 e 5.
L'avversario si trova quindi in una posizione vincente.
2) Se il dado mostra un numero tra 2 e 5, il giocatore può scegliere:
  a) 6, se R = 6, vincendo immediatamente;
  b) 1, se R >= 7, lasciando all'avversario una situazione con almeno 6 punti ancora necessari e il dado che mostra 1.
In questo secondo caso l'avversario si trova in una posizione perdente.

Strategia vincente
Sia d il risultato del lancio iniziale.
Il punteggio globale iniziale è d.

  +---------------------+------------+-----------+
  | Lancio iniziale d   | Condizione | Vincitore |
  +---------------------+------------+-----------+
  | 1 oppure 6          | N - d = 6  | Secondo   |
  | 2, 3, 4 oppure 5    | N - d = 6  | Primo     |
  +---------------------+------------+-----------+

Quindi, in sintesi:
- Se il lancio iniziale è 2, 3, 4 o 5, vince sempre il primo giocatore.
- Se il lancio iniziale è 1 o 6, vince il primo quando mancano al massimo 5 punti, altrimenti vince il secondo.
Si suppone che N sia maggiore del punteggio iniziale.
Se il lancio iniziale raggiunge già N, il primo giocatore ha già vinto.

Scriviamo una funzione che simula entrambi i giocatori applicando la strategia ottimale:
- Quando il dado mostra 1 o 6 e mancano almeno 6 punti, il giocatore deve scegliere una faccia tra 2, 3, 4 e 5, lasciando 1 all'avversario.
- Quando mostra 2, 3, 4 o 5 e mancano almeno 6 punti, deve scegliere 1 (oppure 6 quando mancano esattamente 6 punti).
- Quando mancano al massimo 5 punti, sceglie una faccia che raggiunga o superi N.

Il risultato ha questa struttura:
(1 31
  ((0 3 3)
   (1 1 4)
   (2 2 6)
   (1 1 7)
   ...
  ))

- 1 = vincitore (1 oppure 2).
- 31 = punteggio finale.
- La lista finale contiene la cronologia delle mosse nel formato (giocatore faccia punteggio).
Il giocatore 0 identifica il lancio iniziale.
Entrambi i giocatori applicano la strategia ottimale.
Il lancio iniziale è casuale, mentre le mosse successive sono determinate dalla strategia.

(define (ruota-dado N)
  (local (score face player story poss remain chosen x winner)
    ; Lancio iniziale del dado
    (setq face (+ 1 (rand 6)))
    (setq score face)
    (setq player 1)
    (setq story (list (list 0 face score)))
    ; Simulazione dei turni
    (while (< score N)
      ; Determina le quattro facce raggiungibili
      (setq poss
        (cond
          ((or (= face 1) (= face 6)) '(2 3 4 5))
          ((or (= face 2) (= face 5)) '(1 3 4 6))
          (true '(1 2 5 6))))
      (setq remain (- N score))
      ; Applica la strategia vincente
      (cond
        ; Se mancano al massimo 5 punti, vince subito
        ((<= remain 5)
          (setq chosen nil)
          (dolist (x poss)
            (if (and (nil? chosen) (>= x remain))
                (setq chosen x))))
        ; Da 1 o 6, lascia all'avversario una faccia vincente
        ((or (= face 1) (= face 6))
          (setq chosen 2))
        ; Da 2, 3, 4 o 5, lascia 1 all'avversario
        ((= remain 6)
          (setq chosen 6))
        (true
          (setq chosen 1)))
      ; Aggiorna il punteggio e registra la mossa
      (setq face chosen)
      (setq score (+ score face))
      (push (list player face score) story -1)
      ; Passa il turno all'altro giocatore
      (if (< score N)
          (setq player (- 3 player))))
    ; remainituisce vincitore, punteggio e cronologia
    (list player score story)))

Proviamo:

(seed (time-of-day) true)
(ruota-dado 10)
;-> (1 11 ((0 5 5) (1 6 11)))
(ruota-dado 10)
;-> (1 10 ((0 4 4) (1 6 10)))
(ruota-dado 10)
;-> (1 10 ((0 3 3) (1 1 4) (2 2 6) (1 4 10)))
(ruota-dado 10)
;-> (1 10 ((0 3 3) (1 1 4) (2 2 6) (1 4 10)))
(ruota-dado 10)
;-> (1 10 ((0 6 6) (1 4 10)))
(ruota-dado 10)
;-> (1 11 ((0 5 5) (1 6 11)))
(ruota-dado 10)
;-> (1 11 ((0 5 5) (1 6 11)))
(ruota-dado 13)
;-> (1 14 ((0 2 2) (1 1 3) (2 2 5) (1 1 6) (2 2 8) (1 6 14)))
(ruota-dado 13)
;-> (2 14 ((0 6 6) (1 2 8) (2 6 14)))
(ruota-dado 13)
;-> (1 14 ((0 5 5) (1 1 6) (2 2 8) (1 6 14)))
(ruota-dado 13)
;-> (1 13 ((0 4 4) (1 1 5) (2 2 7) (1 6 13)))
(ruota-dado 13)
;-> (1 14 ((0 2 2) (1 1 3) (2 2 5) (1 1 6) (2 2 8) (1 6 14)))

(ruota-dado 30)
;-> (2 30 ((0 1 1) (1 2 3) (2 1 4) (1 2 6) (2 1 7) (1 2 9) (2 1 10) (1 2 12)
;->        (2 1 13) (1 2 15) (2 1 16) (1 2 18) (2 1 19) (1 2 21) (2 1 22)
;->        (1 2 24) (2 6 30)))


------------------------------------
Mano vincente nel Poker all'italiana
------------------------------------

Nel poker all'italiana si possono cambiare da 0 a 4 carte una sola volta durante la mano, subito dopo il primo giro di puntate.
Il limite massimo è 4: a differenza della variante americana (Five Card Draw), nel regolamento italiano tradizionale non si possono cambiare tutte e 5 le carte contemporaneamente.
Motivazione tecnica: si gioca con un mazzo ridotto (la formula è 11 meno il numero di giocatori, ad esempio dal 7 all'Asso se si gioca in 4): limitare il cambio a 4 carte evita che il mazzo si esaurisca prima che tutti abbiano pescato.

Supponendo che al massimo esistano 6 giocatori, esiste un insieme di carte (5 alla prima mano + 4 del cambio) che assicurano la vittoria al 100%?

Soluzione
---------
Si.
Supponiamo che alla prima mano si hanno quattro 9 e un Asso.
Scartando i quattro 9 e pescando tre Assi e un'altra carta qualunque, otteniamo una mano incincibile.
Infatti, bloccando (in gergo si dice 'blocker') tutti i 9 (perché li hai scartati tu e non rientrano in gioco) e tutti gli Assi (perché li hai in mano), si impedisce a chiunque di fare una Scala Reale che includa un 9 o un Asso.
Adesso siamo sicuri che il poker d'Assi vince sempre, perchè nessuno può fare scala reale.
Verifica in base al numero di giocatori:
In 2 giocatori: mazzo dal 9 all'Asso (9, 10, J, Q, K, A). Ogni scala ha bisogno del 9 (o Asso). Vincita al 100%!
In 3 giocatori: mazzo dall'8 all'Asso (8, 9, 10, J, Q, K, A). Ogni scala ha bisogno del 9 (o Asso). Vincita al 100%!
In 4 giocatori: mazzo dal 7 all'Asso (7, 8, 9, 10, J, Q, K, A). Ogni scala ha bisogno del 9 (o Asso). Vincita al 100%!
In 5 giocatori: mazzo dal 6 all'Asso (6, 7, 8, 9, 10, J, Q, K, A). Ogni scala ha bisogno del 9 (o Asso). Vincita al 100%!
In 6 giocatori: mazzo dal 5 all'Asso (5, 6, 7, 8, 9, 10, J, Q, K, A). Ogni scala ha bisogno del 9 (o Asso). Vincita al 100%!

Un'altra mano vincente al 100%:
Nella prima mano si hanno Quattro 8 e un Re.
Scartare i quattro 8 e pescare gli altri tre Re e un Asso.
Nessuno può battere il poker di Re, perchè le scale reali (massime e minime sono tutte bloccate)


----------------
Il gioco del PIP
----------------

Consideriamo una fila di N caselle vuote e due giocatori, A e B, che giocano alternativamente.
A ogni turno, il giocatore di turno scrive in una casella vuota una lettera:
- P
- I
Vince il primo giocatore che riesce a formare la parola PIP in tre caselle consecutive.
Se tutte le caselle vengono occupate senza formare la parola, la partita termina in pareggio.
1) La configurazione vincente: la fossa
Una configurazione particolarmente importante è:

  P _ _ P

Chi riesce a realizzarla ha praticamente vinto.
Infatti, consideriamo le possibili mosse dell'avversario.
Caso 1: l'avversario scrive I nella prima casella vuota.

  P I _ P

Il giocatore può scrivere P nella seconda casella:

  P I P P

Si è formata la parola PIP.

Caso 2: l'avversario scrive P nella prima casella vuota.

  P P _ P

Il giocatore può scrivere I nella seconda casella:

  P P I P

Anche in questo caso si è formata la parola PIP.
Il ragionamento è identico se l'avversario occupa per prima la seconda casella vuota.

Pertanto:
La configurazione P _ _ P garantisce la vittoria al giocatore che l'ha realizzata.
La chiameremo 'fossa'.

2) Quando vince A: N dispari e N >= 7
Quando N è dispari, A può sfruttare la presenza di una casella centrale.
a) Il caso N = 7
A comincia scrivendo P nella casella centrale:

  _ _ _ P _ _ _

Indipendentemente dalla risposta di B, A può giocare nell'estremità più lontana dalla casella scelta da B, cercando di costruire una fossa.
Una volta realizzata la fossa, B non può evitare la sconfitta.
Infatti, se B gioca all'interno della fossa, A completa PIP e se B gioca fuori dalla fossa, A conserva la minaccia e può aspettare che B sia costretto a intervenire.
b) Il caso N dispari maggiore di 7
La stessa strategia si generalizza.
A può collocare inizialmente una P in una posizione sufficientemente lontana da entrambe le estremità, lasciando almeno quattro caselle libere da ciascun lato.
Dopo la risposta di B, A sceglie il lato più favorevole e cerca di costruire una fossa con la propria prima P e una seconda P collocata a distanza di tre caselle.
La presenza di spazio sufficiente permette ad A di mantenere la minaccia e costringere B a intervenire.
Di conseguenza:
A dispone di una strategia vincente per ogni N dispari maggiore o uguale a 7.

3) Quando N è pari: la situazione di A**
Quando N è pari, A non dispone della casella centrale.
La strategia basata sulla simmetria delle caselle consente a B di rispondere alle mosse di A, mantenendo una situazione equilibrata.
In particolare, quando A gioca, B può sempre trovare una risposta che impedisce ad A di ottenere una situazione nella quale tutte le mosse disponibili siano obbligatoriamente all'interno di fosse.
Questo impedisce ad A di applicare la strategia vincente descritta per N dispari.
Tuttavia, per N pari sufficientemente grande, B può a sua volta costruire una fossa e vincere.

4) Quando vince B: N pari e N >= 16
Per vincere, B deve collocare una P in una posizione sufficientemente lontana dalle estremità e dalla prima mossa di A.
In questo modo B prepara la possibilità di costruire una fossa.
La strategia deve però tenere conto del fatto che A potrebbe iniziare scrivendo I.
Se A comincia con I, B non può collocare immediatamente P in una casella adiacente, perché deve evitare di permettere ad A di costruire una fossa.
Serve quindi uno spazio maggiore per predisporre la propria strategia.

5) Perché N = 14 non è sufficiente?
Consideriamo 14 caselle numerate da 1 a 14.
Supponiamo che A inizi scrivendo I nella posizione 7:

  1  2  3  4  5  6  7  8  9 10 11 12 13 14
  _  _  _  _  _  _  I  _  _  _  _  _  _  _

La migliore risposta di B è scrivere P nella posizione 11:

  _  _  _  _  _  _  I  _  _  _  P  _  _  _

B minaccia di creare una fossa con una P nella posizione 14.
A può però contrastare questa minaccia:
- scrivendo I nella posizione 13;
- oppure scrivendo I nella posizione 14;
- oppure scrivendo P nella posizione 12.
Se B tenta successivamente di creare una fossa con una P nella posizione 8, A può rispondere scrivendo P nella posizione 6, creando una propria minaccia vincente.
Pertanto B non riesce a imporre la vittoria con 14 caselle.
Con 16 caselle, invece, B dispone dello spazio aggiuntivo necessario per evitare queste contromosse e costruire la propria fossa.
Di conseguenza B dispone di una strategia vincente per ogni N pari maggiore o uguale a 16.

6) Classificazione dei risultati

  +---------------------+-----------+
  | Numero di caselle N | Vincitore |
  +---------------------+-----------+
  | 1-6                 | Pareggio  |
  | 7                   | A         |
  | 8                   | Pareggio  |
  | 9                   | A         |
  | 10                  | Pareggio  |
  | 11                  | A         |
  | 12                  | Pareggio  |
  | 13                  | A         |
  | 14                  | Pareggio  |
  | 15                  | A         |
  | 16                  | B         |
  | 17                  | A         |
  | 18                  | B         |
  | 19                  | A         |
  | 20                  | B         |
  | ...                 | ...       |
  +---------------------+-----------+

La regola generale è:

  N dispari e N >= 7   -->  A
  N pari e N >= 16     -->  B
  N < 7 oppure N < 16  -->  Pareggio

L'elemento fondamentale del gioco è la fossa: P _ _ P
Non è necessario completare immediatamente PIP: basta creare una configurazione dalla quale l'avversario non può più evitare la sconfitta.
La differenza tra N pari e N dispari dipende dalla possibilità di sfruttare la posizione centrale.
La differenza tra N = 14 e N = 16, invece, dipende dallo spazio necessario a B per predisporre una fossa senza offrire ad A una contromossa vincente.

Nota: questo è un ragionamento strategico generico.
I passaggi relativi alla generalizzazione per N dispari e alla strategia di B per N pari non costituiscono una dimostrazione completa: richiedono una verifica formale di tutte le possibili risposte dell'avversario.
Per simulare correttamente il gioco, bisognererbbe utilizzare una strategia "minimax": a ogni turno il giocatore considera tutte le mosse possibili e sceglie quella che gli garantisce il risultato migliore, supponendo che anche l'avversario giochi perfettamente.

Per verificare il ragionamento strategico scriviamo alcune funzioni che permettono di giocare interattivamente una partita a PIP.

; Stampa la linea di caratteri con i relativi indici
(define (print-board)
  (println (join board))
  (println (format fmt indexes)) '>)

; Cambia giocatore (A -> B, B -> A)
(define (change-player)
  (cond ((= player "")  (setq player "A")) ; giocatore iniziale
        ((= player "A") (setq player "B"))
        ((= player "B") (setq player "A"))))

; Gestisce l'input delle mosse
(define (input)
  (let ( (ok nil) (mossa "") (lettera "") (indice 0) )
    (until ok
      (print player ": 'Lettera' 'Indice' -> ")
      (setq mossa (read-line))
      (setq param (parse mossa))
      (setf lettera (upper-case (param 0)))
      (setf indice (int (param 1) 0 10))
      (if (and (find lettera '("P" "I"))  ; lettera "P" o "I" ?
               (>= indice 0) (< indice N) ; indice valido ?
               (= (board indice) "  ."))  ; casella vuota ?
          (setq ok true)
          ; else
          (begin
            (println "Mossa non valida: " mossa)
            (println "Lettera: P o I, Indice: 0.."(- N 1)" e casella vuota."))))
    ; aggiorna la linea dei caratteri
    (setq (board indice) (string "  " lettera))))

; Verifica se il gioco è terminato
(define (end-game?)
  ; il gioco continua finche' non viene creato PIP o finiscono le caselle
  (cond ((find "  P  I  P" (join board)) ;"PIP" creato
          (setq winner player) true)
        ((not (find "  ." board)) ; caselle vuote terminate
          (setq winner "draw") true)
        (true nil))) ; il gioco continua

; Permette di giocare una partita interattiva a PIP
(define (pip-game N)
  (setq board (dup "  ." N true))
  (setq indexes (sequence 0 (- N 1)))
  (setq fmt (dup "%3d" N))
  (setq winner nil)
  (setq player "")
  (until (end-game?)
    (change-player)
    (print-board)
    (input))
  (print-board)
  (println "Winner: " winner) '>)

Proviamo:

(pip-game 12)
;->   .  .  .  .  .  .  .  .  .  .  .  .
;->   0  1  2  3  4  5  6  7  8  9 10 11
;-> A: 'Lettera' 'Indice' -> P 5
;->   .  .  .  .  .  P  .  .  .  .  .  .
;->   0  1  2  3  4  5  6  7  8  9 10 11
;-> B: 'Lettera' 'Indice' -> P 8
;->   .  .  .  .  .  P  .  .  P  .  .  .
;->   0  1  2  3  4  5  6  7  8  9 10 11
;-> A: 'Lettera' 'Indice' -> i 0
;->   I  .  .  .  .  P  .  .  P  .  .  .
;->   0  1  2  3  4  5  6  7  8  9 10 11
;-> B: 'Lettera' 'Indice' -> a 2
;-> Mossa non valida: a 2
;-> Lettera: P o I, Indice: 0..11 e casella vuota.
;-> B: 'Lettera' 'Indice' -> I 7
;->   I  .  .  .  .  P  .  I  P  .  .  .
;->   0  1  2  3  4  5  6  7  8  9 10 11
;-> A: 'Lettera' 'Indice' -> P 6
;->   I  .  .  .  .  P  P  I  P  .  .  .
;->   0  1  2  3  4  5  6  7  8  9 10 11
;-> Winner: A


Versione compatta (32 righe):

(define (print-board)
  (println (join board) "\n" (format fmt indexes)) '>)
(define (change-player)
  (if (= player "A") (setq player "B") (setq player "A")))
(define (input)
  (let ( (ok nil) (mossa "") (lettera "") (indice 0) )
    (until ok
      (print player ": 'Lettera' 'Indice' -> ")
      (setq mossa (read-line))
      (setq param (parse mossa))
      (setf lettera (upper-case (param 0)))
      (setf indice (int (param 1) 0 10))
      (if (and (find lettera '("P" "I")) (>= indice 0) (< indice N) (= (board indice) "  ."))
          (setq ok true)
          (println "Mossa non valida: " mossa "\n" "Lettera: P o I, Indice: 0.."(- N 1)" e casella vuota.")))
    (setq (board indice) (string "  " lettera))))
(define (end-game?)
  (cond ((find "  P  I  P" (join board)) (setq winner player) true)
        ((not (find "  ." board)) (setq winner "draw") true)
        (true nil)))
(define (pip-game N)
  (setq board (dup "  ." N true))
  (setq indexes (sequence 0 (- N 1)))
  (setq fmt (dup "%3d" N))
  (setq winner nil)
  (setq player "B")
  (until (end-game?)
    (change-player)
    (print-board)
    (input))
  (print-board)
  (println "Winner: " winner) '>)


---------------------------
Il più piccolo vince (LUPI)
---------------------------

Una lotteria funziona nel modo seguente:
N persone scelgono un numero intero positivo minore o uguale a un dato numero K (K può essere infinito).
Chi sceglie il numero univoco più piccolo vince.
Esempio:
  N = 5
  Persona     Numero
    1     -->    1
    2     -->    4
    3     -->    1
    4     -->    2
    5     -->    3
In questo caso vince il giocatore 4, perchè 2 è il numero univoco più piccolo (infatti 1 non vale perchè viene ripetuto due volte).

Esiste una strategia per massimizzare le probabilità di vincita?

Questo gioco è noto come 'Lowest Unique Positive Integer (LUPI)' e ha una soluzione di equilibrio ben studiata.

Intuizioni di base
------------------
- Scegliere 1 è rischioso: vinci solo se sei l'unico a sceglierlo.
Se tutti ragionano così, 1 viene scelto da molti e non vince nessuno.
- Scegliere numeri alti è inutile: se il tuo numero è grande, basta che qualcuno più in basso sia univoco e tu perdi.
- Quindi conviene randomizzare su un piccolo insieme di numeri bassi, con probabilità decrescenti.

Strategia di equilibrio (giocatori razionali e identici)
--------------------------------------------------------
Il gioco è simmetrico: non esiste un numero "giusto" da scegliere in modo deterministico, perché se tutti lo facessero collasserebbero sullo stesso numero.
L'equilibrio di Nash è una strategia mista: ogni giocatore sceglie il numero k con probabilità p(k), dove le probabilità:
- sono decrescenti (1 è il più probabile, poi 2, 3, ...),
- si azzerano oltre una certa soglia (circa N/2 o meno, a seconda della variante),
- sono calibrate in modo che ogni numero dell'insieme dia la stessa probabilità di vincita.
Per esempio con N = 3 la soluzione è nota: scegliere 1 con probabilità ~ 0.464, 2 e 3 con ~ 0,268 (valori approssimati).
Per N più grande le probabilità si calcolano risolvendo un sistema di equazioni non lineari.
Non esiste una formula chiusa, ma una condizione di equilibrio.
Per N generico, p(k) si ottiene imponendo che tutti i numeri nel supporto {1,…,K} abbiano la stessa probabilità di vittoria (altrimenti un giocatore avrebbe convenienza a spostarsi).

Una regola pratica che ne deriva: con N grande, il numero ottimale tende a essere dell'ordine di qualche unità, non di decine, e la distribuzione ha una coda che cala rapidamente.

Strategia pratica
-----------------
La dimensione del gruppo cambia i calcoli:
Con pochi giocatori dominano i numeri bassi.
Con folle molto numerose, le strategie di equilibrio si spostano verso numeri più alti e vengono spesso modellate tramite distribuzioni di Poisson.
Se non puoi calcolare l'equilibrio esatto:
1. Scegli a caso tra i numeri piccoli, pesando di più i più bassi (es. 1 e 2 con probabilità maggiore, poi 3, 4, 5 con probabilità minore).
2. Evita di essere prevedibile: qualunque scelta deterministica è sfruttabile.
3. Se conosci la psicologia degli altri (ad esempio giocatori inesperti), conviene adattarsi: molte persone evitano l'1 pensando "lo sceglieranno tutti" o scelgono numeri "personali" (3, 7...). In quel caso un numero un pò più basso della media può battere l'equilibrio teorico.

Conclusione
-----------
Non esiste una strategia deterministica vincente.
La migliore in senso teorico è randomizzare con probabilità decrescenti sui primi numeri.
La probabilità di vincita resta comunque circa 1/N per giocatore in equilibrio simmetrico (o poco meno, perché a volte non vince nessuno).

; Calcola il numero univoco più piccolo da una lista di numeri interi (LUPI)
(define (lupi lst)
  (let ( (out nil) (valori (sort (unique lst))) (stop nil) )
    (dolist (x valori stop)
      (if (= (count (list x) lst) '(1))
        (set 'out x 'stop true)))
    out))

(lupi '(2 4 5 3 2 5))
;-> 3

; Calcola il numero univoco più grande da una lista di numeri interi (HUPI)
(define (hupi lst)
  (let ( (out nil) (valori (sort (unique lst) >)) (stop nil) )
    (dolist (x valori stop)
      (if (= (count (list x) lst) '(1))
        (set 'out x 'stop true)))
    out))

(hupi '(2 4 5 3 2 5))
;-> 4

Vediamo una simulazione con 6 strategie diverse + i numeri fissi da 1 a 9
Quindi ci sono 15 giocatori.

(define (simula N K iter show)
  (local (stat stat2 lst num1 num2 num3 num4 num5 num6 win)
    (setq stat (array 8 '(0))) ; 6 strategie
    (setq stat2 (array 10 '(0))) ; numeri fissi 1..9
    (for (i 1 iter)
      ; numeri casuali da 1 a K scelti da (N - 15) persone
      (setq lst (map (curry + 1) (rand K (- N 15))))
      ; numero scelto con strategia: numero casuale compreso tra 1 e K/2
      (setq num1 (+ (rand (/ K 2)) 1))
      (push num1 lst)
      ; numero scelto con strategia: numero = N + 1
      (setq num2 (+ N 1))
      (push num2 lst)
      ; numero scelto con strategia: numero casuale compreso tra 1 e K
      (setq num3 (+ (rand K) 1))
      (push num3 lst)
      ; numero scelto con strategia: numero casuale compreso tra 1 e N
      (setq num4 (+ (rand N) 1))
      (push num4 lst)
      ; numero scelto con strategia: numero casuale compreso tra 1 e 10
      (setq num5 (+ (rand 10) 1))
      (push num5 lst)
      ; numero scelto con strategia: numero = 5
      (setq num6 5)
      (push num6 lst)
      ; aggiunge alla lista i numeri da 1 a 9
      (setq lst (append lst '(1 2 3 4 5 6 7 8 9)))
      ; calcolo vincitore
      (setq win (lupi lst))
      (when show (println num1 { } num2 { } num3 { } num4 { } num5 { } num6)
                 (println win { } lst)
                 (read-line))
      (cond ((or (nil? win) (> win K)) (++ (stat 0))) ; nessun vincitore
            ((and (> win 0) (< win 10)) (++ (stat2 win))) ; vince 1..9
            ((= win num1) (++ (stat 1))) ; vince num1
            ((= win num2) (++ (stat 2))) ; vince num2
            ((= win num3) (++ (stat 3))) ; vince num3
            ((= win num4) (++ (stat 4))) ; vince num4
            ((= win num5) (++ (stat 5))) ; vince num5
            ((= win num6) (++ (stat 6))) ; vince num6
            (true (++ (stat 7))))) ; altro vincitore
    (append stat stat2)))

Proviamo:

(seed (time-of-day) true)
(simula 1000 10000 1e4)
;-> (0 0 0 0 0 0 0 0 0 7937 1788 252 21 0 2 0 0 0)
(simula 1000 1000 1e4)
;-> (0 0 0 0 0 3 0 353 0 3228 2286 1551 1031 0 628 458 288 174)

(simula 20 100 1e4)
;-> (0 0 0 0 0 0 0 0 0 7890 1737 317 48 0 7 1 0 0)
(simula 20 1000 1e4)
;-> (0 0 0 0 0 0 0 0 0 8460 1423 115 2 0 0 0 0 0)
(simula 20 10000 1e4)
;-> (0 0 0 0 0 0 0 0 0 8597 1289 114 0 0 0 0 0 0)

(simula 100 10000 1e4)
;-> (0 0 0 0 0 0 0 0 0 8813 1143 43 1 0 0 0 0 0)
(simula 100 1000 1e4)
;-> (0 0 0 0 0 0 0 0 0 8220 1516 224 36 0 4 0 0 0)
(simula 100 100 1e4)
;-> (0 5 0 1 1 5 0 199 0 3591 2402 1497 955 0 635 360 214 135)
(simula 100 20 1e4)
;-> (4960 11 0 43 11 10 0 4218 0 93 108 103 102 0 73 87 92 89)

Abbiamo 15 giocatori con strategie definite e (N-15) giocatori casuali.
Inoltre, introducendo i nove numeri fissi da 1 a 9, abbiamo creato una sorta di competizione tra numeri che partono già con una presenza garantita.
La funzione restituisce 18 valori:

  +--------+-----------------------------------------------+
  | Indici | Significato                                   |
  +--------+-----------------------------------------------+
  | 0      | Nessun vincitore o numero vincente non valido |
  | 1      | Strategia num1                                |
  | 2      | Strategia num2                                |
  | 3      | Strategia num3                                |
  | 4      | Strategia num4                                |
  | 5      | Strategia num5                                |
  | 6      | Strategia num6                                |
  | 7      | Altri giocatori casuali                       |
  | 8-17   | Numeri fissi da 0 a 9                         |
  +--------+-----------------------------------------------+

In realtà, gli ultimi dieci valori corrispondono agli indici di stat2: l'indice 0 non viene utilizzato.
Per N = 1000, K = 10000 abbiamo il 79.37% di vittorie con il numero 1.
Risultato: (0 0 0 0 0 0 0 0 0 7937 1788 252 21 0 2 0 0 0)
La distribuzione delle vittorie dei numeri fissi è:

  +--------+----------+-------------+
  | Numero | Vittorie | Percentuale |
  +--------+----------+-------------+
  | 1      | 7937     | 79.37%      |
  | 2      | 1788     | 17.88%      |
  | 3      | 252      | 2.52%       |
  | 4      | 21       | 0.21%       |
  | 5      | 0        | 0%          |
  | 6      | 2        | 0.02%       |
  +--------+----------+-------------+

Si osserva una distribuzione molto concentrata sui numeri più piccoli.
Il motivo è semplice: abbiamo 985 giocatori casuali che scelgono tra 1 e 10000.
La probabilità che un numero piccolo venga ripetuto è relativamente bassa.
Il numero 1, quindi, rimane spesso univoco e vince.

Il numero 5 non può mai vincere (errore di programmazione!)
Abbiamo infatti due giocatori che scelgono sempre 5:
- Il giocatore della strategia num6.
- Il giocatore che sceglie il numero fisso 5.
Quindi il numero 5 compare sempre almeno due volte.
Di conseguenza, non può mai essere univoco.

Vediamo cosa accade quando K diminuisce
Consideriamo N = 100.

  +-------+------------------+----------+----------+----------+
  | K     | Nessun vincitore | Numero 1 | Numero 2 | Numero 3 |
  +-------+------------------+----------+----------+----------+
  | 10000 | 0%               | 88.13%   | 11.43%   | 0.43%    |
  | 1000  | 0%               | 82.20%   | 15.16%   | 2.24%    |
  | 100   | 0%               | 35.91%   | 24.02%   | 14.97%   |
  | 20    | 49.60%           | 0.93%    | 1.08%    | 1.03%    |
  +-------+------------------+----------+----------+----------+

Quando K diminuisce, aumenta la probabilità che i numeri piccoli vengano ripetuti.
Con K = 20 e N = 100, quasi la metà delle simulazioni non produce un vincitore valido.
Aumentando la concentrazione delle scelte, diventa sempre più difficile trovare un numero univoco.
I risultati suggeriscono che quando K è molto grande il numero 1 ha un vantaggio enorme, mentre quando K diminuisce il vantaggio si distribuisce progressivamente sui numeri successivi.


------------------------------
Numeri multipli dei fattoriali
------------------------------

Dato un numero intero positivo N trovare il più piccolo numero fattoriale multiplo di N.

Sequenza OEIS A092495:
Least factorial multiple of n.
  1, 2, 6, 24, 120, 6, 5040, 24, 720, 120, 39916800, 24, 6227020800,
  5040, 120, 720, 355687428096000, 720, 121645100408832000, 120, 5040,
  39916800, 25852016738884976640000, 24, 3628800, 6227020800, 362880, 5040, ...

(define (fact-i num)
"Calculate the factorial of an integer number"
  (if (zero? num)
      1L
      (let (out 1L)
        (for (x 1L num)
          (setq out (* out x))))))

(length (fact-i 10000))
;-> 35660

(define (fact-mult N)
  (if (= N 1) 1L
  ;else
  (local (out stop fatt)
    (setq out nil)
    (setq stop nil)
    (for (i 0 10000 1 stop)
      (setq fatt (fact-i i))
      (when (zero? (% fatt N))
          (setq out fatt)
          (setq stop true)))
    out)))

(fact-mult 36)
;-> 720L

(fact-mult 37)
;-> 13763753091226345046315979581580902400000000L

(fact-mult 10)
;-> 120L

(map fact-mult (sequence 1 28))
;-> (1L 2L 6L 24L 120L 6L 5040L 24L 720L 120L 39916800L 24L 6227020800L 5040L
;->  120L 720L 355687428096000L 720L 121645100408832000L 120L 5040L
;->  39916800L 25852016738884976640000L 24L 3628800L 6227020800L 362880L 5040L)


-----------------
Numeri di Kempner
-----------------

Il numero di Kempner è il più piccolo intero positivo k tale che n divida k!

Sequenza A002034
Kempner numbers: smallest positive integer k such that n divides k!.
  1, 2, 3, 4, 5, 3, 7, 4, 6, 5, 11, 4, 13, 7, 5, 6, 17, 6, 19, 5, 7, 11,
  23, 4, 10, 13, 9, 7, 29, 5, 31, 8, 11, 17, 7, 6, 37, 19, 13, 5, 41, 7,
  43, 11, 6, 23, 47, 6, 14, 10, 17, 13, 53, 9, 11, 7, 19, 29, 59, 5, 61,
  31, 7, 8, 13, 11, 67, 17, 23, 7, 71, 6, 73, 37, 10, 19, 11, 13, 79, 6,
  9, 41, 83, 7, ...

Esiste un metodo matematico molto più efficiente della forza bruta, basato sulla scomposizione in fattori primi di N e sulla formula di Legendre.

Algoritmo
1) Scomporre N in fattori primi.
2) Per ogni fattore primo, trovare il minimo K che soddisfa la condizione di Legendre.
3) Prendere il massimo dei K trovati.
Non è necessario calcolare alcun fattoriale!

Cerchiamo il più piccolo intero (K) tale che: N multiplo di K!
Scomponiamo N in fattori primi:

  N = p1^(a1) * p2^(a2) * ... * pm^(am)

Per esempio: N = 72 = 2^3 * 3^2
Perché N divida K!, ogni fattore primo p(i) deve comparire in K! almeno a(i) volte.

Formula di Legendre
L'esponente del fattore primo p nella scomposizione di K! è:

  v_p(K!) = floor(K/p) + floor(K/p^2) + floor(K/p^3) + ...

La somma termina quando p^j > K.

Condizione di divisibilita'
Affinchè N divida K!, ogni fattore primo di N deve comparire in K! almeno tante volte quante ne compaiono in N.
Quindi devono essere soddisfatte tutte le seguenti condizioni:

  v_p1(K!) >= a1
  v_p2(K!) >= a2
  ...
  v_pm(K!) >= am

Ricerca del minimo K
Per ogni fattore primo p^i possiamo trovare il minimo K che soddisfa:

v_p(K!) >= i

La funzione v_p(K!) è monotona crescente, quindi possiamo utilizzare una ricerca binaria anzichè una ricerca sequenziale.
Infine, il risultato cercato è il massimo dei valori K trovati per tutti i fattori primi.

Esempio
N = 72 = 2^3 * 3^2
Per il fattore 2:
v_2(K!) >= 3
Il minimo K è 4, infatti:
v_2(4!) = floor(4/2) + floor(4/4)
        = 2 + 1
        = 3

Per il fattore 3:
v_3(K!) >= 2
Il minimo K è 6, infatti:
v_3(6!) = floor(6/3) + floor(6/9)
        = 2 + 0
        = 2

Prendiamo il massimo dei due risultati:
K = max(4, 6) = 6

Verifica:
6! = 720 = 72 * 10

Risultato: il piu' piccolo fattoriale divisibile per 72 è 6!.

Questo metodo è utile per N molto grandi, soprattutto quando il fattoriale corrispondente sarebbe impossibile da calcolare direttamente.

(define (factor-group num)
"Factorize an integer number"
  (if (= num 1) '((1 1))
    (letn ( (fattori (factor num))
            (unici (unique fattori)) )
      (transpose (list unici (count unici fattori))))))

(define (min-fattoriale N)
  (if (= N 1) 1
  ;else
  (local (fattori max-k low high mid p a somma)
    ; Scomposizione di N in fattori primi con i rispettivi esponenti
    (setq fattori (factor-group N))
    (setq max-k 0)
    ; Cerca il minimo K per ogni fattore primo
    (dolist (f fattori)
      (setq p (first f))
      (setq a (last f))
      (setq low 1)
      ; Usiamo (p*a) come limite superiore della ricerca:
      ; è sempre sufficiente, perché nel fattoriale (p * a)!
      ; il fattore primo 'p' compare almeno 'a' volte.      
      (setq high (* p a))
      ; Ricerca binaria del minimo K tale che p compaia
      ; almeno a volte nella scomposizione di K!
      (while (< low high)
        (setq mid (/ (+ low high) 2))
        (setq somma 0)
        (setq k p)
        (while (<= k mid)
          (setq somma (+ somma (/ mid k)))
          (setq k (* k p)))
        (if (>= somma a)
            (setq high mid)
            ;else
            (setq low (+ mid 1)))
      )
      (setq max-k (max max-k low))
    )
    max-k)))

Proviamo:

(min-fattoriale 72)
;-> 6
(min-fattoriale 100)
;-> 10
(min-fattoriale 120)
;-> 5
(min-fattoriale 13)
;-> 13
(min-fattoriale 1)
;-> 0

(map min-fattoriale (sequence 1 100))
;-> (1 2 3 4 5 3 7 4 6 5 11 4 13 7 5 6 17 6 19 5 7 11
;->  23 4 10 13 9 7 29 5 31 8 11 17 7 6 37 19 13 5 41 7
;->  43 11 6 23 47 6 14 10 17 13 53 9 11 7 19 29 59 5 61
;->  31 7 8 13 11 67 17 23 7 71 6 73 37 10 19 11 13 79 6
;->  9 41 83 7 17 43 29 11 89 6 13 23 31 47 19 8 97 14 11 10)


-----------------------------
Numeri multipli dei fibonacci
-----------------------------

Dato un numero intero positivo N trovare il più piccolo numero di Fibonacci multiplo di N.

Sequenza OEIS A047930:
Smallest positive Fibonacci number divisible by n.
  1, 2, 3, 8, 5, 144, 21, 8, 144, 610, 55, 144, 13, 46368, 6765, 144, 34,
  144, 2584, 832040, 21, 832040, 46368, 144, 75025, 10946, 14930352,
  46368, 377, 1548008755920, 832040, 46368, 6765, 34, 102334155, 144,
  4181, 2584, 317811, 832040, 6765, 46368, 701408733, ...

Questa sequenza è infinita perchè:
"every positive integer divides infinitely many Fibonacci numbers"

(define (fibo-i num)
"Calculate the Fibonacci number of an integer number"
  (if (zero? num) 0L
  ;else
  (local (a b c)
    (setq a 0L b 1L c 0L)
    (for (i 0 (- num 1))
      (setq c (+ a b))
      (setq a b)
      (setq b c))
    a)))

(define (fibo-i-arr num)
"Create an array of factorials for numbers 0..num"
  (local (a b c f)
    (setq f (array (+ num 1) '(0L)))
    (setq a 0L b 1L c 0L)
    (setf (f 0) 0L)
    (setf (f 1) 1L)
    (for (i 2 num)
        (setq c (+ a b))
        (setf (f i) c)
        (setq a b)
        (setq b c))
    f))

(length (fibo-i 10000))
;-> 2090

(define (fibo-mult N)
  (if (= N 1) 1L
  ;else
  (local (out stop fib)
    (setq out nil)
    (setq stop nil)
    (for (i 1 10000 1 stop)
      (setq fib (fibo-i i))
      (when (zero? (% fib N))
          (setq out fib)
          (setq stop true)))
    out)))

(map fibo-mult (sequence 1 43))
;-> (1L 2L 3L 8L 5L 144L 21L 8L 144L 610L 55L 144L 13L 46368L 6765L 144L 34L
;->  144L 2584L 832040L 21L 832040L 46368L 144L 75025L 10946L 14930352L
;->  46368L 377L 1548008755920L 832040L 46368L 6765L 34L 102334155L 144L
;->  4181L 2584L 317811L 832040L 6765L 46368L 701408733L)


--------------------
Dadi super-esplosivi
--------------------

Scrivere una funzione che simula il lancio di un dado "super-esplosivo" (Super-Exploding Die).
Questo dado funziona con le seguenti regole:
Il dado viene lanciato e si ottiene un valore.
Se questo valore è uguale al valore massimo per quel tipo di dado (con 4 facce il massimo è 4, con 6 facce il massimo è 6, ecc.), allora ci fermiamo e il risultato del lancio è il valore ottenuto.
Se, invece, questo valore è il non è il massimo per quel tipo di dado, allora il dado viene lanciato di nuovo e il valore ottenuto viene aggiunto al precedente (totale).
Si continua a tirare il dado (e ad aggiungere il risultato al totale) finché non si ottiene il numero massimo.
Il valore finale (numero massimo) è comunque aggiunto al totale.

; Simula il lancio di un dado super-esplosivo con n facce:
(define (super-explode-die n s)
  (let (val (+ (rand n) 1))
    ;(println val)
    (++ s val)
    (if (< val n) (super-explode-die n s) s)))

(seed (time-of-day) true)
(super-explode-die 6)
;-> 11

; Calcola il valore atteso di un dado super-esplosivo con n facce:
(define (atteso n lanci)
  (local (sum val)
    (setq sum 0)
    (for (i 1 lanci)
      (setq val (super-explode-die n))
      (++ sum val))
    (div sum lanci)))

(atteso 6 1e6)
;-> 20.987362

(for (n 1 10) (println n { } (atteso n 1e6)))
;-> 1 1
;-> 2 3.000237
;-> 3 5.99665
;-> 4 9.994221
;-> 5 14.974839
;-> 6 20.999762
;-> 7 28.001847
;-> 8 36.045405
;-> 9 45.037023
;-> 10 55.043742

Il valore atteso è quasi uguale alla somma dei primi n numeri.
Il motivo è che il valore atteso è esattamente:

  E(n) = 1 + 2 + 3 + ... + n = n(n+1)/2

Non è quindi una coincidenza dovuta alla simulazione: è una proprietà matematica del dado super-esplosivo.

Indichiamo con E(n) il valore atteso del risultato finale di un dado con n facce.
Al primo lancio abbiamo n risultati equiprobabili:

- Se esce n, il risultato finale è n.
- Se esce k, con 1 <= k < n, dobbiamo aggiungere il valore atteso di un nuovo lancio, che è ancora E(n).

Quindi possiamo scrivere:

  E(n) = (1/n)*(n + Sum[k=n,n-1](k + E(n)))

Sviluppiamo la sommatoria:

  E(n) = (1/n)*(n + n*(n-1)/2 + (n-1)*E(n))

Moltiplichiamo entrambi i membri per n:

  n*E(n) = n + n*(n-1)/2 + (n-1)*E(n)

Portiamo i termini contenenti E(n) a sinistra:

  E(n) = n + n*(n-1)/2

Semplificando:

  E(n) = n*(n+1)/2

La simulazione conferma perfettamente il risultato teorico.

Nota:
Il numero medio di lanci necessari per terminare è:

  L(n) = 1 / P(esce n) = n

Infatti, ogni lancio ha probabilita' 1/n di terminare la sequenza.

Quindi abbiamo due risultati interessanti:
1) Numero medio di lanci: n.
2) Somma media dei valori ottenuti: n(n+1)/2.
In altre parole, il dado super-esplosivo ha un valore atteso esattamente uguale a quello di n lanci ordinari di un dado a n facce, anche se il numero effettivo di lanci è casuale.

Vedi anche "Dadi esplosivi" su "Note libere 16".


--------------------
Lampadine in cerchio
--------------------

Disposte in cerchio vi sono delle lampadine numerate in senso orario da 1 a N (con N > 1), inizialmente tutte accese.
Al tempo t=1, si esamina la lampadina numero (t modulo N): se è accesa, si modifica lo stato della lampadina (t+1 modulo N) (cioè, se la lampadina successiva in senso orario è accesa, la si spegne, mentre se è spenta, la si accende.
Se invece la lampadina t è spenta, non si compie alcuna azione.
Si può dimostrare che, continuando a procedere più volte in questo modo lungo il cerchio, arriverà un momento in cui le lampadine torneranno a essere tutte accese.
Determinare il numero di passi necessari per far tornare tutte le lampadine accese in funzione del numero di lampadine N.

(define (bulb N show)
  (local (B stop mosse cur next)
    (setq B (dup 1 N))
    (setq stop nil)
    (setq mosse 0)
    (until stop
      (for (i 0 (- N 1) 1 stop)
        (++ mosse)
        (setq cur (B (% i N)))
        (setq next (B (% (+ i 1) N)))
        (if (= cur 1)
            (setf (B (% (+ i 1) N)) (- 1 next)))
        (when show (print mosse { } i { } B) (read-line))
        (setq stop (for-all (fn(x) (= x 1)) B))))
    mosse))

Proviamo:

(bulb 5 true)
;-> 1 0 (1 0 1 1 1)
;-> 2 1 (1 0 1 1 1)
;-> 3 2 (1 0 1 0 1)
;-> 4 3 (1 0 1 0 1)
;-> 5 4 (0 0 1 0 1)
;-> 6 0 (0 0 1 0 1)
;-> 7 1 (0 0 1 0 1)
;-> 8 2 (0 0 1 1 1)
;-> 9 3 (0 0 1 1 0)
;-> 10 4 (0 0 1 1 0)
;-> 11 0 (0 0 1 1 0)
;-> 12 1 (0 0 1 1 0)
;-> 13 2 (0 0 1 0 0)
;-> 14 3 (0 0 1 0 0)
;-> 15 4 (0 0 1 0 0)
;-> 16 0 (0 0 1 0 0)
;-> 17 1 (0 0 1 0 0)
;-> 18 2 (0 0 1 1 0)
;-> 19 3 (0 0 1 1 1)
;-> 20 4 (1 0 1 1 1)
;-> 21 0 (1 1 1 1 1)
;-> 21

(time (println (map bulb (sequence 2 30))))
;-> (3 7 15 21 63 127 63 73 889 1533 3255 7905 11811 32767 255
;->  273 253921 413385 761763 5461 4194303 2088705 2097151
;->  10961685 298935 125829105 17895697 402653181 10845877)
;-> 363879.415

Poichè all'inizio le lampadine sono tutte accese, partendo da qualsiasi altra posizione diversa dalla prima si avrebbe lo stesso risultato.

Sequenza OEIS A046932:
a(n) = period of x^n + x + 1 over GF(2), i.e., the smallest integer m>0 such that x^n + x + 1 divides x^m + 1 over GF(2).
  1, 3, 7, 15, 21, 63, 127, 63, 73, 889, 1533, 3255, 7905, 11811, 32767, 255,
  273, 253921, 413385, 761763, 5461, 4194303, 2088705, 2097151,
  10961685, 298935, 125829105, 17895697, 402653181, 10845877,
  2097151, 1023, 1057, 255652815, 3681400539, ...


--------------
Scommessa equa
--------------

Abbiamo un urna con N/2 palline Bianche e N/2 palline Nere.
Estraiamo le palline una alla volta e annotiamo il suo colore.
Dopo qualunque estrazione possiamo scommettere (una sola volta) che la prossima pallina estratta sarà Nera.
Qual è la strategia migliore per scommettere?
Cioè, quale strategia offre la probabilità maggiore di vincita?

La risposta è sorprendente: nessuna strategia può offrire una probabilità di vincita superiore al 50%.
Qualunque sia la strategia adottata, la probabilità complessiva di vincere rimane esattamente:
  P(vittoria) = 1/2
Vediamo perchè.

1) Probabilità dopo ogni estrazione
Supponiamo di avere inizialmente:

  N/2 palline bianche;
  N/2 palline nere.

Dopo k estrazioni, indichiamo con:

  B(k) il numero di palline nere estratte;
  W(k) il numero di palline bianche estratte.

La probabilità che la prossima pallina sia nera è:

  P(k) = (N/2 - B(k)) / (N - k)

Quindi possiamo osservare che:
- se abbiamo estratto più palline bianche che nere, la probabilità di vincere è superiore al 50%;
- se abbiamo estratto più palline nere che bianche, la probabilità è inferiore al 50%;
- se i due colori sono in parità, la probabilità è esattamente il 50%.
Questo potrebbe suggerire di aspettare una situazione favorevole.

2) Perchè aspettare non conviene?
Il punto fondamentale è che, aspettando, cambiano anche le probabilità di raggiungere le situazioni favorevoli.
Consideriamo la probabilità della prossima estrazione:

  P(k) = (N/2 - B(k)) / (N - k)

Questa quantità ha una proprietà particolare: il suo valore atteso dopo un'ulteriore estrazione è uguale al suo valore attuale.
Infatti, indicando con p la probabilità attuale:
- con probabilità p, estraiamo una nera;
- con probabilità 1-p, estraiamo una bianca.
Dopo l'estrazione:
 
  E(P(k+1)) = p * P(k+1)^(N) + (1-p) * P(k+1)^(B)

Sostituendo le probabilità si ottiene:

  E(P(k+1)) = P(k)

Quindi la probabilità di vincita futura, mediata su tutti i possibili risultati, non aumenta nè diminuisce.

3) Conclusione
Anche se possiamo scegliere intelligentemente quando scommettere, osservando tutti i risultati precedenti, non possiamo migliorare la probabilità iniziale.
Questo è un esempio della proprietà delle martingale e, più precisamente, del teorema dell'arresto opzionale.
  P(vittoria) = 50%
La strategia migliore non esiste: tutte le strategie basate esclusivamente sulle estrazioni già osservate hanno la stessa probabilità complessiva di vincita, pari al 50%.


--------------------------------------
Valore atteso dei numeri casuali [0,1]
--------------------------------------

Scegliamo N numeri in modo casuale uniforme nell'intervallo [0,1].
Qual è il valore atteso degli N numeri?
Qual è il valore atteso del minimo degli N numeri?
Qual è il valore atteso del massimo degli N numeri?

(define (simula N iter)
  (let ( (att-val 0) (att-min 0) (att-max 0)
         (val 0) (val-min 0) (val-max 0) )
    (for (i 1 iter)
      (setq nums (random 0 1 N))
      (inc val (apply add nums))
      (inc val-min (apply min nums))
      (inc val-max (apply max nums)))
    (setq att-val (div val (mul N iter)))
    (setq att-min (div val-min iter))
    (setq att-max (div val-max iter))
    (list att-val att-min att-max))

(seed (time-of-day) true)

(simula 1 1e6)
;-> (0.5003284781400473 0.5003284781400473 0.5003284781400473)
(simula 10 1e6)
;-> (0.5000062970958746 0.09091115387339015 0.9090010171354078)
(simula 100 1e6)
;-> (0.5000210566264306 0.009907930879765338 0.9900920333115362)

Formule matematiche
-------------------
Valore atteso degli N numeri = (0 + 1)/2 = 0.5
Valore atteso del minimo degli N numeri = 1/(N + 1)
Valore atteso del massimo degli N numeri = N/(N + 1)

(define (math N)
  (list 0.5 (div (+ N 1)) (div N (+ N 1))))
(math 1)
;-> (0.5 0.5 0.5)
(math 10)
;-> (0.5 0.09090909090909091 0.9090909090909091)
(math 100)
;-> (0.5 0.009900990099009901 0.9900990099009901)

Vediamo le dimostrazioni.

Valore atteso
-------------
Sia X una variabile casuale uniforme continua nell'intervallo [0,1].
La sua densita' di probabilità è:

    f(x) = 1    per 0 <= x <= 1

Il valore atteso e':

    E[X] = integrale(0,1)(x dx)
         = [x^2 / 2](0,1)
         = 1/2

Quindi, per la linearita' del valore atteso, la media attesa di N
numeri è sempre:

    E[media] = 1/2

Valore atteso del minimo
------------------------
Siano X1,...,XN le variabili casuali indipendenti e uniformi in [0,1].

Indichiamo con M il minimo:

    M = min(X1,...,XN)

La probabilità che il minimo sia maggiore di x è:

    P(M > x) = P(X1 > x,...,XN > x)

Per l'indipendenza:

    P(M > x) = (1-x)^N

Pertanto:

    P(M <= x) = 1 - (1-x)^N

La densità del minimo è:

    fM(x) = N(1-x)^(N-1)

Calcoliamo il valore atteso:

    E[M] = integrale(0,1)(x*N*(1-x)^(N-1) dx)

Risolvendo l'integrale:

    E[M] = 1/(N+1)

Valore atteso del massimo
-------------------------
Indichiamo con X il massimo:

    X = max(X1,...,XN)

La probabilità che il massimo sia minore o uguale a x è:

    P(X <= x) = P(X1 <= x,...,XN <= x)

Per l'indipendenza:

    P(X <= x) = x^N

La densità del massimo è:

    fX(x) = N*x^(N-1)

Calcoliamo il valore atteso:

    E[X] = integrale(0,1)(x*N*x^(N-1) dx)
    E[X] = N * integral(0,1) x^N dx
    E[X] = N/(N+1)

Una proprietà interessante è:

    E[min] + E[max] = 1

Inoltre, aumentando N:
- Il valore atteso del minimo tende a 0.
- Il valore atteso del massimo tende a 1.
- La media degli N numeri continua ad avere valore atteso 0.5.


-----------------------------------------
Probabilità di intersezioni di intervalli
-----------------------------------------

Consideriamo i numeri da 1 a N (con N pari).
Creiamo N/2 coppie casuali con questi numeri.
Ognuna di queste coppie (a b) rappresenta un intervallo con (a <= b)
Che probabilità esiste che almeno uno di questi intervalli si interseca con tutti gli altri intervalli?

Esempio
(setq N 10)
(setq lst (randomize (sequence 1 10)))
;-> (9 6 3 1 10 2 7 5 4 8)
(setq coppie (map sort (explode lst 2)))
;-> ((6 9) (1 3) (2 10) (5 7) (4 8))

; Verifica se due intervalli i1=(a1 b1) e i2=(a2 b2),
; con (a1 <= b1) e (a2 <= b2)
; si intersecano (anche solo in un punto)
(define (cross? i1 i2)
  (or (and (<= (i1 0) (i2 0)) (<= (i2 0) (i1 1)))
      (and (<= (i2 0) (i1 0)) (<= (i1 0) (i2 1)))))

(cross? '(1 2) '(3 4))
;-> nil
(cross? '(1 5) '(5 7))
;-> true
(cross? '(1 5) '(2 3))
;-> true
; il primo intervallo (5 1) è errato: (a1 > b1)
(cross? '(5 1) '(2 3)) 
;-> nil

; Data una lista di intervalli, verifica se esiste almeno
; un intervallo che interseca tutti gli altri
(define (cross-all? inter)
  (local (out found stop)
    (setq out nil)
    (setq found nil)
    (dolist (base inter found)
      (setq stop nil)
      (dolist (el inter stop)
        (if-not (cross? base el) (setq stop true)))
      (when (nil? stop)
        (setq found true)
        (setq out base)))
    (if found out nil)))

; Simulazione del processo
(define (simula N iter)
  (local (total lst coppie)
    (setq total 0)
    (for (i 1 iter)
      (setq lst (randomize (sequence 1 N)))
      (setq coppie (map sort (explode lst 2)))
      (if (cross-all? coppie) (++ total)))
    (div total iter)))

Proviamo:

(simula 2 1e5)
;-> 1
(simula 10 1e5)
;-> 0.66739
(simula 100 1e5)
;-> 0.66544
(time (println (simula 1000 1e5)))
;-> 0.6668
;-> 373676.026
(time (println (simula 10000 100)))
;-> 0.6
;-> 61302.566

Quindi la probabilità che almeno uno di questi intervalli intersechi tutti gli altri intervalli vale ~2/3.

Vediamo ora il caso in cui ci sono N/2 coppie con numeri casuali da 1 a N.

; Simulazione del processo
(define (simula2 N iter)
  (local (total lst coppie)
    (setq total 0)
    (for (i 1 iter)
      (setq lst (rand N N))
      (setq coppie (map sort (explode lst 2)))
      (if (cross-all? coppie) (++ total)))
    (div total iter)))

Proviamo:

(simula2 2 1e5)
;-> 1
(simula2 4 1e5)
;-> 0.79656
(simula2 10 1e5)
;-> 0.75369
(simula2 100 1e5)
;-> 0.69841
(time (println (simula2 500 1e5)))
;-> 0.68112
;-> 108604.078
(time (println (simula2 1000 1e5)))
;-> 0.67487
;-> 367909.08
(time (println (simula2 10000 100)))
;-> 0.69
;-> 61958.931

Vedi anche "Intersezione di intervalli" su "Note libere 30".
Vedi anche "Istogramma di intervalli" su "Note libere 39".


---------------------
Riduzione di iscritti
---------------------

Un associazione composta da N persone vuole ridurre il numero di iscritti.
Il metodo utilizzato per fare questo è il seguente:
I candidati vengono numerati da 1 a N.
Viene aggiunto il numero 0.
1) Ogni persona sceglie un candidato da eliminare (anche se stesso).
Se una persona sceglie 0, significa che non vuole eliminare nessuno
2) Il candidato che ottiene il maggior numero di preferenze viene eliminato.
Se esistono più candidati con il massimo numero di preferenze, allora viene eliminato quello con il numero più alto.
Se è lo 0 che ottiene il maggior numero di preferenze, allora terminano le eliminazioni.

Supponendo che le scelte di ogni persona avvenga in modo casuale, qual è il valore atteso di persone E(N) che rimangono nell'associazione?

; Simula il processo di eliminazione
; lst: lista di elementi (sequence 0 N)
; len: lunghezza della lista = N + 1
(define (redux lst len)
  (local (stop voti unici conta res)
    (setq stop nil)
    ; Continua fino a quando rimangono una sola persona
    ; nell'associazione oppure lo 0 ottiene il massimo
    ; numero di preferenze.
    (until (or stop (= len 2))
      ; Ogni persona esprime un voto casuale.
      ; len comprende lo 0, ma i votanti sono len - 1.
      (setq voti (select lst (rand len (- len 1))))
      ; Determina i candidati presenti nella votazione.
      (setq unici (unique lst))
      ; Conta i voti ricevuti da ogni candidato e ordina
      ; le coppie per numero di preferenze decrescente.
      ; In caso di parita' prevale il numero piu' alto.
      (setq conta (sort (map list (count unici voti) unici) >))
      ; Estrae il candidato con il maggior numero di voti.
      (setq res (conta 0 1))
      (if (zero? res)
          ; Se vince lo 0, nessun candidato viene eliminato.
          (setq stop true)
          ; Altrimenti elimina il candidato vincitore
          ; e aggiorna il numero degli elementi presenti.
          (begin
            (pop lst (find res lst))
            (-- len))))
    ; Restituisce il numero di persone ancora iscritte.
    (- len 1)))

(seed (time-of-day) true)

(collect (redux (sequence 0 20) 21) 30)
;-> (1 3 1 18 3 6 15 4 15 1 12 2 3 1 8 1 18 16 2 1 1 11 2 13 8 20 4 9 1 20)

; Calcola il valore atteso
(define (atteso N iter)
  (let ( (totale 0) (lst (sequence 0 N)) )
    (for (i 1 iter)
      (++ totale (redux lst (+ N 1))))
    (div totale iter)))

Proviamo:

(atteso 10 1e5)
;-> 3.67884
(atteso 20 1e4)
;-> 7.0972
(time (println (atteso 20 1e5)))
;-> 7.15615
;-> 12648.186
(time (println (atteso 60 1e4)))
;-> 20.4231
;-> 11826.451
(time (println (atteso 100 1e4)))
;-> 33.4861
;-> 36137.275

Sembra che il valore atteso sia poco più di 1/3 del numero di iscritti.
A ogni eliminazione viene rimosso il candidato più votato.
Poiché ogni persona può votare anche per se stessa, le preferenze sono distribuite tra un numero di candidati che diminuisce progressivamente.
Il processo si arresta quando lo 0 diventa il candidato più votato.

(time (println (map (fn (n) (list n
                            (setq res (atteso n 1000))
                            (div res n)))
                    '(20 40 60 80 100 150 200 300))))
;-> ((20 7.176 0.3588) 
;->  (40 13.124 0.3281)
;->  (60 20.845 0.3474166666666667)
;->  (80 25.71 0.321375)
;->  (100 34.763 0.34763)
;->  (150 49.418 0.3294533333333333)
;->  (200 67.357 0.336785)
;->  (300 97.803 0.32601))
;-> 74371.11

(time (println (atteso 1000 1e4)))
;-> 321.5823
;-> 8213569.515

Congettura:

         E(N)       1
  lim (--------) = --- + O(N)
 N->Inf   N         3 


---------------
Urne magnetiche
---------------

Abbiamo N monete e due urne magnetiche A e B.
Si parte con un'unica moneta in ciascuna delle due urne.
Le restanti (N-2) monete vengono poi lanciate in aria, una dopo l'altra.
Se in un'urna vi sono x monete e nell'altra y, per effetto di un'attrazione magnetica, la moneta successiva finirà nella prima urna con una probabilità pari a x/(x + y), e nella seconda con una probabilità pari a y/(x + y).
Calcolare i valori attesi delle monete nelle due urne.

   x         y       x + y
------- + ------- = ------- = 1
 x + y     x + y     x + y

; Simulazione del processo
(define (urne N)
  (setq A 1)
  (setq B 1)
  (for (i 1 (- N 2))
    (setq pa (div A (add A B)))
    ; (setq pb (div B (add A B))) ; non occorre calcolarlo
    (if (>= pa (random 0 1))
        (++ A)
        (++ B)))
  (list A B))

Proviamo:

(seed (time-of-day) true)

(urne 100)
;-> (15 85)

Calcoliamo il valore atteso di A:

(div (apply + (collect (first (urne 10)) 1e5)) 1e5)
;-> 5.01634
(div (apply + (collect (first (urne 100)) 1e5)) 1e5)
;-> 50.03363
(div (apply + (collect (first (urne 1000)) 1e5)) 1e5)
;-> 499.5775

Quindi dopo il lancio di N monete le due urne hanno entrambe un valore atteso pari a N/2.


--------------------
Soldati in battaglia
--------------------

Abbiamo due eserciti A e B ognuno composto da N soldati che si scontrano in battaglia.
Ogni soldato ha una propria 'forza' rappresentata da un valore intero A(i) (o B(i)).
Lo scontro tra due soldati nemici, A(i) con forza x e B(i) con forza y, avviene nel modo seguente:
1) La probabilità che vinca A(i) vale x/(x+y).
2) La probabilità che vinca B(i) vale y/(x+y).
3) Chi vince acquista la forza dell'avversario sconfitto.
La battaglia termina quando uno dei due eserciti rimane senza soldati.

Qual è la probabilità che vinca ciascun esercito?

La strategia di abbinamento influenza la probabilità finale di vittoria?

Scriviamo una funzione per simulare una battaglia:

1) Combattimenti simultanei:
l'algoritmo considera i combattimenti di un turno indipendenti e rimanda l'eliminazione dei perdenti alla fine del turno.

2) Eliminazione:
Durante l'eliminazione, l'ordinamento decrescente degli indici evita che la rimozione di un elemento alteri gli indici ancora da eliminare.

3) Strategie:
Nessuna modifica all'ordine iniziale dei soldati.
Abbinamento tra soldati di forza crescente.
Abbinamento tra soldati di forza decrescente di A e crescente di B.
Abbinamento tra soldati di forza crescente di A e decrescente di B.
Abbinamento casuale.

   +------+-------------------------+
   | Tipo | Strategia               |
   +------+-------------------------+
   |  0   | Ordine originale        |
   |  1   | Debole contro debole    |
   |  2   | Forte A contro debole B |
   |  3   | Debole A contro forte B |
   |  4   | Abbinamento casuale     |
   +------+-------------------------+

(define (battle A B tipo show)
  (local (numA numB delA delB pa)
    (setq numA (length A)) ; numero di soldati dell'esercito A
    (setq numB (length B)) ; numero di soldati dell'esercito B
    ; ciclo fino a che un esercito non termina i soldati...
    (until (or (zero? numA) (zero? numB))
      (setq delA '()) ; lista degli sconfitti di A
      (setq delB '()) ; lista degli sconfitti di B
      ; strategia di combattimento
      (cond
        ; nessuna modifica
        ((= tipo 0) nil)
        ; forze comparabili
        ((= tipo 1) (sort A) (sort B))
         ; forze inverse (A >)
        ((= tipo 2) (sort A >) (sort B))
         ; forze inverse (B >)
        ((= tipo 3) (sort A) (sort B >))
         ; forze casuali
        ((= tipo 4) (setq A (randomize A))
                    (setq B (randomize B))))
      (when show (print A {  -  } B) (read-line))
      ; Combattimento corrente tra gli eserciti...
      (for (i 0 (- (min numA numB) 1))
        ; probabilità di vittoria di A(i)
        (setq pa (div (A i) (add (A i) (B i))))
        (if (> pa (random 0 1))
          (begin ; vince A(i)
            (++ (A i) (B i)) ; remove this for no added force simulation
            (push i delB))
          (begin ; vince B(i)
            (++ (B i) (A i)) ; remove this for no added force simulation
            (push i delA)))
      )
      ;(println delA { } delB)
      ; elimina i soldati sconfitti di A
      (if delA
        (map (fn(x) (pop A x)) (unique (sort delA >))))
      ; elimina i soldati sconfitti di B
      (if delB
        (map (fn(x) (pop B x)) (unique (sort delB >))))
      ; calcolo del numero di soldati dell'esercito A
      (setq numA (length A))
      ; calcolo del numero di soldati dell'esercito B
      (setq numB (length B))
      ;(println A { } numA) (println B { } numB) (read-line)
    )
    (list A B)))

Proviamo:

(battle (sequence 1 10) (sequence 1 10) 0)
;-> (() (20 22 30 18 20))
(battle (sequence 1 10) (sequence 1 10) 1)
;-> (() (90 20))
(battle (sequence 1 10) (sequence 1 10) 2)
;-> ((44 22 22 11 11) ())
(battle (sequence 1 10) (sequence 1 10) 3)
;-> (() (66 11 11 11 11))
(battle (sequence 1 10) (sequence 1 10) 4)
;-> ((28 30 23 29) ())
(battle (sequence 1 10) (sequence 1 10) 4 true)
;-> (7 9 1 3 4 5 8 2 6 10)  -  (4 8 5 9 10 3 1 2 6 7)
;-> (11 9 17 17)  -  (12 12 4 14 8 6)
;-> (21 21)  -  (31 6 23 8)
;-> (27)  -  (52 8 23)
;-> (79)  -  (23 8)
;-> (() (102 8))

Una proprietà interessante è che la somma delle forze di ciascun esercito rimane costante durante tutta la battaglia, mentre la somma complessiva dei due eserciti rimane invariata.

(battle (sequence 1 10) (sequence 1 10) 0 true)
(battle (sequence 1 10) (sequence 1 10) 1 true)
(battle (sequence 1 10) (sequence 1 10) 2 true)
(battle (sequence 1 10) (sequence 1 10) 3 true)

Vediamo una funzione per calcolare le probabilità di vittoria dei due eserciti.

(define (winner E1 E2 tipo iter)
  (let ((totA 0) (totB 0))
    (for (i 1 iter)
      (if (= '() ((battle E1 E2 tipo) 1))
          (++ totA)
          ;else
          (++ totB)))
    (list totA totB (div totA iter) (div totB iter))))

Proviamo:

(setq E1 (sequence 1 10))
(setq E2 (sequence 1 10))
(winner E1 E2 0 1e5)
;-> (49814 50186 0.49814 0.50186)
(winner E1 E2 1 1e5)
;-> (49808 50192 0.49808 0.50192)
(winner E1 E2 2 1e5)
;-> (50031 49969 0.50031 0.49969)
(winner E1 E2 3 1e5)
;-> (49953 50047 0.49953 0.50047)
(winner E1 E2 4 1e5)
;-> (50042 49958 0.50042 0.49958)

Quando gli eserciti sono uguali sembra che la strategia non influisca sul risultato: la probabilità di vittoria vale sempre il 50% per entrambi gli eserciti.



Vediamo il caso in cui abbiamo due eserciti in cui i soldati hanno forze diverse, ma la somma delle forze è la stessa per entrambi gli eserciti.

(setq E1 '(1 1 1 1 1 1 1 1 1 91))
(setq E2 '(10 10 10 10 10 10 10 10 10 10))
(winner E1 E2 0 1e5)
;-> (50131 49869 0.50131 0.49869)
(winner E1 E2 1 1e5)
;-> (49939 50061 0.49939 0.50061)
(winner E1 E2 2 1e5)
;-> (50209 49791 0.50209 0.49791)
(winner E1 E2 3 1e5)
;-> (49857 50143 0.49857 0.50143)
(winner E1 E2 4 1e5)
;-> (50007 49993 0.50007 0.49993)

Anche in questo caso sembra che la strategia non influisca sul risultato: la probabilità di vittoria vale sempre il 50% per entrambi gli eserciti.

Vediamo il caso in cui la forza di un esercito è maggiore.

(setq E1 '(2 2 2 2 2 2 2 2 2 2))
(setq E2 '(1 1 1 1 1 1 1 1 1 1))
(apply + E1)
;-> 20
(apply + E2)
;-> 10
(winner E1 E2 0 1e5)
;-> (66591 33409 0.66591 0.33409)
(winner E1 E2 1 1e5)
;-> (66351 33649 0.66351 0.33649)
(winner E1 E2 2 1e5)
;-> (66506 33494 0.66506 0.33494)
(winner E1 E2 3 1e5)
;-> (66639 33361 0.66639 0.33361)
(winner E1 E2 4 1e5)
;-> (66654 33346 0.66654 0.33346)

(setq E1 '(3 3 3 3 3 3 3 3 3 3))
(setq E2 '(1 1 1 1 1 1 1 1 1 1))
(apply + E1)
;-> 30
(apply + E2)
;-> 10

(winner E1 E2 0 1e5)
;-> (74917 25083 0.74917 0.25083)
(winner E1 E2 1 1e5)
;-> (74771 25229 0.74771 0.25229)
(winner E1 E2 2 1e5)
;-> (74937 25063 0.74937 0.25063)
(winner E1 E2 3 1e5)
;-> (75013 24987 0.75013 0.24987)
(winner E1 E2 4 1e5)
;-> (74897 25103 0.74897 0.25103)

Sembra che il risultato finale dipenda solo dalla forza dei due eserciti e non dalla strategia adottata.

Dimostrazione matematica
------------------------
Indichiamo con:
  S(A) = somma delle forze di tutti i soldati dell'esercito A.
  S(B) = somma delle forze di tutti i soldati dell'esercito B.
Vogliamo dimostrare che:
  P(A vince) = S(A) / (S(A) + S(B))
  P(B vince) = S(B) / (S(A) + S(B))

1) Conservazione della forza totale
Durante ogni combattimento tra due soldati di forza x e y, il vincitore acquisisce la forza dello sconfitto.
Se vince A, la sua nuova forza diventa x+y.
Se vince B, la sua nuova forza diventa x+y.
Pertanto, la somma delle forze complessive dei due eserciti rimane sempre invariata.
Possiamo quindi scrivere:
  S(A) + S(B) = C
dove C è una costante.

2) Valore atteso della variazione della forza di A
Consideriamo un singolo combattimento tra un soldato A di forza x e un soldato B di forza y.
La probabilità che vinca A è:
  P(A) = x / (x+y)
La probabilità che vinca B è:
  P(B) = y / (x+y)
Se vince A, la forza complessiva dell'esercito A aumenta di y.
Se vince B, la forza complessiva dell'esercito A diminuisce di x.
La variazione attesa della forza di A è quindi:
  E[delta S(A)] = (x/(x+y))*y - (y/(x+y))*x
Semplificando:
  E[delta S(A)] = xy/(x+y) - xy/(x+y) = 0
Quindi il valore atteso della variazione della forza dell'esercito A è nullo.
Lo stesso ragionamento vale per ogni combattimento, indipendentemente dalle forze dei soldati coinvolti.

3) Combattimenti in parallelo
Durante ogni turno possono avvenire più combattimenti contemporaneamente.
Poichè ogni soldato partecipa al massimo a uno scontro, i combattimenti sono indipendenti tra loro, condizionatamente alle forze presenti all'inizio del turno.
La variazione complessiva della forza di A è la somma delle variazioni prodotte dai singoli combattimenti.
Essendo il valore atteso di ciascuna variazione uguale a zero, anche il valore atteso della variazione complessiva è zero.
Pertanto:
  E[S(A)(t+1) | informazioni al turno t] = S(A)(t)
Questa proprietà significa che la forza totale dell'esercito A è una martingala.
In altre parole, la forza totale attesa di A rimane invariata dopo ogni turno, indipendentemente dalla strategia di abbinamento.

4) Conclusione della battaglia
La battaglia termina quando uno dei due eserciti rimane senza soldati.
In quel momento tutta la forza complessiva iniziale è concentrata nell'esercito vincitore.
Abbiamo quindi due possibilità:
Caso 1: vince A
La forza finale di A è:
  S(A)(finale) = S(A)(iniziale) + S(B)(iniziale)
Caso 2: vince B
La forza finale di A è:
  S(A)(finale) = 0

5) Applicazione del teorema di arresto opzionale
Poichè la forza totale di A è una martingala e la sua forza finale è limitata tra zero e la forza totale iniziale dei due eserciti, possiamo applicare il teorema di arresto opzionale.
Il valore atteso della forza finale di A coincide con la sua forza iniziale.
Indichiamo con P(A) la probabilità che vinca A.
La forza finale di A sarà:
  S(A) + S(B) con probabilità P(A).
  0 con probabilità 1-P(A).
Il suo valore atteso sarà quindi:
  E[S(A)(finale)] = P(A)\*(S(A) + S(B))
Per il teorema di arresto opzionale:
  S(A) = P(A)*(S(A) + S(B))
Isolando P(A):
  P(A) = S(A) / (S(A) + S(B))
Analogamente:
P(B) = S(B) / (S(A) + S(B))

6) Risultato finale
La probabilità di vittoria di ciascun esercito dipende esclusivamente dalla forza totale iniziale dei rispettivi soldati.
  P(A vince) = S(A) / (S(A) + S(B))
  P(B vince) = S(B) / (S(A) + S(B))
La strategia di abbinamento non influenza la probabilità finale di vittoria.
Non importa se i soldati vengono abbinati in ordine crescente, decrescente, casuale oppure senza modificare l'ordine iniziale.
La strategia può influenzare la durata della battaglia e l'evoluzione delle forze dei singoli soldati, ma non la probabilità finale di vittoria.

Esempio 1:
  Forza totale A = 20
  Forza totale B = 10
  P(A vince) = 20/30 = 0.666667\
  P(B vince) = 10/30 = 0.333333

Esempio 2:
  Forza totale A = 3
  Forza totale B = 10
  P(A vince) = 30/40 = 0.75
  P(B vince) = 10/40 = 0.25

Esempio 3:
  Forza totale A = 100
  Forza totale B = 100
  P(A vince) = 100/200 = 0.5
  P(B vince) = 100/200 = 0.5

In conclusione, la probabilità di vittoria è determinata unicamente dal rapporto tra le forze totali iniziali dei due eserciti.

Questo dimostrazione non è valida quando il vincitore di ogni scontro non acquista la forza dell'avversario sconfitto.
In questo caso i risultati sono in funzione di:
1) forza dei singoli soldati
2) forza totale dell'esercito
Le strategia non influiscono sul risultato.
Per effettuare queste simulazioni vedi nel codice il commento:
; remove this for no added force simulation


-------------
Biliardo tris
-------------

Due persone A e B giocano a biliardo con le palle numerate da 1 a 9.
A turno, imbucano le palle (un giocatore tira finchè non inbuca una palla).
Vince chi per primo riesce a imbucare tre palle i cui numeri sommano a 15.
Esiste una strategia vincente per A o per B?

Considerando i numeri da 1 a 9, possiamo ottenere una somma pari a 15 con 3 numeri usando le seguenti combinazioni:

  2 6 7
  1 5 9
  3 4 8
  2 5 8
  4 5 6
  2 4 9
  3 5 7
  1 6 8

Con i numeri da 1 a 9 possiamo creare un quadrato magico in cui le righe, le colonne e le diagonali sommano a 15:

  2 9 4 
  7 5 3
  6 1 8
  
Le somme del quadrato magico sono le stesse delle 8 combinazioni.
Allora l'obiettivo dei due giocatori è quello di riempire una riga oppure una colonna oppure una diagonale.
Quindi il gioco del biliardo si è tramutato nel gioco Tic-Tac-Toe.
E nel Tic-Tac-Toe non esiste una strategia vincente con un gioco ottimale...


------------------------------
Numeri casuali diversi (Floyd)
------------------------------

Vogliamo generare M numeri casuali diversi che possono assumere valori da 1 a N?
Chiaramente deve risultare N >= M.

Primo metodo (randomize)
------------------------
Creare la sequenza dei numeri da 1 a N (sequence)
Mischiare i numeri della sequenza (randomize)
Prendere i primi M numeri della sequenza mischiata (slice)

(define (rand-unique M N)
  (slice (randomize (sequence 1 N)) 0 M))

Proviamo:
  
(rand-unique 10 20)
;-> (1 12 6 17 14 13 11 19 18 9)
(rand-unique 10 10)
;-> (2 10 6 4 5 3 8 9 1 7)

Questa funzione va bene per N abbastanza piccoli.
Infatti quando N è grande costruisce una lista enorme.
In questo caso conviene utilizzare l'algoritmo Floyd.

Secondo metodo (Algoritmo di Floyd)
-----------------------------------
L'idea è utilizzare una lista associativa per memorizzare soltanto gli M numeri selezionati.
In questo caso conviene utilizzare l'algoritmo di Floyd, che permette di estrarre M numeri distinti da [1, N] senza generare una lista di N elementi.
L'algoritmo non genera duplicati. ed ha una distribuzione uniforme di tutte le combinazioni possibili.
La funzione richiede soltanto M iterazioni e memorizza M numeri, indipendentemente dalla grandezza di N.
Comunque questa implementazione usa ref su una lista, quindi la ricerca delle collisioni costa O(M) per iterazione, quindi la complessità complessiva è O(M^2).
Inoltre usiamo una lista per verificare le collisioni (per M molto grande sarebbe preferibile una struttura hash).

(define (rand-floyd M N)
  (local (res x)
    ; Inizializza la lista che conterra' i numeri estratti.
    ; La lista conterra' esattamente M elementi distinti.
    (setq res '())
    ; Algoritmo di Floyd:
    ; considera progressivamente gli interi da N-M+1 fino a N.
    ; Ad ogni iterazione viene generato un numero casuale
    ; compreso tra 1 e il valore corrente j.
    (for (j (- N M -1) N)
      ; Genera un numero casuale nell'intervallo [1,j].
      (setq x (+ 1 (rand j)))
      ; Se il numero generato e' gia' presente nella lista,
      ; inserisce j, che sicuramente non e' ancora presente.
      ; Altrimenti inserisce direttamente il numero generato.
      (if (ref x res)
        (push j res -1)
        (push x res -1)))
    ; Restituisce la lista dei M numeri casuali distinti.
    res))

Proviamo:

(rand-floyd 10 20)
;-> (7 8 3 10 15 6 1 11 19 17)
(rand-floyd 10 10)
;-> (1 2 3 4 5 6 7 8 9 10)

Versione senza commenti:

(define (rand-floyd M N)
  (local (res x)
    (setq res '())
    (for (j (- N M -1) N)
      (setq x (+ 1 (rand j)))
      (if (ref x res)
        (push j res -1)
        (push x res -1)))
    res))

Vediamo la velocità delle due funzioni:

(time (rand-unique 10 100) 1e5)
;-> 190.454
(time (rand-floyd 10 100) 1e5)
;-> 192.975

(time (rand-unique 50 100) 1e5)
;-> 216.189
(time (rand-floyd 50 100) 1e5)
;-> 1434.759

(time (rand-unique 100 100) 1e5)
;-> 241.492
(time (rand-floyd 100 100) 1e5)
;-> 2900.229

(time (rand-unique 10 10000) 1e4)
;-> 5099.947
(time (rand-floyd 10 10000) 1e4)
;-> 20.31

(time (rand-unique 1000 10000) 1e3)
;-> 555.187
(time (rand-floyd 1000 10000) 1e3)
;-> 4122.906

(time (rand-unique 5000 10000) 1e3)
;-> 610.112
(time (rand-floyd 5000 10000) 1e3)
;-> 104505.495

Conviene sempre 'rand-unique' tranne il caso in cui M è grande e N è piccolo.


------------------------
Configurazione di monete
------------------------

Consideriamo 16 monete disposte come nella figura seguente:

  +---+---+---+---+
  | T | C | T | C |
  +---+---+---+---+
  | C | T | C | T |
  +---+---+---+---+
  | T | C | T | C |
  +---+---+---+---+
  | C | T | C | T |
  +---+---+---+---+

Toccando solo 2 monete dobbiamo raggiungere la seguente configurazione:

  +---+---+---+---+
  | T | T | T | T |
  +---+---+---+---+
  | C | C | C | C |
  +---+---+---+---+
  | T | T | T | T |
  +---+---+---+---+
  | C | C | C | C |
  +---+---+---+---+

Soluzione
---------
1) Posizionare due dita (indice sx e indice dx) sulle monete T dell'ultima fila.
2) Far scorrere le due monete fin sopra le due C della prima fila.
3) Spingere le due monete verso il basso per far scorrere le due colonne verso il basso di una posizione.
4) Et Voilà
Le operazioni 2 e 3 devono essere eseguite senza staccare le dita dalle due monete.

                                   Passaggio 2         
                                                               Passaggio 3  
                          +---->----+       +---<---+           
                          |         |       |       |             +       +
     Passaggio 1          |       +---+   +---+     |             |       |
                          |       | T |   | T |     |             v       v 
  +---+---+---+---+       |   +---+---+---+---+     |       +---+---+---+---+
  | T | C | T | C |       |   | T | C | T | C |     |       | T | T | T | T |
  +---+---+---+---+       |   +---+---+---+---+     |       +---+---+---+---+
  | C | T | C | T |       |   | C | T | C | T |     |       | C | C | C | C |
  +---+---+---+---+       |   +---+---+---+---+     |       +---+---+---+---+
  | T | C | T | C |       |   | T | C | T | C |     |       | T | T | T | T |
  +---+---+---+---+       |   +---+---+---+---+     |       +---+---+---+---+
  | C | T | C | T |       |   | C | T | C | T--->---+       | C | C | C | C |
  +---+---+---+---+       |   +---+ | +---+                 +---+---+---+---+
        ^       ^         |         |
                          +----<----+


----------------
Rane saltellanti
----------------

Consideriamo questa situazione:
A sinistra ci sono tre rane nere e a destra tre rane bianche.
Nel mezzo si trova uno spazio vuoto.
L'obiettivo è far scambiare di posto le rane nere e quelle bianche, facendole avanzare o saltare l'una sull'altra.
È possibile far avanzare una rana in uno spazio adiacente, oppure farle scavalcare un'altra rana per atterrare nello spazio immediatamente successivo.

Scrivi un programma che permetta alle rane di scambiarsi di posto nel minor numero di mosse possibile.

Posizione di partenza:

  +----+----+----+----+----+----+----+
  |    |    |    |    |    |    |    |
  | N1 | N1 | N1 |    | B1 | B1 | B1 |
  |    |    |    |    |    |    |    |
  +----+----+----+----+----+----+----+

Soluzione manuale
-----------------
Il problema è noto come 'Rane (Frogs and Toads Puzzle)'.
La soluzione ottimale per tre rane nere e tre rane bianche richiede 15 mosse.
Le regole sono:
- Le rane nere possono muoversi soltanto verso destra.
- Le rane bianche possono muoversi soltanto verso sinistra.
- Una rana può avanzare di una casella se quella successiva è vuota.
- Una rana può saltare sopra una sola rana di colore opposto, se la casella successiva è vuota.
- Non sono consentiti salti sopra due o più rane.
Utilizziamo una soluzione ottimale (15 mosse) precalcolata manualmente.
Le posizioni delle caselle sono numerate da 1 a 7.

(define (rane)
  (local (st mosse a)
    (setq st "NNN_BBB")
    ;(setq st "BBB_NNN")
    ; Sequenza ottimale: (partenza destinazione)
    (setq mosse '(
      (3 4) (5 3) (6 5) (4 6) (2 4)
      (1 2) (3 1) (5 3) (7 5) (6 7)
      (4 6) (2 4) (3 2) (5 3) (4 5)))
    (println "Posizione iniziale: " st)
    (dolist (m mosse)
      (setq a (explode st))
      (setf (a (- (m 1) 1)) (a (- (m 0) 1)))
      (setf (a (- (m 0) 1)) "_")
      (setq st (join a ""))
      (println (format "%2d: %s  (%d -> %d)"
        (+ $idx 1) st (m 0) (m 1))))
    (println "Posizione finale: " st)
    (println "Numero di mosse: " (length mosse))
  ))

(rane)
;-> Posizione iniziale: NNN_BBB
;->  1: NN_NBBB  (3 -> 4)
;->  2: NNBN_BB  (5 -> 3)
;->  3: NNBNB_B  (6 -> 5)
;->  4: NNB_BNB  (4 -> 6)
;->  5: N_BNBNB  (2 -> 4)
;->  6: _NBNBNB  (1 -> 2)
;->  7: BN_NBNB  (3 -> 1)
;->  8: BNBN_NB  (5 -> 3)
;->  9: BNBNBN_  (7 -> 5)
;-> 10: BNBNB_N  (6 -> 7)
;-> 11: BNB_BNN  (4 -> 6)
;-> 12: B_BNBNN  (2 -> 4)
;-> 13: BB_NBNN  (3 -> 2)
;-> 14: BBBN_NN  (5 -> 3)
;-> 15: BBB_NNN  (4 -> 5)
;-> Posizione finale: BBB_NNN
;-> Numero di mosse: 15

Perché 15 mosse sono il minimo?
Possiamo dimostrarlo senza ricorrere alla simulazione.
1) Ogni rana nera deve superare tutte e tre le rane bianche.
Con tre rane nere e tre bianche abbiamo quindi 3 x 3 = 9 attraversamenti.
Ciascun attraversamento richiede un salto.
2) Ogni rana deve inoltre avanzare almeno una volta nella direzione del proprio movimento.
Abbiamo quindi almeno 6 avanzamenti.
Di conseguenza: 9 + 6 = 15
La sequenza codificata raggiunge esattamente questo limite, quindi è ottimale.

Soluzione generale
------------------
Scriviamo una funzione che calcola una soluzione generale per qualunque N.

Usiamo una ricerca BFS (Breadth-First Search) perché:
- Ogni mossa ha costo 1.
- Esplora prima tutte le configurazioni raggiungibili con una mossa, poi quelle con due mosse, e così via.
- La prima volta che raggiunge la configurazione finale, ha necessariamente trovato una soluzione con il numero minimo di mosse.
- Utilizzando una lista delle configurazioni già visitate, evita di esplorare più volte lo stesso stato.

(define (rane-BFS N show)
  (local (inizio fine coda visitati testa stato vuoto
          mosse prossimo origine dest percorso)
    ; Configurazioni iniziale e finale.
    (setq inizio (append (dup "N" N) "_" (dup "B" N)))
    (setq fine (append (dup "B" N) "_" (dup "N" N)))
    ; Coda FIFO e lista associativa degli stati visitati.
    (setq coda (list inizio))
    (setq visitati (list (list inizio "START")))
    (setq testa 0)
    (setq percorso nil)
    ; Ricerca BFS.
    (while (and (< testa (length coda)) (nil? percorso))
      (setq stato (coda testa))
      (setq testa (+ testa 1))
      (if (= stato fine)
        (setq percorso true)
        (begin
          (setq vuoto (find "_" stato))
          (setq mosse '())
          ; Rana nera: avanza o salta verso destra.
          (if (and (> vuoto 0)
                   (= (stato (- vuoto 1)) "N"))
            (push (list (- vuoto 1) vuoto) mosse -1))
          (if (and (> vuoto 1)
                   (= (stato (- vuoto 2)) "N"))
            (push (list (- vuoto 2) vuoto) mosse -1))
          ; Rana bianca: avanza o salta verso sinistra.
          (if (and (< vuoto (* 2 N))
                   (= (stato (+ vuoto 1)) "B"))
            (push (list (+ vuoto 1) vuoto) mosse -1))
          (if (and (< vuoto (- (* 2 N) 1))
                   (= (stato (+ vuoto 2)) "B"))
            (push (list (+ vuoto 2) vuoto) mosse -1))
          ; Genera le nuove configurazioni.
          (dolist (m mosse)
            (setq origine (m 0))
            (setq dest (m 1))
            (setq prossimo (explode stato))
            (setf (prossimo dest) (prossimo origine))
            (setf (prossimo origine) "_")
            (setq prossimo (join prossimo ""))
            ; Aggiunge soltanto configurazioni non visitate.
            (if (not (assoc prossimo visitati))
              (begin
                (push (list prossimo stato) visitati)
                (push prossimo coda -1)))))))
    ; Ricostruisce il percorso ottimale.
    (if percorso
      (begin
        (setq stato fine)
        (setq percorso (list fine))
        (while (!= stato inizio)
          (setq stato (lookup stato visitati))
          (push stato percorso -1))
        (if show (dolist (s percorso) (println s)))
        (println "Numero di mosse: " (- (length percorso) 1))
        percorso)
      (println "Nessuna soluzione"))))

Proviamo:

(rane-BFS 1)
;-> Numero di mosse: 3
;-> ("B_N" "BN_" "_NB" "N_B")

(rane-BFS 2 true)
;-> BB_NN
;-> BBN_N
;-> B_NBN
;-> _BNBN
;-> NB_BN
;-> NBNB_
;-> NBN_B
;-> N_NBB
;-> NN_BB
;-> Numero di mosse: 8
;-> ("BB_NN" "BBN_N" "B_NBN" "_BNBN" "NB_BN" "NBNB_" "NBN_B" "N_NBB" "NN_BB")

(rane-BFS 3)
;-> Numero di mosse: 15
;-> ("BBB_NNN" "BBBN_NN" "BB_NBNN" "B_BNBNN" "BNB_BNN" "BNBNB_N" "BNBNBN_"
;->  "BNBN_NB" "BN_NBNB" "_NBNBNB" "N_BNBNB" "NNB_BNB" "NNBNB_B" "NNBN_BB"
;->  "NN_NBBB" "NNN_BBB")

(rane-BFS 4)
;-> Numero di mosse: 24
;-> ("BBBB_NNNN" "BBBBN_NNN" "BBB_NBNNN" "BB_BNBNNN" "BBNB_BNNN" "BBNBNB_NN"
;->  "BBNBNBN_N" "BBNBN_NBN" "BBN_NBNBN" "B_NBNBNBN" "_BNBNBNBN" "NB_BNBNBN"
;->  "NBNB_BNBN" "NBNBNB_BN" "NBNBNBNB_" "NBNBNBN_B" "NBNBN_NBB" "NBN_NBNBB"
;->  "N_NBNBNBB" "NN_BNBNBB" "NNNB_BNBB" "NNNBNB_BB" "NNNBN_BBB" "NNN_NBBBB"
;->  "NNNN_BBBB")

La funzione è inutilizzabie per valori di N superiori a un paio di decine.

(time (println (length (rane-BFS 10))))
;-> Numero di mosse: 120
;-> 121
;-> 3913.059
(time (println (length (rane-BFS 11))))
;-> Numero di mosse: 143
;-> 144
;-> 22371.703
(time (println (length (rane-BFS 12))))
;-> Numero di mosse: 168
;-> 169
;-> 171387.628

(map (fn(x) (- (length (rane-BFS x)) 1)) (sequence 1 10))
;-> (3 8 15 24 35 48 63 80 99 120)

Questa è una sequenza conosciuta:

Sequenza OEIS A005563:
a(n) = n*(n+2) = (n+1)^2 - 1.
  0, 3, 8, 15, 24, 35, 48, 63, 80, 99, 120, 143, 168, 195, 224, 255,
  288, 323, 360, 399, 440, 483, 528, 575, 624, 675, 728, 783, 840,
  899, 960, 1023, 1088, 1155, 1224, 1295, 1368, 1443, 1520, 1599,
  1680, 1763, 1848, 1935, 2024, 2115, 2208, 2303, 2400, 2499, 2600, ...


------------------------------------
Indovinare il maggiore di tre numeri
------------------------------------

Consideriamo il seguente gioco:
Su 3 foglietti identici vengono scritti 3 numeri diversi.
I foglietti vengono coperti.
Lo scopo è scegliere il numero più grande.
Per fare questo possiamo agire nel modo seguente:
1) Scegliere uno qualunque dei foglietti.
2) Se pensiamo che quel numero sia il più grande, allora ci fermiamo.
Altrimenti possiamo scegliere un secondo foglietto.
3) Anche questa volta se pensiamo che quel numero sia il più grande, allora ci fermiamo.
Altrimenti possiamo scegliere il terzo foglietto.
Nota: il foglietto selezionato per ultimo rappresenta il numero scelto

Quanto vale la probabilità di individuare il numero più grande?

Strategia
---------
Giriamo il primo foglietto e poi giriamo anche il secondo.
Se il secondo numero è maggiore del primo, ci fermiamo.
Altrimenti (se è minore), passiamo al terzo.

Vediamo una simulazione della strategia.

(define (tre N)
  (let ( (choice nil) (nums (slice (randomize (sequence 1 N)) 0 3)) )
    (if (> (nums 1) (nums 0))
        (setq choice (nums 1))
        (setq choice (nums 2)))
    ;(println nums { } choice)
    (= choice (apply max nums))))

(seed (time-of-day) true)
(map (fn(x) (tre 100)) (sequence 1 10))
;-> (true nil nil true true true true true nil nil)

(define (simula N iter)
  (let (total 0)
    (for (i 1 iter)
      (if (tre N) (++ total)))
    (div total iter)))

Proviamo:

(simula 10 1e5)
;-> 0.5009
(simula 100 1e5)
;-> 0.50044
(simula 10000 1e5)
;-> 0.49968

Dimostrazione
-------------
Se indichiamo i tre numeri come L (Low, il più basso), M (Median, quello intermedio) e H (High, il più alto), esistono sei possibili combinazioni:

  1) L M H (perde)
  2) L H M (vince)
  3) M H L (vince)
  4) M L H (vince)
  5) H L M (perde)
  6) H M L (perde)

Poichè ci sono 3 possibilità di vincita e 3 di perdita, abbiamo il 50% di probabilità di indovinare il numero più alto.


---------------
Catena spezzata
---------------

Abbiamo 5 pezzi di catena ognuno composto da 3 anelli.
Dobbiamo unire i 5 pezzi per formare una catena unica lunga 15 anelli.

  Pezzo 1         Pezzo 2         Pezzo 3         Pezzo 4         Pezzo 5 
 /--\/--\/--\    /--\/--\/--\    /--\/--\/--\    /--\/--\/--\    /--\/--\/--\  
 \--/\--/\--/    \--/\--/\--/    \--/\--/\--/    \--/\--/\--/    \--/\--/\--/

Per unire due pezzi bisogna aprire un anello di un pezzo, inserire l'anello dell'altro pezzo e poi richiudere l'anello.
Qual è il numero minimo di anelli da aprire per creare una catena unica?

Soluzione
---------
Basta aprire 3 anelli.
Apriamo tutti e tre gli anelli di un singolo pezzo di catena, ottenendo così quattro pezzi separati, che poi uniamo tra loro utilizzando i tre anelli aperti.

                  Pezzo 1:  anello 1        anello2         anello3         
                             /--\            /--\            /--\
                             \--/            \--/            \--/
                  Pezzo 2     |   Pezzo 3     |   Pezzo 4     |   Pezzo 5 
                 /--\/--\/--\ |  /--\/--\/--\ |  /--\/--\/--\ |  /--\/--\/--\  
                 \--/\--/\--/    \--/\--/\--/    \--/\--/\--/    \--/\--/\--/


------------------
Travasi di palline
------------------

Abbiamo due urne che contengono delle palline.
L'urna A contiene 100 palline Rosse, l'urna B contiene 100 palline Blu.
Adesso applichiamo i passi seguenti un dato numero di volte:
1) Prendiamo 10 palline a caso dall'urna A e le mettiamo dentro l'urna B
2) Prendiamo 10 palline a caso dall'urna B e le mettiamo dentro l'urna A
Calcolare la distribuzione finale delle palline delle due urne.

Scriviamo una funzione che simula questo processo.

; Simula il travaso di palline da due urne
; N = numero di palline nell'urna A
; M = numero di palline nell'urna B
; K = numero di palline per ogni travaso
; iter = numero di travasi da effettuare (1 travaso = da A a B oppure da B a A)
(define (travasi N M K iter)
  (local (lst-A lst-B ball-a ball-b conta-a conta-b)
    (setq lst-A (dup 'a N))
    (setq lst-B (dup 'b N))
    (for (i 1 (* 2 iter))
      (if (odd? i)
        (begin
          (setq lst-A (randomize lst-A))
          (setq ball-a (slice lst-A 0 K))
          (setq lst-A (slice lst-A K))
          (setq lst-B (append ball-a lst-B)))
        (begin
          (setq lst-B (randomize lst-B))
          (setq ball-b (slice lst-B 0 K))
          (setq lst-B (slice lst-B K))
          (setq lst-A (append ball-b lst-A))))
      (setq conta-a (length (ref-all 'a lst-A)))
      (setq conta-b (length (ref-all 'b lst-A)))
      (println "A: " lst-A { - } conta-a " a, " conta-b " b")
      (setq conta-a (length (ref-all 'a lst-B)))
      (setq conta-b (length (ref-all 'b lst-B)))
      (println "B: " lst-B { - } conta-a " a, " conta-b " b")
      (read-line)) '>))

Proviamo:

(travasi 10 10 3 3)
;-> A: (a a a a a a a) - 7 a, 0 b
;-> B: (a a a b b b b b b b b b b) - 3 a, 10 b
;-> 
;-> A: (a b b a a a a a a a) - 8 a, 2 b
;-> B: (a b b b b a b b b b) - 2 a, 8 b
;-> 
;-> A: (b a a a a b a) - 5 a, 2 b
;-> B: (a a a a b b b b a b b b b) - 5 a, 8 b
;-> 
;-> A: (a b b b a a a a b a) - 6 a, 4 b
;-> B: (a b b b b a a b a b) - 4 a, 6 b
;-> 
;-> A: (a a b b a a a) - 5 a, 2 b
;-> B: (b b a a b b b b a a b a b) - 5 a, 8 b
;-> 
;-> A: (a b a a a b b a a a) - 7 a, 3 b
;-> B: (a b a b b a b b b b) - 3 a, 7 b


-------------------
Sequenza di lettere
-------------------

Abbiamo la seguente sequenza: U D T Q C S S O N ...
Come prosegue la sequenza?

Soluzione
---------
  U D T Q C S S O N (D) (U) (D) ...
  Uno Due Tre Quattro Cinque Sei Sette Otto Nove (Dieci) (Undici) (Dodici) ...


-----------------------------
Cerchi a contatto che ruotano
-----------------------------

Abbiamo N cerchi con raggi (r1..rN) allineati e a contatto che formano una catena aperta.
Ruotando uno qualunque dei cerchi, ruotano anche tutti gli altri (come se fossero ruote dentate collegate tra loro).
Supponiamo di ruotare un cerchio di Alfa gradi, calcolare le rotazioni di tutti gli altri cerchi.

Quando due cerchi sono a contatto senza slittamento, le velocità tangenziali nei punti di contatto devono essere uguali in modulo e opposte in verso.
Consideriamo due cerchi consecutivi di raggi r(i) e r(i+1) e velocità angolari w(i) e w(i+1).
La velocità tangenziale sulla circonferenza v(i) vale:

  v(i) = r(i)*w(i)

Uguagliando le velocità tangenziali nei punti di contatto (condizione di non slittamento):

  r(i)*w(i) = -r(i+1)*w(i+1)

Quindi:

  w(i+1) = - w(i) * r(i)/r(i+1))

La stessa relazione vale per gli angoli di rotazione, purché si considerino rotazioni con segno.

Formula generale
Supponiamo di ruotare il cerchio di indice K di un angolo Alfa.
Per un cerchio qualsiasi di indice (i):

  alpha(i) = (-1)^(i-K) * alpha(K) * (r(K)/r(i))

Questa formula vale sia a sinistra sia a destra del cerchio iniziale.

Esempio:
Consideriamo cinque cerchi con raggi: (10 20 30 40 50).
Ruotiamo il terzo cerchio (raggio = 30) di 90 gradi.
Otteniamo:
  +---------+--------+-----------+
  | Cerchio | Raggio | Rotazione |
  +---------+--------+-----------+
  | 1       | 10     | +270°     |
  | 2       | 20     | -135°     |
  | 3       | 30     | +90°      |
  | 4       | 40     | -67.5°    |
  | 5       | 50     | +54°      |
  +---------+--------+-----------+
Osserviamo due proprietà:
1) I cerchi adiacenti ruotano in direzioni opposte.
2) L'ampiezza della rotazione è inversamente proporzionale al raggio.

(define (rotazioni raggi K alfa)
  (local (out rk)
    (setq out '())
    (setq rk (raggi K))
    (dolist (r raggi)
      (push (mul alfa rk (div (pow -1 (- $idx K)) r)) res -1))
    res))

(rotazioni '(10 20 30 40 50) 2 90)
;-> (270 -135 90 -67.5 54)

La formula precedente vale per una catena di cerchi, nella quale ogni cerchio è in contatto soltanto con quelli adiacenti.
Quando ci sono più contatti, bisogna considerare ogni coppia di cerchi a contatto.
Per due cerchi (i) e (j), in contatto esterno e senza slittamento:

  r(i)*w(i) + r(j)*w(j) = 0

Da cui:

  w(j) = -w(i) * (r(i)/r(j))

Caso di tre cerchi tutti a contatto tra loro
Supponiamo tre cerchi con raggi (r1,r2,r3), ciascuno tangente agli altri due.
Le condizioni sono:

1) r1*w1 + r2*w2 = 0
2) r2*w2 + r3*w3 = 0 
3) r1*w1 + r3*w3 = 0

Dalle prime due equazioni:

  r3*w3 = r1*w1

Ma dalla terza:

  r3*w3 = -r1*w1

Pertanto:

 w1 = w2 = w3 = 0

Questo significa che tre cerchi rigidi, tutti a contatto esterno tra loro, non possono ruotare senza slittamento.
Si tratta di un caso particolare di una proprietà generale:
a) Una catena aperta di ruote può ruotare.
b) Un circuito chiuso con un numero dispari di contatti esterni non può ruotare.
c) Un circuito chiuso con un numero pari di contatti può ruotare, almeno per quanto riguarda la compatibilità delle velocità angolari.
Naturalmente, quest'ultima condizione riguarda soltanto la compatibilità cinematica: la geometria dei contatti e la loro disposizione devono essere fisicamente realizzabili.

Vedi anche "Ruote dentate" su "Note libere 11".


-------------------
Sequenza 0-additiva
-------------------

Calcolare la sequenza dei numeri che non possono essere ottenuti sommando due numeri diversi precedenti.
La sequenza inizia con 1,2.
Poi continua nel modo segunte:
Il 3 può essere ottenuto come 1+2, quindi 3 non è nella sequenza.
Il 4 non può essere ottenuto sommando due numeri diversi precedenti (1,2), quindi il 4 è nella sequenza: 1,2,4,...
Il 5 può essere ottenuto come 1+4, quindi 5 non è nella sequenza.
Il 6 può essere ottenuto come 1+5, quindi 6 non è nella sequenza.
Il 7 non può essere ottenuto sommando due numeri diversi precedenti (1,2,4), quindi il 7 è nella sequenza: 1,2,4,7,...
ecc.

Sequenza OEIS A033627:
0-additive sequence: not the sum of any previous pair.
  1, 2, 4, 7, 10, 13, 16, 19, 22, 25, 28, 31, 34, 37, 40, 43, 46, 49, 52,
  55, 58, 61, 64, 67, 70, 73, 76, 79, 82, 85, 88, 91, 94, 97, 100, 103,
  106, 109, 112, 115, 118, 121, 124, 127, 130, 133, 136, 139, 142, 145,
  148, 151, 154, 157, 160, 163, 166, 169, 172, 175, ...

Formula: a(n) = 3*n - 5, per n > 2

; Verifica se un numero è somma di due numeri (con indici diversi) di una lista di interi
(define (somma2? num lst)
  (let ( (found nil) (len (length lst)) )
    (for (i 0 (- len 2) 1 found)
      (for (j (+ i 1) (- len 1) 1 found)
        (if (= num (+ (lst i) (lst j))) (setq found true))))
    found))

(define (seq limite)
  (let ( (out '(1 2)) (cur 3) (k 1) )
    (while (< k limite)
      (while (somma2? cur out)
        (++ cur))
      (push cur out -1)
      (++ cur)
      (++ k))
    out))

(seq 50)
;-> (1 2 4 7 10 13 16 19 22 25 28 31 34 37 40 43 46 49 52
;->  55 58 61 64 67 70 73 76 79 82 85 88 91 94 97 100 103
;->  106 109 112 115 118 121 124 127 130 133 136 139 142 145 148)

(define (seq-math limite)
  (let (out '(1 2))
    (for (i 3 limite)
      (push (- (* 3 i) 5) out -1))
    out))

(seq-math 30)
;-> (1 2 4 7 10 13 16 19 22 25 28 31 34 37 40 43 46 49 52
;->  55 58 61 64 67 70 73 76 79 82 85)


-------------------------------------------------
Coppie di numeri che sommano ad uno stesso numero
-------------------------------------------------

Abbiamo una lista di M interi (non necessariamente distinti) e un numero N.
Trovare tutte le coppie di elementi la cui somma è N, imponendo che ogni elemento della lista possa essere utilizzato al massimo una volta.
Quindi non dobbiamo cercare semplicemente tutte le coppie possibili, ma costruire un insieme di coppie disgiunte.

Esempi:
  N = 4
  lista = (1 2 3 2 2))
  Output = ((1 3 0 2) (2 2 1 3))
L'output è una lista che contiene elementi del tipo:
  (num1 num2 indice1 indice2)

  N = 6
  lista = (1 1 1 1 1 1 1 1 1)
  Output = ((1 1 0 1) (1 1 2 3) (1 1 4 5) (1 1 6 7))

L'algoritmo consiste sostanzialmente in un doppio ciclo 'for' con verifica di ogni coppia possibile
La funzione adotta una strategia greedy (prima coppia disponibile).
Comunque, poiché tutte le coppie devono avere la stessa somma, la strategia greedy trova effettivamente il massimo numero di coppie disgiunte.
È una soluzione semplice e gestisce correttamente anche valori ripetuti, distinguendo gli elementi attraverso i loro indici.
La complessità è O(M^2) nel caso peggiore, con M elementi.

(define (somma2 num lst)
  (let ( (out '()) (found nil) (len (length lst)) (used '()) )
    (for (i 0 (- len 2) 1)
      (setq found nil)
      (for (j (+ i 1) (- len 1) 1 found)
        (when (and (= num (+ (lst i) (lst j))) ; somma corretta?
                   (nil? (ref i used)) ; indice usato?
                   (nil? (ref j used))); indice usato?
          (setq found true)
          (push i used) ; imposta come indice usato
          (push j used) ; imposta come indice usato
          (push (list (lst i) (lst j) i j) out -1))))
    out))

Proviamo:

(somma2 4 '(1 2 3 2 2))
;-> ((1 3 0 2) (2 2 1 3))
(somma2 2 '(1 1 1 1 1 1 1 1 1))
;-> ((1 1 0 1) (1 1 2 3) (1 1 4 5) (1 1 6 7))

La funzione è molto lenta.

(setq L1 (rand 100 100))
(somma2 10 L1)
;-> ((6 4 20 71) (9 1 79 86))
(time (somma2 10 L1) 1e3)
;-> 816.843

(setq L2 (rand 1000 1000))
(somma2 10 L2)
;-> ((8 2 199 695) (9 1 209 855) (6 4 355 497))
(time (somma2 10 L2) 1e3)
;-> 511840.689

Proviamo ad utilizzare un vettore al posto della lista.

(setq V1 (array (length L1) L1))
(somma2 10 V1)
;-> ((6 4 20 71) (9 1 79 86))
(time (somma2 10 V1) 1e3)
;-> 510.606

(setq V2 (array (length L2) L2))
(somma2 10 V2)
;-> ((8 2 199 695) (9 1 209 855) (6 4 355 497))
(time (somma2 10 V2) 1e3)
;-> 49893.637

Al crescere del numero di elementi M il vettore è molto più veloce.


---------------------
Divisione della posta
---------------------

Due amici A e B si sfidano al seguente gioco:
- A turno A e B lanciano una moneta.
- Se esce Testa allora il punteggio di A aumenta di 1.
- Se esce Croce allora il punteggio di B aumenta di 1.
- Chi arriva prima a 3, vince la posta.

Durante una partita, con il punteggio di 2 per A e 1 per B, devono interrompere per ragioni di forza maggiore.
Come deve essere divisa la posta tra A e B?

Con il punteggio di 2 a 1, servono al massimo altri 2 lanci per terminare il gioco e determinare il vincitore.
Vediamo i futuri risultati possibili di 2 lanci di moneta:
1) Testa Testa  --> vince A  
2) Testa Croce  --> vince A
3) Croce Croce  --> vince B
4) Croce Testa  --> vince A
Quindi 3 volte vince A e 1 volta B, quindi la posta va divisa nel modo seguente:
- 75% ad A
- 25% a B

Caso generale
La partita viene interrotta con il punteggio di M a N e occorrono K punti per vincere (con K > M,N).

Il problema può essere risolto senza simulare tutte le possibili sequenze di lanci, utilizzando una somma di coefficienti binomiali.
Poniamo:
- N punteggio attuale di A.
- M punteggio attuale di B.
- K punteggio necessario per vincere.
A deve ottenere ancora (K-N) teste, mentre B deve ottenere ancora (K-M) croci.
A vince se ottiene il suo ultimo punto prima che B ottenga il suo ultimo punto.
Indichiamo con: 
a = K - N il numero di teste ancora necessarie ad A 
b = K - M il numero di croci ancora necessarie a B.
La probabilità che vinca A è:

  P(A)=Sum[j=0,(b-1)](binom(a+j-1,j)*(1/2^(a+j))

La probabilità che vinca B è semplicemente:

  P(B) = 1 - P(A)

Possiamo calcolare la somma senza utilizzare fattoriali, aggiornando progressivamente ciascun termine attraverso una relazione ricorrente.
In questo modo non dobbiamo generare tutte le sequenze possibili di lanci.
Il numero di iterazioni è semplicemente (K-M), indipendentemente dal numero totale di partite teoricamente possibili.

(define (posta N M K)
  (local (a b p val)
    ; Verifica che la partita sia ancora in corso.
    ; Se uno dei due giocatori ha già raggiunto K punti,
    ; la partita è terminata e non occorre dividere la posta.
    (if (or (>= N K) (>= M K))
        nil
        (begin
          ; Calcola quanti punti mancano ad A e B per vincere.
          ; A deve ottenere ancora a teste.
          ; B deve ottenere ancora b croci.
          (setq a (sub K N))
          (setq b (sub K M))
          ; Inizializza la probabilità di vittoria di A.
          (setq p 0)
          ; Primo termine della sommatoria.
          ; Rappresenta la probabilità che A ottenga
          ; tutte le a teste consecutive necessarie
          ; senza che B ottenga alcuna croce.
          (setq val (div 1 (pow 2 a)))
          ; Consideriamo tutti i possibili casi in cui
          ; B ottiene da zero a b-1 croci prima che A
          ; raggiunga il punteggio necessario per vincere.
          ; Per ogni j:
          ; - B ha ottenuto j croci.
          ; - A ottiene la sua ultima testa.
          ; - Le precedenti a+j-1 estrazioni contengono
          ;   a-1 teste e j croci, in qualsiasi ordine.
          ; Il numero di sequenze corrispondenti è:  C(a+j-1, j)
          ; Ogni sequenza ha probabilità: 1 / 2^(a+j)
          ; La somma di questi termini fornisce
          ; la probabilità complessiva di vittoria di A.
          (for (j 0 (sub b 1))
            ; Aggiunge alla probabilità totale
            ; il termine relativo al caso corrente.
            (setq p (add p val))
            ; Calcola il termine successivo senza
            ; dover ricalcolare il coefficiente binomiale.
            ; Se val(j) è il termine corrente, allora:
            ; val(j+1) = val(j) * (a+j) / (2*(j+1))
            ; Questa relazione deriva dalla proprietà
            ; ricorrente dei coefficienti binomiali.
            (setq val (mul val
                           (div (add a j)
                                (mul 2 (add j 1)))))
          )
          ; La probabilità di vittoria di B è il complemento
          ; della probabilità di vittoria di A.
          ; Moltiplicando per 100 otteniamo le percentuali
          ; di divisione della posta.
          ; Il risultato è una lista: (percentuale-A percentuale-B)
          (list (mul p 100)
                (mul (sub 1 p) 100))))))

Versione senza commenti:

(define (posta N M K)
  (local (a b p val)
    (if (or (<= K N) (<= K M))
        nil
        (begin
          (setq a (- K N))
          (setq b (- K M))
          (setq p 0)
          (setq val (div 1 (pow 2 a)))
          (for (j 0 (- b 1))
            (setq p (add p val))
            (setq val (mul val
                            (div (+ a j) (* 2 (+ j 1))))))
          (list (mul p 100)
                (mul (sub 1 p) 100))))))

Proviamo:

(posta 1 2 5)
;-> (34.25 65.525)
(posta 2 1 3)
;-> (75 25)
(posta 0 0 3)
;-> (50 50)
(posta 2 2 3)
;-> (50 50)
(posta 2 0 3)
;-> (87.5 12.5)
(posta 1 2 5)
;-> (34.25 65.525)


----------------
Il cavallo pigro
----------------

Un cavallo ha percorso 700 Km in 7 giorni, dimezzando la sua velocità ogni giorno.
Quanti Km ha percorso in ognuno dei 7 giorni?
Questo problema è contenuto in uno dei libri "Suanjing shishu" (The Ten Computation Canons) scritto da Zhang Qiujian Suan Jing tra il 466 e 485 D.C.

La velocità del cavallo si dimezza ogni giorno, quindi anche la distanza percorsa ogni giorno si dimezza.
Indichiamo con x i chilometri percorsi il primo giorno.

Le distanze sono:

  x + x/2 + x/4 + x/ 8 + x/16 + x/32 + x/64 = 700

Moltiplicando per 64:

  127x = 44800  -->  x = 44800/127 = 352.7559...

Le distanze percorse nei sette giorni sono:

  +------------+-------------+
  | Giorno     | Km percorsi |
  +------------+-------------+
  | 1          | 352.7559    |
  | 2          | 176.3780    |
  | 3          |  88.1890    |
  | 4          |  44.0945    |
  | 5          |  22.0472    |
  | 6          |  11.0236    |
  | 7          |   5.5118    |
  +------------+-------------+
  | Totale     | 700         |
  +------------+-------------+

Quindi il primo giorno ha percorso circa 352.76 Km e ogni giorno successivo la metà del precedente.

Indicando con d(n) la distanza percorsa nell'n-esimo giorno:

          700*2^(7-n)
  d(n) = -------------, con n = 1,2,3,...,7
              127

Più in generale, per N giorni e una distanza totale D:

          D*2^(N-n) 
  d(n) = -----------
           2^(N-1)

Se la velocità viene moltiplicata ogni giorno per 1/K (invece che 1/2), la distanza percorsa segue una progressione geometrica di ragione 1/K.
Indichiamo con:
- D la distanza totale;
- N il numero di giorni;
- K il fattore di rallentamento;
- d(n) la distanza percorsa nell'n-esimo giorno.

La somma delle distanze è:

  D = d(1) * (1 + 1/K + 1/K^2 + ... + 1/K^(N-1))

Usando la formula della somma geometrica:

              (1 - K^(-N))
  D = d(1) * --------------
              (1 - K^(-1))

Ricaviamo quindi la distanza del primo giorno e otteniamo la formula chiusa:

              (K - 1)*K^(N - n)
  d(n) = D * -------------------, per K > 1
                  (K^N - 1)

Se la velocità viene moltiplicata ogni giorno per K (invece che 1/2), la distanza percorsa segue una progressione geometrica di ragione K.
In questo caso la velocità aumenta ogni giorno, venendo moltiplicata per K.
La distanza percorsa segue una progressione geometrica di ragione K.
Indichiamo con:
- D la distanza totale;
- N il numero di giorni;
- K il fattore di incremento;
- d_n la distanza percorsa nell'n-esimo giorno.

La somma delle distanze è:

  D = d(1) * (1 + K + K^2 + ... + K^(N-1))

Usando la formula della somma geometrica:

              (K^N - 1)
  D = d(1) * -----------
               (K - 1)

Ricavando d(1) e generalizzando all'n-esimo giorno otteniamo:

                        K^(n - 1)
  d(n) = D * (K - 1) * -----------, per K > 0 e K != 1.
                        (K^N - 1)

Per K = 1, invece, la distanza è costante: d(n) = D / N.

Scriviamo una funzione che prende D, N e K e calcola le distanze percorse ogni giorno.
La funzione restituisce una lista con le distanze percorse nei singoli giorni, considerando che la velocità viene moltiplicata per K ogni giorno.

(define (distanze D N K)
  (local (out den)
    (setq out '())
    (if (= K 1)
        (dup (div D N) N)
        (begin
          (setq den (sub (pow K N) 1))
          (for (i 0 (- N 1))
            ; d(n) = D * (K - 1) * K^(n - 1) / (K^N - 1)
            (push (div (mul D (sub K 1) (pow K i)) den) out -1))
          ; La lista è ordinata cronologicamente, dal primo all'ultimo giorno.
          out))))

Proviamo:

(distanze 700 7 0.5)
;-> (352.755905511811 176.3779527559055 88.18897637795276 44.09448818897638
;->  22.04724409448819 11.02362204724409 5.511811023622047)

(distanze 700 7 2)
;-> (5.511811023622047 11.02362204724409 22.04724409448819 44.09448818897638
;->  88.18897637795276 176.3779527559055 352.755905511811)

============================================================================

