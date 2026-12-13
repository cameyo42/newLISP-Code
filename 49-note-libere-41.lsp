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

============================================================================

