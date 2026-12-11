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
E perche' la cella è libera?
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
Questa urna non contiene palline Bianche e Nere.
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

============================================================================

