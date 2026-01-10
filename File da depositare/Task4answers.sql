/*
Nota bene: tutte le query di risposta sono incasellate dentro i commenti, altrimenti non sarei potuto andare avanti con le successive
quindi per verificarne l'efficacia e il funzionamento basta svincolarle


select categoryid, count(*) as occorrenze
from category
group by categoryid
having count(*)>1

 la query resituisce solo i nomi delle colonne perché dovrebbe mostrare solo gli id che compaiono più di una volta,
 ma non ci sono id che compaiono più di una volta, quindi il vincolo di PK funziona.
 Eventualmente si può provare con la query esposta in commento che, priva dell'having, si limita a fare il conteggio delle occorrenze.
SELECT categoryid, COUNT(*) AS occorrenze
FROM category
GROUP BY categoryid */ 

/*select productid, count(*) as occorrenze
from product
group by productid
having count(*) -- la query rappresenta l'univocità delle occorrenze*/

/*select regionid, count(*) as occorrenze 
from region
group by regionid
having count(*)
la query rappresenta l'univocità delle occorrenze*/

/*select salesid, count(*) as occorrenze
from sales
group by salesid
having count(*) -- sinceramente di questa non capisco perché salesid parta da 21*/ 


/* 2)	Esporre l’elenco delle transazioni indicando nel result set il codice documento, la data, il nome del prodotto,
 la categoria del prodotto, il nome dello stato, il nome della regione di vendita e
 un campo booleano valorizzato in base alla condizione che siano passati più di 180 giorni dalla data vendita o meno (>180 -> True, <= 180 -> False)
SELECT 
    s.salesid AS codice_documento,
    s.orderdate AS data_vendita,
    p.name AS nome_prodotto,
    c.name AS categoria_prodotto,
    r.stname AS nome_stato,
    r.regname AS nome_regione,
    CASE 
        WHEN DATEDIFF(CURDATE(), s.orderdate) > 180 THEN 'TRUE'
        ELSE 'FALSE'
    END AS passati_180_giorni
FROM sales AS s
JOIN product AS p ON s.productkey = p.productid
JOIN category AS c ON p.categoryid = c.categoryid
JOIN region AS r ON s.regionid = r.regionid; */

/* 3)	Esporre l’elenco dei prodotti che hanno venduto, in totale, una quantità maggiore
 della media delle vendite realizzate nell’ultimo anno censito.
 (ogni valore della condizione deve risultare da una query e non deve essere inserito a mano).
 Nel result set devono comparire solo il codice prodotto e il totale venduto.
 

SELECT 
    s.productkey AS codice_prodotto,
    SUM(s.orderquantity) AS totale_venduto
FROM sales AS s
WHERE s.orderdate BETWEEN DATE_SUB((SELECT MAX(orderdate) FROM sales), INTERVAL 1 YEAR)
                      AND (SELECT MAX(orderdate) FROM sales)
GROUP BY s.productkey
HAVING SUM(s.orderquantity) > (
    SELECT AVG(totale_per_prodotto) 
    FROM (
        SELECT SUM(orderquantity) AS totale_per_prodotto
        FROM sales
        WHERE orderdate BETWEEN DATE_SUB((SELECT MAX(orderdate) FROM sales), INTERVAL 1 YEAR)
                            AND (SELECT MAX(orderdate) FROM sales)
        GROUP BY productkey
    ) AS sub
);
La sottoquery utilizzata è del tipo autonoma multivalore o correlata che restituisce un risultato non dissimile da una tabella a colonna singola*/


/*4)	Esporre l’elenco dei soli prodotti venduti e per ognuno di questi il fatturato totale per anno.

SELECT 
    p.productid AS codice_prodotto,
    p.name AS nome_prodotto,
    YEAR(s.orderdate) AS anno,
    SUM(s.salesamount) AS fatturato_totale
FROM sales AS s
JOIN product AS p ON s.productkey = p.productid
GROUP BY p.productid, p.name, YEAR(s.orderdate)
ORDER BY p.productid, anno;
*/

/*5)	Esporre il fatturato totale per stato per anno. Ordina il risultato per data e per fatturato decrescente
SELECT 
    r.stname AS stato,
    YEAR(s.orderdate) AS anno,
    SUM(s.salesamount) AS fatturato_totale
FROM sales AS s
JOIN region AS r ON s.regionid = r.regionid
GROUP BY r.stname, YEAR(s.orderdate)
ORDER BY anno ASC, fatturato_totale DESC;*/


/* 6)	Rispondere alla seguente domanda: qual è la categoria di articoli maggiormente richiesta dal mercato?
SELECT 
    r.stname AS stato,
    r.regname AS continente,
    YEAR(s.orderdate) AS anno,
    SUM(s.salesamount) AS fatturato_totale
FROM sales AS s
JOIN region AS r ON s.regionid = r.regionid
GROUP BY r.stname, r.regname, YEAR(s.orderdate)
ORDER BY anno ASC, fatturato_totale DESC;*/

/*7)	Rispondere alla seguente domanda: quali sono i prodotti invenduti? Proponi due approcci risolutivi differenti.
Approccio con left join tra product e sales

SELECT p.productid AS codice_prodotto,
       p.name AS nome_prodotto
FROM product AS p
LEFT JOIN sales AS s ON p.productid = s.productkey
WHERE s.productkey IS NULL;

Approccio con subquery autonoma multivalore
SELECT productid AS codice_prodotto,
       name AS nome_prodotto
FROM product
WHERE productid NOT IN (
    SELECT DISTINCT productkey
    FROM sales
);*/
/*8)	Creare una vista sui prodotti in modo tale da esporre una “versione denormalizzata” delle informazioni utili (codice prodotto, nome prodotto, nome categoria
CREATE VIEW prodotti_denormalizzati AS
SELECT 
    p.productid AS codice_prodotto,
    p.name AS nome_prodotto,
    c.name AS nome_categoria
FROM product AS p
JOIN category AS c ON p.categoryid = c.categoryid;*/

/*9)	Creare una vista per le informazioni geografiche
CREATE VIEW info_geografiche AS
SELECT 
    regionid,
    stname AS codice_stato,
    regname AS nome_regione
FROM region;*/




