
============================================================================
 Note su newLISP
 Problem Solving e Matematica ricreativa con newLISP
 © copyright 2019-2026 Massimo Corinaldesi aka cameyo
 MIT-0 License
============================================================================

 "Ogni cosa può accadere solo una volta"

========

 INDICE

========

newLISP IN GENERALE
===================
  Introduzione
  Installazione
  Eseguire newLISP
  Le funzioni utente
  Argomenti di una funzione
  Trasformare una funzione distruttiva in non-distruttiva
  Trasformare una funzione da due a n argomenti
  Applicare una funzione ad ogni sottolista di una lista
  Assegnazione globale: set, setq e setf (e define)
  Assegnazione locale: let, letn e local
  Effetti collaterali (side effect) di setq e let e local
  Passaggio per valore e passaggio per riferimento
  nil, true e lista vuota '()
  La funzione quote e il simbolo '
  Funzioni con memoria
  Generare funzioni da funzioni
  Tipi di numeri
  Punto decimale o virgola decimale
  Formattazione dell'output
  Operazioni aritmetiche elementari
  Incremento/decremento di variabili
  Uso dei numeri big integer
  Introspezione
  Conversioni di tipo: implicite ed esplicite
  Quanto sono precisi i numeri floating point?
  Quanto sono strani i numeri floating-point?
  Tipi di errore
  Propagazione degli errori
  Rappresentazione dei numeri floating point (32-bit)
  Machine epsilon
  Infinito e Not a Number (inf e NaN)
  Confronto tra numeri floating-point
  Verifica delle operazioni floating-point
  Una strana successione
  Operazioni sicure
  Quanto vale pi greco?
  Quanto vale il numero di eulero?
  Tempo di esecuzione
  Lista o vettore?
  Vettori
  Indicizzazione di stringhe, liste e vettori
  Attraversamento di liste e vettori
  Attraversamento di stringhe
  Uscita anticipata da funzioni, cicli e blocchi
  Lavorare con file di dati (file i/o)
  Salvare e caricare gli oggetti
  Struttura dati: il record
  Ambito (scope) dinamico e lessicale
  Contesti
  Uso dei moduli
    La variabile di ambiente NEWLISPDIR
    Il file di inizializzazione init.lsp
    Esempi sull'utilizzo dei moduli
  Hash-Map e dizionari
  CAR e CDR in newLISP
  Espressioni regolari (regex)
  Macro
  FOOP - Programmazione funzionale orientata agli oggetti
  XML e S-espressioni
  Analisi dei tempi di esecuzione delle funzioni
  Unificazione
  Stampare con print/println/format
  Codici ANSI ESCape
  Complessità temporale delle operazioni aritmetiche fondamentali
  Codifica Unicode e UTF-8

FUNZIONI VARIE
==============
  Tabella ASCII
  Pari o dispari
  Crono
  Cambiare di segno ad un numero
  Moltiplicazione solo con addizioni
  Divisione solo con sottrazioni
  Distanza tra due punti
  Conversione decimale <--> binario
  Conversione decimale <--> esadecimale
  Conversione decimale --> romano
  Conversione numero intero <--> lista
  Numeri casuali in un intervallo
  Calcolo proporzione
  Estrarre l'elemento n-esimo da una lista
  Verificare se una lista è palindroma
  Verificare se una stringa è palindroma
  Verificare se un numero è palindromo
  Zippare N liste
  Sostituire gli elementi di una lista con un determinato valore
  Raggruppare gli elementi di una lista
  Enumerare gli elementi di una lista
  Creare una stringa come ripetizione di un carattere/stringa
  Massimo annidamento di una lista ("s-espressione")
  Run Length Encode di una lista
  Run Length Decode di una lista
  Massimo Comun Divisore e Minimo Comune Multiplo
  Funzioni booleane
  Estrazione dei bit di un numero
  Conversione gradi decimali <--> gradi sessagesimali
  Conversione RGB <--> HSV
  Calcolo della media di n numeri
  Istogramma
  Stampare una matrice
  Retta passante per due punti
  Coordinate dei punti di una funzione
  Leggere e stampare un file di testo
  Criptazione e decriptazione di un file
  Funzioni per input utente
  Emettere un beep
  Disabilitare l'output delle espressioni
  Trasformare una lista di stringhe in lista di simboli
  Trasformare una lista di simboli in lista di stringhe
  Simboli creati dall'utente
  Il programma è in esecuzione? (progress display)
  Ispezionare una cella newLISP
  Informazioni sul sistema (sys-info)
  Valutazione di elementi di una lista
  Download tutti i file da una pagina web
  Conversione numero da cifre a lettere
  Punto a destra o sinistra di una linea
  Creazione di un poligono da una lista di punti
  Percorso minimo di una lista di punti
  Utilizzo del protocollo ftp
  Normalizzazione di una lista di numeri
  Trasformazione omografica 2D
  Numeri primi successivi e precedenti
  Giorno Giuliano (Julian day)
  Punto interno al poligono
  Prodotto cartesiano
  Insieme delle parti (powerset)
  Terne pitagoriche
  Calcolo di e con il metodo spigot
  Calcolo IVA
  Numeri casuali distinti
  Numeri casuali con distribuzione discreta predefinita
  Generatore di stringhe casuali
  Inverso di un numero
  Crivello di Atkin
  Esponenziazione modulare veloce
  random sample
  Funzioni di Mobius e di Mertens
  Quadruple pitagoriche
  Lista dei contesti attivi
  Conversione lista <--> stringa
  Funzione butlast
  Lista di tutte le partizioni di un numero
  Algoritmo di Euclide esteso
  Punti casuali in una circonferenza
  Esponenziazione (potenza) binaria
  Permutazioni circolari
  Crivello di Eratostene Lineare
  Area di un poligono semplice
  Rango di una matrice
  Operazioni tra coppie di elementi di una lista
  Polinomio interpolatore di Lagrange
  Moltiplicativo modulare inverso
  Radice n-esima di un numero
  Prodotto scalare (dot product)
  Prodotto vettoriale (cross-product)
  Angolo tra due direzioni (bearing)
  URL encoder/decoder
  Funzione "gamma-ln"
  La funzione "select" per i vettori
  Lunghezza di un numero intero
  Normalizzazione
  Papersize
  Verificare se due numeri hanno lo stesso segno
  Suddivisione di una lista
  Stampo di un numero
  Conversione vettore <--> lista
  one?
  Algoritmo KMP (Knuth-Morris-Pratt)
  Heap binario (Binary Heap)
  Flood Fill
  Poligoni convessi
  Variazione percentuale
  Grafico di coppie di coordinate
  Sottosequenza crescente più lunga
  Conversione stringa <--> big-integer
  Dismutazioni (Derangements)
  Stampa lista come tabella

newLISP 99 PROBLEMI (28)
========================
  N-99-01 Estrarre l'ultimo elemento di una lista
  N-99-02 Estrarre il penultimo elemento di una lista
  N-99-03 Estrarre il k-esimo elemento di una lista
  N-99-04 Determinare il numero di elementi di una lista
  N-99-05 Invertire una lista
  N-99-06 Determinare se una lista è palindroma
  N-99-07 Appiattire una lista annidata
  N-99-08 Elimina gli elementi duplicati consecutivi di una lista
  N-99-09 Unire gli elementi duplicati consecutivi di una lista in sottoliste.
  N-99-10 Run-length encode di una lista
  N-99-11 Run-length encode di una lista (modificato)
  N-99-12 Run-length decode di una lista
  N-99-13 Run-length encode di una lista (diretto)
  N-99-14 Duplicare gli elementi di una lista
  N-99-15 Replicare per n volte gli elementi di una lista
  N-99-16 Eliminare gli elementi da una lista per ogni k
  N-99-17 Dividere una lista in due parti
  N-99-18 Estrarre una parte di una lista
  N-99-19 Ruotare una lista di N posti a sinistra
  N-99-20 Eliminare l'elemento k-esimo di una lista
  N-99-21 Inserire un elemento in una data posizione di una lista
  N-99-22 Creare una lista che contiene tutti i numeri interi di un intervallo
  N-99-23 Estrarre un dato numero di elementi da una lista in maniera casuale (random)
  N-99-24 Lotto: estrarre N numeri differenti da un intervallo 1..M
  N-99-25 Generare le permutazioni degli elementi di una lista
  N-99-26 Generare le combinazioni di K oggetti distinti tra gli N elementi di una lista
  N-99-27 Raggruppare gli elementi di un insieme in sottoinsiemi disgiunti
  N-99-28 Ordinare una lista in base alla lunghezza delle sottoliste

ROSETTA CODE
============
  FizzBuzz
  99 Bottles of Beer
  Numeri Primi
  Numeri di Smith
  Numeri di Hamming
  Numeri di Catalan
  Numeri di Kaprekar
  Numeri Felici
  Numeri Primoriali
  Numeri Perfetti
  Numeri Amicabili
  Numeri Perniciosi
  Numeri di Munchausen
  Sequenza di Collatz
  Permutazioni
  Combinazioni
  Regola di Horner
  Problema dello zaino (Knapsack)
  Giorno della settimana
  Triangolo di Pascal
  Codice Morse
  Problema di Babbage
  Cifrario di Cesare
  Cifrario di Vigenere
  Anagrammi
  Numeri primi cuban
  Data di Pasqua
  Equazione di Pell
  Punteggio numerico (ranking)
  Legge di Bendford
  Calendario
  Carte da gioco
  Generatore di password
  Calcolo di Pi greco
  Numeri di Lucas
  Logaritmo intero di un numero intero
  Numeri di Carmichael
  Radice quadrata intera di un numero intero
  Coppie di primi gemelli
  Numeri semiprimi
  Numeri coprimi
  Fattorizzazione di un numero intero (big integer)
  Potenza di due numeri interi (big integer)
  Numeri di Tribonacci
  Numeri Eureka
  Abitazioni multiple
  Toziente di Eulero
  Numeri Vampiri
  Il gioco del Nim
  Fibonacci sequenze di n-numeri
  Il problema dei matrimoni stabili
  Test Primi Miller-Rabin
  Il problema di Giuseppe (Josephus Problem)
  ROT-13
  Sudoku
  Chess960 (Freestyle)
  Percorso del cavallo
  Teorema cinese dei resti
  Numeri attraenti
  IBAN
  Estendere il linguaggio
  Composizione di funzioni
  Calcolo di una serie
  Numeri gapful
  Valutazione di una espressione RPN
  Il gioco del 24
  Sequenza fusc
  Algoritmo Damm
  Distanza tra due punti della terra
  Algoritmo Soundex
  Trasformata Discreta di Fourier (DFT)
  Numeri Harshad
  Numeri Humble
  Persistenza di un numero
  Numeri Taxicab
  Codice Gray
  Game of Life
  Ackermann
  Sequenza Q di Hofstadter
  Sequenza Figura-Figura di Hofstadter
  Sequenza G di Hofstadter
  Sequenza Femmina (F) Maschio (M) di Hofstadter
  Convex Hull
  Sequenza Thue-Morse
  Numeri di Bell
  Numeri auto-descrittivi
  Jort sort
  Funzioni mutuamente ricorsive
  Numeri in base negativa
  Quaternioni
  Bioritmi
  Runge-Kutta
  ISBN13
  Insieme di Cantor
  Incremento-decremento di una stringa numerica
  Funzioni di prima classe
  Inversione frase
  Conteggio popolazione
  Selezione casuale da una lista
  Rappresentazione di Zeckendorf
  Vecchie unità di misura Russe

PROJECT EULERO
==============
  Problemi 1..105, 108..110, 112..125, 132, 133, 135, 145, 147,
           173, 187, 188, 190, 191, 205, 206, 231, 469

PROBLEMI VARI
=============
  BubbleSort
  QuickSort
  Simulare una matrice con un vettore
  Implementare una pila (stack) con un vettore
  Implementare una coda (queue) con un vettore
  Coda circolare (Ring Buffer)
  Fattoriale
  Coefficiente binomiale
  Lancio di dadi
  Quadrati magici
  Quadrati magici 3x3
  Mastermind numerico
  Algoritmo babilonese sqrt(x)
  Radice quadrata intera di un numero intero (2^64 bit)
  Ricerca binaria (Binary search)
  Frazione generatrice
  Il numero aureo
  Equazione di secondo grado
  Equazione di terzo grado
  Sistemi lineari (Cramer)
  Sistemi lineari (Gauss)
  Numeri Brutti
  Numeri Poligonali
  Torre di Hanoi
  Indovina il numero
  Il problema Monty Hall
  Il problema del compleanno
  Algoritmo di Karatsuba
  Formati A0, A1, A2, A3, A4, ...
  Moltiplicazione del contadino russo
  Distanza di Manhattan
  Modello di crescita di una popolazione di conigli
  The Game of Pig
  Il gioco dei salti
  Ricerca stringa in un testo (algoritmo base)
  Ricerca stringa in un testo (algoritmo Z)
  Distanza di Levenshtein
  Social Network
  Skyline
  Knuth-shuffle
  Bussola e direzioni
  Puzzle (a b c + a b c + a b c = c c c)
  Numero mancante
  Somma massima di una sottolista (Algoritmo Kadane)
  Prodotto massimo di una sottolista
  Problema delle N-Regine
  Somma delle cifre di un numero
  Coppia di punti più vicina (Closest pair of points)
  Moltiplicazione tra numeri interi (stringhe)
  Numeri pandigitali
  Somma dei divisori propri di un numero
  Labirinti (calcolo percorsi)
  Moltiplicazioni di fattori
  Problemi patologici dei numeri floating point
  Numerali di Church
  Creazione e valutazione di polinomi
  Quadrato perfetto di un numero
  Potenza perfetta di un numero
  Problema della segretaria
  Numeri con tre divisori
  Congettura di Goldbach
  Problema dei travasi ed equazioni diofantee
  Primi circolari
  Radici di un polinomio (Bairstow)
  Nomi ordinati
  Distanza di numeri in una lista
  Ascensore difettoso ed equazioni diofantine
  Monete e griglie
  Teorema di Pick
  Problema dei fiammiferi di Banach
  Window sliding
  Il gioco di Wythoff
  Ordinamento per rime
  Lista circolare
  Circuito automobilistico
  Il problema delle studentesse di Kirkman
  Contadino, lupo, capra e cavoli
  Ancora la congettura di Goldbach
  Triangolo di Steinhaus
  L'ago di Buffon
  La scimmia e le noci di cocco

DOMANDE PROGRAMMATORI (CODING INTERVIEW QUESTIONS)
==================================================
  Notazione Big-O
  Contare i bit di un numero (McAfee)
  Scambiare il valore di due variabili (McAfee)
  Funzione "atoi" (McAfee)
  Coppia di numeri che sommano a k (Google)
  Aggiornamento di una lista (Uber)
  Ricerca numero su una lista (Stripe)
  Decodifica di un messaggio (Facebook)
  Implementazione di un job-scheduler (Apple)
  Massimo raccoglitore d'acqua (LeetCode)
  Quantità d'acqua in un bacino (Facebook)
  Sposta gli zeri (Facebook)
  Intersezione di segmenti (byte-by-byte)
  Trovare l'elemento mancante (LeetCode)
  Verifica lista/sottolista (Visa)
  Controllo ordinamento lista (Visa)
  Caramelle (Visa)
  Unire due liste ordinate (Facebook)
  Salire le scale (Amazon)
  Numeri interi con segni opposti (MacAfee)
  Parità di un numero (McAfee)
  Minimo e massimo di due numeri (McAfee)
  Numero potenza di due (Google)
  Stanze e riunioni (Snapchat)
  Bilanciamento parentesi (Facebook)
  K punti più vicini - K Nearest points (LinkedIn)
  Ordinamento Colori (LeetCode)
  Unione di intervalli (Google)
  Somma dei numeri unici (Google)
  Unione di due liste ordinate (Google)
  Prodotto massimo di due numeri in una lista (Facebook)
  Distanza di Hamming tra DNA (Google)
  Controllo sequenza RNA (Google)
  Somma di due box (Amazon)
  Punti vicini a zero (Amazon)
  Trova la Funzione (Uber)
  Prodotto scalare minimo e massimo (Google)
  25 numeri (Wolfram)
  Le cento porte (Wolfram)
  Insiemi con la stessa somma (Wolfram)
  Tripartizione di un intero (Wolfram)
  Cifre stampate (Uber)
  Travasi di liquidi (Facebook)
  Cambio monete 1 (LinkedIn)
  Cambio monete 2 (LinkedIn)
  Primi con cifre uguali (Wolfram)
  Intervalli di numeri (Facebook)
  Pattern Matching (Facebook)
  Percorsi su una griglia (Uber)
  Dadi e probabilità (Visa)
  Numeri casuali e fattori (Wolfram)
  Coprimi vicini (Wolfram)
  Unione di liste (LinkedIn)
  Tripla crescente (LeetCode)
  Stringhe isomorfe (Facebook)
  Raggruppamento codici (Google)
  Caratteri differenti (Amazon)
  Triple con una data somma (Uber)
  Somma perfetta (Amazon)
  Mescolare una lista (LeetCode)
  Lista somma (geeks4geeks)
  Ordinare una lista di 0, 1 e 2 (geeks4geeks)
  Stipendio giusto (geeks4geeks)
  Volo completo (Programming Praxis)
  Benzina e stazioni (Uber)
  Aggiungere uno (Google)
  Numeri romani (LeetCode)
  Numero singolo (McAfee)
  Matrici a spirale (Google)
  Lunghezza della sottostringa più lunga senza caratteri ripetuti (Amazon)
  Rendere palindroma una stringa (Google)
  Cifre diverse (Visa)
  Rapporto minimo (Wolfram)
  Quadrato binario (McAfee)
  Fattoriale e zeri finali (Wolfram)
  Massima ripetizione di un carattere in una stringa (Google)
  Leggere libri (Uber)
  Numero mancante (Wolfram)
  Lista strettamente crescente (Visa)
  Pile di monete (LinkedIn)
  Numero più grande formato da una lista (Amazon)
  Rettangoli e quadrati in una scacchiera (Google)
  Rettangolo perfetto (Google)
  Addizione per intervalli (Range addition) (Google)
  Ordinamento Wiggle (Google)
  Generare parentesi (Amazon)
  Maggiori a destra (Visa)
  Numero che raddoppia (Wolfram)
  Calcolatore rotto (Broken calculator) (LeetCode)
  Contare le isole (islands) (Google)
  Lista con prodotto 1 (Amazon)
  Somma delle monete (Visa)
  Boomerang (Visa)
  Ricerca in una matrice 2D (Wolfram)
  Invertire le vocali (Google)
  Intervalli mancanti (LeetCode)
  Numeri strobogrammatici (LeetCode)
  Bomba sul nemico (Visa)
  Pitturare una staccionata (Amazon)
  Palindroma più lunga in una stringa (algoritmo Manacher) (Amazon)
  Permutazioni Palindrome (Uber)

LIBRERIE
========
  Operazioni con i numeri complessi
  Operazioni con le frazioni
  Operazioni con i tempi
  Operazioni con gli insiemi
  Funzioni winapi
  Operazioni con gli alberi binari
  Simulazione dadi
  funlisp.lsp (by Dmitry Chernyak)
  The Little newLISPER (newlisper.lsp)
  MessageBox (by Dexter Santucci)
  default.lsp (by kazimir majorinc)
  csv file (by Arguelles/cameyo)

NOTE LIBERE 1
=============
  Perchè newLISP?
  newLISP facile
  Apprendere newLISP
  Commentare righe di codice
  Stile del codice newLISP
  Considerazioni sulle parentesi del LISP
  Controllare l'output della REPL (prettyprint)
  Gestione di file e cartelle
  Funzioni come liste
  4-4 Puzzle
  Il primo Primo
  Uso delle date
  Chiusura transitiva e raggiungibilità in un grafo
  Stalin sort
  Sequenza triangolare
  Vettore/lista di funzioni
  Numeri dispari differenza di quadrati
  Zero? test
  Operazioni su elementi consecutivi di una lista
  Il loop implicito del linguaggio Scheme (named let)
  Brainfuck string encode/decode
  Creare una utilità di sistema (.exe)
  Fattoriale, Fibonacci, Primi
  Quine
  I buchi delle cifre numeriche
  Ordinare tre numeri
  Conteggio strano
  Funzioni automodificanti
  I cicli (loops)
  L'alfabeto web "Leet"
  Autogrammi
  Ambito dinamico e ambito lessicale (statico)
  Uso delle espressioni condizionali
  select e unselect (antiselect)
  Generatori 1
  Generatori 2
  Shift logico e Shift aritmetico
  fold-left e fold-right
  La divisione di Feynman
  Il linguaggio di programmazione Fractran
  La funzione map semplificata
  Generazione della documentazione con newLISPdoc
  Ancora sui numeri primi
  Un algoritmo: matrice con somme positive
  Dadi e probabilità
  Test Vettori e Liste
  Un motore per espressioni regolari
  Insiemi (set) senza reinserimento
  Funzioni con parametri nominali
  La funzione "command-event"
  Massimo Comun Divisore (MCD)
  Indicizzazione implicita
  nil come valore e nil come risultato
  Simulare un iteratore
  "Don't underrate an iterate..."
  Simboli che iniziano con "$"
  Uso di map nelle liste annidate
  Funzioni ordinali con le liste
  gensym e macro igieniche
  La variabile anaforica $idx
  Gestione dei simboli
  Funzioni e contesti
  Buon 2020 (e 2021)
  Nascita della teoria della probabilità
  Fibonacci (104911)
  Conta e leggi
  Assegnazione parallela
  Generatore di numeri casuali
  Liste di associazione
  Funzione Z e ipotesi di Riemann
  Rotazione di stringhe, liste e numeri
  Quadrato di una lista ordinata
  Somma da due numeri
  Mescolamento perfetto
  Mergesort
  Cifre crescenti e decrescenti
  Somma di numeri
  Operatori logici
  Quick select (Top K Frequent)
  Macchina di Turing

NOTE LIBERE 2
=============
  Creare una lista di frequenza
  Approssimazione razionale di un numero
  Modificare le liste annidate
  Criptare un file sorgente o un contesto
  Leggere e stampare un file
  Lisp reader
  Liste e vettori annidati
  Conversione di un numero da una base ad un'altra
  Convertire una stringa in un numero univoco
  Reduce
  Quadrati nascosti
  Push, cons e list
  Append esteso
  newLISP keywords (Parole riservate)
  Estrazione di dati da un file di testo
  File di testo windows e unix
  CRC32
  Mescolare le parole
  Parsing di stringhe
  Formattazione di elementi di una lista
  Slice mapping
  Valore minimo/massimo di una lista di numeri
  Sommare una stringa
  Numeri palindromi
  Frazioni continue
  Liste formate da coppie di elementi
  Liste quotate
  Il limite sulle stringhe: il tag [text]...[/text]
  Aggiunta di liste
  Liberare una variabile
  Massimo prodotto di due numeri
  Test di funzioni
  Sostituzioni multiple in liste o stringhe
  Cambio monete
  Funzione Harakiri
  Ciclo for con numeri float
  Nascondere la finestra DOS
  Funzioni come parametri
  Valutazione input utente
  Passare dati per riferimento
  Pagamento giornaliero
  Differenze tra let e letn
  Tecnica RAID
  Crypto XOR
  Lancio di una moneta
  Area massima
  Sole o pioggia
  Roulette russa
  Common LISP Quicksort
  Ambito dinamico e parametri delle funzioni
  Torte e tagli
  Il ciclo "for"
  Perché uno specchio inverte destra e sinistra invece che su e giù?
  Treni e mosche
  Gestione degli errori
  Effetto percentuali
  Teorema di Euclide (infinità dei numeri primi)
  Il programma più corto
  Frequenza cifre pi greco
  Conversione a big-integer
  Congettura 8424432925592889329288197322308900672459420460792433L
  floor, ceil e fract
  Multipli di nove
  fizzbuzz esteso
  Conversione tra liste, stringhe, caratteri e simboli
  Divisori di un numero
  Sequenza di Collatz/Hailstone
  Generatore
  Multiplo con tutti 1 e 0
  Risolvere i sistemi lineari
  Sudoku test
  Integrali definiti
  Fattorizzazione
  "setq" o "set"
  Memfrob
  Generatore di sequenze
  Massimo gap
  Simulazione di un cannone
  Ottimizzare il taglio di un tubo
  Generazione automatica di una hash-map

NOTE LIBERE 3
=============
  Generazione di un simbolo univoco
  Compromessi tra tempo e spazio
  Scambio di somme
  Evitare begin nella condizione if
  Frazioni continue (funzioni)
  Redditi e tasse
  Numero di eulero o di nepero
  map e filter multiplo
  Direct Acyclic Graph (DAG)
  Corde e cerchio
  Toziente
  Numeri permutati
  Numeri bouncy
  docstring
  Numeri sfenici
  Bilancia a due piatti
  Somma di 6s
  Serie ricorsiva
  Sei contro cinque
  Torneo ad eliminazione diretta
  Roulette sempre sul Rosso
  Daniel Dennet Quinian Crossword
  Lista delle fattorizzazioni di un numero
  Algoritmo di Bellman-Ford
  Catene di Markov
  Contornare una matrice
  Stringa decimale infinita 12345678910111213141516...
  Numeri early-bird
  Zero elevato a zero
  Fattoriale di zero
  Somma delle potenze dei primi n numeri
  Cercaparole
  Generare frazioni proprie
  Somma di quadrati
  Somma di cubi (Taxicab)
  Somma numeri dispari (pari)
  Cavo sospeso
  Numeri automorfici
  Numeri trimorfici
  Funzioni come Stringhe
  Assegnazione multipla
  Doppio fattoriale
  0.999999999...
  Quadrati magici curiosi
  Serie infinite
  Il gioco del Pig
  Mandelbrot
  find per vettori
  Variabili libere
  Debug spartano
  Espressioni ABCDEFGHIJ
  Sequenza Juggler
  Limiti dei big-integer
  Valutazione di espressioni infisse
  Vincere 2 volte su 3
  Investimenti in comune
  Dadi non transitivi (intransitivi)
  Il prezzo di un libro
  La barca, l'uomo e il mattone
  Creare, modificare e restituire una funzione
  Input utente multi-linea
  Distanza dell'orizzonte
  Tic-Tac-Toe
  Labirinti (Maze)
  Progettare TinyURL
  Costante di Ramanujan
  Giustificazione del testo
  Data e tempo
  Algoritmo di Gale-Shapley
  Il problema dello zaino (Knapsack)
  Validazione UTF-8
  Sudoku mania
  Radici quadrate con il metodo di Newton
  Ippodromo
  Parser di espressioni infisse-prefisse-postfisse
  Derivate Simboliche
  Media geotmetica
  Verificare l'esistenza di un simbolo
  Primi troncati
  Contenimento del quadrato

NOTE LIBERE 4
=============
  Una relazione tra π ed e
  Ricerca del numero diverso
  Ricerca del numero singolo
  Punti in un semicerchio
  Coefficiente di Sorensen-Dice
  Parole di Lyndon
  Fattorizzazione di Lyndon
  Rimozione dei multipli
  Rock Paper Scissors
  TODO application
  Quine e Narciso
  Test di primalità
  Passeggiata casuale lungo una linea
  Serie di teste e croci (valore atteso)
  Ricerca con caratteri jolly (wildcard)
  Funzioni logiche booleane
  Tavole di verità
  Numeri Brasiliani
  Probabilità condizionata
  Teorema di Bayes 1
  Teorema di Bayes 2
  Probabilità bayesiane
  Dadi
  replace multiplo
  ASCII Mandelbrot
  Yahtzee
  Gioco del 15
  Numeri rari
  Patience Sort
  Lista degli indici di una lista
  Buche sulle strada
  Storia delle variabili
  Numeri di Chowla
  Secondi -> periodo
  Partizione di una lista in due parti con somme uguali
  Numeri di Zumkeller
  Numeri di Leonardo
  Frequenza caratteri
  Frequenza parole
  Magic 8-Ball
  I Ching
  Problema ABC
  Compressione/Decompressione intervallo di valori
  Plot di funzioni
  Spirale di Archimede
  Misure angolari
  Numero di settimane
  Il gioco del 21
  Fattoriale sinistro (Left factorial)
  Numeri primi lunghi
  Numeri Tau
  Sequenza Yellowstone
  Distanza di Jaro
  Pietre e gioielli (Stones and Jewels)
  Numeri super-d
  Algoritmo di Bresenham
  Associare gli elementi di una lista ogni k
  Somma delle potenze delle cifre
  Bruchi saltellanti
  Buste matrioska
  ASCII Julia
  Dado da 7 con dado da 5
  42 in newLISP e C
  Uguaglianza approssimata
  Primi sexy
  Tavola pitagorica
  Sottostringa più piccola che contiene tutti i caratteri di una stringa
  Algoritmo Floyd-Warshall
  Triangoli casuali
  Triangoli e bastoncini
  Generazione di una lista di numeri casuali che sommano a 1
  Numeri disarium
  Numeri pronici
  Formula di Erone - Area triangolo
  Tre funzioni per calcolare la potenza di un numero intero
  Numeri Armstrong (narcisistici)
  Evoluzione dell'algoritmo per la moltiplicazione di due numeri interi
  Indice di equilibrio
  Numero soluzioni equazione lineare a k variabili
  Internet-point

NOTE LIBERE 5
=============
  Spostamento di zeri
  Quadratura approssimata
  Introduzione alla programmazione dinamica
  Programmazione dinamica: il gioco delle pentole d'oro (pots of gold)
  Somma delle cifre in posizioni pari e dispari
  Ordinare una lista con un'altra lista
  Test di Lucas-Lehmer
  0,1,2 con 0,1
  Angolo delle lancette di un'orologio
  Data e ora
  Corda intorno alla Terra
  Eredità
  Sequenza di Farey
  Distanza di Chebyshev
  Anti-primi (numeri altamente composti)
  Numeri altamente abbondanti
  Creazione dinamica di variabili
  La funzione "curry"
  Algoritmo evolutivo
  Nome del programma
  loop e recur macro
  Breve introduzione ai grafi
  Lanciare N volte una moneta
  Problema dei fiammiferi di Banach con N scatole
  Conflitti read-write nelle transazioni di un database
  Unico elemento diverso in una lista
  1 o 2
  Generare tutte le coppie di elementi di una lista
  Numero di partite nel Tic-Tac-Toe
  Estrazione dati da file PDF
  Media continua
  Sequenza di Kolakoski
  Da stringa generica a stringa palindroma
  Frasi e semplici regole grammaticali
  commonLISP in newLISP
  Peso ideale e indice di massa corporea
  Sequenza di Golomb
  Acquistare e vendere azioni
  Numeri armonici
  Valore atteso e linearità dell'aspettativa
  Numero previsto di prove fino al successo
  Moltiplicazione ricorsiva
  Il gioco del Lotto
  Hash-map e contesti
  Numeri di Narayana
  Numeri di Motzkin
  Permutazioni, Disposizioni, Combinazioni
  Valore massimo di una lista ordinata
  Treni e binari
  Mastermind (by Norman)
  newLISP banner
  Puzzle di Gordon Lee
  Orologio ANSI
  Indici ordinali
  Generazione di password
  Verifica accessibilità siti web
  Miglior punto d'incontro
  Stringhe Unicode (UTF8) o ASCII
  Le funzioni "set-nth" e "nth-set" (deprecate)
  Somma di interi rappresentati come liste
  Equazione diofantea lineare
  Cache LRU
  Un bug della versione 10.7.5
  Algoritmo LZW (Lempel Ziv Welch)
  Moltiplicazione di due polinomi
  Addizione di due polinomi
  Sottrazione di due polinomi
  Dadi e somme
  Stringhe e dizionari (word break)
  Estrazione codice sorgente da eseguibile newLISP
  Algoritmo Boyer Moore (Voto di maggioranza - Majority element)
  Convertire 0 in N (+1 o *2)
  Funzione "substring" di Java
  Clojure-style Tail Recursion in newLISP
  Sviluppo di una funzione
  Closures (chiusure)
  Il concetto di base dei contesti in newLISP
  Numeri palindromi e numeri di Lychrel
  Numeri primi di Sophie Germain
  Il numero 666

NOTE LIBERE 6
=============
  Problema di Brocard
  Errore quadratico medio (Mean Square Error - MSE)
  Sequenze aliquot
  Assegnazione di valori tra liste
  Help macro
  Sequenza di Recaman
  Strutture dati autoreferenziali
  Calcoli nel tempo
  Text file utilities
  Code Obfuscation
  newLISP compiler?
  Frazioni egizie
  Formule polinomiali per numeri primi
  Nomi delle variabili/funzioni e velocità di esecuzione
  Radici primitive di un numero primo
  Salto della rana 1
  Salto della rana 2
  Numeri regolari (5-smooth)
  Conversione di una lista in un file .csv (excel)
  Selezione di elementi con indice pari o dispari
  Numero interno all'intervallo
  Love newLISP
  Creazione dinamica dei contesti
  Ricerca elementi dalla fine (stringhe o liste)
  eval, eval-string, read-expr
  newLISP from newLISP
  Valutazione di una funzione
  Metodi di Monte Carlo
  Metodi di Las Vegas
  Vincere 2 volte su 3...
  Ombrelli
  Duello continuo
  Cucciolata
  Cancellare/modificare gli elementi di una lista mentre la si attraversa
  Punto interno ad una sfera
  Correttori di bozze
  Probabilità: 1 su quanti?
  Sondaggi imbarazzanti
  Corte di giustizia
  Programs Launcher
  Duello tra idioti
  Formula di Bernoulli
  Palestre e autobus
  Somma di una serie di numeri: algoritmo di Kahan
  Rappresentazione di numeri in base negativa
  Serie e somma armonica
  Raccolta di figurine
  Strano ma vero
  Passeggiata casuale (random-walk)
  Per gioco
  Scontro al bar
  La fallacia dello scommettitore
  La rovina del giocatore d'azzardo (Gambler's ruin)
  Roulette e strategie
  Separazione dei numeri uguali
  Spezzare un bastone
  Modello di Ehrenfest
  Media delle corrispondenze
  Media delle percentuali dei valori = Percentuale della media dei valori
  Quanti sono?
  Variabile random esponenziale
  Struttura dati: quack
  Elezioni
  Ricorsione e calcolo delle probabilità
  Match scacchistico
  Valore massimo e minimo con relativi indici
  Buon 2022
  Un bug della versione 10.7.6
  Rolling Hash
  Numero di espressioni valide con N parentesi
  Unione di liste/vettori ordinati
  Celsius <--> Fahrenheit
  Macro e variabili libere
  Creating statically scoped functions in newLISP
  Pavimenti e piastrelle
  Algoritmo minimax
  K punti più vicini all'origine
  Creazione di un accumulatore
  Numeri k-primi
  Chiave segreta

NOTE LIBERE 7
=============
  Hash-Map Quick Reference Guide
  Hash-Map General management functions
  KiloByte e KibiByte
  Blog di Cyril Zlobin
  Lambda the Ultimate
  Stati, Transizioni e catene di Markov
  Modifica di una lista con un pattern
  Fisher-Yates shuffle
  Una funzione trigonometrica interessante
  Modificare le liste di associazione
  Estrazione di elementi con probabilità predefinite
  Disporre i numeri di una lista nella forma: basso->alto->basso
  Poker d'Assi
  Sparse-matrix
  Perchè (-) × (-) = (+) ?
  Perchè newLISP indicizza da zero?
  Encode e decode URL
  Divisione di due polinomi
  Coda di priorità
  Triangoli eroniani
  Benchmark: passaggio per valore e passaggio per riferimento
  Sort topologico
  Creazione dinamica di variabili e funtori di default
  Formula shoelace
  Numeri casuali e intervalli
  Distribuzione casuale modificata
  Short-circuit evaluation
  Algoritmo di Bellman-Ford (bellman-ford and dijskstra)
  Fattoriale quasi esatto
  Algoritmo "Fast inverse square root" e 0x5f3759df
  Composizione multipla di funzioni
  Regressione lineare (Metodo dei minimi quadrati)
  Regressione polinomiale (Metodo dei minimi quadrati)
  Ordinamento naturale (Natural Sort)
  D. Backspace e AlphaCode
  isclose(x, y) di python 3
  Dimostrazione della soluzione dell'equazione quadratica
  La parola chiave "lambda"
  Addizioni e sottrazioni alternate
  Creazione di vettori/matrici (array) e liste con valori casuali
  Alcune funzioni sugli angoli
  Formattazione di numeri ordinali
  Programmazione Funzionale e Pensiero Funzionale
  Unione di liste di attributi (zip)
  net-eval e calcolo distribuito (distribute computing)
  Numeri di Lynch-Bell
  Algoritmo Lee - Ricerca del percorso in un labirinto
  Fredkin gate
  La funzione "amb"
  Numeri con somma uguale delle cifre con indice pari e dispari
  Velocità dei cicli in newLISP
  Quicksort iterativo
  Funzioni con stato
  Collisione dei contesti (context)
  Simulazione del lancio di dadi
  Creazione di immagini con ImageMagick
  Attrattore di Clifford
  Controllare se un numero è NaN (Not a Number)
  Interpolazione dei colori
  Distanza tra due colori
  Random-walk
  Script e argomenti della linea di comando
  Creazione di una serie di colori
  Traslazione e scalatura di punti
  SameGame - ChainShot
  Stooge Sort
  Slow Sort
  Bogo Sort
  CriptoAritmetica (Alfametica)
  Centroide di un insieme di punti
  guiserver.lsp
  La funzione "memcmp" del C
  Algoritmi di string matching
  La funzione "assert" del C
  Rappresentazione dei grafi: Lista di Adiacenza <--> Matrice di Adiacenza
  Attraversamento di grafi - Algoritmo BFS (Breadth-First Search)
  Attraversamento di grafi - Algoritmo DFS (Depth-First Search)
  Passare una funzione con argomenti come parametro
  Funzioni nelle liste
  Limite di annidamento delle liste

NOTE LIBERE 8
=============
  Creazione di un contesto da una variabile
  Creazione di contesti con una funzione
  Mini-puzzle
  Minimo, massimo e indici
  Wordle
  Quadruple pitagoriche (scatole pitagoriche)
  Formula di Haversine
  Formula di Lamberts
  Metodo di bisezione
  Metodo delle secanti
  Metodo di Newton
  Conversioni tra unità di misura
  La funzione "append" e append-nil
  Knapsack 0-1
  La funzione "read-key"
  Problema del cambio delle monete
  Interesse semplice e composto
  Massima sottostringa comune (longest common substring)
  Massima sottosequenza comune (longest common subsequence)
  Massima sottosequenza crescente (longest increasing subsequence)
  Numeri potenze di due
  Numeri di Proth
  Funzione sigmoid
  Algoritmo Round-Robin
  Lettura di righe o colonne di una matrice
  Modifica di righe o colonne di una matrice
  La funzione "count" (per stringhe e vettori)
  Onesti e Bugiardi
  I tre prigionieri
  Primi Home
  Numeri figurati poligonali
  (* x x) è più veloce di (pow x 2)
  Sequenza di Padovan e numero plastico
  Fattorione (numero di krishnamurthy)
  Numeri Star
  Numeri emirp
  Numeri con tutte le cifre uguali
  Numeri magici (magic numbers)
  Numeri polidivisibili (numeri magici)
  Algoritmo jump search
  Numeri intoccabili (untouchable)
  Powerset di una lista
  Somme dei sottoinsiemi di una lista
  Somma dei sottoinsiemi (Subset Sum Problem)
  Numeri pratici
  Creare file di testo Windows e Unix
  Radicale di un numero
  Fattoriale e funzione Y
  La funzione "explode"
  Formula di Faulhaber
  Numeri piramidali quadrati
  Numeri potenti
  Combinazioni di punteggi per comporre un dato numero
  Pangram (pangramma)
  Problema K Centers
  Verificare se due segmenti/rette sono paralleli
  Verificare se due segmenti/rette sono ortogonali
  Quadrato, rettangolo, rombo o quadrilatero?
  Enigma machine
  Radice cubica
  Radice n-esima
  Analisi numerica e numeri in virgola mobile (floating point)
  Stabilità degli algoritmi di ordinamento
  Colorazione di un grafo (m Coloring Problem)
  Memoization
  Auto-replicazione di una lista
  La funzione "sort"
  Algoritmo K-Means
  Comportamento Lazy
  SBCL Mandelbrot
  La funzione "constant"
  La funzione "global"
  map e curry
  Trasformare la struttura di una lista
  Elementi duplicati/multipli di una lista
  Nome della funzione
  Complessità di una lista
  Eliminare sottoliste da una lista annidata
  Le funzioni "set-ref" e "set-ref-all"
  set-ref-all: differenze tra $0 e $it

NOTE LIBERE 9
=============
  La lunghezza di nil
  Vocali, consonanti e cifre in una stringa
  Pseudo-closures con gensym
  Passaggio di elementi di una lista come argomenti di funzione
  Differenza tra let e letex
  Ricorsione cond
  Come funziona (define (sum (x 0)) (inc 0 x)) ?
  Estrazione da una lista con un pattern
  Creazione di liste con struttura predefinita e valori casuali
  Assegnazione doppiamente quotata
  Esercizio
  Cicli senza cicli
  Ciclo Sattolo
  Lewis Carrol e le biglie
  Ricerca di elementi in una lista e in una hash-map
  Aerei della seconda guerra mondiale
  Il gioco del caos (the chaos game)
  Punto a distanza L e pendenza M da un altro punto
  Ricerca di una lista di elementi in una lista
  Classificazione dei triangoli
  Algoritmo CYK
  Coppie simmetriche
  Dirigenti e impiegati
  Terne con somma zero
  for-each di Scheme
  Delete symbol vs setting symbol to nil
  Similarità tra stringhe con il metodo dei trigrammi
  Crittografia one-time pad (OTP)
  Fern: il frattale di Barnsley
  Miller: gestione CSV,TSV,JSON
  La funzione "labels" del LISP
  A LISP programming exercise
  Formattazione di nil
  La funzione "juxt" di Clojure
  La funzione "if-not"
  Simulare un iteratore python
  Modifica/aggiornamento di una lista annidata
  Algoritmo del punteggio (Scoring algorithm)
  Alfabeto, cifre, caratteri
  Inverso modulare (modular inverse)
  La lista vuota () e la stringa vuota ""
  Multiple dispatch
  Palindromo più vicino
  Comparative macrology
  exit e reset negli script
  Tug of War
  Estrazione elementi da una lista
  Punti fissi di una lista
  Numero mancante in una progressione aritmetica
  List comprehensions
  map e funzioni con argomenti multipli
  Divisioni incongrue
  Numeri causali e numero di eulero
  Funzioni e indici degli elementi
  Numeri cistercensi
  La funzione "match"
  Analisi DNA
  Caratteri a matrice di punti
  Importazione di funzioni di libreria in linguaggio C
  Problema di McNuggets
  Frequenza delle parole di un testo
  Velocità di indicizzazione delle liste
  Comma quibbling
  Numeri di Rhonda
  args, $args e main-args, $main-args
  Unit testing
  Area di una circonferenza (montecarlo)
  Area di intersezione tra due circonferenze
  Gocce dal soffitto
  La saggezza della folla
  Zodiaco cinese
  Kilometri e miglia (terrestre, marine/nautiche)
  FOOP e self
  exec e redirezione di stdout e stderr
  Numeri magnanimi
  Aggiornamento dei valori dei simboli
  Numeri aritmetici
  Contesti come dizionari
  Interazione tra context, constant, e global
  Indice di Gini

NOTE LIBERE 10
==============
  Turochamp
  Riempimento di contenitori
  Chess puzzle 1
  Chess puzzle 2
  Quale gioco?
  Usare una funzione come macro
  Operazioni tra numeri stringa
  Confronto tra gli elementi di una lista
  Numeri colorati
  Numeri brillanti
  StrappaCamicia
  Circonferenza passante per tre punti
  Determinante di una matrice (Gauss)
  Multiple Value Bind macro
  100 prigionieri
  Morra Cinese
  Rubamazzo
  Numeri dei reparti
  Generatore circolare
  Numero di linea di uno script
  Interpolazione di una stringa
  Testing macro
  Trasformazione Box-Muller
  Cerchio minimo di inclusione (Minimum Enclosing Circle)
  Prodotto di Kronecker
  Numeri di Lah
  Settore circolare
  Corda del cerchio
  Esperimento dell'imbuto (Funnel Experiment)
  Fase della luna
  Varianza e deviazione standard, (N-1) oppure N?
  Jensen Device
  Il principio dei cassetti ("pigeonhole principle")
  Principio di inclusione-esclusione
  Fattoriale crescente e fattoriale decrescente
  Parentesi quadre
  cons e push
  newLISP "leggero"
  Hex dump
  Da quanto tempo newLISP è in esecuzione?
  ORO, passaggio per valore e passaggio per riferimento
  Segmenti sovrapposti
  Media di numeri "nascosti"
  Chiavi e lucchetti
  Golden ratio, SuperGolden ratio e Plastic number
  Costante di Feigenbaum
  Numeri estetici
  Colore dei cappelli
  push all'inizio o alla fine della lista?
  Funzione "itoa"
  Medie statistiche
  Numeri duffiniani (Duffinian)
  Numeri equidigitali
  Costante di Eulero-Mascheroni 0.5772156649...
  Stampare un testo molto lungo
  Flip matrix game
  Entropia di Shannon
  Triangolo di Floyd
  Problema algebrico
  Horizontal sundial
  FizzBuzz generico
  Numeri di Jacobsthal e Jacobsthal-Lucas
  La formica di Langton (Langton's ant)
  Il gioco di Penney
  Prezzi frazionati
  Tre cifre centrali
  Inversioni di frase
  map range - rescale
  I cinque numeri di Tukey (Tukey's fivenum)
  Modulino
  I limiti del ciclo for
  Topswops
  Musica maestro (beep)
  Numeri primi ultra-useful
  Lista dei file di una cartella
  Creazione di immagini in formato PPM
  Wave Sort
  1 o 2 (again)
  Little Endian e Big Endian
  Conversione Binario-Gray e Gray-Binario

NOTE LIBERE 11
==============
  Il problema della celebrità
  Turtle Graphics (by newbert)
  Dimensioni di un file JPG (by Cyril)
  Seven segments display
  Regular paperfolding sequence e dragon curve sequence
  Sequenza di Hofstadter-Conway $10000
  Sommatoria e produttoria di una funzione
  Teorema di Nicomachus (somma del k-esimo gruppo di numeri positivi dispari)
  Numeri Hoax
  Numero di cifre dei fattoriali (formula di Kamenetsky)
  Massimo sottoinsieme con MCD = 1
  Coppie di cubi
  MCD delle cifre di un numero
  La funzione "DEFUN" del Common LISP
  Spirale di Ulam
  Coefficiente di correlazione
  Numeri frugali/economici
  Numeri Blum
  Firma dei primi (Prime signature)
  Numeri di Achille
  Numeri di Perrin
  a*x + b*y = n
  Sorry... i'm floating point
  Numeri sequenziali come stringa
  6174 - La costante di Kaprekar
  Minimo Comune Multiplo (MCM) - Least Common Multiple (LCM)
  Ruote dentate
  curry e hayashi
  Ricerca nelle liste di associazione
  Orientamento di tre punti
  Algoritmo della prossima permutazione lessicografica
  Formula per calcolare i numeri primi
  Creazione automatica di simboli/variabili
  Uso particolare degli operatori AND e OR (Short-circuit)
  Condividere un numero segreto (Shamir Secret Sharing)
  Inversione dei valori di un matrice binaria (0 -> 1), (1 -> 0)
  Logaritmi: ln, log2, log10, logN
  Dobble (Spot It) Game
  Conteggio di Morris
  Orientamento di un poligono
  Il problema della Bella Addormentata (Sleeping Beauty Problem)
  Per divertimento
  Posizione di scacchi casuale - random chess position
  Struttura dati generica
  Differenza simmetrica negli insiemi (set)
  Problema dei nomi degli Stati (State name puzzle)
  Consigli del Buddha
  Sequenza cifre-primi di Smarandache
  Ricerca del numero più vicino in una lista
  Numeri primi Pierpont
  Punti, linee, polilinee, poligoni
  Sequenza di Van Eck
  Addizione tra numeri interi (stringhe)
  Sottrazione tra numeri interi (stringhe)
  Numeri primi additivi
  Numeri primi-primi
  Distanza di un punto da un segmento
  Sostituire globalmente il testo in più file
  Copiare da "stdin" a "stdout"
  Eliminare/cambiare caratteri di una stringa (trim e replace)
  Problema delle Somme quadrate (Square-Sum problem)
  Brainfuck
  Problema del serbatoio
  Alcuni chiarimenti su newLISP
  La signora degusta il tè (Lady Tasting Tea)
  Partizioni di sequenze di interi
  Punteggi scacchistici
  Addizioni e sottrazioni esatte di numeri in virgola mobile
  Funzione "slice" di python
  Coefficienti multinomiali
  Sicurezza delle password
  Cattura di pagine web
  Generazione delle cartelle della tombola
  Prefix e Suffix Sum Array
  Minimize difference of Contiguous Sublist Sum
  Minimize difference of Sublist Sum
  Bambini e caramelle (Candy Lottery)
  DNS Query
  Libreria
  Probabilità della somma dei dadi in un intervallo

NOTE LIBERE 12
==============
  Sviluppo di programmi commerciali
  The Paradox of the Question
  Copia/Taglia e Incolla una stringa
  Massima Sequenza DNA
  Il gioco della tombola
  Modi per distribuire m oggetti tra n persone
  Problema di algebra elementare
  Minimo e massimo tra due frazioni
  Eventi singoli e ripetuti
  Somma delle coppie e ritorno
  Get data from a C structure
  Radice quadrata di numeri complessi
  Distributore d'acqua difettoso
  Dado con 100 facce
  La funzione "bind"
  Lattine ottimizzate
  Il gatto e il topo
  Palle da biliardo
  Espressioni condizionali in una lista
  Poligoni e formiche
  Cellulare e batterie
  Aree minime e massime
  Da 1 a 1 milione
  Il gioco della sequenza
  Problema delle 8 regine (8 queen)
  Dieta
  Lavorare insieme
  Musica casuale
  Sequenza strana
  Pierino e le mele
  Dado e numero ripetuto
  Dado truccato
  Lisp 1.5 Manual - John McCarthy
  Ciclo for con due indici
  Challenge: the seemingly simple 'my-or'
  Link simbolico di oggetti
  Il numero 0 è pari o dispari?
  Rapporto tra numeri casuali
  Definizione di funzioni all'interno di funzioni
  La funzione "for-all"
  La funzione "random"
  Freccette
  Lights Out Game
  Risiko!
  Open doors
  Divisibilità dei fattoriali
  Paradossi delle buste
  Parse numbers from a list of symbol
  Esempio di programmazione FOOP
  Peg solitaire
  Il gatto, la tartaruga e il tavolo
  Problema di Basilea
  Forum: In-place parameter substitution
  Forum: How to solve context collision
  Creazione di una REPL personalizzata
  Forum: closure?
  Forum: Why no closures?
  Spirale numerica
  read-line, current-line, read-char, current-char
  Poligoni su reticolo di punti (lattice)
  Problema con i Bit
  Bit string
  Sviluppi in serie di Taylor e Maclaurin
  Equazione di quarto grado
  Gestione stipendi (Salary Queries)
  Teorema di Wilson e numeri primi
  Patate disidratate
  Taxi verdi e blu
  Short classic puzzle
  Risultati delle votazioni
  Il paradosso di Simpson e la fallacia di Berkson
  Forum: The semantics of newLISP's if
  Forza 4 - Connect Four
  Moltiplicazione fra matrici e stress-test
  Estrazione di sotto-matrici
  Unione di sotto-matrici
  La leggenda della nascita degli scacchi
  Quante cifre ha x^y^z?
  La funzione "unget" del C
  Cartella corrente/lavoro - Current/Working directory

NOTE LIBERE 13
==============
  Moltiplicazione tra matrici - Algoritmo di Strassen
  Ricerca in una matrice di numeri uguali in sequenza
  Potere di acquisto
  Copertura di segmenti con punti
  Distanza approssimata tra due punti - Fast square root trick
  Errore quadratico medio (RMSE) e errore medio percentuale (MAPE)
  TimSort
  Counting Sort
  Caratteristiche dei principali algoritmi di ordinamento
  Il quadrato magico SATOR
  Alberi binari completi con vettori/liste
  Algoritmo Undo/Redo
  Multiple stack/queue
  FLAMES: il gioco delle relazioni
  Interpolazione di Newton (forward and backward)
  Ragazzi e ragazze
  Divisione del premio
  Codice numerico univoco per stringhe (ASCII)
  Hotel e turisti
  Ordinare 0 e 1
  Salvare la definizione di un simbolo in una stringa
  Loop infinito
  Simulazione della funzione LOAD
  Unione veloce di stringhe
  The nice thing
  Pigeonhole Sort
  Bucket Sort
  Creazione automatica di contesti
  Forum: A quasiquote implementation in newLISP
  Raggruppare i valori di una lista associativa che hanno la stessa chiave
  Ramanujan e il taxi 1729
  Numero somma di due cubi
  Cubo perfetto
  Forum: Define-macro: new behind-the-curtains behavior
  Invarianti e barre di cioccolato
  Short Chess Game
  Quantili, quartili, percentili
  Box-plot e valori anomali (outlier)
  Selezionare colonne in una matrice (lista a due dimensioni)
  Forum: kazimir majorinc wrote
  Forum: fnparse to get all used functions
  LISP syntax and evaluation
  Gestione degli elementi (nome valore) in una lista
  Controllo parentesi nei file sorgenti
  Statistica: Skewness e Kurtosis
  Dadi e funzioni generatrici
  Forum: Tiny Lisp course - Lisp in 10 bullets
  Funzione "filter"
  Funzione "index"
  Formattazione di numeri interi e float (no "format")
  Pack Length Bytes
  Verificare la lunghezza di una lista
  Suddividere gli elementi di una lista (no "explode")
  Funzioni di autoincremento
  Undocumented "apply"
  La funzione "replace-assoc" (deprecata)
  Insertion Sort
  Rimuovere i commenti
  Rimuovere una sequenza di elementi uguali da una lista
  Verificare l'esistenza di un contesto
  Lutz Computer 2006
  Forum: Help with some basic object-oriented programming
  Forum: Formatting of println output
  Here document
  Numeri di Keith
  Numeri ondulati
  La funzione "replace"
  Translating S-expressions into XML
  Forum: On recursive procedures
  Sequenza di Sylvester
  Numeri di Cullen e di Woodall/Riedel
  Moltiplicazione, divisione, addizione e sottrazione di interi solo con "+"
  Modulo 10^9+7 (M = 1000000007)
  Primo elemento uguale tra due liste
  Ordinare parte di una lista
  Numero maggiore con le stesse cifre
  Numero minore con le stesse cifre
  x + y + z = x * y * x
  chatGPT e newLISP
  Forum: Context switch

NOTE LIBERE 14
==============
  Triangolo di Hosoya
  Divisione Modulare
  Potenza (esponenziazione) modulare
  Aspettativa matematica o valore atteso di una lista
  Script caricato dalla REPL o dal terminale?
  Captcha
  Somma della serie (n/1) + (n/2) + (n/3) + (n/4) + ... + (n/n)
  Palline e contenitori (Balls and Bins)
  Invertire le cifre di un numero
  Fattorioni e anti-fattorioni
  Stelle e barre (Stars and bars)
  La funzione "yield" di python
  Riflessione di un punto P lungo una linea AB
  Quale nazione?
  Reservoir Sampling
  Punti di intersezione tra due circonferenze
  Clessidra pattern
  Punti interi e circonferenze
  Problema del cerchio di Gauss
  Confronto tra numeri
  Storia di una intervista per programmatori (Programming interview)
  Trovare il perimetro
  Numeri speciali
  Numeri ciclope
  Somma di due quadrati consecutivi
  Somma di almeno due quadrati consecutivi
  Numeri somma di numeri consecutivi
  Best time to Buy and Sell Stock
  Analisi degli elementi di una lista/funzione
  Sequenza crc32
  Sort con memoria
  email address
  Warden and prisoners (Guardiani e prigionieri)
  Valori di default per i parametri di una funzione
  Da iterativo a funzionale
  La funzione "dup"
  Profiler casalingo
  La funzione "member"
  States & Provinces contiguity check
  Pensieri sparsi per imparare a programmare
  La tecnica di Feynman
  La matrice di Eisenhower
  Forum: Lispy regexes
  Restituire una stringa senza i doppi apici ""
  Allineamento di numeri floating point
  Crittografia MD5
  Funtori e dizionari
  Dividere una lista/stringa
  La funzione "expand"
  Aggiornamento dinamico dei simboli di una lista
  Some math functions
  Eliminazione sicura di un file
  Perfect Digital Invariant number (Numero invariante digitale perfetto)
  Floating-point tolerances revisited
  Five programming problems
  Numeri pandigitali quadrati
  Numeri pandigitali polidivisibili
  La funzione "sgn"
  Area di sovrapposizione di rettangoli
  Network programming and distributed scripting with newLISP
  Convertire una espressione in stringa
  Sequenze di interi con somma N
  Numero successivo e precedente con cifre distinte
  Differenza tra i caratteri "" e i caratteri {}
  Cryptography fun with newLISP
  sym e context
  Cifratura Atbash
  Cifrario quadrato di Polibio
  I dischi crittografici di Leon Battista Alberti
  Cifrario di Vernam e algoritmo One Time Pad (OTP)
  La tabula recta
  A trivial P2P file sharing
  Prodotto minimo e massimo con 9 cifre
  Somma di cubi di frazioni
  Coroutine
  Somma massima di elementi non contigui
  Somma delle cifre dei numeri da 1 a N
  Funzione di aiuto per il debug
  REPL e colori ANSI
  Conversione colori RGB <--> HEX

NOTE LIBERE 15
==============
  Potenze più vicine ad un numero
  Problemi di pesatura (con bilancia a due piatti)
  Problemi di pesatura (con bilancia a molla)
  Punto interno ad un triangolo
  Punto interno ad un rettangolo
  Ricerca in una lista di numeri adiacenti
  Super primi
  Candy crush
  Primi con cifre prime univoche
  Polinomi generatori di sequenze - Metodo delle differenze
  Prima e ultima cifra di un numero intero
  Numeri unprimeable
  Numeri Gilda
  Numeri upside-down
  Primi di Honaker
  Numeri plaindrome
  Coppie di primi Ormiston
  Numeri Rhonda
  Numeri Sastry
  Hamming weight
  Primo carattere meno frequente in una stringa
  Numeri nudi
  Numeri di Zuckerman
  Numeri di O'Halloran
  Coppie di Ruth-Aaron
  Stack con valori minimo e massimo
  Numeri di Leyland
  Numeri apocalittici
  Numeri fattoriali alternati
  Derivata aritmetica
  Numeri metadrome, plaindrome, nialpdrome e katadrome
  Numeri zigodromi
  Numeri modesti
  Attraversamento di liste e stringhe (numeri palindromi)
  Tipi di numeri primoriali
  Quanti numeri primi ci sono?
  Somma degli inversi dei numeri primi
  Numeri k-iperperfetti
  Tagli simultanei di un bastone
  Sequenze a somma zero
  Circonferenza con copertura massima di una lista di punti interi
  Teorema di Polya (Random Walks)
  Scrivere numeri
  Funzione "exists" e "for-all"
  Scheme style e newLISP style
  Funzioni statistiche
  Property List in LISP
  Error handling
  Character counter, import C demo
  Codice come parametro di una funzione
  Addizioni e sottrazioni alternate in una lista
  Forum: Mixed radix numbers
  Nuovi tipi in newLISP?
  Ricerca del simbolo associato ad un valore
  Funzione "sequence" e "series"
  Forum: Templates
  Paradosso di Braess
  Distanza tra vettori (Minkowski)
  Indice/similarità di Jaccard e distanza di Jaccard
  Cosine similarity (Somiglianza del coseno)
  Gridlock Game
  Taxman Game (Il Gioco del Fisco)
  Paradosso dei Corvi
  Funzioni di ricerca per vettori
  Primi nelle stringhe
  Indovina la permutazione
  Rock Paper Scissors 25 (RPS25)
  Plottaggio di segnali binari
  Addizione, sottrazione, moltiplicazione e divisione di numeri binari
  Frequenze dei numeri con N dadi
  Ricerca degli elementi di una lista in un'altra lista
  Frequenza dei caratteri in una stringa
  Funzioni che restituiscono espressioni
  Non serious theorem
  Cosa restituiscono le funzioni "print" e "println"?
  3025
  Simulazione di un dado con una moneta
  Quante facce ha un dado?
  Anagrammi di numeri
  Serializzazione di funzioni

NOTE LIBERE 16
==============
  Lancio di una moneta e probabilità (Fibonacci)
  Probabilità a Monopoli
  Forum: Macro version of define that prints args when func is called
  Cattura Numeri (gioco)
  Complemento relativo di due insiemi (set difference)
  Serie di Kempner
  Dadi esplosivi
  Trasformare due dadi in uno
  Numeri in ordine lessicografico
  Serie consecutiva di N Teste
  Monete e probabilità
  Dado da N con dado da 6
  Codice Multitap (old Nokia Phone)
  Forum: Naming for global symbols?
  Funzione che accetta simboli o una lista di simboli
  Forum: set question
  Lista con indici predefiniti
  Battaglia navale
  Nim
  Insiemi (set) sum-free
  Numeri orari
  Notazione Forsyth-Edwards (FEN)
  ASCII caratteri stampabili (printable characters 32-127)
  clean e filter per stringhe
  Numerazione di Godel
  Generatore di numeri primi
  Forum: Dynamic and lexical scoping - anyone help me understand it?
  Nested contexts
  Intervallo di confidenza
  Dragonfly: A web framework for newLISP
  Strada non intersecante
  Bordo di una matrice
  Forum: OOP and inheritance
  Codice efficiente
  Interi eccessivi
  Ricerca di un numero sconosciuto
  Liste insignificanti
  Operatore di confronto a tre vie "<=>" sui numeri
  Quadrati latini
  Numeri sublimi
  Checksum alfabetico
  Anti-divisori di un numero
  Stringa con caratteri mascherati
  Colori complementari
  Sequenza "Fly straight, dammit"
  Valutazione di semplici espressioni matematiche (notazione infissa)
  Suggerimenti per la denominazione delle variabili
  La funzione "atof" del C
  Potenze di 2 in un intero
  Concatenazione di numeri
  Frazione compresa tra due frazioni
  Fattorizzazione e divisori di numeri big-integer
  Visitare una lista annidata
  Inversione di una lista annidata
  Angoli e lancette dell'orologio
  Esecuzione di programmi esterni dalla REPL
  Make building
  Ordine delle operazioni e PEMDAS
  Quadrati con n cifre
  Encoding Collatz
  Conversione decimale-binario per big-integer
  Numeri somma di due quadrati
  Risoluzione dell'equazione 1/x + 1/y = 1/n
  a*b + c = N
  Triangoli con stesso perimetro e area
  Ordinamento di liste annidate
  Numero successivo con cifre non decrescenti
  La funzione modulo (%, mod)
  Generazione di un grafo regolare
  Disordine di una lista di numeri
  Scambio di coppie in una lista
  Numeri Wonky
  Equazione ax + by + cz + dw = 0
  Numeri primi Gobar
  1 e 0 primi
  Contatore universale
  Invertire parte di una lista o di una stringa
  Annidamento di un simbolo in una lista
  Numero di bit 1 da 1 a n
  Triangoli rettangoli con lo stesso perimetro

NOTE LIBERE 17
==============
  Home Prime
  Generazione della permutazione successiva
  Sequenza di Levine
  Spazio campionario di N lanci di monete
  Indovina il numero (con un bugiardo)
  "Semplice" esercizio di programmazione
  Distanza tra coppia di primi
  Coppie autogrammatiche
  Numeri di Peano
  Numerazione delle pagine di un giornale
  Vicini di Von Neumann
  Maggior numero di 1
  Fattorizzazione di una forma quadratica
  Numeri palindromi senza quadrati
  Notazioni: Snake case, Kebab case, Camel case, Pascal Case
  Radicale perfetto
  Moltiplicare o dividere
  Numerologia e parole compatibili
  Fattoriale in Haiku
  Numeri primissimi
  Minimo e massimo con due numeri
  Numeri senza numeri
  Numeri Loeschian
  Stringhe ASCII prime
  select con indici multipli
  Numeri casuali di Fibonacci
  Mouse pointer
  Congettura di Legendre
  Scambio delle potenze dei primi
  XOR di due stringhe
  Funtore come lista
  Dividere una stringa in tutti i modi possibili
  Estrazione di interi da una stringa
  Sharpness di una parola
  Componente di un vettore
  Autoanalisi
  True and False (Vero e Falso)
  Numero di elementi pari e dispari
  Numeri con un solo bit a 0 (1)
  MetaOEIS
  Numeri autodivisori
  Numeri autocoprimi
  Dividere una lista in due parti con somme uguali (o quasi)
  Numeri skip-pure
  Generare una sequenza con numeri positivi e negativi
  Lista di numeri coprimi
  FORTRAN typing rule
  Numeri per posizione
  Numeri simili
  Multiplayer Rock-Paper-Scissors
  Numeri/simboli intransitivi
  Distanze tra i tasti di una tastiera QWERTY
  Generalizzazione di CAR e CDR
  Somma collettiva di un numero
  Numero di coprimi di un numero
  map vs dolist
  La funzione matematica Torian
  Segmento casuale su griglia quadrata
  Confrontare due numeri dati come stringhe
  Operazioni Flip-Flop
  Trascrizione da DNA a RNA
  Funzione inversa di map
  Bit-array
  Dividere una stringa alla prima occorrenza di ogni carattere
  Codice (quasi) segreto
  Quanto costa eval in termini di tempo?
  Subset Sum Problem
  Scatola di biscotti
  Numeri armonici generalizzati
  Esercizio Toy-Robot
  Estensioni Toy-Robot
  Creare scatole ASCII
  Calcolo del punteggio ELO
  Probabilità di vittoria tra due rating ELO
  newLISP QR Code
  Cicli su simboli/variabili
  Simulazione del Golf
  map sugli indici
  La funzione "swap" per stringhe
  Swap encoding di stringhe

NOTE LIBERE 18
==============
  Tavola Periodica degli Elementi (ricerche)
  Notazione per intervalli
  La funzione "Over"
  Numeri di Meeker
  Numeri primi aggiungendo un suffisso/prefisso
  Sotto la pioggia è meglio correre o camminare per bagnarsi di meno?
  Ricostruzione dei numeri primi dalla lista degli esponenti
  Stringhe divisibili
  Casio M functions
  Lista con tutti numeri uguali tranne uno
  La funzione di Cantor
  Punti collineari
  Quale era e periodo?
  Semplificazione di una radice quadrata
  Calendario Azteco
  Approssimazione dei numeri decimali con frazioni
  Numero fattoriale?
  Funzioni iperboliche inverse
  Carta igienica
  Riflessione e inversione di una stringa
  Vicino al quadrato
  Zundoko Kiyoshi function
  Metodo per memorizzare le password
  Conversione numero decimale frazionario in binario frazionario
  Conversione binario frazionario in numero decimale frazionario
  Ordinamento per tipo e valore
  Stringhe lineari
  Determinare se un numero è minore/uguale di un altro
  Semplice Profiler
  Distanza tra due punti N-dimensionali
  Distanza euclidea tra matrici
  Gesture based lock-screen on Android
  Paradosso Maschio o Femmina (Boy or Girl Paradox)
  Veleno e topi
  Calendario Maya (Maya Mesoamerican Long Count Calendar)
  Media tra due lettere
  Terne magiche uniche
  Cerchi e corde
  Il geco e il muro
  Cambio di pneumatici
  Il gioco di carte "SET"
  Stampa di numeri senza usare cifre
  Il pifferaio magico
  La funzione "collect"
  Ricerca di sottostringhe nelle stringhe
  Da testo a parlato (Text to speech)
  Angoli interni ed esterni dei poligoni regolari
  Segni zodiacali
  Astrologia cinese
  Ultraradicale
  Da stringa a numero di colonna e viceversa (colonne di Excel)
  Cifre in lettere e lettere in cifre
  Resistenze in parallelo
  Punti casuali sulla superficie di una sfera
  newLISP per VisualNEO Win. Parte 0: Info
  newLISP per VisualNEO Win. Parte 1: Iniziare
  newLISP per VisualNEO Win. Parte 2: test sui dati
  newLISP Challenge!
  newLISP per VisualNEO Win. Parte 3: Stringhe
  newLISP per VisualNEO Win. Parte 4: Liste
  newLISP Challenge 2!
  newLISP per VisualNEO Win. Parte 5: altri quattro argomenti
  Numeri che diminuiscono e lettere che aumentano (e viceversa)
  Quale presidente?
  Super Mario Lucky House
  Booleani di Church (Church booleans)
  Sequenza somma delle cifre
  Attraversando il ponte di notte (Crossing the Bridge at Night)
  Espansione di un numero intero
  Algoritmo di Luhn
  Sfida a Donald Knuth: k parole più frequenti (literate programming)
  Elenco di Noè
  Eliminazione dei caratteri non ASCII in un file
  Text file utilities 2
  Roulette simulation
  Messaggio cifrato
  Comb sort
  Inversione di righe e colonne di una matrice
  Rotazione di 90 gradi (in senso orario) di una matrice quadrata
  Attraversamento di matrici lungo le diagonali

NOTE LIBERE 19
==============
  Gomoku
  Rotazione di una matrice
  Bar Dice
  Numeri bilanciati
  Numeri di Euclide
  Numeri di Moran
  Crivello di Sundaram (Sieve of Sundaram)
  Numeri pari e dispari in un intervallo
  Numeri con somma delle cifre uguale ad un quadrato perfetto
  Numeri senza radice digitale nelle cifre
  Generazione di tutte le sottoliste contigue di una lista
  Percorsi in una matrice
  Equipaggio di volo
  Triangoli in una lista di lunghezze
  Teorema di Zeckendorf
  Modello abeliano del mucchio di sabbia (Abelian sandpile model)
  Topi e tane
  Codice fiscale
  Guardie e ladri
  regex-all (trova tutte le occorrenze)
  Riempire una linea/segmento
  Divisione intera e modulo intero in python
  Numeri Grifon
  Numeri con tutti 1 e 0 finale
  Combinazioni di caratteri di una stringa
  Lanci di monete e numeri primi
  Numeri saltellanti (jumping)
  Stringa costituita solo da una sottostringa ripetuta
  Numeri di Rocco
  Catturare le regex errate
  Forum: Contexts question
  Potenze di 2 che formano un numero
  Forum: Matching the dollar sign in a regular expression?
  Forum: Context switching in functions
  ABC triple, ABC-hit, ABC-superhit
  Somma massima con N liste
  Polilogaritmo
  Ordinare una lista con un'altra lista (variante)
  Digital sumorial
  Quanti giri fa una boccia?
  Excel Date code
  Il topo goloso
  Ordinare una lista di numeri in base alle cifre più grandi
  Numeri lessicograficamenti crescenti
  Perchè (sqrt x) restituisce solo la radice positiva?
  La congettura di Collatz inversa
  Un altro problema algebrico
  Divisione tra numeri interi (stringhe)
  Il teorema di Ryley
  Numeri sparsi (numeri di Fibbinacci)
  Numeri stabili e instabili
  Numeri odiosi (odious) e numeri malvagi (evil)
  Numeri puri
  Numeri di Kynea
  Numeri di Mersenne e numeri primi di Mersenne
  Numeri di Fermat
  Numeri misteriosi (mystery)
  Numeri primi contorti (twisted)
  Numero successivo e precedente con cifre distinte dal numero
  Putnam mathematical competition
  Contatore con simboli predefiniti
  Numeri Tech (tecnici)
  Numeri insoliti (unusual)
  Numeri Bleak (spogli) o Colombiani
  Numeri Triperfetti (Triperfect)
  Numeri Progressivi (Stepping)
  Numeri Duck
  Numeri Flavio Giuseppe (Setaccio di Flavio Giuseppe)
  Coppie di fattori di un numero
  Numeri polite (educati)
  MS-DOS codepage
  Stringhe con una linea di tastiera
  Probabilità di eventi ripetuti K volte su N prove
  Funzione che stampa la propria lunghezza
  Colori True color
  Stringhe gonfiate (inflated)
  Interlacciamento di stringhe e liste
  Residui quadratici
  Zip Bomb
  Sottosequenza ripetuta più lunga di una singola cifra/carattere

NOTE LIBERE 20
==============
  For fun
  Segment tree
  Soluzione del ponte di Wheatstone sbilanciato con il metodo mesh
  Somma quadrata dei quadrati dei divisori
  I tre numeri interi sono distinti?
  Un problema del 1953
  Software version number
  Primi in un numero
  Selezionare/rimuovere/inserire elementi da una lista ogni k
  La regola di Naismith
  Prodotto più comune
  A Million Random Digits with 100,000 Normal Deviates
  Partizioni prime di un numero
  Percorsi Hamiltoniani in un grafo
  List Mix
  I punteggi del gioco 421
  Sort pari e dispari
  Ordinare una lista in base alla radice digitale dei numeri
  Il gioco Tac Tix
  Calcolo dei punti a Briscola
  Calcolo dei punti a Tressette
  Distanze minime tra gli elementi di due liste
  Algoritmo Round-Robin (scheduler)
  Isogrammi
  Alfabeto Farfallino
  Orario minimo e massimo
  Numeri di Schlosberg
  Matrici di Walsh
  Somma delle rotazioni distinte di un numero
  Simbolo di Levi-Civita
  La funzione "GetTickCount" (windows)
  G. Polya e "How to Solve It!" (G. Polya and "How to Solve It!")
  Lunghezza di una funzione
  Intersezione di geni
  Le mosse del Cavallo (scacchi)
  Le mosse dell'Alfiere/Vescovo (scacchi)
  Le mosse della Torre (scacchi)
  Le mosse della Regina/Donna (scacchi)
  Le mosse del Re (scacchi)
  Le mosse del Pedone (scacchi)
  Antistringa (funzione swap-case)
  Spalmare i valori di una lista
  Forum: Address of list elements
  Postulato di Bertrand e primi di Bertrand
  Forum: Controlling function scope
  Rotazione di colonne di stringhe
  Acquisto e vendita di merce
  Confrontare due liste di numeri
  Radici, minimi e massimi di polinomi con coefficienti interi
  Matrice (Grafo) connessa
  Hitori Puzzle
  Distanze tra coppie di numeri primi adiacenti
  Forza 4 (Connect4) Interattivo
  Intervallo di date
  Giorno successivo e giorno precedente
  Numeri binari in un numero
  Punti con coordinate intere tra due punti con coordinate intere
  Rango di una stringa (Rank)
  Teorema di Rosser
  Somma massima tra elementi uguali
  Ricerca di una stringa in una funzione
  Contare il numero di cambiamenti dei valori
  Gemelli unici in due liste
  Teorema delle scimmie infinite (Infinite monkey theorem)
  Base di un numero senza zeri
  Funzioni per la gestione di un mazzo di carte Carte Napoletane
  Interi come somma di palindromi
  Esponenti massimi e minimi dei primi
  Sequenza di interi concatenati
  Somma delle differenze tra sequenze di cifre consecutive
  La rana saltatrice
  Quadrati binari
  Numeri N-gonali
  Distanza tra N punti
  Potenze prime dei primi
  Lista continua di interi
  Radice fattoriale prima di un numero
  Numeri con potenze simili
  Distribuzione di frequenza del lancio di dadi
  Media delle medie di due numeri interi

NOTE LIBERE 21
==============
  I Visir sulla scacchiera
  I Cavalli sulla scacchiera
  Livello di annidamento degli elementi di una lista
  Il tipo intero Int64
  Massima serie di 1 consecutivi in un numero binario
  Delta di una matrice
  Parole forti
  Numeri primi forti
  Ordinamento di punti 3D in base alla distanza euclidea
  Primi di Satana
  Liste divisibili
  Phi-fattoriale di un numero
  Radici primitive di un numero
  Quozienti di Wilson generalizzati
  Perimetro e area di un n-agono regolare
  Torna a casa
  Percorso minimo in una matrice
  Lista delle differenze
  Coppie di interi di Ruth-Aaron
  Sequenza prepend-append
  Rimozione di elementi da una lista con una lista di indici
  Primi di un numero cambiando una cifra
  Tabella cross-reference di un torneo
  Operazioni con interi e float
  Primo elemento duplicato
  Convertire un numero float in lista
  Applicare un'onda ad una lista
  Simboli newLISP e simboli utente
  Parole e testi maschili o femminili
  Somma ripetuta del prodotto di cifre consecutive uguali
  Primi di Chen
  Numeri coprimi con le loro cifre decimali
  Numeri MU
  Compressione di matrici sparse
  Numeri che sono divisibili dal doppio della somma delle loro cifre
  Conversione da decimale a percentuale e viceversa
  Numeri che generano tutti gli interi mod p
  Numeri staircase
  Conversione RGB-CMYK e viceversa
  Elementi che compaiono solo una volta in una lista
  Coppie di una lista
  Costo di una stringa
  Stampare un numero con un display a 7 segmenti
  Il gioco del monocolore
  Numeri in base fattoriale (Factorial number system)
  Ordinamento di numeri in base all'Hamming weight
  Pistola difettosa
  Sequenze intrecciate
  Sequenza di Divinacci
  List merge
  GCD e LCM di frazioni
  Alternare maiuscolo e minuscolo in una stringa
  Rettangoli all'interno di un rettangolo
  Numeri di rettangoli in una griglia
  Numeri di quadrati in una griglia
  Anni speciali
  Matrici di Toeplitz
  Numero di sequenze di 1 consecutivi
  Un altro bug della versione 10.7.6
  Numero di settimana dell'anno
  ProgressBar dell'anno
  Comic Sequence
  Congettura di Gilbreath
  Funzioni che cancellano funzioni
  Calcolo di 1/n
  Vivere di rendita
  Numero casuale con N cifre diverse
  Numero casuale con N cifre
  Social puzzle
  Differenze periodiche
  Alternare True e Nil
  Codifica e decodifica di una funzione
  Maxima e wxMaxima
  Alfabetico fonetico NATO
  Suddividere una lista in blocchi sequenziali
  Filtraggio di caratteri alfanumerici
  Golomb ruler
  Costante di Brun
  Numeri primi con numero di 1 e di 0 primi
  Che ora è (in linguaggio umano)

NOTE LIBERE 22
==============
  Inverso di un numero binario
  Numero con i bit 1 spostati a sinistra/destra
  Conteggio popolazione (1 e 0)
  Numero minimo con divisori da 1 a N
  Moltiplicazione simbolica tra matrici
  Numero più piccolo che non divide N
  Somma degli orari in 24 ore
  Funzioni autoreplicanti
  Sequenza 1, 81, ?
  Primi di Mills e costante di Mills
  Sequenza di Baum-Sweet
  Siamo connessi a Internet?
  Coprimi di una lista
  Lista di numeri divisibili
  Sever sort
  Sequenza di numeri con cifre diverse
  Decimalizzare una frazione
  Memory game
  Sigarette e mozziconi
  La funzione matematica TAK
  Numeri come somma di un numero e del suo contrario
  Sequenza Mephisto Waltz
  Trova le differenze (game)
  Sequenza da completare con le sue distanze
  Sequenza di numeri compositi consecutivi
  Tavola delle moltiplicazioni (pitagorica) in esadecimale
  Sequenze binarie bilanciate
  Perimetro e area di figure geometriche 2D di base
  Lunghezza di una stringa + lunghezza
  Numeri ordinabili
  Moltiplicazione zip
  Shuffle di una lista annidata
  Il metodo middle-square per generare numeri casuali
  Programma autoriavviante dopo N secondi
  Posizioni valide del tic-tac-toe
  Funzione da interi a interi gaussiani
  Numeri Xenodromi
  Sequenza di Rudin-Shapiro
  Calendario a due cubi
  Stringhe opposte (mirror)
  Numeri indicibili di Cantor
  Password cracking progress
  La funzione RADD
  Lunghezza ricorsiva di una lista
  Cifratura di Bacon
  N-esimo primo tale che (primo - 1) sia divisibile per N
  Da stringa a numero
  Semplici animazioni
  Coppie di primi che sommano ad un intero N
  Creazione di liste di orari
  Speed up the code
  Ottimizzare l'unione di stringhe
  Crivello di Eratostene visuale
  Indent newLISP source
  Annidare i caratteri di una stringa in una lista
  Write the output of REPL in a file
  Il codice Baudot
  Codici ANSI ESCape (ESCAPE ANSI CODE)
  Funzione matta
  Numeri interi come somma o differenza di due quadrati
  Multipli di un numero
  0, 1 e decimali
  BubbleSort visuale
  slice all (sottoliste e sottostringhe)
  Numeri segmentati
  Poligoni costruibili con riga e compasso
  Caratteri con matrice 5x5
  Rettangolo minimo di inclusione di circonferenze
  Conversione da stringa numerica a big-integer
  Numeri biografici
  Numeri autobiografici
  Il gioco del Domino
  Numeri densi
  Life passing
  Operazioni diverse con gli elementi di due liste
  Le caratteristiche di un linguaggio funzionale
  The story of "null"
  Numeri divisibili dalla somma dei fattori
  Primi di Wolstenholme
  Fibonacci invertito

NOTE LIBERE 23
==============
  Dijkstra challenge
  n AND (n - 1)
  Prodotto quadrato delle cifre
  Binary recurrence sequence
  Sequenza (2x + 1) e (3x - 1)
  Liste sum-free
  Ordinare un numero in base all'ordine alfabetico delle cifre
  Raggruppare in sottoliste tutti gli elementi uguali di una lista
  Inversione e sottrazione
  a*b + c = N
  Coppia di multipli invertita
  Massima soddisfazione
  Selezionare k oggetti diversi da N oggetti diversi
  Bit Weaving
  Numeri escludivisibili
  Probabilità di almeno r numeri uguali/diversi scegliendo k numeri su N
  Funzioni finanziarie
  Puzzle cromatico
  Pseudofattoriale
  Strette di mano (handshaking)
  Orologio binario
  Rimuovere le occorrenze di un elemento in una lista
  Numero maggiore di N con somma digitale pari a N o alla somma digitale di N
  Scacchi e chicchi di riso
  Sistema di numerazione Maya
  Conversione da base 10 a base N e viceversa
  Palindromi di Watson-Crick
  Bit di parità di una stringa
  Corrispondenza uno-a-uno tra interi e coppie di interi
  Massimo prodotto di due interi con somma N
  Vettori linearmente dipendenti e indipendenti (Algoritmo di Gauss-Jordan)
  Sostituzione di elementi in una lista
  Taglio di una torta
  Rotolare una pallina attraverso una lista
  Funzione narcisistica
  La sequenza più-meno
  Formula curiosa
  Verificare se una matrice è una sottomatrice di un'altra matrice
  Case bianche e nere di una scacchiera
  La sequenza van der Corput
  Relazioni di congruenza
  Metaquine
  Kernel di numeri a un cubo di distanza
  La derivata aritmetica
  Sequenza RATS
  Sequenza RATS2
  Zeri nell'intervallo
  Numeri di Rien
  Fattori primi palindromi
  Torneo con accoppiamento round-robin
  Numeri di sole lettere
  Sequenza somma delle cifre
  Numeri unici nelle tabelle di moltiplicazioni
  Inversione binaria e quadrato
  Identità di Bezout
  Eliminazione di righe e colonne di una matrice
  Matrice cofattore
  Numero maggiore in una matrice di cifre
  Colore di una casella della scacchiera
  Fibonacci (Lutz)
  Macchina della verità
  Norma di un vettore
  Angolo tra due punti
  Angolo tra due vettori
  Somma cumulativa di una lista
  Eliminazione degli elementi di una lista con una lista di indici
  Percentuale degli elementi di una lista
  Il gioco dell'eliminazione
  Creazione automatica di espressioni con CAR e CDR
  Funzione che aumenta di dimensione
  La funzione "nest"
  Uscita anticipata da funzioni, cicli e blocchi
  Somma massima di una sottolista (Maximum Subarray Sum Problem)
  La Pasta e la teoria della Programmazione
  Esecuzione di un programma python con newLISP
  Calcolatore con registri
  Leggere espressioni matematiche
  Formattare un testo in colonne
  Funzioni trigonometriche degli angoli
  Somma delle differenze ripetute di un numero

NOTE LIBERE 24
==============
  Numeri sommati alle proprie cifre
  Stima della popolazione mondiale
  Frequenza delle cifre nei numeri primi
  Problema della brocca d'acqua (Water-Jug Problem)
  cmp(x, y) di python 2
  Operazioni in sequenza
  Cifre delle pagine di un libro
  Codifica e decodifica di una stringa
  Generare un grafo regolare
  Sequenza Sleter-Velez
  Operatori binari di INTERCAL
  Stringhe perfette
  Interlacciare gli elementi di N liste (args)
  La costante di Champernowne (Mahler)
  Bussola e Rosa dei Venti
  Valore delle parole
  Eguagliare la somma di due liste (scambio unico)
  Numero di cifre dei fattoriali
  Generazione di numeri primi in un intervallo
  Carattere medio di una stringa e stringhe equilibrate
  Righe e colonne delle matrici come numeri
  Quadrati di cifre con somma massima
  Quanto vale la radice 0-esima di un numero?
  Indice di Simpson
  Generazione di somme diverse
  Distanze tra pianeti
  Liste bilanciate
  Stringhe con caratteri minuscoli e maiuscoli casuali
  Esplosioni all'interno di matrici
  Wolfram Engine e WolframScript
  Simboli di una matrice 3x3 (permutazioni con ripetitione)
  Verificare se una lista è sottoinsieme di un'altra lista
  Numeri binari in basi diverse
  Dama cinese
  Griglie esagonali (Hex grid)
  Autoconteggio dei caratteri
  Calcolo dei valori di resistenza per resistori (4 band color)
  Sequenze magiche
  Sequenza di Alcuin
  Distanza di Hausdorff
  Sequenza SUDSI
  Effetto Schrodinger's cat
  Funzioni booleane di due variabili
  Tastiera QWERTY e stringhe con caratteri adiacenti
  Sequenze di interi consecutivi che sommano ad un numero N
  Calcolo di pi greco con il metodo spigot
  Fissione totale di un numero intero
  Sequenze annidate
  Numeri scacchistici
  Il gioco della Morra
  Sequenza di Stohr
  Rappresentrare un numero intero N come prodotto di M numeri interi
  Da stringa a binario (e viceversa)
  Compito di selezione di Wason
  Linee temporali sovrapposte (timeline)
  Fusione di due stringhe
  Potenze di i
  Points, Lines
  Eliminare parte di una lista o di una stringa
  Primi indistruttibili
  Espressioni aritmetiche vere o false?
  Sensibilità di una funzione rispetto ai parametri
  Velocità di digitazione
  Più o meno quanto?
  Numero casuale con cifre predefinite
  mex (minimum excluded value)
  Moltiplicazione di caratteri (ASCII)
  Primi supremi
  Esiste il 1 gennaio dell'anno 0?
  Date prime e palindrome
  Torri sulla scacchiera
  Numeri di Ulam
  Congettura di Erdos-Straus
  Trova il numero
  Massima sequenza ripetuta di ogni elemento
  Massimo e minimo di tre numeri
  Moltiplicazione (errata) di due frazioni
  Nomi dei colori
  Estrazione di numeri da una stringa
  Funzione che può essere eseguita solo una volta

NOTE LIBERE 25
==============
  How to crash the REPL
  Coppie di resistenze in serie e in parallelo
  La somma di tutti i numeri interi positivi vale -1/12
  Scambiare a coppie gli elementi di una lista
  Determinare se gli elementi di una lista sono tutti diversi o tutti uguali
  Random Sort
  Quadrati e rettangoli in una griglia di punti
  Base64 encoder-decoder (Funzioni "base64-enc" e "base64-dec")
  Puzzle esagonale di Aristotele
  Numeri pratici
  Il Gioco 2048
  Funzione che restituisce risultati sempre diversi (UUID)
  Sequenze di numeri senza alcune cifre
  Complessità di Kolmogorov
  Numeri weird (strani)
  42: the answer to life the universe and everything
  Funzione che ingrassa
  Perimetro massimo e minimo di un rettangolo con area predefinita
  Periodo e antiperiodo della divisione di due interi M/N
  Stringhe con tutte le vocali
  Ordinamento alternato di una lista
  Verificare se due liste sono ruotate tra loro
  Parole collegate in modo circolare
  Ordinare una lista in base alla frequenza degli elementi
  Mini blackjack
  Numeri pari e dispari in una lista
  I gatti di Matilde
  Creazione di un algoritmo di ordinamento
  Circonferenza per tre punti
  Numero, doppio, triplo con tutte le cifre
  Combattimento tra due creature fantastiche (ChatGPT)
  Numero minimo con N divisori
  Esercizi di aritmetica elementare
  Mucche, galline e animali fantastici
  GOTO 10
  Incasellare un testo in un rettangolo MxN
  Il semaforo stradale
  Gestione di timer multipli
  Lancio di tre dadi (rilanciando valori 1)
  Sistema Braille
  Partizioni di una lista in ordine
  Quanti anni ha Diofanto?
  Lista dei numeri primi sotto al milione
  Il metodo Java Integer.highestOneBit()
  Espressione invariante
  Sottosequenze di stringhe
  Terence Tao e una forma debole della congettura di Goldbach
  Utilizzare map con una funzione che ha alcuni parametri costanti
  Conteggio delle chiamate ad una funzione
  Differenza minima tra i numeri di una lista
  Numeri palindromi in base B (2<=B<=62)
  Sequenze Jolly Jumper
  Problema Seven-Eleven
  Numeri k-almost-prime
  Le quarte potenze di Dov Juzuk
  Print largest integer you can with the fewest characters
  Separazione stabile numeri negativi e positivi
  Implementazione delle funzioni floor e ceil
  Angolo minore tra le lancette di un orologio
  Cubotto
  Trovare l'elemento più recente
  Lista di tutti i razionali positivi (Albero di Calkin-Wilf)
  La funzione Riffle (Mathematica)
  La funzione Gather (Mathematica)
  Ordinamento di liste di liste (tabelle) - sortby
  Raggruppamento di liste di liste (tabelle) - groupby
  Elementi comuni e non comuni tra liste
  A spasso con il cane
  Numero formato dalla concatenazione di due quadrati
  Simulate closures with global variable
  Metodi per cercare un elemento in una lista/stringa
  100 e 666 con 1 2 3 4 5 6 7 8 9
  Altezza dell'incrocio di due rette
  Numeri Catalani generalizzati
  Insiemi infiniti
  Inverter Game
  Alfabeto ripetuto
  Iperfattoriale
  Problema dei 5 filosofi
  Il problema di Daniel Litt

NOTE LIBERE 26
==============
  Punteggio Scrabble
  Rappresentazione di una funzione matematica con N parametri
  Gradiente di una funzione
  Somma ponderata delle cifre
  Automi cellulari elementari (Wolfram)
  Palindromo precedente e successivo
  Funzione per l'input di una password
  Trasformata di Burrows-Wheeler
  Consigli sparsi sul Problem Solving
  Fibonacci: formule e proprietà
  Incontro tra treni
  Tassi di cambio
  Cifre speciali
  Stampe in parallelo
  Generatore casuale di Von Neumann
  Generatore casuale di Engel
  Generatore casuale LCG (Linear Congruential Generator)
  Parte frazionaria (decimale) di un numero floating point
  assoc e lookup estesi
  Codifica BCD (Binary-Coded Decimal)
  Il gioco Zara
  Girl face
  Compito di punizione
  Generazione di labirinti
  Quadrati concentrici di una matrice quadrata
  Odds, Evens, Oddish and Evenish
  Valore atteso dei passi per andare da 0 a N con passi casuali
  Raggruppamento degli elementi di una lista con una chiave
  Cruciverba e crucinumero
  Interesse composto e il numero 'e'
  Corsa tra fattori pari e dispari
  Elemento di maggioranza
  Tastiere QWERTY e DVORAK
  Raddoppiare l'area di un quadrato
  Reti di lunghezza minima - Punti di Steiner
  Numero massimo tramite concatenazione binaria
  Intervallo più piccolo che include elementi da N liste
  Matematica cinese antica: i numeri primi
  Cyclic Sort
  Primo numero positivo mancante
  Teorema di Wilson
  Raggruppare gli anagrammi
  Massimo numero di parole
  Distanza minima tra caratteri uguali
  Citazioni e H-Index
  Separazione di 0 e 1
  Password check
  Distanza massima tra coppie di primi adiacenti
  Conteggio dei numeri con cifre tutte diverse
  Distanza tra numeri primi in una lista
  Verificare se un numero intero è un cubo perfetto
  Numeri con quadrati e cubi adiacenti
  Grado di una lista
  Calcolo del tasso alcolico
  Numeri idonei di Eulero
  Numeri primi di Eisenstein
  Numeri di Smarandache-Wellin
  Numeri poligonali centrali
  Numeri pentagonali centrati
  Scomposizione di interi con prodotto massimo
  Random Walking e intersezioni
  Contatori e cicli
  Numeri auto-prodotti (vampiri1)
  Generazioni di un semplice automa cellulare
  Il problema P vs NP
  Numeri composti da 0 e 1 divisibili per un numero N
  Visita di N punti in una griglia
  x + y = m, x * y = n
  Numeri con almeno due cifre uguali - cifre sono tutte diverse
  Numeri buoni
  ceil e floor della divisione di due numeri interi
  Punti allineati
  Elementi comuni e non comuni tra liste (faster)
  Numeri affascinanti
  Guardie e ladro
  Ordinamento dei caratteri di una stringa e delle cifre di un numero
  PickList Game
  Espressioni con percentuali
  Numero di dipendenti che raggiungono l'obiettivo
  Dividere una lista in parti uguali con elementi distinti

NOTE LIBERE 27
==============
  Percorso minimo e massimo in una matrice
  Centrare una stringa
  Numero di coppie buone
  Madhava di Sangamagrama
  Lista di tutte le coppie di elementi con (indice i < indice j)
  Numeri di Bernoulli e somma di potenze di interi successivi
  Selezione casuale con blacklist
  Operazioni aritmetiche (+,-,*,/) su interi-stringa
  Sequenza di Berstel
  Sequenza Schatunowsky
  Legge di Zipf
  Numeri k-trasponibili e k-trasponibili-inversi
  Numero intero come somma di quattro quadrati - Teorema di Lagrange
  Numeri somma di quadrati distinti
  Celle della matrice in ordine di distanza
  Numero pari e dispari di cifre
  Compito di Wason (Problema delle quattro carte)
  Numeri interi univoci con somma zero
  Matrici di Hessenberg
  Frequenza caratteri di una stringa
  Stampa di stringhe con indice dei caratteri
  Alfabeto-L
  Triangoli retti
  Divisione massima di numeri
  Passeggiata casuale su una circonferenza (Random walk on a circle)
  Capacità d'acqua di un numero (water-capacity of a number)
  Intersezione di segmenti lungo l'asse X
  Sequenza di Golomb (memoized)
  Raggiungere un numero
  Lista + 1
  Generare un equazione di secondo grado dalle sue soluzioni
  Boomerang
  Somma dei fattori di un numero
  Somma di numeri consecutivi
  Cifre nelle proprie colonne
  Leetcode 1227
  Generazione di frazioni
  Quanto conta veloce newLISP?
  Terne pitagoriche primitive
  Coppie di una lista divisibili per un numero
  Sequenze contigue lanciando una moneta
  Numero più piccolo con N cifre divisibile per N
  Numero più piccolo con N cifre divisibile per K interi
  Prodotto delle cifre minimo e divisibile
  Intersezione di rettangoli
  Posizione migliore per un centro di servizi (Gradient descent algorithm)
  Il coniglio e la carota (punto raggiungibile)
  AlgoMonster FlowChart
  Propagazione di un virus
  Somma 0 di tre numeri (3Sum)
  Rettangoli da una lista di punti
  Triangoli da una lista di punti
  Circonferenze di raggio R passanti per 2 punti
  Punto interno ad un cerchio
  Cerchio di massima inclusione di punti
  K punti più vicini all'origine (K closest points to origin)
  Lato più grande di un quadrato interno a N rettangoli
  Numero di linee continue per rappresentare un grafico a linee (Line Chart)
  Simulare N cicli for
  Somma X di N numeri (NSum)
  Segmenti paralleli e segmenti perpendicolari (ortogonali)
  Numeri di Schroeder (Piccoli e Grandi)
  Trasformazione dei numeri primi
  La funzione Tally (Mathematica)
  La funzione Entropy (Mathematica)
  Taglio di una torta (Numeri Cake)
  Parte intera della radice quadrata dell'n-esimo numero primo
  Somma N con una lista di numeri (Subset Sum Problem SSP)
  Smallest prime power >= n
  Numero di interi positivi <= 2^n nella forma a*x^2 + b*y^2
  Numeri mosaico o proiezione moltiplicativa di N
  Sequenza Dying rabbits
  Primi nella forma k^4 + 1
  Sequenza Beatty
  Numeri di Pell
  Number of Boolean functions of n variables
  Paradosso logico autoreferenziale
  Numeri di Franel
  Somma del quadrato delle cifre
  Parte dispari di un numero N

NOTE LIBERE 28
==============
  Buon 2025
  Assegnazione di un valore ad una serie di simboli
  Numeri tetraedici (piramidali triangolari)
  Numeri piramidali quadrati
  Numeri dominanti
  x^6 = 2^6
  Conteggio di bit nelle sequenze di numeri interi
  Sequenza fannkuck
  Verificare se N variabili hanno lo stesso valore
  Numeri quadrati persistenti
  Logging I/O
  Numeri nella forma x^2 + y^2 + z^2 (Somma di tre quadrati)
  Numero minimo rimuovendo K cifre
  Giorni fortunati
  Numero di ipercubi 4D in un ipercubo n-dimensionale
  Intersezione di più liste (set)
  Numeri poligonali (multipli)
  Giorni fortunati
  Numeri primi nelle cifre di e (numeri google)
  Numeri primi nelle cifre di pi greco
  Numeri primi nella concatenazione dei primi
  Numeri somma di due primi
  Divisione tra interi con precisione illimitata (algoritmo elementare)
  Ricerche su vettori
  Orologio analogico
  Group-by di una lista
  Numero più grande/piccolo adiacente ad un dato numero
  Giustificare una stringa
  Moltiplicazione tra interi (algoritmo elementare)
  Eureka N.3 - The Archimedeans' Journal
  Numeri ibridi
  La funzione pow
  La radice quadrata di 2 è un numero irrazionale
  Conversione gradi <--> radianti (ottimizzate)
  Problema degli asini
  Minori di una matrice
  Determinante di una matrice (Laplace e Gauss)
  Numeri (e parole) lessicograficamente crescenti/decrescenti
  Generatore di cartelle BINGO
  Ordinamento di righe e colonne di una matrice
  NASA's 10 Rules for Developing Safety-Critical Code
  Colorare una griglia con 4 colori
  Half price for every second pizza
  Equazione di primo grado
  Alfabeto quadrato con caratteri a scale
  Punteggio di una stringa
  Conto alla rovescia da N a 0 (number of 1's in Gray code for n)
  Somma assoluta massima di una sottolista
  Inversione dei bit di un numero binario
  Permutazioni distinte
  Rettangolo massimo in una matrice
  Stampa di una stringa per caratteri
  Principio di Archimede
  Sequenza di Gessel
  Re del torneo
  Numero di lettere dei numeri interi
  Distanza minima tra K punti N-dimensionali
  Raddoppia caratteri
  Standard representation of geographic point location by coordinates
  Risultati di un torneo
  2 + 2 = 5
  Somma cumulativa di una lista di numeri
  Prodotto di un intervallo di interi
  Classi di numeri
  Evitare 0
  Moltiplicazione di una stringa
  Fix that slightly incorrect sum!
  Permutazioni-Rotazioni cicliche
  Invarianti
  Metodo di Muller f(x)=0
  Rota-Baxter words
  Una equazione diofantea esponenziale
  2^4 = 4^2
  Cicli variabili
  Cifre uguali nei primi
  Trovare la lettera mancante
  Il numero Dottie
  Sequenze di caratteri
  La sequenza Inventory
  Numero plastico

NOTE LIBERE 29
==============
  Hello World
  Lista dei caratteri mancanti in una funzione
  Il numero di Khinchin
  Il numero di Somos
  Pipistrello intorno alla Luna
  Facce opposte di un dado
  ASCII animation
  Somma delle cifre di un fattoriale
  Disuguaglianze e poligoni
  Quadrato magico di prodotti
  The Curious Case of Steve Ballmer
  Biscotti Oreo
  The Midpoint Circle Algorithm
  Rubik ASCII
  Output lungo come la funzione
  Numeri in scala
  Bresenham per Linee, Cerchi ed Ellissi
  Avanti e indietro in un intervallo
  Tante volte quanto vale il numero
  cowsay e tux
  Calcolo di pi greco (Formula di Rabinowitz-Wagon)
  Concatenare n con n + 1
  Teorema di Vantieghems
  Teorema di Hardy-Ramanujan
  Numeri Belli (Beatiful)
  Numeri Radice
  Numeri con k cifre diverse
  Problema di Brocard-Ramanujan (Numeri di Brown)
  Text to DNA
  Sequenza di numeri naturali infiniti
  Sum of Modulo Sums
  Bit manipulation
  Bit manipulation (Funzioni)
  Big-endian e Little-endian
  Int32 e Int64 (IEEE 754)
  Addizione di due numeri binari (stringa)
  Maggiore e minore di tre interi (senza operatori di comparazione)
  Addizione di due interi (check for overflow)
  Fabbisogno calorico
  Somma di numeri con bit invertiti
  Numeri con una cifra diversa da zero
  newLISP e BC (Basic Calculator)
  Numero massimo e minimo con gli stessi bit
  Coppie e singoli
  Numeri binari palindromi
  Somma, differenza, prodotto di numeri massimi e minimi con gli stessi bit
  Padding di liste e stringhe binarie
  Lista della spesa
  Distanza dalla più grande potenza di 2 minore o uguale a un numero
  Confronto tra gli elementi di N liste
  Chisanbop
  Primo primo che non divide N
  Ordinamento basato sul numero di bit
  Somma numero e numero invertito
  Convergenza della somma di prodotti digitali consecutivi ripetuti
  Coppie di dadi con somma uguale
  Mancini e destrorsi
  Merge di k liste ordinate
  Compressione/Espansione di liste di interi
  Gioco degli zeri in una stringa
  Random walk 1D
  Elementi che formano gruppi con determinate proprietà
  Tre monete per ogni prezzo
  Superstringa comune più corta (Shortest Common Superstring)
  Segmenti e quadrati
  Coppie di elementi con la stessa somma
  Modificare/Aggiornare una lista associativa (pop-assoc)
  Separazione di nomi di cifre numeriche
  Prodotti di quattro primi
  Numeri primi e derivata aritmetica
  Somma di numeri interi senza + e -
  Somma di due numeri interi con operatori bitwise
  Somma con un determinato numero di interi
  Numeri eco
  Il primo più grande e quello più piccolo che divide un numero
  Inversione dei bit di un numero intero
  Numeri con lunghezza binaria prima
  0+1+2+...+n in lunar arithmetic in base 2 written in base 10
  Sequenza 20250521
  N davanti ad una potenza di 2

NOTE LIBERE 30
==============
  Aritmetica Lunare
  Valutazione di una lista di numeri e operatori
  Permutazioni incrociate di due liste
  Ricostruzione di equazioni con addizioni e sottrazioni
  Sequenza di Lichtenberg
  Sequenza di Jacobsthal
  Stringhe elastiche
  Stirare una stringa
  Numerazione ordinale degli elementi di una lista
  Primi con numero primo di bit a 1
  Primi con N bit a 1
  Primi con numero di bit a 1 uguale all'n-esimo primo
  Debug infinito
  Ordinare un'enciclopedia
  Numeri primi magnanimi
  Primi palindromi
  Prodotti di cifre primi
  Numeri con tutte coppie di primi
  Numero di 1 nella rappresentazione binaria dell'n-esimo numero primo
  Contare le occorrenze correnti
  Programmazione non discriminante
  Media massima di sottoliste con elementi contigui
  Percorso minimo (BFS) e massimo (DFS) in un labirinto (shortest/longest path)
  British Mathematical Olympiad - 1996 - Problem 1
  British Mathematical Olympiad - 1996 - Problem 4
  Liste visitabili
  Somma della parte sinistra e destra di una lista
  Periodo di Pisano
  Stringhe ASCII casuali
  Interi Alessandrini
  Timer 555
  Timer 555 e Claude AI
  Sequenze Onda di ordine k
  Intersezione di intervalli
  Algoritmo A*
  Funzione autoreplicante con incremento
  Cifrario di Playfair
  Ricerca del k-esimo indice del primo elemento che ha N occorrenze
  Espressioni regolari (Basi ed Esempi)
  Serie di Taylor (Seno e Coseno)
  Interi senza la prima cifra
  Cheryl's Birthday
  Interi prodotto di n numeri primi
  Breve ripasso sulle hash-map
  Numeri prodotto di numeri di Fibonacci/Fattoriali distinti
  Numeri prodotto di numeri di Fibonacci/Fattoriali multipli (Jordan-Polya)
  Targhe alternate con cifre e lettere
  Fuga dalla lista
  Numero di pesci
  Tasso di disoccupazione
  Orari ordinati
  Numeri di Euclid-Mullin
  Numeri di Giuga
  La donna del XIX secolo
  Match di X partite
  Equazione camaleonte
  La moltiplicazione misteriosa
  Tutte le cifre formano 1/2
  Tutte le cifre formano 999999
  Rainbow flag
  I viaggi nel tempo e il paradosso del Nonno
  Lista con memoria
  Liber Abaci - Fibonacci
  Countdown
  Numeri abbondanti e difettivi
  Numeri di Erdos-Nicolas
  Frequenza dei caratteri della funzione
  Lunghezza dei massimi
  Quanto abbondanti o difettivi?
  Potenze e prodotti di cifre
  The Halting Problem
  Convoluzione lineare discreta di due liste
  Convoluzione e cross-correlazione di una matrice
  Mappatura biunivoca tra interi e un numero variabile di bit
  Liste raggiungibili
  Separazione di numeri
  Due sequenze collegate
  Tipi di elezioni e metodi di voto
  Teorema di Arrow
  Differenze di bit

NOTE LIBERE 31
==============
  Inversioni crescenti dei numeri naturali
  Generatore di schemi per Cercaparole
  Matrice --> HTML
  Brazilian CPF
  Messaggio binario segreto
  Esplosione di una stringa
  Numeri casuali, pi greco, logaritmi naturali
  Sequenze, dismutazioni, rotazioni
  x^2 + y^2 + z^2 + w^2 = x*y*z*w
  Ordinamento di lettere senza distinzioni tra maiuscole e minuscole
  Numero medio di corrispondenze
  Numeri con somma dei fattori prima
  Numeri composti con somma dei fattori prima
  Repunit
  Numero di Erdos
  Curiosità aritmetiche
  Bandiera Italiana
  Talmudic division
  Punti collineari nei segmenti con coordinate intere
  Multimagic Square - Quadrati magici di potenze dei numeri
  Gara di moto
  Undo/Redo classico
  Lettura al contrario
  Estrazione casuale di elementi da una lista
  Distanza tra numeri primi
  GraphWiz e newLISP
  Programming with Bits and Bytes
  Balanced Ternary
  Liste originali di un prodotto cartesiano
  Palindromo più vicino divisibile per N
  Andata e ritorno di una barca
  Creazione di acronimi
  La costante dei primi
  Numeri con pi greco ed e
  Funzioni con gli stessi caratteri
  Ordinamento di parole (numero di caratteri unici)
  Solve 3^x + 9^x = 27^x
  Reciproci dei numeri primi
  Somma dei numeri interi contenuti in una stringa
  All together now
  Breve introduzione ai numeri p-adici
  Iterazione di una funzione e cicli
  Somma e prodotto di due numeri
  Curiosità matematiche
  Numeri BIU
  Palline nelle scatole
  Quadrati antimagici
  Parole a X
  Divisori propri massimi
  Somma dei numeri dispari
  Lista delle funzioni utente
  Massimizzazione di funzioni con vincoli
  Primi troncabili
  Wrong SAT question
  Stringa diversa da tutte le altre
  a + b = c (1..9) con colori diversi
  Raggruppare gli elementi di una lista
  Una costante che rappresenta i numeri primi
  Pristine program
  Primi Repubblicani
  Numeri di Belfagor
  Numeri primi cattivi  (Naughty primes)
  Numeri primi della Bestia (Beastly primes)
  Numeri interi come somma di 3 numeri palindromi
  Distanze tra numeri interi palindromi
  Primi assoluti
  Costante di Apery
  Funzione Z e numeri coprimi
  The goat problem
  Funzioni e punti fissi (Teorema di Banach)
  Griglia di punti (lattice) e visibilità
  Inserire una stringa in un'altra stringa
  Eliminazione degli spazi extra da una stringa
  Problem 4 of the 2025 International Mathematical Olympiad
  Primi di Hilbert
  Effetto numero convergente
  Intervallo di intervalli
  Valori massimi e minimi da interi concatenati
  Sequenza Iccanobif
  Divisione e resto

NOTE LIBERE 32
==============
  Somma dei numeri che non dividono N
  Numeri divisibili dalla somma e dal prodotto delle loro cifre
  Somma alternata dei numeri di una lista
  Print the internal format of the source of a function with line numbers
  Quante partite a scacchi sono possibili?
  Struttura dati Disjoint Set Union (Find-Union)
  Numeri primi su un orologio
  Liste di k primi consecutivi che sommano come i loro inversi
  Somma quadrata dei primi N numeri primi
  La media dei primi K numeri primi
  La funzione "takewhile"
  La costante di Honaker
  Cruciverba matematico
  Alcuni confronti tra elementi di due liste
  Creazione di griglie
  Primi e palindromi
  Numeri con cifre crescenti e decrescenti
  Deviazione standard della somma dei primi K numeri primi
  Persona più vicina
  Cifre uguali dopo trasformazione
  Numeri k-palindromi
  Nave e container
  Rimozione continua e decrescente di K carte da un mazzo con N carte
  Formaggio e topi
  Tre scelte con una moneta
  Creazione di intervalli con numeri di k cifre
  Numeri con numero di cifre pari uguale al numero di cifre dispari
  Numeri con somma delle cifre pari uguale alla somma delle cifre dispari
  Numeri primi in una stringa di cifre
  Numeri con somma delle cifre uguale al numero di divisori
  Numero minimo di operazioni per rendere tutti i numeri uguali a 1
  Chess Bar Evaluation
  La funzione "parse" (Tokenize a string)
  La funzione "history" (Nome della funzione)
  Automa in espansione
  Sequenze della somma/differenza dei numeri con il loro inverso
  Scontornare una matrice
  Algoritmo 196
  Numeri come differenza di un numero e del suo contrario
  Invertire le cifre di un numero integer o big-integer
  Coppie di interi divisibili per un numero k
  Ordinare una lista in base al MCD con un numero k
  Operazioni per rendere due numeri uguali
  Sottostringhe omogenee
  Punti e angoli di visione
  Divisori vicini
  K-esimo divisore di un numero
  Quanti numeri primi possiamo calcolare con newLISP?
  Prodotto di cifre uguale al prodotto tra somma di cifre e radice digitale
  Frequenza delle cifre dei numeri primi
  Una funzione come "map" (semplificata)
  Statistiche di un campione di interi con le occorrenze degli interi
  Numeri confusi
  Trovare valori e indici degli elementi di una lista diversi da un valore k
  Permutazioni con primi negli indici primi e non-primi negli indici non-primi
  Matrice delle distanze
  Contare le cifre dei numeri in un intervallo
  Numeri espressi come somma di numeri consecutivi
  Punto in movimento in un piano cartesiano
  Numeri con cifre ripetute, numeri con cifre diverse e numeri con cifre uguali
  Minima Repunit divisibile da k
  Numeri da una lista di cifre minori di N
  Dividere una lista binaria in tre parti uguali
  Lancio di uova dai piani di un palazzo
  Somma degli elementi adiacenti in una lista
  Caratteri mancanti in una stringa
  A + B = palindromo
  Processare una stringa in base a particolari caratteri
  Srotolare e arrotolare il serpente
  Inserire caratteri in una stringa
  Intersezione di due punti in movimento lungo linee rette
  Numeri dispari in riga e numeri pari in riga
  Guardie e ladri in una griglia
  Persone e segreti
  La funzione "reshape" di MATLAB
  Imbottigliare il vino
  Collisioni di punti
  Operazioni cicliche su una sequenza
  Primi p per cui (p+6) è primo e/o (p-6) è primo
  N prigionieri

NOTE LIBERE 33
==============
  RNA in codoni
  Griglia di led
  Liste che tornano uguali a se stesse
  Ricostruzione di numeri mancanti
  Coppie uguali in una lista
  Coppie di interi con somma predefinita
  N numeri che sommano a K
  Lo Stack size di newLISP
  Conversione IPv4 <--> Intero
  Ricostruzione IPv4
  Dividere in tutti i modi una lista o una stringa in K parti
  Sequenza a*b + 1
  Generatore di intervalli IPv4
  Ricerca di una stringa in una matrice di caratteri
  Numero di occorrenze delle sottostringhe di una stringa
  Bitwise AND di un intervallo
  Flag of Palestine
  Numeri ordinali in lettere
  Griglie e sensori (Distanza di Chebyshev)
  Codifica di N numeri
  Tornei con sistema svizzero
  Triangolo con perimetro massimo e area massima
  Il barista solitario
  La sequenza Inventory
  Equazione a^3 + b^3 + c^3 = k
  Numeri primi in base B
  Primi di Paterson
  Primi in base 10 e in altra base
  Numeri primi in una matrice di cifre
  Scheduling di processi
  Cifra maggiore e minore di un numero
  Rebasing a number
  Shift degli elementi di una matrice
  Lista da ordinare con un processo predefinito
  Numeri divisibili dalla somma delle cifre maggiore e minore
  Viaggi in treno
  Moltiplicare i numeri di una sequenza
  Modificare una lista per rendere il suo MCD diverso da 1
  Numeri con somma delle cifre prima
  Numeri con somma delle cifre + numero prima
  "You are not expected to understand this"
  Micro spreadsheet
  Numeri in una matrice che sommano a K
  Numeri come somma di potenze miste
  Subfactorial o derangement
  Ordinare una lista in base agli indici pari e dispari
  Led on/off
  Numeri palindromi in base10 e in base2
  Punteggio di una lista
  Sequenza uguale con tre formule diverse
  Serbatoi comunicanti
  Espansione digitale di un numero generato da una formula (con BC)
  Numero massimo che ha il minor numero di cifre
  Numeri in una matrice di cifre
  Sequenze e buchi delle cifre numeriche
  ILD di un intero
  Lista di coefficienti --> polinomio
  Distanze di visibilità
  Numeri di Schur
  Combinazioni cartesiane di liste
  Velocità di liste e vettori
  Ordinare una lista di coppie in base alla differenza degli elementi
  Ricerca di elementi uguali (valore e indice) in due liste
  Rilevamento dei cicli (Algoritmi di Floyd e Brent)
  Ricerca di un ciclo in una lista di elementi
  Numeri somma di due quadrati (nulli e non nulli)
  Somma più probabile lanciando N dadi
  Eliminare elementi di una lista con una lista di indici
  Generazione di una matrice con un pattern
  Powerset iterativo (maschere binarie)
  Problema con "let" e "letn" annidati
  Sottoinsiemi non sovrapposti che sommano ad un numero
  Moltiplicazione marziana
  Matrice con sequenze da una lista
  Iperesponenziazione (tetrazione)
  Algoritmo di Pollard-Rho
  Probabilità e il numero 'e'
  (N^2 + 1) punti in un quadrato N x N
  Monete e numeri primi
  Somma e differenza alternata dei numeri di una lista

NOTE LIBERE 34
==============
  Somme e differenze alternate del powerset di una lista
  Segni alternati nelle liste di numeri
  Monete e banconote Euro
  Modi di ottenere N moltiplicando K numeri
  Alberi trie
  Funzione inversa di una funzione razionale lineare
  i^i
  Spostamenti di 3 punti lungo la retta numerica
  Rettangoli che coprono esattamente un'area rettangolare
  Palindromi che sommati/moltiplicati generano palindromi
  Elementi con determinate frequenze
  Divisione solo con addizioni
  Fibonattoriale
  (a! * b!) / c! = 1
  Ricerca delle componenti connesse in un grafo
  Isole nelle matrici binarie
  Quadrato di lato uguale a N ripetuto N volte
  49 monete d'oro
  Diagonalizzare una lista in una matrice
  Numeri BCD
  Legge di Weber-Fechner
  Matrici binarie random e indicizzazione lineare
  The first, the last, and everything between
  Ordinare un set con differenza costante tra i numeri adiacenti
  Numeri divisibili/non-divisibili dal numero di fattori distinti
  Massimo numero di elementi per sequenze sum-free
  Sequenza di parole che genera palindromi
  Prodotti di cifre divisibili per 10
  Complemento di un numero intero
  Matrioske 3D
  Risolutore di rapporti
  Distanza di Hamming
  Hamming Ball
  Panchine e lampioni
  Allungamento di una stringa
  Pagine di un libro
  Massime occorrenze dei numeri nelle tavole pitagoriche
  Lista di tutti i colori RGB (esadecimale)
  Sequenza dei numeri k tali che 2^k non supera l'n-esimo primo
  Numero di 0 nella rappresentazione binaria dell'n-esimo numero primo
  Quanti pesci nel lago?
  Numeri non-square, non-cube, squarefree e cubefree
  Somma massima di elementi non consecutivi
  Il numero 37
  Eliminazione di una sequenza
  Lavori in parallelo
  Conversione ore, minuti, secondi
  Vincere con meno punti
  Funzione XAND
  Stampa dell'N-esima riga di una funzione
  Hacker logo (Glider)
  Liste con la stessa struttura
  Massima differenza tra coppie di elementi adiacenti
  John D. Cook's exponential sums
  Il Colpo di Venere
  Sempre lo stesso numero
  Piramide di bicchieri
  Velocità media
  Spinta di Archimede
  Quadrati unitari in caduta libera
  Parsing di quaternioni
  Modo idiomatico di fare replacement con regex
  Il gioco dei tubi di cifre
  Il dado a 6 facce
  Dado truccato
  Corsa campestre
  Processo di contaminazione
  Trasformare una funzione non-distruttiva in distruttiva
  Matrici riflesse
  Rotazioni di matrici
  Il giudice della città
  Sequenza di Brougnard
  Sequenza multipla
  Self Numbers (Numeri Colombiani)
  Somma dei quadrati/cubi delle cifre
  Somma dei fattori primi di (primo + reverse(primo))
  Doppio fattoriale unico
  Primi di Carol
  Numeri uguali alla somma dei divisori propri non primi
  Pentagramma Magico

NOTE LIBERE 35
==============
  Massima differenza tra elementi successivi ordinati
  e^(PI*sqrt(163))
  Sequenze di interi concatenati
  Numero di zeri nei numeri da 1 a 111...1 (n + 1 cifre)
  Palprimo1*Palprimo2 = Palindromo
  Persistenza dei numeri primi
  Gosper's Hack
  N-esimo numero con lo stesso numero di bit
  La funzione "doz" o "monus"
  Alternanza tra due o tre valori
  Prime potenze di 2 minore e maggiore di un intero
  Cocktail sort
  Verificare le ottimizzazioni
  Numeri naturali senza zeri
  Radice quadrata intera di un intero
  Ordinamento di interi in base al binario riflesso
  Puzzle 1256: Another sequence of primes
  Trimming list
  Numeri composti uguali alla somma dei fattori primi
  Costante di Cahen
  Trasformazione di numeri primi
  Numeri con cifre in successione (+1 o -1)
  Primo + somma delle cifre
  Corda e arco di una circonferenza
  Numeri di Jeff
  Numeri ppn (picture-perfect numbers)
  Somme delle coppie di cifre speculari di un numero
  Coppie di numeri primi complementari
  Palinpoints
  Primi gemelli
  Terzine di primi
  Sequenza "Ulisse" James Joice
  Gelfand's question
  Complessità di un intero (Mahler-Popken)
  Numeri di Friedman
  x% di y%
  Numeri con somma delle cifre primo e divisore
  Numeri printer's errors
  Stringhe "Number-Sum-Char"
  Numeri primi e crivello di Eratostene
  La funzione "sequence" per caratteri
  Estrazione di elementi da una lista con un generatore
  Prese elettriche
  Incontro tra robot in una griglia
  Applicazione multipla di una funzione (nest)
  Visitare punti in una griglia
  Taglio di corde lineari e circolari
  X*Y = reverse(Y)
  Probabilità di superare un esame
  Duello tra pistoleri
  Il cammello e le banane
  Primi strobogrammatici
  Somma delle cifre delle potenze di un numero
  Conteggio di detenuti
  Primi bilanciati
  Film a diverse velocità
  Question on $idx
  Numeri zigzag di Eulero
  Primo elemento ripetuto
  Primo elemento non ripetuto
  a^b * c^d * ... = ... * x^y * z^w
  Slap sort
  Il gioco della catena di parole (Word chain game)
  Il problema delle biglie di Lewis Carrol
  Hash-map dinamiche
  k-esimo elemento ripetuto
  Semplificazione errata di frazioni
  Somma minima della differenza assoluta tra coppie di due liste
  Numeri maggiori/minori con lo stesso numero di 1 e 0 in binario
  Costante 2.648102...
  Solitario bulgaro
  Divisione di un terreno in lotti quadrati
  Aule e lezioni
  Riempimento di liste con valori vuoti
  L'anno X ha avuto la maggiore quantità di pioggia dall'anno Y
  Ricerca di minimo e massimo in sottoliste
  Da 1 a 99
  Set Cover Problem - Problema della copertura di un insieme
  Analisi di sequenze Testa o Croce
  Spezzare un bastone in due o tre parti

NOTE LIBERE 36
==============
  Scatole e monete
  Sondaggi e elezioni
  Contare i punti di una stringa
  Windows years
  Numero più grande
  Corde parallele
  Attacco tra pezzi degli scacchi
  Numeri e cifre casuali
  Indice di correlazione di Pearson
  Indice di correlazione di Spearman
  Sequenze di Sturmian
  La funzione matematica EML
  Lichess Time controls
  Swap letter and digit runs
  Numeri random con blacklist
  Ordinare una lista con distanza assoluta unitaria tra elementi adiacenti
  Somme distinte della fattorizzazione di un intero
  Mediana dalle occorrenze di valori
  The Lost sequence
  Precedente e prossima stringa in ordine lessicografico
  K Empty Slots
  N come somma di 2 e 3
  Lancio di 2 dadi su 3
  Inserimento di N elementi in una lista
  Visita di punti in una griglia
  Punto intero esterno ad una circonferenza
  Problema di Apollonio
  Riempimento simmetrico di una griglia lineare (1xN)
  Liste che differiscono per un elemento
  Coppia di formiche
  Rimozione di pile di monete
  Ordinamento tramite confronto delle cifre dei numeri
  Costruzione di un polinomio dalle sue radici
  Dividere o moltiplicare
  Somma delle cifre di una stringa
  Sequenza Look and Say
  Sequenze conta cifre (Look All and Say)
  Numeri con la cifra x
  L'Aritmetica di Treviso (Problema Signoria di Venezia)
  Coppie con somme uguali con 4 dadi
  Sequenze di bit in una stringa (e ritorno)
  Staffetta 4x100
  Aggiornare la posizione in classifica
  Solitario del re
  Eliminazione di un istogramma
  Piantare alberi
  Posizionamento di rettangoli in una griglia
  Consumo di bottiglie d'acqua
  Misura della quantità di pioggia
  Somma dei debiti
  Fila al semaforo
  Distanza minima tra auto
  Vacanze di gruppo
  Tre per due
  Griglia con tesori da raccogliere
  Percorsi minimi tra due punti (manhattan)
  Sovrapposizione di rettangoli
  Generazione di liste con elementi casuali
  Parcheggio intelligente
  Segmenti e poligoni
  Trucco con le carte
  Lisp 1960 (John McCarthy)
  Cuscinetti a sfera
  Matrici di Hadamard
  Telefono difettoso
  Compressione teorica di file
  Testo scorrevole
  Generazione di pagine html (immagini, testo, tabelle)
  Movimento di un punto in una griglia
  Addizioni e sottrazioni con una lista di interi
  Polinomio caratteristico di una matrice
  Sottostringhe binarie delimitate da 1
  Abbinamenti tra liste diverse (prodotto cartesiano)
  Freccette (Dartboard)
  Numeri Fit
  Lista di Noè
  Somma dei cubi di sezioni di un intero uguali all'intero
  Solve "X +- A = B"
  Somma di un intervallo di una somma di un intervallo
  Sottolista con il maggior numero di 1

NOTE LIBERE 37
==============
  Sottolista più lunga con elementi di un'altra lista
  Modulo/resto tra due frazioni
  Teorema di Dirichlet
  Funzioni alternate
  Bitwise and, or, xor, not per big-integer
  Matematica con le frazioni (rationale.lsp)
  Prodotto dei divisori di un numero
  Numeri primi con Miller-Rabin
  Scomposizione di interi con prodotto massimo
  Indicizzazione mista di liste, vettori e stringhe
  Treni e biglietti
  yass - yet another sudoku solver
  Funzioni locali
  Numeri exponial
  La sequenza tower
  Numeri elevati alla somma e al prodotto delle cifre
  Prodotto uguali delle cifre pari e delle cifre dispari di un numero
  Somma di fattoriali
  Calcolo di punteggi
  Lunghezze di sottostringhe
  Primi con cifre ripetute
  Funzioni booleane con 0 e 1
  Funzione booleane con due ingressi
  Mappe di Karnaugh (Quine-McCluskey)
  Catene non vuote
  Barcode EAN-8
  Norma di Frobenius
  Numeri di Wostenholme
  Numero armonico minore di N
  Equazione diofantea del tipo a1*x1 + a2*x2 + ... + an*xn = b
  Contare senza una cifra
  Problema della moneta (Numeri di Frobenius)
  Moltiplicazione inversa nelle matrici
  Determinante esatto di una matrice di interi
  Primi della sommatoria dei numeri naturali composti
  Il gioco dell'inversione (Reverse game)
  Numeri con parentesi ben formate
  Biquadratico più vicino
  Numero più vicino
  Alfabeto semi-diagonale
  Seqindignot sequence
  Oggetti con almeno un elemento in comune
  Ricostruzione di una matrice dalle diagonali
  Sequenza minima
  Media della somma delle lunghezze dei numeri binari
  Numeri generati dal lancio ripetuto di un dado
  Ricerca esponenziale
  Sort string
  Ordinamento per frequenza (Frequency Sort)
  "Hello" in ritardo
  Inversioni di elementi
  Ordinamento rigoroso di una matrice
  Ordinare numeri da 1 a N (Ciclyc Sort)
  Bilanciamento parentesi in una espressione
  find-floor e find-ceil
  Coppia con somma massima
  Somma 2 e Somma 3 (sum2 and sum3)
  Disposizione di rettangoli
  Disordinare una lista ordinata
  Persone che si muovono in linea retta
  Collina di altezza massima
  Correttezza di punteggi
  Massimi dell'applicazione di una formula ad una lista
  Stessa combinazione di dadi
  Connessione di punti con ostacolo
  Distanza di Manhattan (Manhattan library)
  Percorsi a L tra due punti
  Numero dei percorsi minimi di Manhattan
  Compressione di un percorso di Manhattan
  Espansione di un percorso di Manhattan
  Lunghezza di un percorso di Manhattan
  Verifica di un percorso Manhattan
  Trasformazione percorso espanso -> direzioni
  Trasformazione direzioni -> percorso espanso
  Direzione finale di un percorso espanso
  Collisione spaziale di percorsi espansi
  Collisione temporale di percorsi espansi
  Collisione edge di percorsi espansi
  Percorso minimo con ostacoli (A*)
  Stampa di un percorso espanso e degli ostacoli

NOTE LIBERE 38
==============
  Distanza minima e massima tra due percorsi
  Generazione casuale di percorsi espansi
  Generazione casuale di percorsi minimi espansi tra due punti
  Even and Odd kinds
  Distanza dei numeri naturali dai numeri primi
  Output = 2 * function
  Sequenze di primi sommati (p + p + 1)
  Ordinamento topologico di un DAG (algoritmo di Kahn)
  Ricerca cicli in un grafo orientato
  Ricerca dei percorsi in un DAG
  Numeri somma di tre cubi (teorema di Legendre)
  Gestione tabelle di dati
  Stringhe conformi a pattern di caratteri
  Rettangolo massimo in una matrice booleana
  Somma X nel lancio di dadi
  Coppie di elementi uguali in una matrice
  Sottoliste con elementi tutti diversi
  Aggiungere 1 ad una lista di cifre
  Abaco giapponese (Soroban)
  Flash calculator
  Sempre 123 (DENEAT)
  Sprite collision
  Punti a distanza fissa lungo una polilinea
  Frequenza dei numeri della sequenza di Recaman
  Sovrapposizione di blocchi/mattoni
  Angolo aureo
  Strategie di scommessa in giochi con probabilità a favore
  Righelli sparsi (Sparse ruler)
  Numeri di picco (Peak numbers)
  Il paradosso di Achille e la tartaruga
  Slot machine
  Prodotti di tutti gli elementi di una lista tranne l'elemento stesso
  Espansione degli 1 in una matrice booleana
  Liste casuali e liste artificiali
  Ricostruzione di una sequenza aritmetica
  Numeri di McNugget
  Stringa binaria da lista di interi
  Sequenze di ricorrenza binarie
  Controesempio della congettura jacobiana
  Numeri in Toki Pona
  Quanto è pari un numero?
  Sequenze di sblocco Android (griglia 3x3)
  Numero e quadrato con la stessa somma delle cifre
  Numero di fattori primi dispari = numero di fattori primi pari
  Substring Sum Set
  Numero di partizioni binarie
  Parole prime
  Partizioni di Goldbach
  Partizioni ordinate di una lista
  Inventare una sequenza
  Operatori di confronto per tempi
  Numeri naturali divisibili
  Nessun vicino uguale
  Sequenza più lunga di numeri consecutivi
  Polka-dot array of natural number
  Parole palindrome in codice Morse
  Lista dei vicini
  Lista di numeri e dei loro opposti
  Legge di gravità per stringhe/matrici
  Amici binari
  Matematica Vedica
  Sequenza N
  Prodotto massimo di concatenazioni
  Somma dei moduli
  Indici di elementi di una lista in un'altra lista
  Partizioni eque
  Famiglie di set (insiemi) laminari
  Funzioni per insiemi (sets)
  Permutazione palindroma
  Numero euleriano
  Problema con le percentuali
  Sovrapposizione di lancette di un orologio
  Galton machine
  Il quadrato 'quasi' magico di Franklin
  Numero additivo e sottrattivo di una lista di interi
  Media dei lanci
  Quante facce?
  Numeri quadrati uguali a numeri cubi
  Somma ripetuta delle cifre di un numero
  Paradosso di Dodgson

NOTE LIBERE 39
==============
  Analisi di lanci di dadi
  Istogramma di intervalli
  Problemi su strutture grafiche numeriche
  Analisi delle funzioni rand e seed
  Catturare il topo
  I salti del canguro
  Eventi statisticamente indipendenti
  Non c'è più nessuno
  Paradosso di Bertrand
  Formiche che passeggiano lungo una linea
  La formica lungo l'elastico
  Boys and girl
  Principio di riflessione (disuguaglianza triangolare)
  Ponte di barche
  Pandigitali raddoppiando numeri
  Attraversamento efficiente di stringhe
  Numero minimo e numero massimo di una lista con elementi qualsiasi
  Numero + triangolare(x) = triangolare(y)
  I lupi e la pecora
  Tre scatole e una chiave
  DWIM
  Quadrati in lattice di punti
  Simulazione del problema di Giuseppe (Josephus)
  Espansioni di rapporti tra interi in frazioni unitarie
  Auto-divisione massima di un numero
  La funzione "round"
  Numeri digit-small
  Cambiare lo stato di alcuni bit per ottenere un quadrato
  Da sequenza binaria a sequenza decimale
  Numeri root-factor-prime
  a(n) = p - n!, where p is the k-th smallest prime > n!
  Capacità idrica di un numero
  Cambio di parità
  Fast -1^N
  Interi positivi dispari e pari scambiati di posto
  Matrici a segni alterni
  Massima potenza di 2 che divide un intero
  The ruler function
  Conteggio di bit dei numeri binari
  Un problema geometrico (5 quadrati)
  Numeri P-smooth (o P-friable)
  Indovinare un numero con cifre tutte diverse
  Prigionieri e cappelli
  Da rettangolo a quadrato
  Indici dei numeri ordinati
  Ordinamento di una lista in base ad un indice
  Moltiplicazione di numeri per il loro annidamento
  Aggiornamento di una classifica
  Percentuale di aumento e sconto
  Primi concatenati
  Bish e Bosh
  Biglie Rosse e Blu
  Il Bianco vince
  Oggetti da estrarre per raggiungere un obiettivo (1)
  Oggetti da estrarre per raggiungere un obiettivo (2)
  Oggetti da estrarre per raggiungere un obiettivo (3)
  Uno strano sacchetto
  Media e probabilità
  Gioco pericoloso
  Le tre buste chiuse
  Punti casuali non adiacenti in una lista circolare
  Il cacciatore
  Matrici binarie casuali con K valori a 1 in ogni riga e in ogni colonna
  +- 1 +- 2 +- 3 +- ... +- N = 0
  Treni che passano
  Numeri in lettere
  Curve su zucche
  Vincere a tennis
  Funzione di Landau
  Generare i numeri binari compresi tra una stringa binaria e il suo inverso
  Sommare N numeri senza usare + o -
  Calzini rossi e blu
  Massima fortuna a Bridge
  Probabilità di vincita a Craps
  Newton aiuta Pepys
  Esattamente il %50
  Parità di punteggio
  Corde e raggio
  Birre al bar
  Il tesoriere del Re

NOTE LIBERE 40
==============
  Cassette di mele
  Il rompicapo logico più difficile
  Chuck-a-luck
  Poker con i dadi
  Messaggio di Arecibo
  Sul bordo del burrone
  Random-walk in una matrice
  Ritorno a casa in N dimensioni
  Attesa per una carta
  Il gioco del Wari (Awari-Oware-Awele-Mancala)
  Numeri che si incontrano
  Zebra puzzle (Soluzione logica)
  Zebra puzzle (Soluzione algoritmo)
  Quadrati il cui inverso è quadrato
  Cubi il cui inverso è cubo
  Snail Sort
  Sequenze brevi
  Borse di stoffa e palline
  Probabilità di incontrarsi in un torneo
  Incontri lungo una circonferenza
  Dadi al casinò
  Dividere una pila di N oggetti
  Coltura di batteri
  Colonia di camaleonti
  Rettangoli con area uguale al perimetro
  Coppia alternata
  Probabilità di sequenze predefinite nel lancio di monete
  Dadi di Sicherman
  Ricerca di sequenze di elementi uguali in una lista
  Numeri powKfree
  Il gioco del Wali
  Shift Sum
  Somma ciclica dei successori
  Concatenazione di sequenze
  Tabula recta
  N compare (N + 1) volte
  Prime embedded in prime
  Numero di rotazioni per comporre un numero
  Cani e gatti lungo una linea e lungo un cerchio
  Quadrati e cubi geometrici
  Affermazioni di verità e falsità
  Interi solitari
  Crittografia a frequenza
  Forward and backward difference
  Selezione booleana
  Sequenze Take/Skip e Skip/Take
  Numero di primi minori o uguali a N
  Memoria dei numeri primi
  Moneta spessa
  Bersaglio colpito
  Divisioni intere di numeri con tutte le cifre
  Problemi storici
  Stesso numero di capelli
  Numeri sferici
  Divisione delle risorse
  Pecora al palo
  21 botti di vino
  Dadi rossi e blu
  Solitario con palline bianche e nere
  Somma di quadrati di numeri consecutivi
  Percentuali in cascata
  Quadrato della somma e unione dei numeri
  Numeri con radice digitale uguale al numero di cifre
  Moltiplicazione e inversione di numeri
  Cubi come somma di numeri dispari consecutivi
  Sempre 22
  Espressione sorprendente
  Punto interno ad un rettangolo
  Sacchetti e palline
  Somma delle cifre dei numeri naturali
  Aritmagoni
  Trovare l'errore
  Piramide di frazioni unitarie
  Area dei triangoli interni ad un rettangolo
  La sequenza Screaming
  Fax number of the beast
  Memorizzare pi greco e la costante di Eulero (costante di Nepero)
  Nessun numero primo
  Sequenze paradossali
  Giorno progressivo dell'anno

NOTE LIBERE 41
==============
  Orari primi
  Galileo e i visitatori
  Allacciarsi le scarpe
  La chiatta e i lingotti d'oro
  N agenti per un lavoro L in tempo T
  Il re e le mogli adultere
  Tipi di dati in newLISP
  Struttura autoreferenziale
  Le tre urne
  Numeri più piccoli con somma cifre N
  Proporzione mista
  Matrice con somma delle righe e delle colonne non negative
  Anguria che dimagrisce
  Somma N con K numeri casuali
  Numeri autodefiniti
  Il gioco delle due pile di carte
  Il gioco Ruota-Dado
  Mano vincente nel Poker all'italiana
  Il gioco del PIP
  Il più piccolo vince (LUPI)
  Numeri multipli dei fattoriali
  Numeri di Kempner
  Numeri multipli dei fibonacci
  Dadi super-esplosivi
  Lampadine in cerchio
  Scommessa equa
  Valore atteso dei numeri casuali [0,1]
  Probabilità di intersezioni di intervalli
  Riduzione di iscritti
  Urne magnetiche
  Soldati in battaglia
  Biliardo tris
  Numeri casuali diversi (Floyd)
  Configurazione di monete
  Rane saltellanti
  Indovinare il maggiore di tre numeri
  Catena spezzata
  Travasi di palline
  Sequenza di lettere
  Cerchi a contatto che ruotano
  Sequenza 0-additiva
  Coppie di numeri che sommano ad uno stesso numero
  Divisione della posta
  Il cavallo pigro

PROBLEMI SUI DADI
=================
  Problemi 1,..,80

APPENDICI
=========
  The fifteen ideas characterizing LISP
  Lista delle funzioni newLISP
  Sul linguaggio newLISP - FAQ (Lutz Mueller)
  newLISP in 21 minuti (John W. Small)
  newLISP per programmatori (Dmitry Chernyak)
  notepad++ bundle
  Visual Studio Code e newLISP
  Debugger
  newLISPdoc - Il programma per la documentazione newLISP
  Compilare i sorgenti di newLISP
  Ricorsione e ottimizzazione della chiamata di coda (Tail Call Optimization)
  F-expression - FEXPR
  newLISP - Lisp per tutti (Krzysztof Kliś)
  Ricorsione avanzata in newLISP (Krzysztof Kliś)
  A Look at newLISP (Alexandru Lazar)
  Differenze tra newLISP, Scheme e Common LISP (Lutz Mueller)
  Chiusure, contesti e funzioni con stato (Lutz Mueller)
  Creazione di funzioni con ambito lessicale in newLISP (Lutz Mueller)
  "The Y of Why" in newLISP (Lutz Mueller)
  Valutazione delle espressioni, Indicizzazione Implicita, Contesti e Funtori di Default (Lutz Mueller)
  Gestione Automatica della Memoria in newLISP (Lutz Mueller)
  Benchmarking newLISP
  Frasi sulla Programmazione e sul Linguaggio Lisp
  Prefissi del Sistema Internazionale di unità di misura
  Alfabeto greco
  Colori HTML
  Codici nazionali (ISO 3166)
  Codici ASCII
  ASCII Punctuation marks
  C/C++ Datatype
  Solarized Color Scheme
  Regole di Internet
  Criteri di divisibilità (2..12)
  Considerazioni lungo il tragitto

BIBLIOGRAFIA/WEB
================

YO LIBRARY
==========
"yo.zip" Libreria per matematica ricreativa e problem solving (425 funzioni)

DOCUMENTAZIONE EXTRA
====================
  A) Introduction to newLISP (by Cormullion)
  B) Code Patterns (by Lutz Mueller)
  C) The Little newLISPER
  D) Kazimir-Blog (by Kazimir Majorinc)

==========================================================================

LICENSE

"MIT No Attribution" (MIT-0)

Copyright (c) 2019-2026 Massimo Corinaldesi aka cameyo

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.

============================================================================

============================================================================

