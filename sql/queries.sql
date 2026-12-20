-- IST 270 Final Project — Part 2
-- Student: YOUR NAME
-- See docs/QUESTIONS.md. For each answer include the question,
-- your SQL, and a brief explanation of its business value.
-- Question 15 must end with ROLLBACK.

1. List all showtimes for Dune: Part Two on December 5, 2026, ordered by start time.
SELECT
    s.showtime_id,
    m.title,
    s.show_date,
    s.start_time,
    a.auditorium_name,
    l.location_name,
    s.ticket_price
FROM showtimes s
JOIN movies m
    ON s.movie_id = m.movie_id
JOIN auditoriums a
    ON s.auditorium_id = a.auditorium_id
JOIN locations l
    ON a.location_id = l.location_id
WHERE m.title = 'Dune: Part Two'
    AND s.show_date = '2026-12-05'
ORDER BY s.start_time ASC;
466	"Dune: Part Two"	"2026-12-05"	"10:00:00"	"Screen 4"	"Starlight Bloomington"	8.00
463	"Dune: Part Two"	"2026-12-05"	"10:00:00"	"Screen 3"	"Starlight Bloomington"	8.00
433	"Dune: Part Two"	"2026-12-05"	"10:00:00"	"Screen 1"	"Starlight Fort Wayne"	8.00
436	"Dune: Part Two"	"2026-12-05"	"10:00:00"	"Screen 2"	"Starlight Fort Wayne"	8.00
439	"Dune: Part Two"	"2026-12-05"	"10:00:00"	"Screen 3"	"Starlight Fort Wayne"	8.00
442	"Dune: Part Two"	"2026-12-05"	"10:00:00"	"Screen 4"	"Starlight Fort Wayne"	8.00
445	"Dune: Part Two"	"2026-12-05"	"10:00:00"	"Screen 1"	"Starlight Indianapolis"	8.00
448	"Dune: Part Two"	"2026-12-05"	"10:00:00"	"Screen 2"	"Starlight Indianapolis"	8.00
451	"Dune: Part Two"	"2026-12-05"	"10:00:00"	"Screen 3"	"Starlight Indianapolis"	8.00
454	"Dune: Part Two"	"2026-12-05"	"10:00:00"	"Screen 4"	"Starlight Indianapolis"	8.00
457	"Dune: Part Two"	"2026-12-05"	"10:00:00"	"Screen 1"	"Starlight Bloomington"	8.00
460	"Dune: Part Two"	"2026-12-05"	"10:00:00"	"Screen 2"	"Starlight Bloomington"	8.00
437	"Dune: Part Two"	"2026-12-05"	"14:00:00"	"Screen 2"	"Starlight Fort Wayne"	12.00
435	"Dune: Part Two"	"2026-12-05"	"18:00:00"	"Screen 1"	"Starlight Fort Wayne"	12.00

2. Show daily ticket revenue for December 2026, ordered by show date. Revenue is attributed to the show date, not the purchase timestamp.
SELECT
    s.show_date,
    COALESCE(SUM(t.price_paid), 0) AS daily_revenue
FROM showtimes s
LEFT JOIN tickets t
    ON s.showtime_id = t.showtime_id
WHERE s.show_date >= '2026-12-01'
    AND s.show_date < '2027-01-01'
GROUP BY s.show_date
ORDER BY s.show_date ASC;
"2026-12-01"	15680.00
"2026-12-02"	14944.00
"2026-12-03"	15008.00
"2026-12-04"	15520.00
"2026-12-05"	15648.00
"2026-12-06"	15680.00
"2026-12-07"	14944.00
"2026-12-08"	15008.00
"2026-12-09"	15520.00
"2026-12-10"	15648.00
"2026-12-11"	15680.00
"2026-12-12"	14944.00
"2026-12-13"	15008.00
"2026-12-14"	15520.00
"2026-12-15"	15648.00
"2026-12-16"	15680.00
"2026-12-17"	14944.00
"2026-12-18"	15008.00
"2026-12-19"	15520.00
"2026-12-20"	15648.00
"2026-12-21"	15680.00
"2026-12-22"	14944.00
"2026-12-23"	15008.00
"2026-12-24"	15520.00
"2026-12-25"	15648.00
"2026-12-26"	15680.00
"2026-12-27"	14944.00
"2026-12-28"	15008.00
"2026-12-29"	15520.00
"2026-12-30"	15648.00
"2026-12-31"	15680.00


3. Show the three most attended showtimes by tickets sold. Include movie titles and use showtime_id to break ties.
SELECT
    s.showtime_id,
    m.title,
    s.show_date,
    s.start_time,
    COUNT(t.ticket_id) AS tickets_sold
FROM showtimes s
JOIN movies m
    ON s.movie_id = m.movie_id
LEFT JOIN tickets t
    ON s.showtime_id = t.showtime_id
GROUP BY
    s.showtime_id,
    m.title,
    s.show_date,
    s.start_time
ORDER BY
    tickets_sold DESC,
    s.showtime_id ASC
LIMIT 3;
4	"The Wild Robot"	"2026-11-23"	"10:00:00"	80
9	"Interstellar"	"2026-11-23"	"18:00:00"	80
14	"Arrival"	"2026-11-23"	"14:00:00"	80

4.List movies with total ticket revenue above $20.
SELECT
    m.movie_id,
    m.title,
    SUM(t.price_paid) AS total_revenue
FROM movies m
JOIN showtimes s
    ON m.movie_id = s.movie_id
JOIN tickets t
    ON s.showtime_id = t.showtime_id
GROUP BY
    m.movie_id,
    m.title
HAVING SUM(t.price_paid) > 20
ORDER BY total_revenue DESC;
13	"Hidden Figures"	47520.00
15	"Spider-Man: Into the Spider-Verse"	45760.00
8	"Knives Out"	45728.00
3	"The Wild Robot"	45728.00
1	"Dune: Part Two"	44000.00
5	"Moana 2"	43712.00
10	"Toy Story"	43712.00
14	"The Martian"	43520.00
2	"Inside Out 2"	43008.00
12	"Jurassic Park"	42688.00
7	"Arrival"	42048.00
11	"The Princess Bride"	39712.00
9	"The Incredibles"	39680.00
4	"Wicked"	39680.00
6	"Interstellar"	38432.00


5. List customers whose total ticket spending is above the average total ticket spending of customers who have purchased at least one ticket. Exclude guest tickets from that average.
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(t.price_paid) AS total_spending
FROM customers c
JOIN tickets t
    ON c.customer_id = t.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING SUM(t.price_paid) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT
            customer_id,
            SUM(price_paid) AS customer_total
        FROM tickets
        WHERE customer_id IS NOT NULL
        GROUP BY customer_id
    ) AS customer_spending
)
ORDER BY total_spending DESC;
682	"Jordan"	"Davis"	268.00
410	"Alex"	"Johnson"	268.00
111	"Avery"	"Smith"	268.00
107	"Cameron"	"Johnson"	268.00
203	"Taylor"	"Johnson"	268.00
887	"Cameron"	"Davis"	268.00
86	"Riley"	"Davis"	268.00
920	"Alex"	"Smith"	268.00
806	"Riley"	"Johnson"	268.00
911	"Avery"	"Smith"	268.00
103	"Taylor"	"Johnson"	268.00
110	"Alex"	"Johnson"	268.00
711	"Avery"	"Smith"	268.00
891	"Avery"	"Martin"	268.00
101	"Avery"	"Johnson"	268.00
108	"Jamie"	"Johnson"	268.00
615	"Casey"	"Smith"	268.00
689	"Parker"	"Davis"	268.00
401	"Avery"	"Johnson"	268.00
601	"Avery"	"Johnson"	268.00
100	"Alex"	"Martin"	268.00
610	"Alex"	"Johnson"	268.00
716	"Riley"	"Smith"	268.00
897	"Cameron"	"Martin"	268.00
85	"Casey"	"Davis"	268.00
720	"Alex"	"Smith"	268.00
807	"Cameron"	"Johnson"	268.00
681	"Avery"	"Davis"	268.00
211	"Avery"	"Smith"	268.00
604	"Morgan"	"Johnson"	268.00
901	"Avery"	"Johnson"	268.00
96	"Riley"	"Martin"	268.00
206	"Riley"	"Johnson"	268.00
915	"Casey"	"Smith"	268.00
694	"Morgan"	"Martin"	268.00
902	"Jordan"	"Johnson"	268.00
109	"Parker"	"Johnson"	268.00
207	"Cameron"	"Johnson"	268.00
403	"Taylor"	"Johnson"	268.00
899	"Parker"	"Martin"	268.00
805	"Casey"	"Johnson"	268.00
407	"Cameron"	"Johnson"	268.00
708	"Jamie"	"Johnson"	268.00
707	"Cameron"	"Johnson"	268.00
690	"Alex"	"Davis"	268.00
683	"Taylor"	"Davis"	268.00
912	"Jordan"	"Smith"	268.00
608	"Jamie"	"Johnson"	268.00
602	"Jordan"	"Johnson"	268.00
691	"Avery"	"Martin"	268.00
697	"Cameron"	"Martin"	268.00
209	"Parker"	"Johnson"	268.00
104	"Morgan"	"Johnson"	268.00
889	"Parker"	"Davis"	268.00
804	"Morgan"	"Johnson"	268.00
907	"Cameron"	"Johnson"	268.00
888	"Jamie"	"Davis"	268.00
91	"Avery"	"Martin"	268.00
603	"Taylor"	"Johnson"	268.00
120	"Alex"	"Smith"	268.00
802	"Jordan"	"Johnson"	268.00
815	"Casey"	"Smith"	268.00
99	"Parker"	"Martin"	268.00
90	"Alex"	"Davis"	268.00
904	"Morgan"	"Johnson"	268.00
881	"Avery"	"Davis"	268.00
808	"Jamie"	"Johnson"	268.00
208	"Jamie"	"Johnson"	268.00
94	"Morgan"	"Martin"	268.00
685	"Casey"	"Davis"	268.00
606	"Riley"	"Johnson"	268.00
411	"Avery"	"Smith"	268.00
406	"Riley"	"Johnson"	268.00
404	"Morgan"	"Johnson"	268.00
614	"Morgan"	"Smith"	268.00
83	"Taylor"	"Davis"	268.00
616	"Riley"	"Smith"	268.00
695	"Casey"	"Martin"	268.00
116	"Riley"	"Smith"	268.00
801	"Avery"	"Johnson"	268.00
700	"Alex"	"Martin"	268.00
882	"Jordan"	"Davis"	268.00
698	"Jamie"	"Martin"	268.00
115	"Casey"	"Smith"	268.00
414	"Morgan"	"Smith"	268.00
688	"Jamie"	"Davis"	268.00
214	"Morgan"	"Smith"	268.00
803	"Taylor"	"Johnson"	268.00
215	"Casey"	"Smith"	268.00
896	"Riley"	"Martin"	268.00
717	"Cameron"	"Smith"	268.00
709	"Parker"	"Johnson"	268.00
886	"Riley"	"Davis"	268.00
210	"Alex"	"Johnson"	268.00
810	"Alex"	"Johnson"	268.00
710	"Alex"	"Johnson"	268.00
405	"Casey"	"Johnson"	268.00
408	"Jamie"	"Johnson"	268.00
611	"Avery"	"Smith"	268.00
702	"Jordan"	"Johnson"	268.00
883	"Taylor"	"Davis"	268.00
713	"Taylor"	"Smith"	268.00
900	"Alex"	"Martin"	268.00
903	"Taylor"	"Johnson"	268.00
714	"Morgan"	"Smith"	268.00
712	"Jordan"	"Smith"	268.00
894	"Morgan"	"Martin"	268.00
909	"Parker"	"Johnson"	268.00
112	"Jordan"	"Smith"	268.00
699	"Parker"	"Martin"	268.00
686	"Riley"	"Davis"	268.00
415	"Casey"	"Smith"	268.00
701	"Avery"	"Johnson"	268.00
89	"Parker"	"Davis"	268.00
88	"Jamie"	"Davis"	268.00
609	"Parker"	"Johnson"	268.00
811	"Avery"	"Smith"	268.00
884	"Morgan"	"Davis"	268.00
416	"Riley"	"Smith"	268.00
113	"Taylor"	"Smith"	268.00
885	"Casey"	"Davis"	268.00
97	"Cameron"	"Martin"	268.00
82	"Jordan"	"Davis"	268.00
816	"Riley"	"Smith"	268.00
687	"Cameron"	"Davis"	268.00
703	"Taylor"	"Johnson"	268.00
95	"Casey"	"Martin"	268.00
202	"Jordan"	"Johnson"	268.00
409	"Parker"	"Johnson"	268.00
605	"Casey"	"Johnson"	268.00
910	"Alex"	"Johnson"	268.00
715	"Casey"	"Smith"	268.00
809	"Parker"	"Johnson"	268.00
908	"Jamie"	"Johnson"	268.00
684	"Morgan"	"Davis"	268.00
205	"Casey"	"Johnson"	268.00
81	"Avery"	"Davis"	268.00
895	"Casey"	"Martin"	268.00
102	"Jordan"	"Johnson"	268.00
917	"Cameron"	"Smith"	268.00
402	"Jordan"	"Johnson"	268.00
704	"Morgan"	"Johnson"	268.00
87	"Cameron"	"Davis"	268.00
916	"Riley"	"Smith"	268.00
814	"Morgan"	"Smith"	268.00
114	"Morgan"	"Smith"	268.00
98	"Jamie"	"Martin"	268.00
204	"Morgan"	"Johnson"	268.00
607	"Cameron"	"Johnson"	268.00
216	"Riley"	"Smith"	268.00
696	"Riley"	"Martin"	268.00
890	"Alex"	"Davis"	268.00
117	"Cameron"	"Smith"	268.00
914	"Morgan"	"Smith"	268.00
84	"Morgan"	"Davis"	268.00
913	"Taylor"	"Smith"	268.00
898	"Jamie"	"Martin"	268.00
201	"Avery"	"Johnson"	268.00
512	"Jordan"	"Smith"	264.00
307	"Cameron"	"Johnson"	264.00
313	"Taylor"	"Smith"	264.00
3	"Taylor"	"Johnson"	264.00
504	"Morgan"	"Johnson"	264.00
281	"Avery"	"Davis"	264.00
312	"Jordan"	"Smith"	264.00
283	"Taylor"	"Davis"	264.00
498	"Jamie"	"Martin"	264.00
520	"Alex"	"Smith"	264.00
489	"Parker"	"Davis"	264.00
317	"Cameron"	"Smith"	264.00
304	"Morgan"	"Johnson"	264.00
509	"Parker"	"Johnson"	264.00
5	"Casey"	"Johnson"	264.00
490	"Alex"	"Davis"	264.00
11	"Avery"	"Smith"	264.00
309	"Parker"	"Johnson"	264.00
511	"Avery"	"Smith"	264.00
308	"Jamie"	"Johnson"	264.00
285	"Casey"	"Davis"	264.00
16	"Riley"	"Smith"	264.00
516	"Riley"	"Smith"	264.00
314	"Morgan"	"Smith"	264.00
282	"Jordan"	"Davis"	264.00
515	"Casey"	"Smith"	264.00
302	"Jordan"	"Johnson"	264.00
297	"Cameron"	"Martin"	264.00
284	"Morgan"	"Davis"	264.00
10	"Alex"	"Johnson"	264.00
4	"Morgan"	"Johnson"	264.00
286	"Riley"	"Davis"	264.00
513	"Taylor"	"Smith"	264.00
315	"Casey"	"Smith"	264.00
287	"Cameron"	"Davis"	264.00
486	"Riley"	"Davis"	264.00
290	"Alex"	"Davis"	264.00
320	"Alex"	"Smith"	264.00
303	"Taylor"	"Johnson"	264.00
294	"Morgan"	"Martin"	264.00
14	"Morgan"	"Smith"	264.00
517	"Cameron"	"Smith"	264.00
501	"Avery"	"Johnson"	264.00
295	"Casey"	"Martin"	264.00
497	"Cameron"	"Martin"	264.00
310	"Alex"	"Johnson"	264.00
1	"Avery"	"Johnson"	264.00
484	"Morgan"	"Davis"	264.00
481	"Avery"	"Davis"	264.00
491	"Avery"	"Martin"	264.00
503	"Taylor"	"Johnson"	264.00
289	"Parker"	"Davis"	264.00
311	"Avery"	"Smith"	264.00
296	"Riley"	"Martin"	264.00
15	"Casey"	"Smith"	264.00
483	"Taylor"	"Davis"	264.00
507	"Cameron"	"Johnson"	264.00
8	"Jamie"	"Johnson"	264.00
485	"Casey"	"Davis"	264.00
2	"Jordan"	"Johnson"	264.00
499	"Parker"	"Martin"	264.00
487	"Cameron"	"Davis"	264.00
508	"Jamie"	"Johnson"	264.00
299	"Parker"	"Martin"	264.00
301	"Avery"	"Johnson"	264.00
6	"Riley"	"Johnson"	264.00
494	"Morgan"	"Martin"	264.00
298	"Jamie"	"Martin"	264.00
288	"Jamie"	"Davis"	264.00
7	"Cameron"	"Johnson"	264.00
500	"Alex"	"Martin"	264.00
495	"Casey"	"Martin"	264.00
482	"Jordan"	"Davis"	264.00
502	"Jordan"	"Johnson"	264.00
510	"Alex"	"Johnson"	264.00
9	"Parker"	"Johnson"	264.00
514	"Morgan"	"Smith"	264.00
316	"Riley"	"Smith"	264.00
496	"Riley"	"Martin"	264.00
488	"Jamie"	"Davis"	264.00
291	"Avery"	"Martin"	264.00
300	"Alex"	"Martin"	264.00
1494	"Morgan"	"Martin"	256.00
3909	"Parker"	"Johnson"	256.00
4284	"Morgan"	"Davis"	256.00
4007	"Cameron"	"Johnson"	256.00
1307	"Cameron"	"Johnson"	256.00
1883	"Taylor"	"Davis"	256.00
3211	"Avery"	"Smith"	256.00
4816	"Riley"	"Smith"	256.00
1682	"Jordan"	"Davis"	256.00
4711	"Avery"	"Smith"	256.00
3703	"Taylor"	"Johnson"	256.00
1289	"Parker"	"Davis"	256.00
2504	"Morgan"	"Johnson"	256.00
2610	"Alex"	"Johnson"	256.00
1694	"Morgan"	"Martin"	256.00
1614	"Morgan"	"Smith"	256.00
2514	"Morgan"	"Smith"	256.00
1913	"Taylor"	"Smith"	256.00
4099	"Parker"	"Martin"	256.00
2116	"Riley"	"Smith"	256.00
3098	"Jamie"	"Martin"	256.00
4406	"Riley"	"Johnson"	256.00
2296	"Riley"	"Martin"	256.00
1685	"Casey"	"Davis"	256.00
3207	"Cameron"	"Johnson"	256.00
1008	"Jamie"	"Johnson"	256.00
4104	"Morgan"	"Johnson"	256.00
1098	"Jamie"	"Martin"	256.00
4511	"Avery"	"Smith"	256.00
4713	"Taylor"	"Smith"	256.00
1507	"Cameron"	"Johnson"	256.00
4204	"Morgan"	"Johnson"	256.00
1900	"Alex"	"Martin"	256.00
1907	"Cameron"	"Johnson"	256.00
2803	"Taylor"	"Johnson"	256.00
2701	"Avery"	"Johnson"	256.00
3903	"Taylor"	"Johnson"	256.00
1009	"Parker"	"Johnson"	256.00
1816	"Riley"	"Smith"	256.00
3500	"Alex"	"Martin"	256.00
1815	"Casey"	"Smith"	256.00
4912	"Jordan"	"Smith"	256.00
2704	"Morgan"	"Johnson"	256.00
3404	"Morgan"	"Johnson"	256.00
3112	"Jordan"	"Smith"	256.00
2302	"Jordan"	"Johnson"	256.00
4215	"Casey"	"Smith"	256.00
4320	"Alex"	"Smith"	256.00
4302	"Jordan"	"Johnson"	256.00
4494	"Morgan"	"Martin"	256.00
3715	"Casey"	"Smith"	256.00
4411	"Avery"	"Smith"	256.00
2005	"Casey"	"Johnson"	256.00
4900	"Alex"	"Martin"	256.00
2281	"Avery"	"Davis"	256.00
1887	"Cameron"	"Davis"	256.00
2804	"Morgan"	"Johnson"	256.00
3011	"Avery"	"Smith"	256.00
4402	"Jordan"	"Johnson"	256.00
1296	"Riley"	"Martin"	256.00
2087	"Cameron"	"Davis"	256.00
4896	"Riley"	"Martin"	256.00
1808	"Jamie"	"Johnson"	256.00
1120	"Alex"	"Smith"	256.00
2485	"Casey"	"Davis"	256.00
1700	"Alex"	"Martin"	256.00
4712	"Jordan"	"Smith"	256.00
4015	"Casey"	"Smith"	256.00
4490	"Alex"	"Davis"	256.00
1810	"Alex"	"Johnson"	256.00
2685	"Casey"	"Davis"	256.00
4303	"Taylor"	"Johnson"	256.00
2314	"Morgan"	"Smith"	256.00
4894	"Morgan"	"Martin"	256.00
4904	"Morgan"	"Johnson"	256.00
1301	"Avery"	"Johnson"	256.00
4907	"Cameron"	"Johnson"	256.00
3081	"Avery"	"Davis"	256.00
1015	"Casey"	"Smith"	256.00
4100	"Alex"	"Martin"	256.00
1896	"Riley"	"Martin"	256.00
1281	"Avery"	"Davis"	256.00
4909	"Parker"	"Johnson"	256.00
2290	"Alex"	"Davis"	256.00
1115	"Casey"	"Smith"	256.00
4616	"Riley"	"Smith"	256.00
3897	"Cameron"	"Martin"	256.00
3304	"Morgan"	"Johnson"	256.00
4408	"Jamie"	"Johnson"	256.00
2507	"Cameron"	"Johnson"	256.00
2315	"Casey"	"Smith"	256.00
3891	"Avery"	"Martin"	256.00
4720	"Alex"	"Smith"	256.00
2295	"Casey"	"Martin"	256.00
3606	"Riley"	"Johnson"	256.00
2402	"Jordan"	"Johnson"	256.00
2308	"Jamie"	"Johnson"	256.00
2097	"Cameron"	"Martin"	256.00
3215	"Casey"	"Smith"	256.00
4697	"Cameron"	"Martin"	256.00
3904	"Morgan"	"Johnson"	256.00
1809	"Parker"	"Johnson"	256.00
3312	"Jordan"	"Smith"	256.00
4090	"Alex"	"Davis"	256.00
1916	"Riley"	"Smith"	256.00
3609	"Parker"	"Johnson"	256.00
1298	"Jamie"	"Martin"	256.00
1496	"Riley"	"Martin"	256.00
4698	"Jamie"	"Martin"	256.00
2508	"Jamie"	"Johnson"	256.00
3002	"Jordan"	"Johnson"	256.00
3294	"Morgan"	"Martin"	256.00
4089	"Parker"	"Davis"	256.00
1802	"Jordan"	"Johnson"	256.00
2283	"Taylor"	"Davis"	256.00
4914	"Morgan"	"Smith"	256.00
3116	"Riley"	"Smith"	256.00
2103	"Taylor"	"Johnson"	256.00
3687	"Cameron"	"Davis"	256.00
1909	"Parker"	"Johnson"	256.00
2309	"Parker"	"Johnson"	256.00
1515	"Casey"	"Smith"	256.00
1500	"Alex"	"Martin"	256.00
4804	"Morgan"	"Johnson"	256.00
4304	"Morgan"	"Johnson"	256.00
2491	"Avery"	"Martin"	256.00
4316	"Riley"	"Smith"	256.00
3885	"Casey"	"Davis"	256.00
1408	"Jamie"	"Johnson"	256.00
1604	"Morgan"	"Johnson"	256.00
4708	"Jamie"	"Johnson"	256.00
4499	"Parker"	"Martin"	256.00
1485	"Casey"	"Davis"	256.00
4208	"Jamie"	"Johnson"	256.00
2300	"Alex"	"Martin"	256.00
2115	"Casey"	"Smith"	256.00
3601	"Avery"	"Johnson"	256.00
1501	"Avery"	"Johnson"	256.00
3707	"Cameron"	"Johnson"	256.00
3206	"Riley"	"Johnson"	256.00
2291	"Avery"	"Martin"	256.00
4307	"Cameron"	"Johnson"	256.00
4091	"Avery"	"Martin"	256.00
2814	"Morgan"	"Smith"	256.00
2910	"Alex"	"Johnson"	256.00
1201	"Avery"	"Johnson"	256.00
4111	"Avery"	"Smith"	256.00
3005	"Casey"	"Johnson"	256.00
2011	"Avery"	"Smith"	256.00
1291	"Avery"	"Martin"	256.00
1087	"Cameron"	"Davis"	256.00
2001	"Avery"	"Johnson"	256.00
2101	"Avery"	"Johnson"	256.00
2710	"Alex"	"Johnson"	256.00
1117	"Cameron"	"Smith"	256.00
3804	"Morgan"	"Johnson"	256.00
2897	"Cameron"	"Martin"	256.00
1710	"Alex"	"Johnson"	256.00
1081	"Avery"	"Davis"	256.00
1102	"Jordan"	"Johnson"	256.00
2915	"Casey"	"Smith"	256.00
3514	"Morgan"	"Smith"	256.00
1696	"Riley"	"Martin"	256.00
4108	"Jamie"	"Johnson"	256.00
1897	"Cameron"	"Martin"	256.00
3303	"Taylor"	"Johnson"	256.00
1704	"Morgan"	"Johnson"	256.00
2496	"Riley"	"Martin"	256.00
3883	"Taylor"	"Davis"	256.00
1701	"Avery"	"Johnson"	256.00
4209	"Parker"	"Johnson"	256.00
3498	"Jamie"	"Martin"	256.00
4300	"Alex"	"Martin"	256.00
3209	"Parker"	"Johnson"	256.00
3295	"Casey"	"Martin"	256.00
2294	"Morgan"	"Martin"	256.00
4888	"Jamie"	"Davis"	256.00
2717	"Cameron"	"Smith"	256.00
2085	"Casey"	"Davis"	256.00
1109	"Parker"	"Johnson"	256.00
3496	"Riley"	"Martin"	256.00
2516	"Riley"	"Smith"	256.00
2411	"Avery"	"Smith"	256.00
2898	"Jamie"	"Martin"	256.00
2912	"Jordan"	"Smith"	256.00
2317	"Cameron"	"Smith"	256.00
3513	"Taylor"	"Smith"	256.00
2515	"Casey"	"Smith"	256.00
4315	"Casey"	"Smith"	256.00
3015	"Casey"	"Smith"	256.00
2801	"Avery"	"Johnson"	256.00
4889	"Parker"	"Davis"	256.00
4216	"Riley"	"Smith"	256.00
1517	"Cameron"	"Smith"	256.00
2502	"Jordan"	"Johnson"	256.00
4681	"Avery"	"Davis"	256.00
4509	"Parker"	"Johnson"	256.00
2406	"Riley"	"Johnson"	256.00
2888	"Jamie"	"Davis"	256.00
3889	"Parker"	"Davis"	256.00
4608	"Jamie"	"Johnson"	256.00
3003	"Taylor"	"Johnson"	256.00
4496	"Riley"	"Martin"	256.00
3615	"Casey"	"Smith"	256.00
3114	"Morgan"	"Smith"	256.00
3320	"Alex"	"Smith"	256.00
1611	"Avery"	"Smith"	256.00
2503	"Taylor"	"Johnson"	256.00
2004	"Morgan"	"Johnson"	256.00
1511	"Avery"	"Smith"	256.00
3894	"Morgan"	"Martin"	256.00
2483	"Taylor"	"Davis"	256.00
2484	"Morgan"	"Davis"	256.00
1011	"Avery"	"Smith"	256.00
4503	"Taylor"	"Johnson"	256.00
4296	"Riley"	"Martin"	256.00
4609	"Parker"	"Johnson"	256.00
2088	"Jamie"	"Davis"	256.00
2081	"Avery"	"Davis"	256.00
1497	"Cameron"	"Martin"	256.00
1402	"Jordan"	"Johnson"	256.00
3104	"Morgan"	"Johnson"	256.00
4699	"Parker"	"Martin"	256.00
3684	"Morgan"	"Davis"	256.00
4513	"Taylor"	"Smith"	256.00
1002	"Jordan"	"Johnson"	256.00
3316	"Riley"	"Smith"	256.00
3881	"Avery"	"Davis"	256.00
1504	"Morgan"	"Johnson"	256.00
3810	"Alex"	"Johnson"	256.00
2289	"Parker"	"Davis"	256.00
2696	"Riley"	"Martin"	256.00
2895	"Casey"	"Martin"	256.00
3694	"Morgan"	"Martin"	256.00
3115	"Casey"	"Smith"	256.00
2409	"Parker"	"Johnson"	256.00
1116	"Riley"	"Smith"	256.00
2909	"Parker"	"Johnson"	256.00
2282	"Jordan"	"Davis"	256.00
4282	"Jordan"	"Davis"	256.00
3004	"Morgan"	"Johnson"	256.00
3201	"Avery"	"Johnson"	256.00
1103	"Taylor"	"Johnson"	256.00
2885	"Casey"	"Davis"	256.00
1512	"Jordan"	"Smith"	256.00
1207	"Cameron"	"Johnson"	256.00
2882	"Jordan"	"Davis"	256.00
2202	"Jordan"	"Johnson"	256.00
1709	"Parker"	"Johnson"	256.00
4491	"Avery"	"Martin"	256.00
3408	"Jamie"	"Johnson"	256.00
2304	"Morgan"	"Johnson"	256.00
3283	"Taylor"	"Davis"	256.00
3697	"Cameron"	"Martin"	256.00
1898	"Jamie"	"Martin"	256.00
3407	"Cameron"	"Johnson"	256.00
4407	"Cameron"	"Johnson"	256.00
3700	"Alex"	"Martin"	256.00
4884	"Morgan"	"Davis"	256.00
4696	"Riley"	"Martin"	256.00
1606	"Riley"	"Johnson"	256.00
1312	"Jordan"	"Smith"	256.00
2684	"Morgan"	"Davis"	256.00
4298	"Jamie"	"Martin"	256.00
2891	"Avery"	"Martin"	256.00
3301	"Avery"	"Johnson"	256.00
3282	"Jordan"	"Davis"	256.00
2890	"Alex"	"Davis"	256.00
1104	"Morgan"	"Johnson"	256.00
1403	"Taylor"	"Johnson"	256.00
4610	"Alex"	"Johnson"	256.00
2920	"Alex"	"Smith"	256.00
4811	"Avery"	"Smith"	256.00
4206	"Riley"	"Johnson"	256.00
1616	"Riley"	"Smith"	256.00
4885	"Casey"	"Davis"	256.00
4003	"Taylor"	"Johnson"	256.00
2098	"Jamie"	"Martin"	256.00
4903	"Taylor"	"Johnson"	256.00
3289	"Parker"	"Davis"	256.00
2214	"Morgan"	"Smith"	256.00
3603	"Taylor"	"Johnson"	256.00
3101	"Avery"	"Johnson"	256.00
2303	"Taylor"	"Johnson"	256.00
4084	"Morgan"	"Davis"	256.00
2605	"Casey"	"Johnson"	256.00
3808	"Jamie"	"Johnson"	256.00
4101	"Avery"	"Johnson"	256.00
4901	"Avery"	"Johnson"	256.00
4510	"Alex"	"Johnson"	256.00
1411	"Avery"	"Smith"	256.00
1681	"Avery"	"Davis"	256.00
2900	"Alex"	"Martin"	256.00
4515	"Casey"	"Smith"	256.00
3608	"Jamie"	"Johnson"	256.00
2682	"Jordan"	"Davis"	256.00
4103	"Taylor"	"Johnson"	256.00
4913	"Taylor"	"Smith"	256.00
3912	"Jordan"	"Smith"	256.00
3405	"Casey"	"Johnson"	256.00
3210	"Alex"	"Johnson"	256.00
2916	"Riley"	"Smith"	256.00
2513	"Taylor"	"Smith"	256.00
4416	"Riley"	"Smith"	256.00
4313	"Taylor"	"Smith"	256.00
2807	"Cameron"	"Johnson"	256.00
1713	"Taylor"	"Smith"	256.00
4094	"Morgan"	"Martin"	256.00
2114	"Morgan"	"Smith"	256.00
2691	"Avery"	"Martin"	256.00
4815	"Casey"	"Smith"	256.00
3290	"Alex"	"Davis"	256.00
3607	"Cameron"	"Johnson"	256.00
2700	"Alex"	"Martin"	256.00
1911	"Avery"	"Smith"	256.00
1684	"Morgan"	"Davis"	256.00
4405	"Casey"	"Johnson"	256.00
1495	"Casey"	"Martin"	256.00
1608	"Jamie"	"Johnson"	256.00
4098	"Jamie"	"Martin"	256.00
1508	"Jamie"	"Johnson"	256.00
3517	"Cameron"	"Smith"	256.00
3815	"Casey"	"Smith"	256.00
1316	"Riley"	"Smith"	256.00
1086	"Riley"	"Davis"	256.00
3714	"Morgan"	"Smith"	256.00
1097	"Cameron"	"Martin"	256.00
1309	"Parker"	"Johnson"	256.00
1917	"Cameron"	"Smith"	256.00
2602	"Jordan"	"Johnson"	256.00
4414	"Morgan"	"Smith"	256.00
1206	"Riley"	"Johnson"	256.00
4083	"Taylor"	"Davis"	256.00
3899	"Parker"	"Martin"	256.00
1310	"Alex"	"Johnson"	256.00
3403	"Taylor"	"Johnson"	256.00
3886	"Riley"	"Davis"	256.00
1414	"Morgan"	"Smith"	256.00
3716	"Riley"	"Smith"	256.00
3288	"Jamie"	"Davis"	256.00
1202	"Jordan"	"Johnson"	256.00
2608	"Jamie"	"Johnson"	256.00
4283	"Taylor"	"Davis"	256.00
2603	"Taylor"	"Johnson"	256.00
4117	"Cameron"	"Smith"	256.00
3511	"Avery"	"Smith"	256.00
4286	"Riley"	"Davis"	256.00
4920	"Alex"	"Smith"	256.00
3690	"Alex"	"Davis"	256.00
4710	"Alex"	"Johnson"	256.00
4009	"Parker"	"Johnson"	256.00
1303	"Taylor"	"Johnson"	256.00
1703	"Taylor"	"Johnson"	256.00
3298	"Jamie"	"Martin"	256.00
3094	"Morgan"	"Martin"	256.00
1502	"Jordan"	"Johnson"	256.00
4517	"Cameron"	"Smith"	256.00
1489	"Parker"	"Davis"	256.00
4504	"Morgan"	"Johnson"	256.00
1683	"Taylor"	"Davis"	256.00
4288	"Jamie"	"Davis"	256.00
1686	"Riley"	"Davis"	256.00
4803	"Taylor"	"Johnson"	256.00
1096	"Riley"	"Martin"	256.00
2298	"Jamie"	"Martin"	256.00
1308	"Jamie"	"Johnson"	256.00
3214	"Morgan"	"Smith"	256.00
1908	"Jamie"	"Johnson"	256.00
1687	"Cameron"	"Davis"	256.00
4294	"Morgan"	"Martin"	256.00
1416	"Riley"	"Smith"	256.00
3712	"Jordan"	"Smith"	256.00
4614	"Morgan"	"Smith"	256.00
2301	"Avery"	"Johnson"	256.00
1890	"Alex"	"Davis"	256.00
4317	"Cameron"	"Smith"	256.00
3801	"Avery"	"Johnson"	256.00
2911	"Avery"	"Smith"	256.00
2811	"Avery"	"Smith"	256.00
2488	"Jamie"	"Davis"	256.00
4202	"Jordan"	"Johnson"	256.00
3520	"Alex"	"Smith"	256.00
2896	"Riley"	"Martin"	256.00
1112	"Jordan"	"Smith"	256.00
3483	"Taylor"	"Davis"	256.00
2611	"Avery"	"Smith"	256.00
2709	"Parker"	"Johnson"	256.00
4482	"Jordan"	"Davis"	256.00
2806	"Riley"	"Johnson"	256.00
4807	"Cameron"	"Johnson"	256.00
3698	"Jamie"	"Martin"	256.00
1490	"Alex"	"Davis"	256.00
3416	"Riley"	"Smith"	256.00
3284	"Morgan"	"Davis"	256.00
4002	"Jordan"	"Johnson"	256.00
2216	"Riley"	"Smith"	256.00
3898	"Jamie"	"Martin"	256.00
1720	"Alex"	"Smith"	256.00
2511	"Avery"	"Smith"	256.00
1716	"Riley"	"Smith"	256.00
3887	"Cameron"	"Davis"	256.00
2694	"Morgan"	"Martin"	256.00
3902	"Jordan"	"Johnson"	256.00
2091	"Avery"	"Martin"	256.00
4005	"Casey"	"Johnson"	256.00
3087	"Cameron"	"Davis"	256.00
2805	"Casey"	"Johnson"	256.00
3091	"Avery"	"Martin"	256.00
3281	"Avery"	"Davis"	256.00
3108	"Jamie"	"Johnson"	256.00
2095	"Casey"	"Martin"	256.00
1107	"Cameron"	"Johnson"	256.00
3699	"Parker"	"Martin"	256.00
3014	"Morgan"	"Smith"	256.00
3709	"Parker"	"Johnson"	256.00
3296	"Riley"	"Martin"	256.00
1891	"Avery"	"Martin"	256.00
4690	"Alex"	"Davis"	256.00
3515	"Casey"	"Smith"	256.00
3516	"Riley"	"Smith"	256.00
4110	"Alex"	"Johnson"	256.00
1204	"Morgan"	"Johnson"	256.00
1085	"Casey"	"Davis"	256.00
3915	"Casey"	"Smith"	256.00
1407	"Cameron"	"Johnson"	256.00
4484	"Morgan"	"Davis"	256.00
1088	"Jamie"	"Davis"	256.00
1100	"Alex"	"Martin"	256.00
3681	"Avery"	"Davis"	256.00
3410	"Alex"	"Johnson"	256.00
2104	"Morgan"	"Johnson"	256.00
1487	"Cameron"	"Davis"	256.00
4801	"Avery"	"Johnson"	256.00
3302	"Jordan"	"Johnson"	256.00
4310	"Alex"	"Johnson"	256.00
3482	"Jordan"	"Davis"	256.00
3090	"Alex"	"Davis"	256.00
1695	"Casey"	"Martin"	256.00
3896	"Riley"	"Martin"	256.00
4097	"Cameron"	"Martin"	256.00
2489	"Parker"	"Davis"	256.00
2903	"Taylor"	"Johnson"	256.00
2107	"Cameron"	"Johnson"	256.00
1214	"Morgan"	"Smith"	256.00
3102	"Jordan"	"Johnson"	256.00
2102	"Jordan"	"Johnson"	256.00
1491	"Avery"	"Martin"	256.00
2889	"Parker"	"Davis"	256.00
2517	"Cameron"	"Smith"	256.00
1208	"Jamie"	"Johnson"	256.00
4205	"Casey"	"Johnson"	256.00
4404	"Morgan"	"Johnson"	256.00
2003	"Taylor"	"Johnson"	256.00
1903	"Taylor"	"Johnson"	256.00
4686	"Riley"	"Davis"	256.00
1404	"Morgan"	"Johnson"	256.00
4605	"Casey"	"Johnson"	256.00
1482	"Jordan"	"Davis"	256.00
3713	"Taylor"	"Smith"	256.00
3083	"Taylor"	"Davis"	256.00
3807	"Cameron"	"Johnson"	256.00
1089	"Parker"	"Davis"	256.00
2208	"Jamie"	"Johnson"	256.00
3917	"Cameron"	"Smith"	256.00
4703	"Taylor"	"Johnson"	256.00
2913	"Taylor"	"Smith"	256.00
4207	"Cameron"	"Johnson"	256.00
1605	"Casey"	"Johnson"	256.00
3310	"Alex"	"Johnson"	256.00
2205	"Casey"	"Johnson"	256.00
3610	"Alex"	"Johnson"	256.00
1114	"Morgan"	"Smith"	256.00
2416	"Riley"	"Smith"	256.00
2201	"Avery"	"Johnson"	256.00
4805	"Casey"	"Johnson"	256.00
3095	"Casey"	"Martin"	256.00
2689	"Parker"	"Davis"	256.00
2111	"Avery"	"Smith"	256.00
2697	"Cameron"	"Martin"	256.00
3696	"Riley"	"Martin"	256.00
1498	"Jamie"	"Martin"	256.00
3088	"Jamie"	"Davis"	256.00
2512	"Jordan"	"Smith"	256.00
1320	"Alex"	"Smith"	256.00
2714	"Morgan"	"Smith"	256.00
3309	"Parker"	"Johnson"	256.00
4512	"Jordan"	"Smith"	256.00
2285	"Casey"	"Davis"	256.00
1284	"Morgan"	"Davis"	256.00
1899	"Parker"	"Martin"	256.00
1691	"Avery"	"Martin"	256.00
2108	"Jamie"	"Johnson"	256.00
4120	"Alex"	"Smith"	256.00
4883	"Taylor"	"Davis"	256.00
2686	"Riley"	"Davis"	256.00
3805	"Casey"	"Johnson"	256.00
4481	"Avery"	"Davis"	256.00
2082	"Jordan"	"Davis"	256.00
1415	"Casey"	"Smith"	256.00
1510	"Alex"	"Johnson"	256.00
2006	"Riley"	"Johnson"	256.00
2313	"Taylor"	"Smith"	256.00
3001	"Avery"	"Johnson"	256.00
3811	"Avery"	"Smith"	256.00
4085	"Casey"	"Davis"	256.00
2015	"Casey"	"Smith"	256.00
1007	"Cameron"	"Johnson"	256.00
4520	"Alex"	"Smith"	256.00
4910	"Alex"	"Johnson"	256.00
4507	"Cameron"	"Johnson"	256.00
2609	"Parker"	"Johnson"	256.00
1920	"Alex"	"Smith"	256.00
3287	"Cameron"	"Davis"	256.00
1216	"Riley"	"Smith"	256.00
3285	"Casey"	"Davis"	256.00
4602	"Jordan"	"Johnson"	256.00
3611	"Avery"	"Smith"	256.00
3900	"Alex"	"Martin"	256.00
4916	"Riley"	"Smith"	256.00
3814	"Morgan"	"Smith"	256.00
3487	"Cameron"	"Davis"	256.00
1708	"Jamie"	"Johnson"	256.00
3884	"Morgan"	"Davis"	256.00
2401	"Avery"	"Johnson"	256.00
1697	"Cameron"	"Martin"	256.00
1285	"Casey"	"Davis"	256.00
3503	"Taylor"	"Johnson"	256.00
3415	"Casey"	"Smith"	256.00
4410	"Alex"	"Johnson"	256.00
2715	"Casey"	"Smith"	256.00
4309	"Parker"	"Johnson"	256.00
1203	"Taylor"	"Johnson"	256.00
1915	"Casey"	"Smith"	256.00
4312	"Jordan"	"Smith"	256.00
2109	"Parker"	"Johnson"	256.00
4814	"Morgan"	"Smith"	256.00
3910	"Alex"	"Johnson"	256.00
1295	"Casey"	"Martin"	256.00
2904	"Morgan"	"Johnson"	256.00
3007	"Cameron"	"Johnson"	256.00
3099	"Parker"	"Martin"	256.00
3111	"Avery"	"Smith"	256.00
2716	"Riley"	"Smith"	256.00
1209	"Parker"	"Johnson"	256.00
4498	"Jamie"	"Martin"	256.00
3920	"Alex"	"Smith"	256.00
3916	"Riley"	"Smith"	256.00
2681	"Avery"	"Davis"	256.00
2096	"Riley"	"Martin"	256.00
1210	"Alex"	"Johnson"	256.00
4109	"Parker"	"Johnson"	256.00
1910	"Alex"	"Johnson"	256.00
3488	"Jamie"	"Davis"	256.00
1711	"Avery"	"Smith"	256.00
2501	"Avery"	"Johnson"	256.00
3616	"Riley"	"Smith"	256.00
4112	"Jordan"	"Smith"	256.00
2310	"Alex"	"Johnson"	256.00
1016	"Riley"	"Smith"	256.00
2703	"Taylor"	"Johnson"	256.00
2509	"Parker"	"Johnson"	256.00
3816	"Riley"	"Smith"	256.00
2284	"Morgan"	"Davis"	256.00
3109	"Parker"	"Johnson"	256.00
3604	"Morgan"	"Johnson"	256.00
1409	"Parker"	"Johnson"	256.00
1406	"Riley"	"Johnson"	256.00
3110	"Alex"	"Johnson"	256.00
1513	"Taylor"	"Smith"	256.00
1286	"Riley"	"Davis"	256.00
4890	"Alex"	"Davis"	256.00
3685	"Casey"	"Davis"	256.00
2320	"Alex"	"Smith"	256.00
2490	"Alex"	"Davis"	256.00
1083	"Taylor"	"Davis"	256.00
3512	"Jordan"	"Smith"	256.00
1888	"Jamie"	"Davis"	256.00
1099	"Parker"	"Martin"	256.00
2209	"Parker"	"Johnson"	256.00
1010	"Alex"	"Johnson"	256.00
2899	"Parker"	"Martin"	256.00
1690	"Alex"	"Davis"	256.00
4898	"Jamie"	"Martin"	256.00
3086	"Riley"	"Davis"	256.00
4694	"Morgan"	"Martin"	256.00
3614	"Morgan"	"Smith"	256.00
1299	"Parker"	"Martin"	256.00
2883	"Taylor"	"Davis"	256.00
1488	"Jamie"	"Davis"	256.00
4004	"Morgan"	"Johnson"	256.00
3913	"Taylor"	"Smith"	256.00
4006	"Riley"	"Johnson"	256.00
3605	"Casey"	"Johnson"	256.00
3317	"Cameron"	"Smith"	256.00
4501	"Avery"	"Johnson"	256.00
1609	"Parker"	"Johnson"	256.00
4809	"Parker"	"Johnson"	256.00
4603	"Taylor"	"Johnson"	256.00
2616	"Riley"	"Smith"	256.00
2090	"Alex"	"Davis"	256.00
1901	"Avery"	"Johnson"	256.00
1884	"Morgan"	"Davis"	256.00
1410	"Alex"	"Johnson"	256.00
1300	"Alex"	"Martin"	256.00
2407	"Cameron"	"Johnson"	256.00
3486	"Riley"	"Davis"	256.00
4695	"Casey"	"Martin"	256.00
2414	"Morgan"	"Smith"	256.00
4684	"Morgan"	"Davis"	256.00
3402	"Jordan"	"Johnson"	256.00
2809	"Parker"	"Johnson"	256.00
2094	"Morgan"	"Martin"	256.00
4701	"Avery"	"Johnson"	256.00
4704	"Morgan"	"Johnson"	256.00
3307	"Cameron"	"Johnson"	256.00
3204	"Morgan"	"Johnson"	256.00
4682	"Jordan"	"Davis"	256.00
1486	"Riley"	"Davis"	256.00
1314	"Morgan"	"Smith"	256.00
2307	"Cameron"	"Johnson"	256.00
1803	"Taylor"	"Johnson"	256.00
1311	"Avery"	"Smith"	256.00
2917	"Cameron"	"Smith"	256.00
2211	"Avery"	"Smith"	256.00
1902	"Jordan"	"Johnson"	256.00
4485	"Casey"	"Davis"	256.00
1405	"Casey"	"Johnson"	256.00
4210	"Alex"	"Johnson"	256.00
1315	"Casey"	"Smith"	256.00
2687	"Cameron"	"Davis"	256.00
4502	"Jordan"	"Johnson"	256.00
4214	"Morgan"	"Smith"	256.00
2415	"Casey"	"Smith"	256.00
1806	"Riley"	"Johnson"	256.00
1483	"Taylor"	"Davis"	256.00
3711	"Avery"	"Smith"	256.00
1094	"Morgan"	"Martin"	256.00
1110	"Alex"	"Johnson"	256.00
4486	"Riley"	"Davis"	256.00
3113	"Taylor"	"Smith"	256.00
1814	"Morgan"	"Smith"	256.00
3216	"Riley"	"Smith"	256.00
4308	"Jamie"	"Johnson"	256.00
2084	"Morgan"	"Davis"	256.00
2086	"Riley"	"Davis"	256.00
2708	"Jamie"	"Johnson"	256.00
3313	"Taylor"	"Smith"	256.00
4287	"Cameron"	"Davis"	256.00
3806	"Riley"	"Johnson"	256.00
3096	"Riley"	"Martin"	256.00
2481	"Avery"	"Davis"	256.00
1801	"Avery"	"Johnson"	256.00
3508	"Jamie"	"Johnson"	256.00
4881	"Avery"	"Davis"	256.00
4311	"Avery"	"Smith"	256.00
3103	"Taylor"	"Johnson"	256.00
4011	"Avery"	"Smith"	256.00
1499	"Parker"	"Martin"	256.00
3901	"Avery"	"Johnson"	256.00
2713	"Taylor"	"Smith"	256.00
3907	"Cameron"	"Johnson"	256.00
4716	"Riley"	"Smith"	256.00
4403	"Taylor"	"Johnson"	256.00
3008	"Jamie"	"Johnson"	256.00
4290	"Alex"	"Davis"	256.00
2802	"Jordan"	"Johnson"	256.00
2810	"Alex"	"Johnson"	256.00
2014	"Morgan"	"Smith"	256.00
3691	"Avery"	"Martin"	256.00
3803	"Taylor"	"Johnson"	256.00
4891	"Avery"	"Martin"	256.00
2100	"Alex"	"Martin"	256.00
2604	"Morgan"	"Johnson"	256.00
2112	"Jordan"	"Smith"	256.00
4886	"Riley"	"Davis"	256.00
2487	"Cameron"	"Davis"	256.00
4810	"Alex"	"Johnson"	256.00
4211	"Avery"	"Smith"	256.00
3208	"Jamie"	"Johnson"	256.00
4687	"Cameron"	"Davis"	256.00
4604	"Morgan"	"Johnson"	256.00
3484	"Morgan"	"Davis"	256.00
4401	"Avery"	"Johnson"	256.00
3089	"Parker"	"Davis"	256.00
4488	"Jamie"	"Davis"	256.00
3485	"Casey"	"Davis"	256.00
4908	"Jamie"	"Johnson"	256.00
3205	"Casey"	"Johnson"	256.00
4497	"Cameron"	"Martin"	256.00
2500	"Alex"	"Martin"	256.00
1095	"Casey"	"Martin"	256.00
1689	"Parker"	"Davis"	256.00
1699	"Parker"	"Martin"	256.00
4601	"Avery"	"Johnson"	256.00
4409	"Parker"	"Johnson"	256.00
4088	"Jamie"	"Davis"	256.00
1895	"Casey"	"Martin"	256.00
2884	"Morgan"	"Davis"	256.00
3708	"Jamie"	"Johnson"	256.00
1290	"Alex"	"Davis"	256.00
3401	"Avery"	"Johnson"	256.00
1211	"Avery"	"Smith"	256.00
3911	"Avery"	"Smith"	256.00
1294	"Morgan"	"Martin"	256.00
1304	"Morgan"	"Johnson"	256.00
1904	"Morgan"	"Johnson"	256.00
1302	"Jordan"	"Johnson"	256.00
3006	"Riley"	"Johnson"	256.00
4001	"Avery"	"Johnson"	256.00
2002	"Jordan"	"Johnson"	256.00
4887	"Cameron"	"Davis"	256.00
3888	"Jamie"	"Davis"	256.00
1288	"Jamie"	"Davis"	256.00
3120	"Alex"	"Smith"	256.00
3314	"Morgan"	"Smith"	256.00
3510	"Alex"	"Johnson"	256.00
4297	"Cameron"	"Martin"	256.00
1014	"Morgan"	"Smith"	256.00
3489	"Parker"	"Davis"	256.00
1715	"Casey"	"Smith"	256.00
3299	"Parker"	"Martin"	256.00
2614	"Morgan"	"Smith"	256.00
2520	"Alex"	"Smith"	256.00
4683	"Taylor"	"Davis"	256.00
1003	"Taylor"	"Johnson"	256.00
1811	"Avery"	"Smith"	256.00
2204	"Morgan"	"Johnson"	256.00
4116	"Riley"	"Smith"	256.00
3202	"Jordan"	"Johnson"	256.00
3097	"Cameron"	"Martin"	256.00
4611	"Avery"	"Smith"	256.00
4095	"Casey"	"Martin"	256.00
4289	"Parker"	"Davis"	256.00
1004	"Morgan"	"Johnson"	256.00
2702	"Jordan"	"Johnson"	256.00
2404	"Morgan"	"Johnson"	256.00
1313	"Taylor"	"Smith"	256.00
1287	"Cameron"	"Davis"	256.00
1484	"Morgan"	"Davis"	256.00
1602	"Jordan"	"Johnson"	256.00
3494	"Morgan"	"Martin"	256.00
4314	"Morgan"	"Smith"	256.00
4689	"Parker"	"Davis"	256.00
1603	"Taylor"	"Johnson"	256.00
3497	"Cameron"	"Martin"	256.00
1006	"Riley"	"Johnson"	256.00
2683	"Taylor"	"Davis"	256.00
2099	"Parker"	"Martin"	256.00
4102	"Jordan"	"Johnson"	256.00
3602	"Jordan"	"Johnson"	256.00
1804	"Morgan"	"Johnson"	256.00
3717	"Cameron"	"Smith"	256.00
4808	"Jamie"	"Johnson"	256.00
4081	"Avery"	"Davis"	256.00
3702	"Jordan"	"Johnson"	256.00
2601	"Avery"	"Johnson"	256.00
3107	"Cameron"	"Johnson"	256.00
3882	"Jordan"	"Davis"	256.00
3308	"Jamie"	"Johnson"	256.00
3890	"Alex"	"Davis"	256.00

7. Rank movies by ticket revenue within each genre using RANK(). A movie with multiple genres participates in each genre ranking.
SELECT
    g.genre_name,
    m.title,
    COALESCE(SUM(t.price_paid), 0) AS total_revenue,
    RANK() OVER (
        PARTITION BY g.genre_id
        ORDER BY COALESCE(SUM(t.price_paid), 0) DESC
    ) AS revenue_rank
FROM genres g
JOIN movie_genres mg
    ON g.genre_id = mg.genre_id
JOIN movies m
    ON mg.movie_id = m.movie_id
LEFT JOIN showtimes s
    ON m.movie_id = s.movie_id
LEFT JOIN tickets t
    ON s.showtime_id = t.showtime_id
GROUP BY
    g.genre_id,
    g.genre_name,
    m.movie_id,
    m.title
ORDER BY
    g.genre_name,
    revenue_rank,
    m.title;
"Action"	"Spider-Man: Into the Spider-Verse"	45760.00	1
"Action"	"The Incredibles"	39680.00	2
"Adventure"	"Dune: Part Two"	44000.00	1
"Adventure"	"Moana 2"	43712.00	2
"Adventure"	"The Martian"	43520.00	3
"Adventure"	"Wicked"	39680.00	4
"Animation"	"Spider-Man: Into the Spider-Verse"	45760.00	1
"Animation"	"The Wild Robot"	45728.00	2
"Animation"	"Moana 2"	43712.00	3
"Animation"	"Toy Story"	43712.00	3
"Animation"	"Inside Out 2"	43008.00	5
"Animation"	"The Incredibles"	39680.00	6
"Comedy"	"Knives Out"	45728.00	1
"Comedy"	"The Princess Bride"	39712.00	2
"Drama"	"Hidden Figures"	47520.00	1
"Drama"	"Arrival"	42048.00	2
"Drama"	"Interstellar"	38432.00	3
"Family"	"Hidden Figures"	47520.00	1
"Family"	"The Wild Robot"	45728.00	2
"Family"	"Toy Story"	43712.00	3
"Family"	"Inside Out 2"	43008.00	4
"Fantasy"	"The Princess Bride"	39712.00	1
"Fantasy"	"Wicked"	39680.00	2
"Mystery"	"Knives Out"	45728.00	1
"Science Fiction"	"Dune: Part Two"	44000.00	1
"Science Fiction"	"The Martian"	43520.00	2
"Science Fiction"	"Jurassic Park"	42688.00	3
"Science Fiction"	"Arrival"	42048.00	4
"Science Fiction"	"Interstellar"	38432.00	5
"Thriller"	"Jurassic Park"	42688.00	1

8. Show daily ticket revenue and its running total for December 2026, ordered by show date. Include dates with ticket revenue; do not include other months.
SELECT
    s.show_date,
    SUM(t.price_paid) AS daily_revenue,
    SUM(SUM(t.price_paid)) OVER (
        ORDER BY s.show_date
    ) AS running_total
FROM showtimes s
JOIN tickets t
    ON s.showtime_id = t.showtime_id
WHERE s.show_date >= '2026-12-01'
    AND s.show_date < '2027-01-01'
GROUP BY s.show_date
ORDER BY s.show_date ASC;
"2026-12-01"	15680.00	15680.00
"2026-12-02"	14944.00	30624.00
"2026-12-03"	15008.00	45632.00
"2026-12-04"	15520.00	61152.00
"2026-12-05"	15648.00	76800.00
"2026-12-06"	15680.00	92480.00
"2026-12-07"	14944.00	107424.00
"2026-12-08"	15008.00	122432.00
"2026-12-09"	15520.00	137952.00
"2026-12-10"	15648.00	153600.00
"2026-12-11"	15680.00	169280.00
"2026-12-12"	14944.00	184224.00
"2026-12-13"	15008.00	199232.00
"2026-12-14"	15520.00	214752.00
"2026-12-15"	15648.00	230400.00
"2026-12-16"	15680.00	246080.00
"2026-12-17"	14944.00	261024.00
"2026-12-18"	15008.00	276032.00
"2026-12-19"	15520.00	291552.00
"2026-12-20"	15648.00	307200.00
"2026-12-21"	15680.00	322880.00
"2026-12-22"	14944.00	337824.00
"2026-12-23"	15008.00	352832.00
"2026-12-24"	15520.00	368352.00
"2026-12-25"	15648.00	384000.00
"2026-12-26"	15680.00	399680.00
"2026-12-27"	14944.00	414624.00
"2026-12-28"	15008.00	429632.00
"2026-12-29"	15520.00	445152.00
"2026-12-30"	15648.00	460800.00
"2026-12-31"	15680.00	476480.00


9.list registered customers who purchased tickets but have never purchased concessions.
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM tickets t
    WHERE t.customer_id = c.customer_id
)
AND NOT EXISTS (
    SELECT 1
    FROM sales s
    JOIN sale_item si
        ON s.sale_id = si.sale_id
    WHERE s.customer_id = c.customer_id
)
ORDER BY c.customer_id;
10	"Alex"	"Johnson"	"member10@example.edu"
20	"Alex"	"Smith"	"member20@example.edu"
50	"Alex"	"Garcia"	"member50@example.edu"
60	"Alex"	"Brown"	"member60@GMAIL.COM"
70	"Alex"	"Wilson"	"member70@example.edu"
80	"Alex"	"Lee"	"member80@example.edu"
90	"Alex"	"Davis"	"member90@GMAIL.COM"
100	"Alex"	"Martin"	"member100@example.edu"
110	"Alex"	"Johnson"	
120	"Alex"	"Smith"	"member120@GMAIL.COM"
170	"Alex"	"Wilson"	"member170@example.edu"
180	"Alex"	"Lee"	"member180@GMAIL.COM"
190	"Alex"	"Davis"	"member190@example.edu"
200	"Alex"	"Martin"	"member200@example.edu"
210	"Alex"	"Johnson"	"member210@GMAIL.COM"
220	"Alex"	"Smith"	
250	"Alex"	"Garcia"	"member250@example.edu"
260	"Alex"	"Brown"	"member260@example.edu"
270	"Alex"	"Wilson"	"member270@GMAIL.COM"
280	"Alex"	"Lee"	"member280@example.edu"
290	"Alex"	"Davis"	"member290@example.edu"
300	"Alex"	"Martin"	"member300@GMAIL.COM"
310	"Alex"	"Johnson"	"member310@example.edu"
320	"Alex"	"Smith"	"member320@example.edu"
370	"Alex"	"Wilson"	"member370@example.edu"
380	"Alex"	"Lee"	"member380@example.edu"
390	"Alex"	"Davis"	"member390@GMAIL.COM"
400	"Alex"	"Martin"	"member400@example.edu"
410	"Alex"	"Johnson"	"member410@example.edu"
420	"Alex"	"Smith"	"member420@GMAIL.COM"
450	"Alex"	"Garcia"	"member450@GMAIL.COM"
460	"Alex"	"Brown"	"member460@example.edu"
470	"Alex"	"Wilson"	"member470@example.edu"
480	"Alex"	"Lee"	"member480@GMAIL.COM"
490	"Alex"	"Davis"	"member490@example.edu"
500	"Alex"	"Martin"	"member500@example.edu"
510	"Alex"	"Johnson"	"member510@GMAIL.COM"
520	"Alex"	"Smith"	"member520@example.edu"
570	"Alex"	"Wilson"	"member570@GMAIL.COM"
580	"Alex"	"Lee"	"member580@example.edu"
590	"Alex"	"Davis"	"member590@example.edu"
600	"Alex"	"Martin"	"member600@GMAIL.COM"
610	"Alex"	"Johnson"	"member610@example.edu"
620	"Alex"	"Smith"	"member620@example.edu"
650	"Alex"	"Garcia"	"member650@example.edu"
660	"Alex"	"Brown"	
670	"Alex"	"Wilson"	"member670@example.edu"
680	"Alex"	"Lee"	"member680@example.edu"
690	"Alex"	"Davis"	"member690@GMAIL.COM"
700	"Alex"	"Martin"	"member700@example.edu"
710	"Alex"	"Johnson"	"member710@example.edu"
720	"Alex"	"Smith"	"member720@GMAIL.COM"
770	"Alex"	"Wilson"	
780	"Alex"	"Lee"	"member780@GMAIL.COM"
790	"Alex"	"Davis"	"member790@example.edu"
800	"Alex"	"Martin"	"member800@example.edu"
810	"Alex"	"Johnson"	"member810@GMAIL.COM"
820	"Alex"	"Smith"	"member820@example.edu"
850	"Alex"	"Garcia"	"member850@example.edu"
860	"Alex"	"Brown"	"member860@example.edu"
870	"Alex"	"Wilson"	"member870@GMAIL.COM"
880	"Alex"	"Lee"	
890	"Alex"	"Davis"	"member890@example.edu"
900	"Alex"	"Martin"	"member900@GMAIL.COM"
910	"Alex"	"Johnson"	"member910@example.edu"
920	"Alex"	"Smith"	"member920@example.edu"
970	"Alex"	"Wilson"	"member970@example.edu"
980	"Alex"	"Lee"	"member980@example.edu"
990	"Alex"	"Davis"	
1000	"Alex"	"Martin"	"member1000@example.edu"
1010	"Alex"	"Johnson"	"member1010@example.edu"
1020	"Alex"	"Smith"	"member1020@GMAIL.COM"
1050	"Alex"	"Garcia"	"member1050@GMAIL.COM"
1060	"Alex"	"Brown"	"member1060@example.edu"
1070	"Alex"	"Wilson"	"member1070@example.edu"
1080	"Alex"	"Lee"	"member1080@GMAIL.COM"
1090	"Alex"	"Davis"	"member1090@example.edu"
1100	"Alex"	"Martin"	
1110	"Alex"	"Johnson"	"member1110@GMAIL.COM"
1120	"Alex"	"Smith"	"member1120@example.edu"
1170	"Alex"	"Wilson"	"member1170@GMAIL.COM"
1180	"Alex"	"Lee"	"member1180@example.edu"
1190	"Alex"	"Davis"	"member1190@example.edu"
1200	"Alex"	"Martin"	"member1200@GMAIL.COM"
1210	"Alex"	"Johnson"	
1220	"Alex"	"Smith"	"member1220@example.edu"
1250	"Alex"	"Garcia"	"member1250@example.edu"
1260	"Alex"	"Brown"	"member1260@GMAIL.COM"
1270	"Alex"	"Wilson"	"member1270@example.edu"
1280	"Alex"	"Lee"	"member1280@example.edu"
1290	"Alex"	"Davis"	"member1290@GMAIL.COM"
1300	"Alex"	"Martin"	"member1300@example.edu"
1310	"Alex"	"Johnson"	"member1310@example.edu"
1320	"Alex"	"Smith"	
1370	"Alex"	"Wilson"	"member1370@example.edu"
1380	"Alex"	"Lee"	"member1380@GMAIL.COM"
1390	"Alex"	"Davis"	"member1390@example.edu"
1400	"Alex"	"Martin"	"member1400@example.edu"
1410	"Alex"	"Johnson"	"member1410@GMAIL.COM"
1420	"Alex"	"Smith"	"member1420@example.edu"
1450	"Alex"	"Garcia"	"member1450@example.edu"
1460	"Alex"	"Brown"	"member1460@example.edu"
1470	"Alex"	"Wilson"	"member1470@GMAIL.COM"
1480	"Alex"	"Lee"	"member1480@example.edu"
1490	"Alex"	"Davis"	"member1490@example.edu"
1500	"Alex"	"Martin"	"member1500@GMAIL.COM"
1510	"Alex"	"Johnson"	"member1510@example.edu"
1520	"Alex"	"Smith"	"member1520@example.edu"
1570	"Alex"	"Wilson"	"member1570@example.edu"
1580	"Alex"	"Lee"	"member1580@example.edu"
1590	"Alex"	"Davis"	"member1590@GMAIL.COM"
1600	"Alex"	"Martin"	"member1600@example.edu"
1610	"Alex"	"Johnson"	"member1610@example.edu"
1620	"Alex"	"Smith"	"member1620@GMAIL.COM"
1650	"Alex"	"Garcia"	
1660	"Alex"	"Brown"	"member1660@example.edu"
1670	"Alex"	"Wilson"	"member1670@example.edu"
1680	"Alex"	"Lee"	"member1680@GMAIL.COM"
1690	"Alex"	"Davis"	"member1690@example.edu"
1700	"Alex"	"Martin"	"member1700@example.edu"
1710	"Alex"	"Johnson"	"member1710@GMAIL.COM"
1720	"Alex"	"Smith"	"member1720@example.edu"
1770	"Alex"	"Wilson"	"member1770@GMAIL.COM"
1780	"Alex"	"Lee"	"member1780@example.edu"
1790	"Alex"	"Davis"	"member1790@example.edu"
1800	"Alex"	"Martin"	"member1800@GMAIL.COM"
1810	"Alex"	"Johnson"	"member1810@example.edu"
1820	"Alex"	"Smith"	"member1820@example.edu"
1850	"Alex"	"Garcia"	"member1850@example.edu"
1860	"Alex"	"Brown"	"member1860@GMAIL.COM"
1870	"Alex"	"Wilson"	
1880	"Alex"	"Lee"	"member1880@example.edu"
1890	"Alex"	"Davis"	"member1890@GMAIL.COM"
1900	"Alex"	"Martin"	"member1900@example.edu"
1910	"Alex"	"Johnson"	"member1910@example.edu"
1920	"Alex"	"Smith"	"member1920@GMAIL.COM"
1970	"Alex"	"Wilson"	"member1970@example.edu"
1980	"Alex"	"Lee"	
1990	"Alex"	"Davis"	"member1990@example.edu"
2000	"Alex"	"Martin"	"member2000@example.edu"
2010	"Alex"	"Johnson"	"member2010@GMAIL.COM"
2020	"Alex"	"Smith"	"member2020@example.edu"
2050	"Alex"	"Garcia"	"member2050@example.edu"
2060	"Alex"	"Brown"	"member2060@example.edu"
2070	"Alex"	"Wilson"	"member2070@GMAIL.COM"
2080	"Alex"	"Lee"	"member2080@example.edu"
2090	"Alex"	"Davis"	
2100	"Alex"	"Martin"	"member2100@GMAIL.COM"
2110	"Alex"	"Johnson"	"member2110@example.edu"
2120	"Alex"	"Smith"	"member2120@example.edu"
2170	"Alex"	"Wilson"	"member2170@example.edu"
2180	"Alex"	"Lee"	"member2180@example.edu"
2190	"Alex"	"Davis"	"member2190@GMAIL.COM"
2200	"Alex"	"Martin"	
2210	"Alex"	"Johnson"	"member2210@example.edu"
2220	"Alex"	"Smith"	"member2220@GMAIL.COM"
2250	"Alex"	"Garcia"	"member2250@GMAIL.COM"
2260	"Alex"	"Brown"	"member2260@example.edu"
2270	"Alex"	"Wilson"	"member2270@example.edu"
2280	"Alex"	"Lee"	"member2280@GMAIL.COM"
2290	"Alex"	"Davis"	"member2290@example.edu"
2300	"Alex"	"Martin"	"member2300@example.edu"
2310	"Alex"	"Johnson"	
2320	"Alex"	"Smith"	"member2320@example.edu"
2370	"Alex"	"Wilson"	"member2370@GMAIL.COM"
2380	"Alex"	"Lee"	"member2380@example.edu"
2390	"Alex"	"Davis"	"member2390@example.edu"
2400	"Alex"	"Martin"	"member2400@GMAIL.COM"
2410	"Alex"	"Johnson"	"member2410@example.edu"
2420	"Alex"	"Smith"	
2450	"Alex"	"Garcia"	"member2450@example.edu"
2460	"Alex"	"Brown"	"member2460@GMAIL.COM"
2470	"Alex"	"Wilson"	"member2470@example.edu"
2480	"Alex"	"Lee"	"member2480@example.edu"
2490	"Alex"	"Davis"	"member2490@GMAIL.COM"
2500	"Alex"	"Martin"	"member2500@example.edu"
2510	"Alex"	"Johnson"	"member2510@example.edu"
2520	"Alex"	"Smith"	"member2520@GMAIL.COM"
2570	"Alex"	"Wilson"	"member2570@example.edu"
2580	"Alex"	"Lee"	"member2580@GMAIL.COM"
2590	"Alex"	"Davis"	"member2590@example.edu"
2600	"Alex"	"Martin"	"member2600@example.edu"
2610	"Alex"	"Johnson"	"member2610@GMAIL.COM"
2620	"Alex"	"Smith"	"member2620@example.edu"
2650	"Alex"	"Garcia"	"member2650@example.edu"
2660	"Alex"	"Brown"	"member2660@example.edu"
2670	"Alex"	"Wilson"	"member2670@GMAIL.COM"
2680	"Alex"	"Lee"	"member2680@example.edu"
2690	"Alex"	"Davis"	"member2690@example.edu"
2700	"Alex"	"Martin"	"member2700@GMAIL.COM"
2710	"Alex"	"Johnson"	"member2710@example.edu"
2720	"Alex"	"Smith"	"member2720@example.edu"
2770	"Alex"	"Wilson"	"member2770@example.edu"
2780	"Alex"	"Lee"	"member2780@example.edu"
2790	"Alex"	"Davis"	"member2790@GMAIL.COM"
2800	"Alex"	"Martin"	"member2800@example.edu"
2810	"Alex"	"Johnson"	"member2810@example.edu"
2820	"Alex"	"Smith"	"member2820@GMAIL.COM"
2850	"Alex"	"Garcia"	"member2850@GMAIL.COM"
2860	"Alex"	"Brown"	
2870	"Alex"	"Wilson"	"member2870@example.edu"
2880	"Alex"	"Lee"	"member2880@GMAIL.COM"
2890	"Alex"	"Davis"	"member2890@example.edu"
2900	"Alex"	"Martin"	"member2900@example.edu"
2910	"Alex"	"Johnson"	"member2910@GMAIL.COM"
2920	"Alex"	"Smith"	"member2920@example.edu"
2970	"Alex"	"Wilson"	
2980	"Alex"	"Lee"	"member2980@example.edu"
2990	"Alex"	"Davis"	"member2990@example.edu"
3000	"Alex"	"Martin"	"member3000@GMAIL.COM"
3010	"Alex"	"Johnson"	"member3010@example.edu"
3020	"Alex"	"Smith"	"member3020@example.edu"
3050	"Alex"	"Garcia"	"member3050@example.edu"
3060	"Alex"	"Brown"	"member3060@GMAIL.COM"
3070	"Alex"	"Wilson"	"member3070@example.edu"
3080	"Alex"	"Lee"	
3090	"Alex"	"Davis"	"member3090@GMAIL.COM"
3100	"Alex"	"Martin"	"member3100@example.edu"
3110	"Alex"	"Johnson"	"member3110@example.edu"
3120	"Alex"	"Smith"	"member3120@GMAIL.COM"
3170	"Alex"	"Wilson"	"member3170@example.edu"
3180	"Alex"	"Lee"	"member3180@GMAIL.COM"
3190	"Alex"	"Davis"	
3200	"Alex"	"Martin"	"member3200@example.edu"
3210	"Alex"	"Johnson"	"member3210@GMAIL.COM"
3220	"Alex"	"Smith"	"member3220@example.edu"
3250	"Alex"	"Garcia"	"member3250@example.edu"
3260	"Alex"	"Brown"	"member3260@example.edu"
3270	"Alex"	"Wilson"	"member3270@GMAIL.COM"
3280	"Alex"	"Lee"	"member3280@example.edu"
3290	"Alex"	"Davis"	"member3290@example.edu"
3300	"Alex"	"Martin"	
3310	"Alex"	"Johnson"	"member3310@example.edu"
3320	"Alex"	"Smith"	"member3320@example.edu"
3370	"Alex"	"Wilson"	"member3370@example.edu"
3380	"Alex"	"Lee"	"member3380@example.edu"
3390	"Alex"	"Davis"	"member3390@GMAIL.COM"
3400	"Alex"	"Martin"	"member3400@example.edu"
3410	"Alex"	"Johnson"	
3420	"Alex"	"Smith"	"member3420@GMAIL.COM"
3450	"Alex"	"Garcia"	"member3450@GMAIL.COM"
3460	"Alex"	"Brown"	"member3460@example.edu"
3470	"Alex"	"Wilson"	"member3470@example.edu"
3480	"Alex"	"Lee"	"member3480@GMAIL.COM"
3490	"Alex"	"Davis"	"member3490@example.edu"
3500	"Alex"	"Martin"	"member3500@example.edu"
3510	"Alex"	"Johnson"	"member3510@GMAIL.COM"
3520	"Alex"	"Smith"	
3570	"Alex"	"Wilson"	"member3570@GMAIL.COM"
3580	"Alex"	"Lee"	"member3580@example.edu"
3590	"Alex"	"Davis"	"member3590@example.edu"
3600	"Alex"	"Martin"	"member3600@GMAIL.COM"
3610	"Alex"	"Johnson"	"member3610@example.edu"
3620	"Alex"	"Smith"	"member3620@example.edu"
3650	"Alex"	"Garcia"	"member3650@example.edu"
3660	"Alex"	"Brown"	"member3660@GMAIL.COM"
3670	"Alex"	"Wilson"	"member3670@example.edu"
3680	"Alex"	"Lee"	"member3680@example.edu"
3690	"Alex"	"Davis"	"member3690@GMAIL.COM"
3700	"Alex"	"Martin"	"member3700@example.edu"
3710	"Alex"	"Johnson"	"member3710@example.edu"
3720	"Alex"	"Smith"	"member3720@GMAIL.COM"
3770	"Alex"	"Wilson"	"member3770@example.edu"
3780	"Alex"	"Lee"	"member3780@GMAIL.COM"
3790	"Alex"	"Davis"	"member3790@example.edu"
3800	"Alex"	"Martin"	"member3800@example.edu"
3810	"Alex"	"Johnson"	"member3810@GMAIL.COM"
3820	"Alex"	"Smith"	"member3820@example.edu"
3850	"Alex"	"Garcia"	
3860	"Alex"	"Brown"	"member3860@example.edu"
3870	"Alex"	"Wilson"	"member3870@GMAIL.COM"
3880	"Alex"	"Lee"	"member3880@example.edu"
3890	"Alex"	"Davis"	"member3890@example.edu"
3900	"Alex"	"Martin"	"member3900@GMAIL.COM"
3910	"Alex"	"Johnson"	"member3910@example.edu"
3920	"Alex"	"Smith"	"member3920@example.edu"
3970	"Alex"	"Wilson"	"member3970@example.edu"
3980	"Alex"	"Lee"	"member3980@example.edu"
3990	"Alex"	"Davis"	"member3990@GMAIL.COM"
4000	"Alex"	"Martin"	"member4000@example.edu"
4001	"Avery"	"Johnson"	"member4001@example.edu"
4002	"Jordan"	"Johnson"	"member4002@GMAIL.COM"
4003	"Taylor"	"Johnson"	"member4003@example.edu"
4004	"Morgan"	"Johnson"	
4005	"Casey"	"Johnson"	"member4005@GMAIL.COM"
4006	"Riley"	"Johnson"	"member4006@example.edu"
4007	"Cameron"	"Johnson"	"member4007@example.edu"
4008	"Jamie"	"Johnson"	"member4008@GMAIL.COM"
4009	"Parker"	"Johnson"	"member4009@example.edu"
4010	"Alex"	"Johnson"	"member4010@example.edu"
4011	"Avery"	"Smith"	"member4011@GMAIL.COM"
4012	"Jordan"	"Smith"	"member4012@example.edu"
4013	"Taylor"	"Smith"	"member4013@example.edu"
4014	"Morgan"	"Smith"	"member4014@GMAIL.COM"
4015	"Casey"	"Smith"	
4016	"Riley"	"Smith"	"member4016@example.edu"
4017	"Cameron"	"Smith"	"member4017@GMAIL.COM"
4018	"Jamie"	"Smith"	"member4018@example.edu"
4019	"Parker"	"Smith"	"member4019@example.edu"
4020	"Alex"	"Smith"	"member4020@GMAIL.COM"
4021	"Avery"	"Jones"	"member4021@example.edu"
4022	"Jordan"	"Jones"	"member4022@example.edu"
4023	"Taylor"	"Jones"	"member4023@GMAIL.COM"
4024	"Morgan"	"Jones"	"member4024@example.edu"
4041	"Avery"	"Garcia"	"member4041@GMAIL.COM"
4042	"Jordan"	"Garcia"	"member4042@example.edu"
4043	"Taylor"	"Garcia"	"member4043@example.edu"
4044	"Morgan"	"Garcia"	"member4044@GMAIL.COM"
4045	"Casey"	"Garcia"	"member4045@example.edu"
4046	"Riley"	"Garcia"	"member4046@example.edu"
4047	"Cameron"	"Garcia"	"member4047@GMAIL.COM"
4048	"Jamie"	"Garcia"	
4049	"Parker"	"Garcia"	"member4049@example.edu"
4050	"Alex"	"Garcia"	"member4050@GMAIL.COM"
4051	"Avery"	"Brown"	"member4051@example.edu"
4052	"Jordan"	"Brown"	"member4052@example.edu"
4054	"Morgan"	"Brown"	"member4054@example.edu"
4055	"Casey"	"Brown"	"member4055@example.edu"
4056	"Riley"	"Brown"	"member4056@GMAIL.COM"
4057	"Cameron"	"Brown"	"member4057@example.edu"
4058	"Jamie"	"Brown"	"member4058@example.edu"
4059	"Parker"	"Brown"	
4060	"Alex"	"Brown"	"member4060@example.edu"
4061	"Avery"	"Wilson"	"member4061@example.edu"
4062	"Jordan"	"Wilson"	"member4062@GMAIL.COM"
4063	"Taylor"	"Wilson"	"member4063@example.edu"
4064	"Morgan"	"Wilson"	"member4064@example.edu"
4065	"Casey"	"Wilson"	"member4065@GMAIL.COM"
4067	"Cameron"	"Wilson"	"member4067@example.edu"
4068	"Jamie"	"Wilson"	"member4068@GMAIL.COM"
4069	"Parker"	"Wilson"	"member4069@example.edu"
4070	"Alex"	"Wilson"	
4071	"Avery"	"Lee"	"member4071@GMAIL.COM"
4072	"Jordan"	"Lee"	"member4072@example.edu"
4073	"Taylor"	"Lee"	"member4073@example.edu"
4074	"Morgan"	"Lee"	"member4074@GMAIL.COM"
4075	"Casey"	"Lee"	"member4075@example.edu"
4076	"Riley"	"Lee"	"member4076@example.edu"
4077	"Cameron"	"Lee"	"member4077@GMAIL.COM"
4078	"Jamie"	"Lee"	"member4078@example.edu"
4080	"Alex"	"Lee"	"member4080@GMAIL.COM"
4081	"Avery"	"Davis"	
4082	"Jordan"	"Davis"	"member4082@example.edu"
4083	"Taylor"	"Davis"	"member4083@GMAIL.COM"
4084	"Morgan"	"Davis"	"member4084@example.edu"
4085	"Casey"	"Davis"	"member4085@example.edu"
4086	"Riley"	"Davis"	"member4086@GMAIL.COM"
4087	"Cameron"	"Davis"	"member4087@example.edu"
4088	"Jamie"	"Davis"	"member4088@example.edu"
4089	"Parker"	"Davis"	"member4089@GMAIL.COM"
4090	"Alex"	"Davis"	"member4090@example.edu"
4091	"Avery"	"Martin"	"member4091@example.edu"
4092	"Jordan"	"Martin"	
4093	"Taylor"	"Martin"	"member4093@example.edu"
4094	"Morgan"	"Martin"	"member4094@example.edu"
4095	"Casey"	"Martin"	"member4095@GMAIL.COM"
4096	"Riley"	"Martin"	"member4096@example.edu"
4097	"Cameron"	"Martin"	"member4097@example.edu"
4098	"Jamie"	"Martin"	"member4098@GMAIL.COM"
4099	"Parker"	"Martin"	"member4099@example.edu"
4100	"Alex"	"Martin"	"member4100@example.edu"
4101	"Avery"	"Johnson"	"member4101@GMAIL.COM"
4102	"Jordan"	"Johnson"	"member4102@example.edu"
4103	"Taylor"	"Johnson"	
4104	"Morgan"	"Johnson"	"member4104@GMAIL.COM"
4105	"Casey"	"Johnson"	"member4105@example.edu"
4106	"Riley"	"Johnson"	"member4106@example.edu"
4107	"Cameron"	"Johnson"	"member4107@GMAIL.COM"
4108	"Jamie"	"Johnson"	"member4108@example.edu"
4109	"Parker"	"Johnson"	"member4109@example.edu"
4110	"Alex"	"Johnson"	"member4110@GMAIL.COM"
4111	"Avery"	"Smith"	"member4111@example.edu"
4112	"Jordan"	"Smith"	"member4112@example.edu"
4113	"Taylor"	"Smith"	"member4113@GMAIL.COM"
4114	"Morgan"	"Smith"	
4115	"Casey"	"Smith"	"member4115@example.edu"
4116	"Riley"	"Smith"	"member4116@GMAIL.COM"
4117	"Cameron"	"Smith"	"member4117@example.edu"
4118	"Jamie"	"Smith"	"member4118@example.edu"
4119	"Parker"	"Smith"	"member4119@GMAIL.COM"
4120	"Alex"	"Smith"	"member4120@example.edu"
4161	"Avery"	"Wilson"	"member4161@GMAIL.COM"
4162	"Jordan"	"Wilson"	"member4162@example.edu"
4163	"Taylor"	"Wilson"	"member4163@example.edu"
4164	"Morgan"	"Wilson"	"member4164@GMAIL.COM"
4165	"Casey"	"Wilson"	"member4165@example.edu"
4166	"Riley"	"Wilson"	"member4166@example.edu"
4167	"Cameron"	"Wilson"	"member4167@GMAIL.COM"
4168	"Jamie"	"Wilson"	"member4168@example.edu"
4169	"Parker"	"Wilson"	
4170	"Alex"	"Wilson"	"member4170@GMAIL.COM"
4171	"Avery"	"Lee"	"member4171@example.edu"
4172	"Jordan"	"Lee"	"member4172@example.edu"
4174	"Morgan"	"Lee"	"member4174@example.edu"
4175	"Casey"	"Lee"	"member4175@example.edu"
4176	"Riley"	"Lee"	"member4176@GMAIL.COM"
4177	"Cameron"	"Lee"	"member4177@example.edu"
4178	"Jamie"	"Lee"	"member4178@example.edu"
4179	"Parker"	"Lee"	"member4179@GMAIL.COM"
4180	"Alex"	"Lee"	
4181	"Avery"	"Davis"	"member4181@example.edu"
4182	"Jordan"	"Davis"	"member4182@GMAIL.COM"
4183	"Taylor"	"Davis"	"member4183@example.edu"
4184	"Morgan"	"Davis"	"member4184@example.edu"
4185	"Casey"	"Davis"	"member4185@GMAIL.COM"
4187	"Cameron"	"Davis"	"member4187@example.edu"
4188	"Jamie"	"Davis"	"member4188@GMAIL.COM"
4189	"Parker"	"Davis"	"member4189@example.edu"
4190	"Alex"	"Davis"	"member4190@example.edu"
4191	"Avery"	"Martin"	
4192	"Jordan"	"Martin"	"member4192@example.edu"
4193	"Taylor"	"Martin"	"member4193@example.edu"
4194	"Morgan"	"Martin"	"member4194@GMAIL.COM"
4195	"Casey"	"Martin"	"member4195@example.edu"
4196	"Riley"	"Martin"	"member4196@example.edu"
4197	"Cameron"	"Martin"	"member4197@GMAIL.COM"
4198	"Jamie"	"Martin"	"member4198@example.edu"
4200	"Alex"	"Martin"	"member4200@GMAIL.COM"
4201	"Avery"	"Johnson"	"member4201@example.edu"
4202	"Jordan"	"Johnson"	
4203	"Taylor"	"Johnson"	"member4203@GMAIL.COM"
4204	"Morgan"	"Johnson"	"member4204@example.edu"
4205	"Casey"	"Johnson"	"member4205@example.edu"
4206	"Riley"	"Johnson"	"member4206@GMAIL.COM"
4207	"Cameron"	"Johnson"	"member4207@example.edu"
4208	"Jamie"	"Johnson"	"member4208@example.edu"
4209	"Parker"	"Johnson"	"member4209@GMAIL.COM"
4210	"Alex"	"Johnson"	"member4210@example.edu"
4211	"Avery"	"Smith"	"member4211@example.edu"
4212	"Jordan"	"Smith"	"member4212@GMAIL.COM"
4213	"Taylor"	"Smith"	
4214	"Morgan"	"Smith"	"member4214@example.edu"
4215	"Casey"	"Smith"	"member4215@GMAIL.COM"
4216	"Riley"	"Smith"	"member4216@example.edu"
4217	"Cameron"	"Smith"	"member4217@example.edu"
4218	"Jamie"	"Smith"	"member4218@GMAIL.COM"
4219	"Parker"	"Smith"	"member4219@example.edu"
4220	"Alex"	"Smith"	"member4220@example.edu"
4221	"Avery"	"Jones"	"member4221@GMAIL.COM"
4222	"Jordan"	"Jones"	"member4222@example.edu"
4223	"Taylor"	"Jones"	"member4223@example.edu"
4224	"Morgan"	"Jones"	
4241	"Avery"	"Garcia"	"member4241@example.edu"
4242	"Jordan"	"Garcia"	"member4242@GMAIL.COM"
4243	"Taylor"	"Garcia"	"member4243@example.edu"
4244	"Morgan"	"Garcia"	"member4244@example.edu"
4245	"Casey"	"Garcia"	"member4245@GMAIL.COM"
4246	"Riley"	"Garcia"	
4247	"Cameron"	"Garcia"	"member4247@example.edu"
4248	"Jamie"	"Garcia"	"member4248@GMAIL.COM"
4249	"Parker"	"Garcia"	"member4249@example.edu"
4250	"Alex"	"Garcia"	"member4250@example.edu"
4251	"Avery"	"Brown"	"member4251@GMAIL.COM"
4252	"Jordan"	"Brown"	"member4252@example.edu"
4254	"Morgan"	"Brown"	"member4254@GMAIL.COM"
4255	"Casey"	"Brown"	"member4255@example.edu"
4256	"Riley"	"Brown"	"member4256@example.edu"
4257	"Cameron"	"Brown"	
4258	"Jamie"	"Brown"	"member4258@example.edu"
4259	"Parker"	"Brown"	"member4259@example.edu"
4260	"Alex"	"Brown"	"member4260@GMAIL.COM"
4261	"Avery"	"Wilson"	"member4261@example.edu"
4262	"Jordan"	"Wilson"	"member4262@example.edu"
4263	"Taylor"	"Wilson"	"member4263@GMAIL.COM"
4264	"Morgan"	"Wilson"	"member4264@example.edu"
4265	"Casey"	"Wilson"	"member4265@example.edu"
4267	"Cameron"	"Wilson"	"member4267@example.edu"
4268	"Jamie"	"Wilson"	
4269	"Parker"	"Wilson"	"member4269@GMAIL.COM"
4270	"Alex"	"Wilson"	"member4270@example.edu"
4271	"Avery"	"Lee"	"member4271@example.edu"
4272	"Jordan"	"Lee"	"member4272@GMAIL.COM"
4273	"Taylor"	"Lee"	"member4273@example.edu"
4274	"Morgan"	"Lee"	"member4274@example.edu"
4275	"Casey"	"Lee"	"member4275@GMAIL.COM"
4276	"Riley"	"Lee"	"member4276@example.edu"
4277	"Cameron"	"Lee"	"member4277@example.edu"
4278	"Jamie"	"Lee"	"member4278@GMAIL.COM"
4280	"Alex"	"Lee"	"member4280@example.edu"
4281	"Avery"	"Davis"	"member4281@GMAIL.COM"
4282	"Jordan"	"Davis"	"member4282@example.edu"
4283	"Taylor"	"Davis"	"member4283@example.edu"
4284	"Morgan"	"Davis"	"member4284@GMAIL.COM"
4285	"Casey"	"Davis"	"member4285@example.edu"
4286	"Riley"	"Davis"	"member4286@example.edu"
4287	"Cameron"	"Davis"	"member4287@GMAIL.COM"
4288	"Jamie"	"Davis"	"member4288@example.edu"
4289	"Parker"	"Davis"	"member4289@example.edu"
4290	"Alex"	"Davis"	
4291	"Avery"	"Martin"	"member4291@example.edu"
4292	"Jordan"	"Martin"	"member4292@example.edu"
4293	"Taylor"	"Martin"	"member4293@GMAIL.COM"
4294	"Morgan"	"Martin"	"member4294@example.edu"
4295	"Casey"	"Martin"	"member4295@example.edu"
4296	"Riley"	"Martin"	"member4296@GMAIL.COM"
4297	"Cameron"	"Martin"	"member4297@example.edu"
4298	"Jamie"	"Martin"	"member4298@example.edu"
4299	"Parker"	"Martin"	"member4299@GMAIL.COM"
4300	"Alex"	"Martin"	"member4300@example.edu"
4301	"Avery"	"Johnson"	
4302	"Jordan"	"Johnson"	"member4302@GMAIL.COM"
4303	"Taylor"	"Johnson"	"member4303@example.edu"
4304	"Morgan"	"Johnson"	"member4304@example.edu"
4305	"Casey"	"Johnson"	"member4305@GMAIL.COM"
4306	"Riley"	"Johnson"	"member4306@example.edu"
4307	"Cameron"	"Johnson"	"member4307@example.edu"
4308	"Jamie"	"Johnson"	"member4308@GMAIL.COM"
4309	"Parker"	"Johnson"	"member4309@example.edu"
4310	"Alex"	"Johnson"	"member4310@example.edu"
4311	"Avery"	"Smith"	"member4311@GMAIL.COM"
4312	"Jordan"	"Smith"	
4313	"Taylor"	"Smith"	"member4313@example.edu"
4314	"Morgan"	"Smith"	"member4314@GMAIL.COM"
4315	"Casey"	"Smith"	"member4315@example.edu"
4316	"Riley"	"Smith"	"member4316@example.edu"
4317	"Cameron"	"Smith"	"member4317@GMAIL.COM"
4318	"Jamie"	"Smith"	"member4318@example.edu"
4319	"Parker"	"Smith"	"member4319@example.edu"
4320	"Alex"	"Smith"	"member4320@GMAIL.COM"
4361	"Avery"	"Wilson"	"member4361@example.edu"
4362	"Jordan"	"Wilson"	"member4362@GMAIL.COM"
4363	"Taylor"	"Wilson"	"member4363@example.edu"
4364	"Morgan"	"Wilson"	"member4364@example.edu"
4365	"Casey"	"Wilson"	"member4365@GMAIL.COM"
4366	"Riley"	"Wilson"	"member4366@example.edu"
4367	"Cameron"	"Wilson"	
4368	"Jamie"	"Wilson"	"member4368@GMAIL.COM"
4369	"Parker"	"Wilson"	"member4369@example.edu"
4370	"Alex"	"Wilson"	"member4370@example.edu"
4371	"Avery"	"Lee"	"member4371@GMAIL.COM"
4372	"Jordan"	"Lee"	"member4372@example.edu"
4374	"Morgan"	"Lee"	"member4374@GMAIL.COM"
4375	"Casey"	"Lee"	"member4375@example.edu"
4376	"Riley"	"Lee"	"member4376@example.edu"
4377	"Cameron"	"Lee"	"member4377@GMAIL.COM"
4378	"Jamie"	"Lee"	
4379	"Parker"	"Lee"	"member4379@example.edu"
4380	"Alex"	"Lee"	"member4380@GMAIL.COM"
4381	"Avery"	"Davis"	"member4381@example.edu"
4382	"Jordan"	"Davis"	"member4382@example.edu"
4383	"Taylor"	"Davis"	"member4383@GMAIL.COM"
4384	"Morgan"	"Davis"	"member4384@example.edu"
4385	"Casey"	"Davis"	"member4385@example.edu"
4387	"Cameron"	"Davis"	"member4387@example.edu"
4388	"Jamie"	"Davis"	"member4388@example.edu"
4389	"Parker"	"Davis"	
4390	"Alex"	"Davis"	"member4390@example.edu"
4391	"Avery"	"Martin"	"member4391@example.edu"
4392	"Jordan"	"Martin"	"member4392@GMAIL.COM"
4393	"Taylor"	"Martin"	"member4393@example.edu"
4394	"Morgan"	"Martin"	"member4394@example.edu"
4395	"Casey"	"Martin"	"member4395@GMAIL.COM"
4396	"Riley"	"Martin"	"member4396@example.edu"
4397	"Cameron"	"Martin"	"member4397@example.edu"
4398	"Jamie"	"Martin"	"member4398@GMAIL.COM"
4400	"Alex"	"Martin"	
4401	"Avery"	"Johnson"	"member4401@GMAIL.COM"
4402	"Jordan"	"Johnson"	"member4402@example.edu"
4403	"Taylor"	"Johnson"	"member4403@example.edu"
4404	"Morgan"	"Johnson"	"member4404@GMAIL.COM"
4405	"Casey"	"Johnson"	"member4405@example.edu"
4406	"Riley"	"Johnson"	"member4406@example.edu"
4407	"Cameron"	"Johnson"	"member4407@GMAIL.COM"
4408	"Jamie"	"Johnson"	"member4408@example.edu"
4409	"Parker"	"Johnson"	"member4409@example.edu"
4410	"Alex"	"Johnson"	"member4410@GMAIL.COM"
4411	"Avery"	"Smith"	
4412	"Jordan"	"Smith"	"member4412@example.edu"
4413	"Taylor"	"Smith"	"member4413@GMAIL.COM"
4414	"Morgan"	"Smith"	"member4414@example.edu"
4415	"Casey"	"Smith"	"member4415@example.edu"
4416	"Riley"	"Smith"	"member4416@GMAIL.COM"
4417	"Cameron"	"Smith"	"member4417@example.edu"
4418	"Jamie"	"Smith"	"member4418@example.edu"
4419	"Parker"	"Smith"	"member4419@GMAIL.COM"
4420	"Alex"	"Smith"	"member4420@example.edu"
4421	"Avery"	"Jones"	"member4421@example.edu"
4422	"Jordan"	"Jones"	
4423	"Taylor"	"Jones"	"member4423@example.edu"
4424	"Morgan"	"Jones"	"member4424@example.edu"
4441	"Avery"	"Garcia"	"member4441@example.edu"
4442	"Jordan"	"Garcia"	"member4442@example.edu"
4443	"Taylor"	"Garcia"	"member4443@GMAIL.COM"
4444	"Morgan"	"Garcia"	
4445	"Casey"	"Garcia"	"member4445@example.edu"
4446	"Riley"	"Garcia"	"member4446@GMAIL.COM"
4447	"Cameron"	"Garcia"	"member4447@example.edu"
4448	"Jamie"	"Garcia"	"member4448@example.edu"
4449	"Parker"	"Garcia"	"member4449@GMAIL.COM"
4450	"Alex"	"Garcia"	"member4450@example.edu"
4451	"Avery"	"Brown"	"member4451@example.edu"
4452	"Jordan"	"Brown"	"member4452@GMAIL.COM"
4454	"Morgan"	"Brown"	"member4454@example.edu"
4455	"Casey"	"Brown"	
4456	"Riley"	"Brown"	"member4456@example.edu"
4457	"Cameron"	"Brown"	"member4457@example.edu"
4458	"Jamie"	"Brown"	"member4458@GMAIL.COM"
4459	"Parker"	"Brown"	"member4459@example.edu"
4460	"Alex"	"Brown"	"member4460@example.edu"
4461	"Avery"	"Wilson"	"member4461@GMAIL.COM"
4462	"Jordan"	"Wilson"	"member4462@example.edu"
4463	"Taylor"	"Wilson"	"member4463@example.edu"
4464	"Morgan"	"Wilson"	"member4464@GMAIL.COM"
4465	"Casey"	"Wilson"	"member4465@example.edu"
4467	"Cameron"	"Wilson"	"member4467@GMAIL.COM"
4468	"Jamie"	"Wilson"	"member4468@example.edu"
4469	"Parker"	"Wilson"	"member4469@example.edu"
4470	"Alex"	"Wilson"	"member4470@GMAIL.COM"
4471	"Avery"	"Lee"	"member4471@example.edu"
4472	"Jordan"	"Lee"	"member4472@example.edu"
4473	"Taylor"	"Lee"	"member4473@GMAIL.COM"
4474	"Morgan"	"Lee"	"member4474@example.edu"
4475	"Casey"	"Lee"	"member4475@example.edu"
4476	"Riley"	"Lee"	"member4476@GMAIL.COM"
4477	"Cameron"	"Lee"	
4478	"Jamie"	"Lee"	"member4478@example.edu"
4480	"Alex"	"Lee"	"member4480@example.edu"
4481	"Avery"	"Davis"	"member4481@example.edu"
4482	"Jordan"	"Davis"	"member4482@GMAIL.COM"
4483	"Taylor"	"Davis"	"member4483@example.edu"
4484	"Morgan"	"Davis"	"member4484@example.edu"
4485	"Casey"	"Davis"	"member4485@GMAIL.COM"
4486	"Riley"	"Davis"	"member4486@example.edu"
4487	"Cameron"	"Davis"	"member4487@example.edu"
4488	"Jamie"	"Davis"	
4489	"Parker"	"Davis"	"member4489@example.edu"
4490	"Alex"	"Davis"	"member4490@example.edu"
4491	"Avery"	"Martin"	"member4491@GMAIL.COM"
4492	"Jordan"	"Martin"	"member4492@example.edu"
4493	"Taylor"	"Martin"	"member4493@example.edu"
4494	"Morgan"	"Martin"	"member4494@GMAIL.COM"
4495	"Casey"	"Martin"	"member4495@example.edu"
4496	"Riley"	"Martin"	"member4496@example.edu"
4497	"Cameron"	"Martin"	"member4497@GMAIL.COM"
4498	"Jamie"	"Martin"	"member4498@example.edu"
4499	"Parker"	"Martin"	
4500	"Alex"	"Martin"	"member4500@GMAIL.COM"
4501	"Avery"	"Johnson"	"member4501@example.edu"
4502	"Jordan"	"Johnson"	"member4502@example.edu"
4503	"Taylor"	"Johnson"	"member4503@GMAIL.COM"
4504	"Morgan"	"Johnson"	"member4504@example.edu"
4505	"Casey"	"Johnson"	"member4505@example.edu"
4506	"Riley"	"Johnson"	"member4506@GMAIL.COM"
4507	"Cameron"	"Johnson"	"member4507@example.edu"
4508	"Jamie"	"Johnson"	"member4508@example.edu"
4509	"Parker"	"Johnson"	"member4509@GMAIL.COM"
4510	"Alex"	"Johnson"	
4511	"Avery"	"Smith"	"member4511@example.edu"
4512	"Jordan"	"Smith"	"member4512@GMAIL.COM"
4513	"Taylor"	"Smith"	"member4513@example.edu"
4514	"Morgan"	"Smith"	"member4514@example.edu"
4515	"Casey"	"Smith"	"member4515@GMAIL.COM"
4516	"Riley"	"Smith"	"member4516@example.edu"
4517	"Cameron"	"Smith"	"member4517@example.edu"
4518	"Jamie"	"Smith"	"member4518@GMAIL.COM"
4519	"Parker"	"Smith"	"member4519@example.edu"
4520	"Alex"	"Smith"	"member4520@example.edu"
4561	"Avery"	"Wilson"	"member4561@example.edu"
4562	"Jordan"	"Wilson"	"member4562@example.edu"
4563	"Taylor"	"Wilson"	"member4563@GMAIL.COM"
4564	"Morgan"	"Wilson"	"member4564@example.edu"
4565	"Casey"	"Wilson"	
4566	"Riley"	"Wilson"	"member4566@GMAIL.COM"
4567	"Cameron"	"Wilson"	"member4567@example.edu"
4568	"Jamie"	"Wilson"	"member4568@example.edu"
4569	"Parker"	"Wilson"	"member4569@GMAIL.COM"
4570	"Alex"	"Wilson"	"member4570@example.edu"
4571	"Avery"	"Lee"	"member4571@example.edu"
4572	"Jordan"	"Lee"	"member4572@GMAIL.COM"
4574	"Morgan"	"Lee"	"member4574@example.edu"
4575	"Casey"	"Lee"	"member4575@GMAIL.COM"
4576	"Riley"	"Lee"	
4577	"Cameron"	"Lee"	"member4577@example.edu"
4578	"Jamie"	"Lee"	"member4578@GMAIL.COM"
4579	"Parker"	"Lee"	"member4579@example.edu"
4580	"Alex"	"Lee"	"member4580@example.edu"
4581	"Avery"	"Davis"	"member4581@GMAIL.COM"
4582	"Jordan"	"Davis"	"member4582@example.edu"
4583	"Taylor"	"Davis"	"member4583@example.edu"
4584	"Morgan"	"Davis"	"member4584@GMAIL.COM"
4585	"Casey"	"Davis"	"member4585@example.edu"
4587	"Cameron"	"Davis"	
4588	"Jamie"	"Davis"	"member4588@example.edu"
4589	"Parker"	"Davis"	"member4589@example.edu"
4590	"Alex"	"Davis"	"member4590@GMAIL.COM"
4591	"Avery"	"Martin"	"member4591@example.edu"
4592	"Jordan"	"Martin"	"member4592@example.edu"
4593	"Taylor"	"Martin"	"member4593@GMAIL.COM"
4594	"Morgan"	"Martin"	"member4594@example.edu"
4595	"Casey"	"Martin"	"member4595@example.edu"
4596	"Riley"	"Martin"	"member4596@GMAIL.COM"
4597	"Cameron"	"Martin"	"member4597@example.edu"
4598	"Jamie"	"Martin"	
4600	"Alex"	"Martin"	"member4600@example.edu"
4601	"Avery"	"Johnson"	"member4601@example.edu"
4602	"Jordan"	"Johnson"	"member4602@GMAIL.COM"
4603	"Taylor"	"Johnson"	"member4603@example.edu"
4604	"Morgan"	"Johnson"	"member4604@example.edu"
4605	"Casey"	"Johnson"	"member4605@GMAIL.COM"
4606	"Riley"	"Johnson"	"member4606@example.edu"
4607	"Cameron"	"Johnson"	"member4607@example.edu"
4608	"Jamie"	"Johnson"	"member4608@GMAIL.COM"
4609	"Parker"	"Johnson"	
4610	"Alex"	"Johnson"	"member4610@example.edu"
4611	"Avery"	"Smith"	"member4611@GMAIL.COM"
4612	"Jordan"	"Smith"	"member4612@example.edu"
4613	"Taylor"	"Smith"	"member4613@example.edu"
4614	"Morgan"	"Smith"	"member4614@GMAIL.COM"
4615	"Casey"	"Smith"	"member4615@example.edu"
4616	"Riley"	"Smith"	"member4616@example.edu"
4617	"Cameron"	"Smith"	"member4617@GMAIL.COM"
4618	"Jamie"	"Smith"	"member4618@example.edu"
4619	"Parker"	"Smith"	"member4619@example.edu"
4620	"Alex"	"Smith"	
4621	"Avery"	"Jones"	"member4621@example.edu"
4622	"Jordan"	"Jones"	"member4622@example.edu"
4623	"Taylor"	"Jones"	"member4623@GMAIL.COM"
4624	"Morgan"	"Jones"	"member4624@example.edu"
4641	"Avery"	"Garcia"	"member4641@GMAIL.COM"
4642	"Jordan"	"Garcia"	
4643	"Taylor"	"Garcia"	"member4643@example.edu"
4644	"Morgan"	"Garcia"	"member4644@GMAIL.COM"
4645	"Casey"	"Garcia"	"member4645@example.edu"
4646	"Riley"	"Garcia"	"member4646@example.edu"
4647	"Cameron"	"Garcia"	"member4647@GMAIL.COM"
4648	"Jamie"	"Garcia"	"member4648@example.edu"
4649	"Parker"	"Garcia"	"member4649@example.edu"
4650	"Alex"	"Garcia"	"member4650@GMAIL.COM"
4651	"Avery"	"Brown"	"member4651@example.edu"
4652	"Jordan"	"Brown"	"member4652@example.edu"
4654	"Morgan"	"Brown"	"member4654@example.edu"
4655	"Casey"	"Brown"	"member4655@example.edu"
4656	"Riley"	"Brown"	"member4656@GMAIL.COM"
4657	"Cameron"	"Brown"	"member4657@example.edu"
4658	"Jamie"	"Brown"	"member4658@example.edu"
4659	"Parker"	"Brown"	"member4659@GMAIL.COM"
4660	"Alex"	"Brown"	"member4660@example.edu"
4661	"Avery"	"Wilson"	"member4661@example.edu"
4662	"Jordan"	"Wilson"	"member4662@GMAIL.COM"
4663	"Taylor"	"Wilson"	"member4663@example.edu"
4664	"Morgan"	"Wilson"	
4665	"Casey"	"Wilson"	"member4665@GMAIL.COM"
4667	"Cameron"	"Wilson"	"member4667@example.edu"
4668	"Jamie"	"Wilson"	"member4668@GMAIL.COM"
4669	"Parker"	"Wilson"	"member4669@example.edu"
4670	"Alex"	"Wilson"	"member4670@example.edu"
4671	"Avery"	"Lee"	"member4671@GMAIL.COM"
4672	"Jordan"	"Lee"	"member4672@example.edu"
4673	"Taylor"	"Lee"	"member4673@example.edu"
4674	"Morgan"	"Lee"	"member4674@GMAIL.COM"
4675	"Casey"	"Lee"	
4676	"Riley"	"Lee"	"member4676@example.edu"
4677	"Cameron"	"Lee"	"member4677@GMAIL.COM"
4678	"Jamie"	"Lee"	"member4678@example.edu"
4680	"Alex"	"Lee"	"member4680@GMAIL.COM"
4681	"Avery"	"Davis"	"member4681@example.edu"
4682	"Jordan"	"Davis"	"member4682@example.edu"
4683	"Taylor"	"Davis"	"member4683@GMAIL.COM"
4684	"Morgan"	"Davis"	"member4684@example.edu"
4685	"Casey"	"Davis"	"member4685@example.edu"
4686	"Riley"	"Davis"	
4687	"Cameron"	"Davis"	"member4687@example.edu"
4688	"Jamie"	"Davis"	"member4688@example.edu"
4689	"Parker"	"Davis"	"member4689@GMAIL.COM"
4690	"Alex"	"Davis"	"member4690@example.edu"
4691	"Avery"	"Martin"	"member4691@example.edu"
4692	"Jordan"	"Martin"	"member4692@GMAIL.COM"
4693	"Taylor"	"Martin"	"member4693@example.edu"
4694	"Morgan"	"Martin"	"member4694@example.edu"
4695	"Casey"	"Martin"	"member4695@GMAIL.COM"
4696	"Riley"	"Martin"	"member4696@example.edu"
4697	"Cameron"	"Martin"	
4698	"Jamie"	"Martin"	"member4698@GMAIL.COM"
4699	"Parker"	"Martin"	"member4699@example.edu"
4700	"Alex"	"Martin"	"member4700@example.edu"
4701	"Avery"	"Johnson"	"member4701@GMAIL.COM"
4702	"Jordan"	"Johnson"	"member4702@example.edu"
4703	"Taylor"	"Johnson"	"member4703@example.edu"
4704	"Morgan"	"Johnson"	"member4704@GMAIL.COM"
4705	"Casey"	"Johnson"	"member4705@example.edu"
4706	"Riley"	"Johnson"	"member4706@example.edu"
4707	"Cameron"	"Johnson"	"member4707@GMAIL.COM"
4708	"Jamie"	"Johnson"	
4709	"Parker"	"Johnson"	"member4709@example.edu"
4710	"Alex"	"Johnson"	"member4710@GMAIL.COM"
4711	"Avery"	"Smith"	"member4711@example.edu"
4712	"Jordan"	"Smith"	"member4712@example.edu"
4713	"Taylor"	"Smith"	"member4713@GMAIL.COM"
4714	"Morgan"	"Smith"	"member4714@example.edu"
4715	"Casey"	"Smith"	"member4715@example.edu"
4716	"Riley"	"Smith"	"member4716@GMAIL.COM"
4717	"Cameron"	"Smith"	"member4717@example.edu"
4718	"Jamie"	"Smith"	"member4718@example.edu"
4719	"Parker"	"Smith"	
4720	"Alex"	"Smith"	"member4720@example.edu"
4761	"Avery"	"Wilson"	"member4761@GMAIL.COM"
4762	"Jordan"	"Wilson"	"member4762@example.edu"
4763	"Taylor"	"Wilson"	
4764	"Morgan"	"Wilson"	"member4764@GMAIL.COM"
4765	"Casey"	"Wilson"	"member4765@example.edu"
4766	"Riley"	"Wilson"	"member4766@example.edu"
4767	"Cameron"	"Wilson"	"member4767@GMAIL.COM"
4768	"Jamie"	"Wilson"	"member4768@example.edu"
4769	"Parker"	"Wilson"	"member4769@example.edu"
4770	"Alex"	"Wilson"	"member4770@GMAIL.COM"
4771	"Avery"	"Lee"	"member4771@example.edu"
4772	"Jordan"	"Lee"	"member4772@example.edu"
4774	"Morgan"	"Lee"	
4775	"Casey"	"Lee"	"member4775@example.edu"
4776	"Riley"	"Lee"	"member4776@GMAIL.COM"
4777	"Cameron"	"Lee"	"member4777@example.edu"
4778	"Jamie"	"Lee"	"member4778@example.edu"
4779	"Parker"	"Lee"	"member4779@GMAIL.COM"
4780	"Alex"	"Lee"	"member4780@example.edu"
4781	"Avery"	"Davis"	"member4781@example.edu"
4782	"Jordan"	"Davis"	"member4782@GMAIL.COM"
4783	"Taylor"	"Davis"	"member4783@example.edu"
4784	"Morgan"	"Davis"	"member4784@example.edu"
4785	"Casey"	"Davis"	
4787	"Cameron"	"Davis"	"member4787@example.edu"
4788	"Jamie"	"Davis"	"member4788@GMAIL.COM"
4789	"Parker"	"Davis"	"member4789@example.edu"
4790	"Alex"	"Davis"	"member4790@example.edu"
4791	"Avery"	"Martin"	"member4791@GMAIL.COM"
4792	"Jordan"	"Martin"	"member4792@example.edu"
4793	"Taylor"	"Martin"	"member4793@example.edu"
4794	"Morgan"	"Martin"	"member4794@GMAIL.COM"
4795	"Casey"	"Martin"	"member4795@example.edu"
4796	"Riley"	"Martin"	
4797	"Cameron"	"Martin"	"member4797@GMAIL.COM"
4798	"Jamie"	"Martin"	"member4798@example.edu"
4800	"Alex"	"Martin"	"member4800@GMAIL.COM"
4801	"Avery"	"Johnson"	"member4801@example.edu"
4802	"Jordan"	"Johnson"	"member4802@example.edu"
4803	"Taylor"	"Johnson"	"member4803@GMAIL.COM"
4804	"Morgan"	"Johnson"	"member4804@example.edu"
4805	"Casey"	"Johnson"	"member4805@example.edu"
4806	"Riley"	"Johnson"	"member4806@GMAIL.COM"
4807	"Cameron"	"Johnson"	
4808	"Jamie"	"Johnson"	"member4808@example.edu"
4809	"Parker"	"Johnson"	"member4809@GMAIL.COM"
4810	"Alex"	"Johnson"	"member4810@example.edu"
4811	"Avery"	"Smith"	"member4811@example.edu"
4812	"Jordan"	"Smith"	"member4812@GMAIL.COM"
4813	"Taylor"	"Smith"	"member4813@example.edu"
4814	"Morgan"	"Smith"	"member4814@example.edu"
4815	"Casey"	"Smith"	"member4815@GMAIL.COM"
4816	"Riley"	"Smith"	"member4816@example.edu"
4817	"Cameron"	"Smith"	"member4817@example.edu"
4818	"Jamie"	"Smith"	
4819	"Parker"	"Smith"	"member4819@example.edu"
4820	"Alex"	"Smith"	"member4820@example.edu"
4821	"Avery"	"Jones"	"member4821@GMAIL.COM"
4822	"Jordan"	"Jones"	"member4822@example.edu"
4823	"Taylor"	"Jones"	"member4823@example.edu"
4824	"Morgan"	"Jones"	"member4824@GMAIL.COM"
4841	"Avery"	"Garcia"	"member4841@example.edu"
4842	"Jordan"	"Garcia"	"member4842@GMAIL.COM"
4843	"Taylor"	"Garcia"	"member4843@example.edu"
4844	"Morgan"	"Garcia"	"member4844@example.edu"
4845	"Casey"	"Garcia"	"member4845@GMAIL.COM"
4846	"Riley"	"Garcia"	"member4846@example.edu"
4847	"Cameron"	"Garcia"	"member4847@example.edu"
4848	"Jamie"	"Garcia"	"member4848@GMAIL.COM"
4849	"Parker"	"Garcia"	"member4849@example.edu"
4850	"Alex"	"Garcia"	"member4850@example.edu"
4851	"Avery"	"Brown"	
4852	"Jordan"	"Brown"	"member4852@example.edu"
4854	"Morgan"	"Brown"	"member4854@GMAIL.COM"
4855	"Casey"	"Brown"	"member4855@example.edu"
4856	"Riley"	"Brown"	"member4856@example.edu"
4857	"Cameron"	"Brown"	"member4857@GMAIL.COM"
4858	"Jamie"	"Brown"	"member4858@example.edu"
4859	"Parker"	"Brown"	"member4859@example.edu"
4860	"Alex"	"Brown"	"member4860@GMAIL.COM"
4861	"Avery"	"Wilson"	"member4861@example.edu"
4862	"Jordan"	"Wilson"	
4863	"Taylor"	"Wilson"	"member4863@GMAIL.COM"
4864	"Morgan"	"Wilson"	"member4864@example.edu"
4865	"Casey"	"Wilson"	"member4865@example.edu"
4867	"Cameron"	"Wilson"	"member4867@example.edu"
4868	"Jamie"	"Wilson"	"member4868@example.edu"
4869	"Parker"	"Wilson"	"member4869@GMAIL.COM"
4870	"Alex"	"Wilson"	"member4870@example.edu"
4871	"Avery"	"Lee"	"member4871@example.edu"
4872	"Jordan"	"Lee"	"member4872@GMAIL.COM"
4873	"Taylor"	"Lee"	
4874	"Morgan"	"Lee"	"member4874@example.edu"
4875	"Casey"	"Lee"	"member4875@GMAIL.COM"
4876	"Riley"	"Lee"	"member4876@example.edu"
4877	"Cameron"	"Lee"	"member4877@example.edu"
4878	"Jamie"	"Lee"	"member4878@GMAIL.COM"
4880	"Alex"	"Lee"	"member4880@example.edu"
4881	"Avery"	"Davis"	"member4881@GMAIL.COM"
4882	"Jordan"	"Davis"	"member4882@example.edu"
4883	"Taylor"	"Davis"	"member4883@example.edu"
4884	"Morgan"	"Davis"	
4885	"Casey"	"Davis"	"member4885@example.edu"
4886	"Riley"	"Davis"	"member4886@example.edu"
4887	"Cameron"	"Davis"	"member4887@GMAIL.COM"
4888	"Jamie"	"Davis"	"member4888@example.edu"
4889	"Parker"	"Davis"	"member4889@example.edu"
4890	"Alex"	"Davis"	"member4890@GMAIL.COM"
4891	"Avery"	"Martin"	"member4891@example.edu"
4892	"Jordan"	"Martin"	"member4892@example.edu"
4893	"Taylor"	"Martin"	"member4893@GMAIL.COM"
4894	"Morgan"	"Martin"	"member4894@example.edu"
4895	"Casey"	"Martin"	
4896	"Riley"	"Martin"	"member4896@GMAIL.COM"
4897	"Cameron"	"Martin"	"member4897@example.edu"
4898	"Jamie"	"Martin"	"member4898@example.edu"
4899	"Parker"	"Martin"	"member4899@GMAIL.COM"
4900	"Alex"	"Martin"	"member4900@example.edu"
4901	"Avery"	"Johnson"	"member4901@example.edu"
4902	"Jordan"	"Johnson"	"member4902@GMAIL.COM"
4903	"Taylor"	"Johnson"	"member4903@example.edu"
4904	"Morgan"	"Johnson"	"member4904@example.edu"
4905	"Casey"	"Johnson"	"member4905@GMAIL.COM"
4906	"Riley"	"Johnson"	
4907	"Cameron"	"Johnson"	"member4907@example.edu"
4908	"Jamie"	"Johnson"	"member4908@GMAIL.COM"
4909	"Parker"	"Johnson"	"member4909@example.edu"
4910	"Alex"	"Johnson"	"member4910@example.edu"
4911	"Avery"	"Smith"	"member4911@GMAIL.COM"
4912	"Jordan"	"Smith"	"member4912@example.edu"
4913	"Taylor"	"Smith"	"member4913@example.edu"
4914	"Morgan"	"Smith"	"member4914@GMAIL.COM"
4915	"Casey"	"Smith"	"member4915@example.edu"
4916	"Riley"	"Smith"	"member4916@example.edu"
4917	"Cameron"	"Smith"	
4918	"Jamie"	"Smith"	"member4918@example.edu"
4919	"Parker"	"Smith"	"member4919@example.edu"
4920	"Alex"	"Smith"	"member4920@GMAIL.COM"
4961	"Avery"	"Wilson"	
4962	"Jordan"	"Wilson"	"member4962@GMAIL.COM"
4963	"Taylor"	"Wilson"	"member4963@example.edu"
4964	"Morgan"	"Wilson"	"member4964@example.edu"
4965	"Casey"	"Wilson"	"member4965@GMAIL.COM"
4966	"Riley"	"Wilson"	"member4966@example.edu"
4967	"Cameron"	"Wilson"	"member4967@example.edu"
4968	"Jamie"	"Wilson"	"member4968@GMAIL.COM"
4969	"Parker"	"Wilson"	"member4969@example.edu"
4970	"Alex"	"Wilson"	"member4970@example.edu"
4971	"Avery"	"Lee"	"member4971@GMAIL.COM"
4972	"Jordan"	"Lee"	
4974	"Morgan"	"Lee"	"member4974@GMAIL.COM"
4975	"Casey"	"Lee"	"member4975@example.edu"
4976	"Riley"	"Lee"	"member4976@example.edu"
4977	"Cameron"	"Lee"	"member4977@GMAIL.COM"
4978	"Jamie"	"Lee"	"member4978@example.edu"
4979	"Parker"	"Lee"	"member4979@example.edu"
4980	"Alex"	"Lee"	"member4980@GMAIL.COM"
4981	"Avery"	"Davis"	"member4981@example.edu"
4982	"Jordan"	"Davis"	"member4982@example.edu"
4983	"Taylor"	"Davis"	
4984	"Morgan"	"Davis"	"member4984@example.edu"
4985	"Casey"	"Davis"	"member4985@example.edu"
4987	"Cameron"	"Davis"	"member4987@example.edu"
4988	"Jamie"	"Davis"	"member4988@example.edu"
4989	"Parker"	"Davis"	"member4989@GMAIL.COM"
4990	"Alex"	"Davis"	"member4990@example.edu"
4991	"Avery"	"Martin"	"member4991@example.edu"
4992	"Jordan"	"Martin"	"member4992@GMAIL.COM"
4993	"Taylor"	"Martin"	"member4993@example.edu"
4994	"Morgan"	"Martin"	
4995	"Casey"	"Martin"	"member4995@GMAIL.COM"
4996	"Riley"	"Martin"	"member4996@example.edu"
4997	"Cameron"	"Martin"	"member4997@example.edu"
4998	"Jamie"	"Martin"	"member4998@GMAIL.COM"
5000	"Alex"	"Martin"	"member5000@example.edu"


10. List every showtime and any matching ticket customer_id, including showtimes with no tickets. A guest ticket has a NULL customer_id; include ticket_id so it can be distinguished from an unsold showtime.
SELECT
    s.showtime_id,
    s.show_date,
    s.start_time,
    t.ticket_id,
    t.customer_id
FROM showtimes s
LEFT JOIN tickets t
    ON s.showtime_id = t.showtime_id
ORDER BY
    s.showtime_id,
    t.ticket_id;
1	"2026-11-23"	"10:00:00"	1	1
1	"2026-11-23"	"10:00:00"	2	2
1	"2026-11-23"	"10:00:00"	3	3
1	"2026-11-23"	"10:00:00"	4	4
1	"2026-11-23"	"10:00:00"	5	5
1	"2026-11-23"	"10:00:00"	6	6
1	"2026-11-23"	"10:00:00"	7	7
1	"2026-11-23"	"10:00:00"	8	8
1	"2026-11-23"	"10:00:00"	9	9
1	"2026-11-23"	"10:00:00"	10	10
1	"2026-11-23"	"10:00:00"	11	11
1	"2026-11-23"	"10:00:00"	12	12
1	"2026-11-23"	"10:00:00"	13	
1	"2026-11-23"	"10:00:00"	14	14
1	"2026-11-23"	"10:00:00"	15	15
1	"2026-11-23"	"10:00:00"	16	16
2	"2026-11-23"	"14:00:00"	17	81
2	"2026-11-23"	"14:00:00"	18	82
2	"2026-11-23"	"14:00:00"	19	83
2	"2026-11-23"	"14:00:00"	20	84
2	"2026-11-23"	"14:00:00"	21	85
2	"2026-11-23"	"14:00:00"	22	86
2	"2026-11-23"	"14:00:00"	23	87
2	"2026-11-23"	"14:00:00"	24	88
2	"2026-11-23"	"14:00:00"	25	89
2	"2026-11-23"	"14:00:00"	26	90
2	"2026-11-23"	"14:00:00"	27	91
2	"2026-11-23"	"14:00:00"	28	92
2	"2026-11-23"	"14:00:00"	29	
2	"2026-11-23"	"14:00:00"	30	94
2	"2026-11-23"	"14:00:00"	31	95
2	"2026-11-23"	"14:00:00"	32	96
2	"2026-11-23"	"14:00:00"	33	97
2	"2026-11-23"	"14:00:00"	34	98
2	"2026-11-23"	"14:00:00"	35	99
2	"2026-11-23"	"14:00:00"	36	100
2	"2026-11-23"	"14:00:00"	37	101
2	"2026-11-23"	"14:00:00"	38	102
2	"2026-11-23"	"14:00:00"	39	103
2	"2026-11-23"	"14:00:00"	40	104
2	"2026-11-23"	"14:00:00"	41	105
2	"2026-11-23"	"14:00:00"	42	
2	"2026-11-23"	"14:00:00"	43	107
2	"2026-11-23"	"14:00:00"	44	108
2	"2026-11-23"	"14:00:00"	45	109
2	"2026-11-23"	"14:00:00"	46	110
2	"2026-11-23"	"14:00:00"	47	111
2	"2026-11-23"	"14:00:00"	48	112
2	"2026-11-23"	"14:00:00"	49	113
2	"2026-11-23"	"14:00:00"	50	114
2	"2026-11-23"	"14:00:00"	51	115
2	"2026-11-23"	"14:00:00"	52	116
2	"2026-11-23"	"14:00:00"	53	117
2	"2026-11-23"	"14:00:00"	54	118
2	"2026-11-23"	"14:00:00"	55	
2	"2026-11-23"	"14:00:00"	56	120
3	"2026-11-23"	"18:00:00"	57	161
3	"2026-11-23"	"18:00:00"	58	162
3	"2026-11-23"	"18:00:00"	59	163
3	"2026-11-23"	"18:00:00"	60	164
3	"2026-11-23"	"18:00:00"	61	165
3	"2026-11-23"	"18:00:00"	62	166
3	"2026-11-23"	"18:00:00"	63	167
3	"2026-11-23"	"18:00:00"	64	168
3	"2026-11-23"	"18:00:00"	65	169
3	"2026-11-23"	"18:00:00"	66	170
3	"2026-11-23"	"18:00:00"	67	171
3	"2026-11-23"	"18:00:00"	68	172
3	"2026-11-23"	"18:00:00"	69	
3	"2026-11-23"	"18:00:00"	70	174
3	"2026-11-23"	"18:00:00"	71	175
3	"2026-11-23"	"18:00:00"	72	176
3	"2026-11-23"	"18:00:00"	73	177
3	"2026-11-23"	"18:00:00"	74	178
3	"2026-11-23"	"18:00:00"	75	179
3	"2026-11-23"	"18:00:00"	76	180
3	"2026-11-23"	"18:00:00"	77	181
3	"2026-11-23"	"18:00:00"	78	182
3	"2026-11-23"	"18:00:00"	79	183
3	"2026-11-23"	"18:00:00"	80	184
3	"2026-11-23"	"18:00:00"	81	185
3	"2026-11-23"	"18:00:00"	82	
3	"2026-11-23"	"18:00:00"	83	187
3	"2026-11-23"	"18:00:00"	84	188
3	"2026-11-23"	"18:00:00"	85	189
3	"2026-11-23"	"18:00:00"	86	190
3	"2026-11-23"	"18:00:00"	87	191
3	"2026-11-23"	"18:00:00"	88	192
3	"2026-11-23"	"18:00:00"	89	193
3	"2026-11-23"	"18:00:00"	90	194
3	"2026-11-23"	"18:00:00"	91	195
3	"2026-11-23"	"18:00:00"	92	196
3	"2026-11-23"	"18:00:00"	93	197
3	"2026-11-23"	"18:00:00"	94	198
3	"2026-11-23"	"18:00:00"	95	
3	"2026-11-23"	"18:00:00"	96	200
3	"2026-11-23"	"18:00:00"	97	201
3	"2026-11-23"	"18:00:00"	98	202
3	"2026-11-23"	"18:00:00"	99	203
3	"2026-11-23"	"18:00:00"	100	204
3	"2026-11-23"	"18:00:00"	101	205
3	"2026-11-23"	"18:00:00"	102	206
3	"2026-11-23"	"18:00:00"	103	207
3	"2026-11-23"	"18:00:00"	104	208
3	"2026-11-23"	"18:00:00"	105	209
3	"2026-11-23"	"18:00:00"	106	210
3	"2026-11-23"	"18:00:00"	107	211
3	"2026-11-23"	"18:00:00"	108	
3	"2026-11-23"	"18:00:00"	109	213
3	"2026-11-23"	"18:00:00"	110	214
3	"2026-11-23"	"18:00:00"	111	215
3	"2026-11-23"	"18:00:00"	112	216
3	"2026-11-23"	"18:00:00"	113	217
3	"2026-11-23"	"18:00:00"	114	218
3	"2026-11-23"	"18:00:00"	115	219
3	"2026-11-23"	"18:00:00"	116	220
3	"2026-11-23"	"18:00:00"	117	221
3	"2026-11-23"	"18:00:00"	118	222
3	"2026-11-23"	"18:00:00"	119	223
3	"2026-11-23"	"18:00:00"	120	224
4	"2026-11-23"	"10:00:00"	121	241
4	"2026-11-23"	"10:00:00"	122	242
4	"2026-11-23"	"10:00:00"	123	243
4	"2026-11-23"	"10:00:00"	124	244
4	"2026-11-23"	"10:00:00"	125	245
4	"2026-11-23"	"10:00:00"	126	246
4	"2026-11-23"	"10:00:00"	127	247
4	"2026-11-23"	"10:00:00"	128	248
4	"2026-11-23"	"10:00:00"	129	249
4	"2026-11-23"	"10:00:00"	130	250
4	"2026-11-23"	"10:00:00"	131	251
4	"2026-11-23"	"10:00:00"	132	252
4	"2026-11-23"	"10:00:00"	133	
4	"2026-11-23"	"10:00:00"	134	254
4	"2026-11-23"	"10:00:00"	135	255
4	"2026-11-23"	"10:00:00"	136	256
4	"2026-11-23"	"10:00:00"	137	257
4	"2026-11-23"	"10:00:00"	138	258
4	"2026-11-23"	"10:00:00"	139	259
4	"2026-11-23"	"10:00:00"	140	260
4	"2026-11-23"	"10:00:00"	141	261
4	"2026-11-23"	"10:00:00"	142	262
4	"2026-11-23"	"10:00:00"	143	263
4	"2026-11-23"	"10:00:00"	144	264
4	"2026-11-23"	"10:00:00"	145	265
4	"2026-11-23"	"10:00:00"	146	
4	"2026-11-23"	"10:00:00"	147	267
4	"2026-11-23"	"10:00:00"	148	268
4	"2026-11-23"	"10:00:00"	149	269
4	"2026-11-23"	"10:00:00"	150	270
4	"2026-11-23"	"10:00:00"	151	271
4	"2026-11-23"	"10:00:00"	152	272
4	"2026-11-23"	"10:00:00"	153	273
4	"2026-11-23"	"10:00:00"	154	274
4	"2026-11-23"	"10:00:00"	155	275
4	"2026-11-23"	"10:00:00"	156	276
4	"2026-11-23"	"10:00:00"	157	277
4	"2026-11-23"	"10:00:00"	158	278
4	"2026-11-23"	"10:00:00"	159	
4	"2026-11-23"	"10:00:00"	160	280
4	"2026-11-23"	"10:00:00"	161	281
4	"2026-11-23"	"10:00:00"	162	282
4	"2026-11-23"	"10:00:00"	163	283
4	"2026-11-23"	"10:00:00"	164	284
4	"2026-11-23"	"10:00:00"	165	285
4	"2026-11-23"	"10:00:00"	166	286
4	"2026-11-23"	"10:00:00"	167	287
4	"2026-11-23"	"10:00:00"	168	288
4	"2026-11-23"	"10:00:00"	169	289
4	"2026-11-23"	"10:00:00"	170	290
4	"2026-11-23"	"10:00:00"	171	291
4	"2026-11-23"	"10:00:00"	172	
4	"2026-11-23"	"10:00:00"	173	293
4	"2026-11-23"	"10:00:00"	174	294
4	"2026-11-23"	"10:00:00"	175	295
4	"2026-11-23"	"10:00:00"	176	296
4	"2026-11-23"	"10:00:00"	177	297
4	"2026-11-23"	"10:00:00"	178	298
4	"2026-11-23"	"10:00:00"	179	299
4	"2026-11-23"	"10:00:00"	180	300
4	"2026-11-23"	"10:00:00"	181	301
4	"2026-11-23"	"10:00:00"	182	302
4	"2026-11-23"	"10:00:00"	183	303
4	"2026-11-23"	"10:00:00"	184	304
4	"2026-11-23"	"10:00:00"	185	
4	"2026-11-23"	"10:00:00"	186	306
4	"2026-11-23"	"10:00:00"	187	307
4	"2026-11-23"	"10:00:00"	188	308
4	"2026-11-23"	"10:00:00"	189	309
4	"2026-11-23"	"10:00:00"	190	310
4	"2026-11-23"	"10:00:00"	191	311
4	"2026-11-23"	"10:00:00"	192	312
4	"2026-11-23"	"10:00:00"	193	313
4	"2026-11-23"	"10:00:00"	194	314
4	"2026-11-23"	"10:00:00"	195	315
4	"2026-11-23"	"10:00:00"	196	316
4	"2026-11-23"	"10:00:00"	197	317
4	"2026-11-23"	"10:00:00"	198	
4	"2026-11-23"	"10:00:00"	199	319
4	"2026-11-23"	"10:00:00"	200	320
5	"2026-11-23"	"14:00:00"		
6	"2026-11-23"	"18:00:00"	201	401
6	"2026-11-23"	"18:00:00"	202	402
6	"2026-11-23"	"18:00:00"	203	403
6	"2026-11-23"	"18:00:00"	204	404
6	"2026-11-23"	"18:00:00"	205	405
6	"2026-11-23"	"18:00:00"	206	406
6	"2026-11-23"	"18:00:00"	207	407
6	"2026-11-23"	"18:00:00"	208	408
6	"2026-11-23"	"18:00:00"	209	409
6	"2026-11-23"	"18:00:00"	210	410
6	"2026-11-23"	"18:00:00"	211	411
6	"2026-11-23"	"18:00:00"	212	412
6	"2026-11-23"	"18:00:00"	213	
6	"2026-11-23"	"18:00:00"	214	414
6	"2026-11-23"	"18:00:00"	215	415
6	"2026-11-23"	"18:00:00"	216	416
7	"2026-11-23"	"10:00:00"	217	481
7	"2026-11-23"	"10:00:00"	218	482
7	"2026-11-23"	"10:00:00"	219	483
7	"2026-11-23"	"10:00:00"	220	484
7	"2026-11-23"	"10:00:00"	221	485
7	"2026-11-23"	"10:00:00"	222	486
7	"2026-11-23"	"10:00:00"	223	487
7	"2026-11-23"	"10:00:00"	224	488
7	"2026-11-23"	"10:00:00"	225	489
7	"2026-11-23"	"10:00:00"	226	490
7	"2026-11-23"	"10:00:00"	227	491
7	"2026-11-23"	"10:00:00"	228	492
7	"2026-11-23"	"10:00:00"	229	
7	"2026-11-23"	"10:00:00"	230	494
7	"2026-11-23"	"10:00:00"	231	495
7	"2026-11-23"	"10:00:00"	232	496
7	"2026-11-23"	"10:00:00"	233	497
7	"2026-11-23"	"10:00:00"	234	498
7	"2026-11-23"	"10:00:00"	235	499
7	"2026-11-23"	"10:00:00"	236	500
7	"2026-11-23"	"10:00:00"	237	501
7	"2026-11-23"	"10:00:00"	238	502
7	"2026-11-23"	"10:00:00"	239	503
7	"2026-11-23"	"10:00:00"	240	504
7	"2026-11-23"	"10:00:00"	241	505
7	"2026-11-23"	"10:00:00"	242	
7	"2026-11-23"	"10:00:00"	243	507
7	"2026-11-23"	"10:00:00"	244	508
7	"2026-11-23"	"10:00:00"	245	509
7	"2026-11-23"	"10:00:00"	246	510
7	"2026-11-23"	"10:00:00"	247	511
7	"2026-11-23"	"10:00:00"	248	512
7	"2026-11-23"	"10:00:00"	249	513
7	"2026-11-23"	"10:00:00"	250	514
7	"2026-11-23"	"10:00:00"	251	515
7	"2026-11-23"	"10:00:00"	252	516
7	"2026-11-23"	"10:00:00"	253	517
7	"2026-11-23"	"10:00:00"	254	518
7	"2026-11-23"	"10:00:00"	255	
7	"2026-11-23"	"10:00:00"	256	520
8	"2026-11-23"	"14:00:00"	257	561
8	"2026-11-23"	"14:00:00"	258	562
8	"2026-11-23"	"14:00:00"	259	563
8	"2026-11-23"	"14:00:00"	260	564
8	"2026-11-23"	"14:00:00"	261	565
8	"2026-11-23"	"14:00:00"	262	566
8	"2026-11-23"	"14:00:00"	263	567
8	"2026-11-23"	"14:00:00"	264	568
8	"2026-11-23"	"14:00:00"	265	569
8	"2026-11-23"	"14:00:00"	266	570
8	"2026-11-23"	"14:00:00"	267	571
8	"2026-11-23"	"14:00:00"	268	572
8	"2026-11-23"	"14:00:00"	269	
8	"2026-11-23"	"14:00:00"	270	574
8	"2026-11-23"	"14:00:00"	271	575
8	"2026-11-23"	"14:00:00"	272	576
8	"2026-11-23"	"14:00:00"	273	577
8	"2026-11-23"	"14:00:00"	274	578
8	"2026-11-23"	"14:00:00"	275	579
8	"2026-11-23"	"14:00:00"	276	580
8	"2026-11-23"	"14:00:00"	277	581
8	"2026-11-23"	"14:00:00"	278	582
8	"2026-11-23"	"14:00:00"	279	583
8	"2026-11-23"	"14:00:00"	280	584
8	"2026-11-23"	"14:00:00"	281	585
8	"2026-11-23"	"14:00:00"	282	
8	"2026-11-23"	"14:00:00"	283	587
8	"2026-11-23"	"14:00:00"	284	588
8	"2026-11-23"	"14:00:00"	285	589
8	"2026-11-23"	"14:00:00"	286	590
8	"2026-11-23"	"14:00:00"	287	591
8	"2026-11-23"	"14:00:00"	288	592
8	"2026-11-23"	"14:00:00"	289	593
8	"2026-11-23"	"14:00:00"	290	594
8	"2026-11-23"	"14:00:00"	291	595
8	"2026-11-23"	"14:00:00"	292	596
8	"2026-11-23"	"14:00:00"	293	597
8	"2026-11-23"	"14:00:00"	294	598
8	"2026-11-23"	"14:00:00"	295	
8	"2026-11-23"	"14:00:00"	296	600
8	"2026-11-23"	"14:00:00"	297	601
8	"2026-11-23"	"14:00:00"	298	602
8	"2026-11-23"	"14:00:00"	299	603
8	"2026-11-23"	"14:00:00"	300	604
8	"2026-11-23"	"14:00:00"	301	605
8	"2026-11-23"	"14:00:00"	302	606
8	"2026-11-23"	"14:00:00"	303	607
8	"2026-11-23"	"14:00:00"	304	608
8	"2026-11-23"	"14:00:00"	305	609
8	"2026-11-23"	"14:00:00"	306	610
8	"2026-11-23"	"14:00:00"	307	611
8	"2026-11-23"	"14:00:00"	308	
8	"2026-11-23"	"14:00:00"	309	613
8	"2026-11-23"	"14:00:00"	310	614
8	"2026-11-23"	"14:00:00"	311	615
8	"2026-11-23"	"14:00:00"	312	616
8	"2026-11-23"	"14:00:00"	313	617
8	"2026-11-23"	"14:00:00"	314	618
8	"2026-11-23"	"14:00:00"	315	619
8	"2026-11-23"	"14:00:00"	316	620
8	"2026-11-23"	"14:00:00"	317	621
8	"2026-11-23"	"14:00:00"	318	622
8	"2026-11-23"	"14:00:00"	319	623
8	"2026-11-23"	"14:00:00"	320	624
9	"2026-11-23"	"18:00:00"	321	641
9	"2026-11-23"	"18:00:00"	322	642
9	"2026-11-23"	"18:00:00"	323	643
9	"2026-11-23"	"18:00:00"	324	644
9	"2026-11-23"	"18:00:00"	325	645
9	"2026-11-23"	"18:00:00"	326	646
9	"2026-11-23"	"18:00:00"	327	647
9	"2026-11-23"	"18:00:00"	328	648
9	"2026-11-23"	"18:00:00"	329	649
9	"2026-11-23"	"18:00:00"	330	650
9	"2026-11-23"	"18:00:00"	331	651
9	"2026-11-23"	"18:00:00"	332	652
9	"2026-11-23"	"18:00:00"	333	
9	"2026-11-23"	"18:00:00"	334	654
9	"2026-11-23"	"18:00:00"	335	655
9	"2026-11-23"	"18:00:00"	336	656
9	"2026-11-23"	"18:00:00"	337	657
9	"2026-11-23"	"18:00:00"	338	658
9	"2026-11-23"	"18:00:00"	339	659
9	"2026-11-23"	"18:00:00"	340	660
9	"2026-11-23"	"18:00:00"	341	661
9	"2026-11-23"	"18:00:00"	342	662
9	"2026-11-23"	"18:00:00"	343	663
9	"2026-11-23"	"18:00:00"	344	664
9	"2026-11-23"	"18:00:00"	345	665
9	"2026-11-23"	"18:00:00"	346	
9	"2026-11-23"	"18:00:00"	347	667
9	"2026-11-23"	"18:00:00"	348	668
9	"2026-11-23"	"18:00:00"	349	669
9	"2026-11-23"	"18:00:00"	350	670
9	"2026-11-23"	"18:00:00"	351	671
9	"2026-11-23"	"18:00:00"	352	672
9	"2026-11-23"	"18:00:00"	353	673
9	"2026-11-23"	"18:00:00"	354	674
9	"2026-11-23"	"18:00:00"	355	675
9	"2026-11-23"	"18:00:00"	356	676
9	"2026-11-23"	"18:00:00"	357	677
9	"2026-11-23"	"18:00:00"	358	678
9	"2026-11-23"	"18:00:00"	359	
9	"2026-11-23"	"18:00:00"	360	680
9	"2026-11-23"	"18:00:00"	361	681
9	"2026-11-23"	"18:00:00"	362	682
9	"2026-11-23"	"18:00:00"	363	683
9	"2026-11-23"	"18:00:00"	364	684
9	"2026-11-23"	"18:00:00"	365	685
9	"2026-11-23"	"18:00:00"	366	686
9	"2026-11-23"	"18:00:00"	367	687
9	"2026-11-23"	"18:00:00"	368	688
9	"2026-11-23"	"18:00:00"	369	689
9	"2026-11-23"	"18:00:00"	370	690
9	"2026-11-23"	"18:00:00"	371	691
9	"2026-11-23"	"18:00:00"	372	
9	"2026-11-23"	"18:00:00"	373	693
9	"2026-11-23"	"18:00:00"	374	694
9	"2026-11-23"	"18:00:00"	375	695
9	"2026-11-23"	"18:00:00"	376	696
9	"2026-11-23"	"18:00:00"	377	697
9	"2026-11-23"	"18:00:00"	378	698
9	"2026-11-23"	"18:00:00"	379	699
9	"2026-11-23"	"18:00:00"	380	700
9	"2026-11-23"	"18:00:00"	381	701
9	"2026-11-23"	"18:00:00"	382	702
9	"2026-11-23"	"18:00:00"	383	703
9	"2026-11-23"	"18:00:00"	384	704
9	"2026-11-23"	"18:00:00"	385	
9	"2026-11-23"	"18:00:00"	386	706
9	"2026-11-23"	"18:00:00"	387	707
9	"2026-11-23"	"18:00:00"	388	708
9	"2026-11-23"	"18:00:00"	389	709
9	"2026-11-23"	"18:00:00"	390	710
9	"2026-11-23"	"18:00:00"	391	711
9	"2026-11-23"	"18:00:00"	392	712
9	"2026-11-23"	"18:00:00"	393	713
9	"2026-11-23"	"18:00:00"	394	714
9	"2026-11-23"	"18:00:00"	395	715
9	"2026-11-23"	"18:00:00"	396	716
9	"2026-11-23"	"18:00:00"	397	717
9	"2026-11-23"	"18:00:00"	398	
9	"2026-11-23"	"18:00:00"	399	719
9	"2026-11-23"	"18:00:00"	400	720
10	"2026-11-23"	"10:00:00"		
11	"2026-11-23"	"14:00:00"	401	801
11	"2026-11-23"	"14:00:00"	402	802
11	"2026-11-23"	"14:00:00"	403	803
11	"2026-11-23"	"14:00:00"	404	804
11	"2026-11-23"	"14:00:00"	405	805
11	"2026-11-23"	"14:00:00"	406	806
11	"2026-11-23"	"14:00:00"	407	807
11	"2026-11-23"	"14:00:00"	408	808
11	"2026-11-23"	"14:00:00"	409	809
11	"2026-11-23"	"14:00:00"	410	810
11	"2026-11-23"	"14:00:00"	411	811
11	"2026-11-23"	"14:00:00"	412	812
11	"2026-11-23"	"14:00:00"	413	
11	"2026-11-23"	"14:00:00"	414	814
11	"2026-11-23"	"14:00:00"	415	815
11	"2026-11-23"	"14:00:00"	416	816
12	"2026-11-23"	"18:00:00"	417	881
12	"2026-11-23"	"18:00:00"	418	882
12	"2026-11-23"	"18:00:00"	419	883
12	"2026-11-23"	"18:00:00"	420	884
12	"2026-11-23"	"18:00:00"	421	885
12	"2026-11-23"	"18:00:00"	422	886
12	"2026-11-23"	"18:00:00"	423	887
12	"2026-11-23"	"18:00:00"	424	888
12	"2026-11-23"	"18:00:00"	425	889
12	"2026-11-23"	"18:00:00"	426	890
12	"2026-11-23"	"18:00:00"	427	891
12	"2026-11-23"	"18:00:00"	428	892
12	"2026-11-23"	"18:00:00"	429	
12	"2026-11-23"	"18:00:00"	430	894
12	"2026-11-23"	"18:00:00"	431	895
12	"2026-11-23"	"18:00:00"	432	896
12	"2026-11-23"	"18:00:00"	433	897
12	"2026-11-23"	"18:00:00"	434	898
12	"2026-11-23"	"18:00:00"	435	899
12	"2026-11-23"	"18:00:00"	436	900
12	"2026-11-23"	"18:00:00"	437	901
12	"2026-11-23"	"18:00:00"	438	902
12	"2026-11-23"	"18:00:00"	439	903
12	"2026-11-23"	"18:00:00"	440	904
12	"2026-11-23"	"18:00:00"	441	905
12	"2026-11-23"	"18:00:00"	442	
12	"2026-11-23"	"18:00:00"	443	907
12	"2026-11-23"	"18:00:00"	444	908
12	"2026-11-23"	"18:00:00"	445	909
12	"2026-11-23"	"18:00:00"	446	910
12	"2026-11-23"	"18:00:00"	447	911
12	"2026-11-23"	"18:00:00"	448	912
12	"2026-11-23"	"18:00:00"	449	913
12	"2026-11-23"	"18:00:00"	450	914
12	"2026-11-23"	"18:00:00"	451	915
12	"2026-11-23"	"18:00:00"	452	916
12	"2026-11-23"	"18:00:00"	453	917
12	"2026-11-23"	"18:00:00"	454	918
12	"2026-11-23"	"18:00:00"	455	
12	"2026-11-23"	"18:00:00"	456	920
13	"2026-11-23"	"10:00:00"	457	961
13	"2026-11-23"	"10:00:00"	458	962
13	"2026-11-23"	"10:00:00"	459	963
13	"2026-11-23"	"10:00:00"	460	964
13	"2026-11-23"	"10:00:00"	461	965
13	"2026-11-23"	"10:00:00"	462	966
13	"2026-11-23"	"10:00:00"	463	967
13	"2026-11-23"	"10:00:00"	464	968
13	"2026-11-23"	"10:00:00"	465	969
13	"2026-11-23"	"10:00:00"	466	970
13	"2026-11-23"	"10:00:00"	467	971
13	"2026-11-23"	"10:00:00"	468	972
13	"2026-11-23"	"10:00:00"	469	
13	"2026-11-23"	"10:00:00"	470	974
13	"2026-11-23"	"10:00:00"	471	975
13	"2026-11-23"	"10:00:00"	472	976
13	"2026-11-23"	"10:00:00"	473	977
13	"2026-11-23"	"10:00:00"	474	978
13	"2026-11-23"	"10:00:00"	475	979
13	"2026-11-23"	"10:00:00"	476	980
13	"2026-11-23"	"10:00:00"	477	981
13	"2026-11-23"	"10:00:00"	478	982
13	"2026-11-23"	"10:00:00"	479	983
13	"2026-11-23"	"10:00:00"	480	984
13	"2026-11-23"	"10:00:00"	481	985
13	"2026-11-23"	"10:00:00"	482	
13	"2026-11-23"	"10:00:00"	483	987
13	"2026-11-23"	"10:00:00"	484	988
13	"2026-11-23"	"10:00:00"	485	989
13	"2026-11-23"	"10:00:00"	486	990
13	"2026-11-23"	"10:00:00"	487	991
13	"2026-11-23"	"10:00:00"	488	992
13	"2026-11-23"	"10:00:00"	489	993
13	"2026-11-23"	"10:00:00"	490	994
13	"2026-11-23"	"10:00:00"	491	995
13	"2026-11-23"	"10:00:00"	492	996
13	"2026-11-23"	"10:00:00"	493	997
13	"2026-11-23"	"10:00:00"	494	998
13	"2026-11-23"	"10:00:00"	495	
13	"2026-11-23"	"10:00:00"	496	1000
13	"2026-11-23"	"10:00:00"	497	1001
13	"2026-11-23"	"10:00:00"	498	1002
13	"2026-11-23"	"10:00:00"	499	1003
13	"2026-11-23"	"10:00:00"	500	1004
13	"2026-11-23"	"10:00:00"	501	1005
13	"2026-11-23"	"10:00:00"	502	1006
13	"2026-11-23"	"10:00:00"	503	1007
13	"2026-11-23"	"10:00:00"	504	1008
13	"2026-11-23"	"10:00:00"	505	1009
13	"2026-11-23"	"10:00:00"	506	1010
13	"2026-11-23"	"10:00:00"	507	1011
13	"2026-11-23"	"10:00:00"	508	
13	"2026-11-23"	"10:00:00"	509	1013
13	"2026-11-23"	"10:00:00"	510	1014
13	"2026-11-23"	"10:00:00"	511	1015
13	"2026-11-23"	"10:00:00"	512	1016
13	"2026-11-23"	"10:00:00"	513	1017
13	"2026-11-23"	"10:00:00"	514	1018
13	"2026-11-23"	"10:00:00"	515	1019
13	"2026-11-23"	"10:00:00"	516	1020
13	"2026-11-23"	"10:00:00"	517	1021
13	"2026-11-23"	"10:00:00"	518	1022
13	"2026-11-23"	"10:00:00"	519	1023
13	"2026-11-23"	"10:00:00"	520	1024
14	"2026-11-23"	"14:00:00"	521	1041
14	"2026-11-23"	"14:00:00"	522	1042
14	"2026-11-23"	"14:00:00"	523	1043
14	"2026-11-23"	"14:00:00"	524	1044
14	"2026-11-23"	"14:00:00"	525	1045
14	"2026-11-23"	"14:00:00"	526	1046
14	"2026-11-23"	"14:00:00"	527	1047
14	"2026-11-23"	"14:00:00"	528	1048
14	"2026-11-23"	"14:00:00"	529	1049
14	"2026-11-23"	"14:00:00"	530	1050
14	"2026-11-23"	"14:00:00"	531	1051
14	"2026-11-23"	"14:00:00"	532	1052
14	"2026-11-23"	"14:00:00"	533	
14	"2026-11-23"	"14:00:00"	534	1054
14	"2026-11-23"	"14:00:00"	535	1055
14	"2026-11-23"	"14:00:00"	536	1056
14	"2026-11-23"	"14:00:00"	537	1057
14	"2026-11-23"	"14:00:00"	538	1058
14	"2026-11-23"	"14:00:00"	539	1059
14	"2026-11-23"	"14:00:00"	540	1060
14	"2026-11-23"	"14:00:00"	541	1061
14	"2026-11-23"	"14:00:00"	542	1062
14	"2026-11-23"	"14:00:00"	543	1063
14	"2026-11-23"	"14:00:00"	544	1064
14	"2026-11-23"	"14:00:00"	545	1065
14	"2026-11-23"	"14:00:00"	546	
14	"2026-11-23"	"14:00:00"	547	1067
14	"2026-11-23"	"14:00:00"	548	1068
14	"2026-11-23"	"14:00:00"	549	1069
14	"2026-11-23"	"14:00:00"	550	1070
14	"2026-11-23"	"14:00:00"	551	1071
14	"2026-11-23"	"14:00:00"	552	1072
14	"2026-11-23"	"14:00:00"	553	1073
14	"2026-11-23"	"14:00:00"	554	1074
14	"2026-11-23"	"14:00:00"	555	1075
14	"2026-11-23"	"14:00:00"	556	1076
14	"2026-11-23"	"14:00:00"	557	1077
14	"2026-11-23"	"14:00:00"	558	1078
14	"2026-11-23"	"14:00:00"	559	
14	"2026-11-23"	"14:00:00"	560	1080
14	"2026-11-23"	"14:00:00"	561	1081
14	"2026-11-23"	"14:00:00"	562	1082
14	"2026-11-23"	"14:00:00"	563	1083
14	"2026-11-23"	"14:00:00"	564	1084
14	"2026-11-23"	"14:00:00"	565	1085
14	"2026-11-23"	"14:00:00"	566	1086
14	"2026-11-23"	"14:00:00"	567	1087
14	"2026-11-23"	"14:00:00"	568	1088
14	"2026-11-23"	"14:00:00"	569	1089
14	"2026-11-23"	"14:00:00"	570	1090
14	"2026-11-23"	"14:00:00"	571	1091
14	"2026-11-23"	"14:00:00"	572	
14	"2026-11-23"	"14:00:00"	573	1093
14	"2026-11-23"	"14:00:00"	574	1094
14	"2026-11-23"	"14:00:00"	575	1095
14	"2026-11-23"	"14:00:00"	576	1096
14	"2026-11-23"	"14:00:00"	577	1097
14	"2026-11-23"	"14:00:00"	578	1098
14	"2026-11-23"	"14:00:00"	579	1099
14	"2026-11-23"	"14:00:00"	580	1100
14	"2026-11-23"	"14:00:00"	581	1101
14	"2026-11-23"	"14:00:00"	582	1102
14	"2026-11-23"	"14:00:00"	583	1103
14	"2026-11-23"	"14:00:00"	584	1104
14	"2026-11-23"	"14:00:00"	585	
14	"2026-11-23"	"14:00:00"	586	1106
14	"2026-11-23"	"14:00:00"	587	1107
14	"2026-11-23"	"14:00:00"	588	1108
14	"2026-11-23"	"14:00:00"	589	1109
14	"2026-11-23"	"14:00:00"	590	1110
14	"2026-11-23"	"14:00:00"	591	1111
14	"2026-11-23"	"14:00:00"	592	1112
14	"2026-11-23"	"14:00:00"	593	1113
14	"2026-11-23"	"14:00:00"	594	1114
14	"2026-11-23"	"14:00:00"	595	1115
14	"2026-11-23"	"14:00:00"	596	1116
14	"2026-11-23"	"14:00:00"	597	1117
14	"2026-11-23"	"14:00:00"	598	
14	"2026-11-23"	"14:00:00"	599	1119
14	"2026-11-23"	"14:00:00"	600	1120
15	"2026-11-23"	"18:00:00"		
16	"2026-11-23"	"10:00:00"	601	1201
16	"2026-11-23"	"10:00:00"	602	1202
16	"2026-11-23"	"10:00:00"	603	1203
16	"2026-11-23"	"10:00:00"	604	1204
16	"2026-11-23"	"10:00:00"	605	1205
16	"2026-11-23"	"10:00:00"	606	1206
16	"2026-11-23"	"10:00:00"	607	1207
16	"2026-11-23"	"10:00:00"	608	1208
16	"2026-11-23"	"10:00:00"	609	1209
16	"2026-11-23"	"10:00:00"	610	1210
16	"2026-11-23"	"10:00:00"	611	1211
16	"2026-11-23"	"10:00:00"	612	1212
16	"2026-11-23"	"10:00:00"	613	
16	"2026-11-23"	"10:00:00"	614	1214
16	"2026-11-23"	"10:00:00"	615	1215
16	"2026-11-23"	"10:00:00"	616	1216
17	"2026-11-23"	"14:00:00"	617	1281
17	"2026-11-23"	"14:00:00"	618	1282
17	"2026-11-23"	"14:00:00"	619	1283
17	"2026-11-23"	"14:00:00"	620	1284
17	"2026-11-23"	"14:00:00"	621	1285
17	"2026-11-23"	"14:00:00"	622	1286
17	"2026-11-23"	"14:00:00"	623	1287
17	"2026-11-23"	"14:00:00"	624	1288
17	"2026-11-23"	"14:00:00"	625	1289
17	"2026-11-23"	"14:00:00"	626	1290
17	"2026-11-23"	"14:00:00"	627	1291
17	"2026-11-23"	"14:00:00"	628	1292
17	"2026-11-23"	"14:00:00"	629	
17	"2026-11-23"	"14:00:00"	630	1294
17	"2026-11-23"	"14:00:00"	631	1295
17	"2026-11-23"	"14:00:00"	632	1296
17	"2026-11-23"	"14:00:00"	633	1297
17	"2026-11-23"	"14:00:00"	634	1298
17	"2026-11-23"	"14:00:00"	635	1299
17	"2026-11-23"	"14:00:00"	636	1300
17	"2026-11-23"	"14:00:00"	637	1301
17	"2026-11-23"	"14:00:00"	638	1302
17	"2026-11-23"	"14:00:00"	639	1303
17	"2026-11-23"	"14:00:00"	640	1304
17	"2026-11-23"	"14:00:00"	641	1305
17	"2026-11-23"	"14:00:00"	642	
17	"2026-11-23"	"14:00:00"	643	1307
17	"2026-11-23"	"14:00:00"	644	1308
17	"2026-11-23"	"14:00:00"	645	1309
17	"2026-11-23"	"14:00:00"	646	1310
17	"2026-11-23"	"14:00:00"	647	1311
17	"2026-11-23"	"14:00:00"	648	1312
17	"2026-11-23"	"14:00:00"	649	1313
17	"2026-11-23"	"14:00:00"	650	1314
17	"2026-11-23"	"14:00:00"	651	1315
17	"2026-11-23"	"14:00:00"	652	1316
17	"2026-11-23"	"14:00:00"	653	1317
17	"2026-11-23"	"14:00:00"	654	1318
17	"2026-11-23"	"14:00:00"	655	
17	"2026-11-23"	"14:00:00"	656	1320
18	"2026-11-23"	"18:00:00"	657	1361
18	"2026-11-23"	"18:00:00"	658	1362
18	"2026-11-23"	"18:00:00"	659	1363
18	"2026-11-23"	"18:00:00"	660	1364
18	"2026-11-23"	"18:00:00"	661	1365
18	"2026-11-23"	"18:00:00"	662	1366
18	"2026-11-23"	"18:00:00"	663	1367
18	"2026-11-23"	"18:00:00"	664	1368
18	"2026-11-23"	"18:00:00"	665	1369
18	"2026-11-23"	"18:00:00"	666	1370
18	"2026-11-23"	"18:00:00"	667	1371
18	"2026-11-23"	"18:00:00"	668	1372
18	"2026-11-23"	"18:00:00"	669	
18	"2026-11-23"	"18:00:00"	670	1374
18	"2026-11-23"	"18:00:00"	671	1375
18	"2026-11-23"	"18:00:00"	672	1376
18	"2026-11-23"	"18:00:00"	673	1377
18	"2026-11-23"	"18:00:00"	674	1378
18	"2026-11-23"	"18:00:00"	675	1379
18	"2026-11-23"	"18:00:00"	676	1380
18	"2026-11-23"	"18:00:00"	677	1381
18	"2026-11-23"	"18:00:00"	678	1382
18	"2026-11-23"	"18:00:00"	679	1383
18	"2026-11-23"	"18:00:00"	680	1384
18	"2026-11-23"	"18:00:00"	681	1385
18	"2026-11-23"	"18:00:00"	682	
18	"2026-11-23"	"18:00:00"	683	1387
18	"2026-11-23"	"18:00:00"	684	1388
18	"2026-11-23"	"18:00:00"	685	1389
18	"2026-11-23"	"18:00:00"	686	1390
18	"2026-11-23"	"18:00:00"	687	1391
18	"2026-11-23"	"18:00:00"	688	1392
18	"2026-11-23"	"18:00:00"	689	1393
18	"2026-11-23"	"18:00:00"	690	1394
18	"2026-11-23"	"18:00:00"	691	1395
18	"2026-11-23"	"18:00:00"	692	1396
18	"2026-11-23"	"18:00:00"	693	1397
18	"2026-11-23"	"18:00:00"	694	1398
18	"2026-11-23"	"18:00:00"	695	
18	"2026-11-23"	"18:00:00"	696	1400
18	"2026-11-23"	"18:00:00"	697	1401
18	"2026-11-23"	"18:00:00"	698	1402
18	"2026-11-23"	"18:00:00"	699	1403
18	"2026-11-23"	"18:00:00"	700	1404
18	"2026-11-23"	"18:00:00"	701	1405
18	"2026-11-23"	"18:00:00"	702	1406
18	"2026-11-23"	"18:00:00"	703	1407
18	"2026-11-23"	"18:00:00"	704	1408
18	"2026-11-23"	"18:00:00"	705	1409
18	"2026-11-23"	"18:00:00"	706	1410
18	"2026-11-23"	"18:00:00"	707	1411
18	"2026-11-23"	"18:00:00"	708	
18	"2026-11-23"	"18:00:00"	709	1413
18	"2026-11-23"	"18:00:00"	710	1414
18	"2026-11-23"	"18:00:00"	711	1415
18	"2026-11-23"	"18:00:00"	712	1416
18	"2026-11-23"	"18:00:00"	713	1417
18	"2026-11-23"	"18:00:00"	714	1418
18	"2026-11-23"	"18:00:00"	715	1419
18	"2026-11-23"	"18:00:00"	716	1420
18	"2026-11-23"	"18:00:00"	717	1421
18	"2026-11-23"	"18:00:00"	718	1422
18	"2026-11-23"	"18:00:00"	719	1423
18	"2026-11-23"	"18:00:00"	720	1424
19	"2026-11-23"	"10:00:00"	721	1441
19	"2026-11-23"	"10:00:00"	722	1442
19	"2026-11-23"	"10:00:00"	723	1443
19	"2026-11-23"	"10:00:00"	724	1444
19	"2026-11-23"	"10:00:00"	725	1445
19	"2026-11-23"	"10:00:00"	726	1446
19	"2026-11-23"	"10:00:00"	727	1447
19	"2026-11-23"	"10:00:00"	728	1448
19	"2026-11-23"	"10:00:00"	729	1449
19	"2026-11-23"	"10:00:00"	730	1450
19	"2026-11-23"	"10:00:00"	731	1451
19	"2026-11-23"	"10:00:00"	732	1452
19	"2026-11-23"	"10:00:00"	733	
19	"2026-11-23"	"10:00:00"	734	1454
19	"2026-11-23"	"10:00:00"	735	1455
19	"2026-11-23"	"10:00:00"	736	1456
19	"2026-11-23"	"10:00:00"	737	1457
19	"2026-11-23"	"10:00:00"	738	1458
19	"2026-11-23"	"10:00:00"	739	1459
19	"2026-11-23"	"10:00:00"	740	1460
19	"2026-11-23"	"10:00:00"	741	1461
19	"2026-11-23"	"10:00:00"	742	1462
19	"2026-11-23"	"10:00:00"	743	1463
19	"2026-11-23"	"10:00:00"	744	1464
19	"2026-11-23"	"10:00:00"	745	1465
19	"2026-11-23"	"10:00:00"	746	
19	"2026-11-23"	"10:00:00"	747	1467
19	"2026-11-23"	"10:00:00"	748	1468
19	"2026-11-23"	"10:00:00"	749	1469
19	"2026-11-23"	"10:00:00"	750	1470
19	"2026-11-23"	"10:00:00"	751	1471
19	"2026-11-23"	"10:00:00"	752	1472
19	"2026-11-23"	"10:00:00"	753	1473
19	"2026-11-23"	"10:00:00"	754	1474
19	"2026-11-23"	"10:00:00"	755	1475
19	"2026-11-23"	"10:00:00"	756	1476
19	"2026-11-23"	"10:00:00"	757	1477
19	"2026-11-23"	"10:00:00"	758	1478
19	"2026-11-23"	"10:00:00"	759	
19	"2026-11-23"	"10:00:00"	760	1480
19	"2026-11-23"	"10:00:00"	761	1481
19	"2026-11-23"	"10:00:00"	762	1482
19	"2026-11-23"	"10:00:00"	763	1483
19	"2026-11-23"	"10:00:00"	764	1484
19	"2026-11-23"	"10:00:00"	765	1485
19	"2026-11-23"	"10:00:00"	766	1486
19	"2026-11-23"	"10:00:00"	767	1487
19	"2026-11-23"	"10:00:00"	768	1488
19	"2026-11-23"	"10:00:00"	769	1489
19	"2026-11-23"	"10:00:00"	770	1490
19	"2026-11-23"	"10:00:00"	771	1491
19	"2026-11-23"	"10:00:00"	772	
19	"2026-11-23"	"10:00:00"	773	1493
19	"2026-11-23"	"10:00:00"	774	1494
19	"2026-11-23"	"10:00:00"	775	1495
19	"2026-11-23"	"10:00:00"	776	1496
19	"2026-11-23"	"10:00:00"	777	1497
19	"2026-11-23"	"10:00:00"	778	1498
19	"2026-11-23"	"10:00:00"	779	1499
19	"2026-11-23"	"10:00:00"	780	1500
19	"2026-11-23"	"10:00:00"	781	1501
19	"2026-11-23"	"10:00:00"	782	1502
19	"2026-11-23"	"10:00:00"	783	1503
19	"2026-11-23"	"10:00:00"	784	1504
19	"2026-11-23"	"10:00:00"	785	
19	"2026-11-23"	"10:00:00"	786	1506
19	"2026-11-23"	"10:00:00"	787	1507
19	"2026-11-23"	"10:00:00"	788	1508
19	"2026-11-23"	"10:00:00"	789	1509
19	"2026-11-23"	"10:00:00"	790	1510
19	"2026-11-23"	"10:00:00"	791	1511
19	"2026-11-23"	"10:00:00"	792	1512
19	"2026-11-23"	"10:00:00"	793	1513
19	"2026-11-23"	"10:00:00"	794	1514
19	"2026-11-23"	"10:00:00"	795	1515
19	"2026-11-23"	"10:00:00"	796	1516
19	"2026-11-23"	"10:00:00"	797	1517
19	"2026-11-23"	"10:00:00"	798	
19	"2026-11-23"	"10:00:00"	799	1519
19	"2026-11-23"	"10:00:00"	800	1520
20	"2026-11-23"	"14:00:00"		
21	"2026-11-23"	"18:00:00"	801	1601
21	"2026-11-23"	"18:00:00"	802	1602
21	"2026-11-23"	"18:00:00"	803	1603
21	"2026-11-23"	"18:00:00"	804	1604
21	"2026-11-23"	"18:00:00"	805	1605
21	"2026-11-23"	"18:00:00"	806	1606
21	"2026-11-23"	"18:00:00"	807	1607
21	"2026-11-23"	"18:00:00"	808	1608
21	"2026-11-23"	"18:00:00"	809	1609
21	"2026-11-23"	"18:00:00"	810	1610
21	"2026-11-23"	"18:00:00"	811	1611
21	"2026-11-23"	"18:00:00"	812	1612
21	"2026-11-23"	"18:00:00"	813	
21	"2026-11-23"	"18:00:00"	814	1614
21	"2026-11-23"	"18:00:00"	815	1615
21	"2026-11-23"	"18:00:00"	816	1616
22	"2026-11-23"	"10:00:00"	817	1681
22	"2026-11-23"	"10:00:00"	818	1682
22	"2026-11-23"	"10:00:00"	819	1683
22	"2026-11-23"	"10:00:00"	820	1684
22	"2026-11-23"	"10:00:00"	821	1685
22	"2026-11-23"	"10:00:00"	822	1686
22	"2026-11-23"	"10:00:00"	823	1687
22	"2026-11-23"	"10:00:00"	824	1688
22	"2026-11-23"	"10:00:00"	825	1689
22	"2026-11-23"	"10:00:00"	826	1690
22	"2026-11-23"	"10:00:00"	827	1691
22	"2026-11-23"	"10:00:00"	828	1692
22	"2026-11-23"	"10:00:00"	829	
22	"2026-11-23"	"10:00:00"	830	1694
22	"2026-11-23"	"10:00:00"	831	1695
22	"2026-11-23"	"10:00:00"	832	1696
22	"2026-11-23"	"10:00:00"	833	1697
22	"2026-11-23"	"10:00:00"	834	1698
22	"2026-11-23"	"10:00:00"	835	1699
22	"2026-11-23"	"10:00:00"	836	1700
22	"2026-11-23"	"10:00:00"	837	1701
22	"2026-11-23"	"10:00:00"	838	1702
22	"2026-11-23"	"10:00:00"	839	1703
22	"2026-11-23"	"10:00:00"	840	1704
22	"2026-11-23"	"10:00:00"	841	1705
22	"2026-11-23"	"10:00:00"	842	
22	"2026-11-23"	"10:00:00"	843	1707
22	"2026-11-23"	"10:00:00"	844	1708
22	"2026-11-23"	"10:00:00"	845	1709
22	"2026-11-23"	"10:00:00"	846	1710
22	"2026-11-23"	"10:00:00"	847	1711
22	"2026-11-23"	"10:00:00"	848	1712
22	"2026-11-23"	"10:00:00"	849	1713
22	"2026-11-23"	"10:00:00"	850	1714
22	"2026-11-23"	"10:00:00"	851	1715
22	"2026-11-23"	"10:00:00"	852	1716
22	"2026-11-23"	"10:00:00"	853	1717
22	"2026-11-23"	"10:00:00"	854	1718
22	"2026-11-23"	"10:00:00"	855	
22	"2026-11-23"	"10:00:00"	856	1720
23	"2026-11-23"	"14:00:00"	857	1761
23	"2026-11-23"	"14:00:00"	858	1762
23	"2026-11-23"	"14:00:00"	859	1763
23	"2026-11-23"	"14:00:00"	860	1764
23	"2026-11-23"	"14:00:00"	861	1765
23	"2026-11-23"	"14:00:00"	862	1766
23	"2026-11-23"	"14:00:00"	863	1767
23	"2026-11-23"	"14:00:00"	864	1768
23	"2026-11-23"	"14:00:00"	865	1769
23	"2026-11-23"	"14:00:00"	866	1770
23	"2026-11-23"	"14:00:00"	867	1771
23	"2026-11-23"	"14:00:00"	868	1772
23	"2026-11-23"	"14:00:00"	869	
23	"2026-11-23"	"14:00:00"	870	1774
23	"2026-11-23"	"14:00:00"	871	1775
23	"2026-11-23"	"14:00:00"	872	1776
23	"2026-11-23"	"14:00:00"	873	1777
23	"2026-11-23"	"14:00:00"	874	1778
23	"2026-11-23"	"14:00:00"	875	1779
23	"2026-11-23"	"14:00:00"	876	1780
23	"2026-11-23"	"14:00:00"	877	1781
23	"2026-11-23"	"14:00:00"	878	1782
23	"2026-11-23"	"14:00:00"	879	1783
23	"2026-11-23"	"14:00:00"	880	1784
23	"2026-11-23"	"14:00:00"	881	1785
23	"2026-11-23"	"14:00:00"	882	
23	"2026-11-23"	"14:00:00"	883	1787
23	"2026-11-23"	"14:00:00"	884	1788
23	"2026-11-23"	"14:00:00"	885	1789
23	"2026-11-23"	"14:00:00"	886	1790
23	"2026-11-23"	"14:00:00"	887	1791
23	"2026-11-23"	"14:00:00"	888	1792
23	"2026-11-23"	"14:00:00"	889	1793
23	"2026-11-23"	"14:00:00"	890	1794
23	"2026-11-23"	"14:00:00"	891	1795
23	"2026-11-23"	"14:00:00"	892	1796
23	"2026-11-23"	"14:00:00"	893	1797
23	"2026-11-23"	"14:00:00"	894	1798
23	"2026-11-23"	"14:00:00"	895	
23	"2026-11-23"	"14:00:00"	896	1800
23	"2026-11-23"	"14:00:00"	897	1801
23	"2026-11-23"	"14:00:00"	898	1802
23	"2026-11-23"	"14:00:00"	899	1803
23	"2026-11-23"	"14:00:00"	900	1804
23	"2026-11-23"	"14:00:00"	901	1805
23	"2026-11-23"	"14:00:00"	902	1806
23	"2026-11-23"	"14:00:00"	903	1807
23	"2026-11-23"	"14:00:00"	904	1808
23	"2026-11-23"	"14:00:00"	905	1809
23	"2026-11-23"	"14:00:00"	906	1810
23	"2026-11-23"	"14:00:00"	907	1811
23	"2026-11-23"	"14:00:00"	908	
23	"2026-11-23"	"14:00:00"	909	1813
23	"2026-11-23"	"14:00:00"	910	1814
23	"2026-11-23"	"14:00:00"	911	1815
23	"2026-11-23"	"14:00:00"	912	1816
23	"2026-11-23"	"14:00:00"	913	1817
23	"2026-11-23"	"14:00:00"	914	1818
23	"2026-11-23"	"14:00:00"	915	1819
23	"2026-11-23"	"14:00:00"	916	1820
23	"2026-11-23"	"14:00:00"	917	1821
23	"2026-11-23"	"14:00:00"	918	1822
23	"2026-11-23"	"14:00:00"	919	1823
23	"2026-11-23"	"14:00:00"	920	1824
24	"2026-11-23"	"18:00:00"	921	1841
24	"2026-11-23"	"18:00:00"	922	1842
24	"2026-11-23"	"18:00:00"	923	1843
24	"2026-11-23"	"18:00:00"	924	1844
24	"2026-11-23"	"18:00:00"	925	1845
24	"2026-11-23"	"18:00:00"	926	1846
24	"2026-11-23"	"18:00:00"	927	1847
24	"2026-11-23"	"18:00:00"	928	1848
24	"2026-11-23"	"18:00:00"	929	1849
24	"2026-11-23"	"18:00:00"	930	1850
24	"2026-11-23"	"18:00:00"	931	1851
24	"2026-11-23"	"18:00:00"	932	1852
24	"2026-11-23"	"18:00:00"	933	
24	"2026-11-23"	"18:00:00"	934	1854
24	"2026-11-23"	"18:00:00"	935	1855
24	"2026-11-23"	"18:00:00"	936	1856
24	"2026-11-23"	"18:00:00"	937	1857
24	"2026-11-23"	"18:00:00"	938	1858
24	"2026-11-23"	"18:00:00"	939	1859
24	"2026-11-23"	"18:00:00"	940	1860
24	"2026-11-23"	"18:00:00"	941	1861
24	"2026-11-23"	"18:00:00"	942	1862
24	"2026-11-23"	"18:00:00"	943	1863
24	"2026-11-23"	"18:00:00"	944	1864
24	"2026-11-23"	"18:00:00"	945	1865
24	"2026-11-23"	"18:00:00"	946	
24	"2026-11-23"	"18:00:00"	947	1867
24	"2026-11-23"	"18:00:00"	948	1868
24	"2026-11-23"	"18:00:00"	949	1869
24	"2026-11-23"	"18:00:00"	950	1870
24	"2026-11-23"	"18:00:00"	951	1871
24	"2026-11-23"	"18:00:00"	952	1872
24	"2026-11-23"	"18:00:00"	953	1873
24	"2026-11-23"	"18:00:00"	954	1874
24	"2026-11-23"	"18:00:00"	955	1875
24	"2026-11-23"	"18:00:00"	956	1876
24	"2026-11-23"	"18:00:00"	957	1877
24	"2026-11-23"	"18:00:00"	958	1878
24	"2026-11-23"	"18:00:00"	959	
24	"2026-11-23"	"18:00:00"	960	1880
24	"2026-11-23"	"18:00:00"	961	1881
24	"2026-11-23"	"18:00:00"	962	1882
24	"2026-11-23"	"18:00:00"	963	1883
24	"2026-11-23"	"18:00:00"	964	1884
24	"2026-11-23"	"18:00:00"	965	1885
24	"2026-11-23"	"18:00:00"	966	1886
24	"2026-11-23"	"18:00:00"	967	1887
24	"2026-11-23"	"18:00:00"	968	1888
24	"2026-11-23"	"18:00:00"	969	1889
24	"2026-11-23"	"18:00:00"	970	1890
24	"2026-11-23"	"18:00:00"	971	1891
24	"2026-11-23"	"18:00:00"	972	
24	"2026-11-23"	"18:00:00"	973	1893
24	"2026-11-23"	"18:00:00"	974	1894
24	"2026-11-23"	"18:00:00"	975	1895
24	"2026-11-23"	"18:00:00"	976	1896
24	"2026-11-23"	"18:00:00"	977	1897
24	"2026-11-23"	"18:00:00"	978	1898
24	"2026-11-23"	"18:00:00"	979	1899
24	"2026-11-23"	"18:00:00"	980	1900
24	"2026-11-23"	"18:00:00"	981	1901
24	"2026-11-23"	"18:00:00"	982	1902
24	"2026-11-23"	"18:00:00"	983	1903
24	"2026-11-23"	"18:00:00"	984	1904
24	"2026-11-23"	"18:00:00"	985	
24	"2026-11-23"	"18:00:00"	986	1906
24	"2026-11-23"	"18:00:00"	987	1907
24	"2026-11-23"	"18:00:00"	988	1908
24	"2026-11-23"	"18:00:00"	989	1909
24	"2026-11-23"	"18:00:00"	990	1910
24	"2026-11-23"	"18:00:00"	991	1911
24	"2026-11-23"	"18:00:00"	992	1912
24	"2026-11-23"	"18:00:00"	993	1913
24	"2026-11-23"	"18:00:00"	994	1914
24	"2026-11-23"	"18:00:00"	995	1915
24	"2026-11-23"	"18:00:00"	996	1916

13. Find customers whose email uses gmail.com or whose last name starts with J. Match without regard to letter case and handle missing emails.
SELECT
    customer_id,
    first_name,
    last_name,
    email
FROM customers
WHERE email ILIKE '%@gmail.com'
    OR last_name ILIKE 'J%'
ORDER BY customer_id;
1	"Avery"	"Johnson"	"member1@example.edu"
2	"Jordan"	"Johnson"	"member2@example.edu"
3	"Taylor"	"Johnson"	"member3@GMAIL.COM"
4	"Morgan"	"Johnson"	"member4@example.edu"
5	"Casey"	"Johnson"	"member5@example.edu"
6	"Riley"	"Johnson"	"member6@GMAIL.COM"
7	"Cameron"	"Johnson"	"member7@example.edu"
8	"Jamie"	"Johnson"	"member8@example.edu"
9	"Parker"	"Johnson"	"member9@GMAIL.COM"
10	"Alex"	"Johnson"	"member10@example.edu"
12	"Jordan"	"Smith"	"member12@GMAIL.COM"
15	"Casey"	"Smith"	"member15@GMAIL.COM"
18	"Jamie"	"Smith"	"member18@GMAIL.COM"
21	"Avery"	"Jones"	"member21@GMAIL.COM"
22	"Jordan"	"Jones"	
23	"Taylor"	"Jones"	"member23@example.edu"
24	"Morgan"	"Jones"	"member24@GMAIL.COM"
25	"Casey"	"Jones"	"member25@example.edu"
26	"Riley"	"Jones"	"member26@example.edu"
27	"Cameron"	"Jones"	"member27@GMAIL.COM"
28	"Jamie"	"Jones"	"member28@example.edu"
29	"Parker"	"Jones"	"member29@example.edu"
30	"Alex"	"Jones"	"member30@GMAIL.COM"
36	"Riley"	"Patel"	"member36@GMAIL.COM"
39	"Parker"	"Patel"	"member39@GMAIL.COM"
42	"Jordan"	"Garcia"	"member42@GMAIL.COM"
45	"Casey"	"Garcia"	"member45@GMAIL.COM"
48	"Jamie"	"Garcia"	"member48@GMAIL.COM"
51	"Avery"	"Brown"	"member51@GMAIL.COM"
54	"Morgan"	"Brown"	"member54@GMAIL.COM"
57	"Cameron"	"Brown"	"member57@GMAIL.COM"
60	"Alex"	"Brown"	"member60@GMAIL.COM"
63	"Taylor"	"Wilson"	"member63@GMAIL.COM"
69	"Parker"	"Wilson"	"member69@GMAIL.COM"
72	"Jordan"	"Lee"	"member72@GMAIL.COM"
75	"Casey"	"Lee"	"member75@GMAIL.COM"
78	"Jamie"	"Lee"	"member78@GMAIL.COM"
81	"Avery"	"Davis"	"member81@GMAIL.COM"
84	"Morgan"	"Davis"	"member84@GMAIL.COM"
87	"Cameron"	"Davis"	"member87@GMAIL.COM"
90	"Alex"	"Davis"	"member90@GMAIL.COM"
93	"Taylor"	"Martin"	"member93@GMAIL.COM"
96	"Riley"	"Martin"	"member96@GMAIL.COM"
101	"Avery"	"Johnson"	"member101@example.edu"
102	"Jordan"	"Johnson"	"member102@GMAIL.COM"
103	"Taylor"	"Johnson"	"member103@example.edu"
104	"Morgan"	"Johnson"	"member104@example.edu"
105	"Casey"	"Johnson"	"member105@GMAIL.COM"
106	"Riley"	"Johnson"	"member106@example.edu"
107	"Cameron"	"Johnson"	"member107@example.edu"
108	"Jamie"	"Johnson"	"member108@GMAIL.COM"
109	"Parker"	"Johnson"	"member109@example.edu"
110	"Alex"	"Johnson"	
111	"Avery"	"Smith"	"member111@GMAIL.COM"
114	"Morgan"	"Smith"	"member114@GMAIL.COM"
117	"Cameron"	"Smith"	"member117@GMAIL.COM"
120	"Alex"	"Smith"	"member120@GMAIL.COM"
121	"Avery"	"Jones"	
122	"Jordan"	"Jones"	"member122@example.edu"
123	"Taylor"	"Jones"	"member123@GMAIL.COM"
124	"Morgan"	"Jones"	"member124@example.edu"
125	"Casey"	"Jones"	"member125@example.edu"
126	"Riley"	"Jones"	"member126@GMAIL.COM"
127	"Cameron"	"Jones"	"member127@example.edu"
128	"Jamie"	"Jones"	"member128@example.edu"
129	"Parker"	"Jones"	"member129@GMAIL.COM"
130	"Alex"	"Jones"	"member130@example.edu"
135	"Casey"	"Patel"	"member135@GMAIL.COM"
138	"Jamie"	"Patel"	"member138@GMAIL.COM"
141	"Avery"	"Garcia"	"member141@GMAIL.COM"
144	"Morgan"	"Garcia"	"member144@GMAIL.COM"
147	"Cameron"	"Garcia"	"member147@GMAIL.COM"
150	"Alex"	"Garcia"	"member150@GMAIL.COM"
153	"Taylor"	"Brown"	"member153@GMAIL.COM"
156	"Riley"	"Brown"	"member156@GMAIL.COM"
159	"Parker"	"Brown"	"member159@GMAIL.COM"
162	"Jordan"	"Wilson"	"member162@GMAIL.COM"
168	"Jamie"	"Wilson"	"member168@GMAIL.COM"
171	"Avery"	"Lee"	"member171@GMAIL.COM"
174	"Morgan"	"Lee"	"member174@GMAIL.COM"
177	"Cameron"	"Lee"	"member177@GMAIL.COM"
180	"Alex"	"Lee"	"member180@GMAIL.COM"
183	"Taylor"	"Davis"	"member183@GMAIL.COM"
186	"Riley"	"Davis"	"member186@GMAIL.COM"
189	"Parker"	"Davis"	"member189@GMAIL.COM"
192	"Jordan"	"Martin"	"member192@GMAIL.COM"
195	"Casey"	"Martin"	"member195@GMAIL.COM"
201	"Avery"	"Johnson"	"member201@GMAIL.COM"
202	"Jordan"	"Johnson"	"member202@example.edu"
203	"Taylor"	"Johnson"	"member203@example.edu"
204	"Morgan"	"Johnson"	"member204@GMAIL.COM"
205	"Casey"	"Johnson"	"member205@example.edu"
206	"Riley"	"Johnson"	"member206@example.edu"
207	"Cameron"	"Johnson"	"member207@GMAIL.COM"
208	"Jamie"	"Johnson"	"member208@example.edu"
209	"Parker"	"Johnson"	
210	"Alex"	"Johnson"	"member210@GMAIL.COM"
213	"Taylor"	"Smith"	"member213@GMAIL.COM"
216	"Riley"	"Smith"	"member216@GMAIL.COM"
219	"Parker"	"Smith"	"member219@GMAIL.COM"
221	"Avery"	"Jones"	"member221@example.edu"
222	"Jordan"	"Jones"	"member222@GMAIL.COM"
223	"Taylor"	"Jones"	"member223@example.edu"
224	"Morgan"	"Jones"	"member224@example.edu"
225	"Casey"	"Jones"	"member225@GMAIL.COM"
226	"Riley"	"Jones"	"member226@example.edu"
227	"Cameron"	"Jones"	"member227@example.edu"
228	"Jamie"	"Jones"	"member228@GMAIL.COM"
229	"Parker"	"Jones"	"member229@example.edu"
230	"Alex"	"Jones"	"member230@example.edu"
234	"Morgan"	"Patel"	"member234@GMAIL.COM"
237	"Cameron"	"Patel"	"member237@GMAIL.COM"
240	"Alex"	"Patel"	"member240@GMAIL.COM"
243	"Taylor"	"Garcia"	"member243@GMAIL.COM"
246	"Riley"	"Garcia"	"member246@GMAIL.COM"
249	"Parker"	"Garcia"	"member249@GMAIL.COM"
252	"Jordan"	"Brown"	"member252@GMAIL.COM"
255	"Casey"	"Brown"	"member255@GMAIL.COM"
258	"Jamie"	"Brown"	"member258@GMAIL.COM"
261	"Avery"	"Wilson"	"member261@GMAIL.COM"
267	"Cameron"	"Wilson"	"member267@GMAIL.COM"
270	"Alex"	"Wilson"	"member270@GMAIL.COM"
273	"Taylor"	"Lee"	"member273@GMAIL.COM"
276	"Riley"	"Lee"	"member276@GMAIL.COM"
279	"Parker"	"Lee"	"member279@GMAIL.COM"
282	"Jordan"	"Davis"	"member282@GMAIL.COM"
285	"Casey"	"Davis"	"member285@GMAIL.COM"
288	"Jamie"	"Davis"	"member288@GMAIL.COM"
291	"Avery"	"Martin"	"member291@GMAIL.COM"
294	"Morgan"	"Martin"	"member294@GMAIL.COM"
300	"Alex"	"Martin"	"member300@GMAIL.COM"
301	"Avery"	"Johnson"	"member301@example.edu"
302	"Jordan"	"Johnson"	"member302@example.edu"
303	"Taylor"	"Johnson"	"member303@GMAIL.COM"
304	"Morgan"	"Johnson"	"member304@example.edu"
305	"Casey"	"Johnson"	"member305@example.edu"
306	"Riley"	"Johnson"	"member306@GMAIL.COM"
307	"Cameron"	"Johnson"	"member307@example.edu"
308	"Jamie"	"Johnson"	
309	"Parker"	"Johnson"	"member309@GMAIL.COM"
310	"Alex"	"Johnson"	"member310@example.edu"
312	"Jordan"	"Smith"	"member312@GMAIL.COM"
315	"Casey"	"Smith"	"member315@GMAIL.COM"
318	"Jamie"	"Smith"	"member318@GMAIL.COM"
321	"Avery"	"Jones"	"member321@GMAIL.COM"
322	"Jordan"	"Jones"	"member322@example.edu"
323	"Taylor"	"Jones"	"member323@example.edu"
324	"Morgan"	"Jones"	"member324@GMAIL.COM"
325	"Casey"	"Jones"	"member325@example.edu"
326	"Riley"	"Jones"	"member326@example.edu"
327	"Cameron"	"Jones"	"member327@GMAIL.COM"
328	"Jamie"	"Jones"	"member328@example.edu"
329	"Parker"	"Jones"	"member329@example.edu"
330	"Alex"	"Jones"	
333	"Taylor"	"Patel"	"member333@GMAIL.COM"
336	"Riley"	"Patel"	"member336@GMAIL.COM"
339	"Parker"	"Patel"	"member339@GMAIL.COM"
342	"Jordan"	"Garcia"	"member342@GMAIL.COM"
345	"Casey"	"Garcia"	"member345@GMAIL.COM"
348	"Jamie"	"Garcia"	"member348@GMAIL.COM"
351	"Avery"	"Brown"	"member351@GMAIL.COM"
354	"Morgan"	"Brown"	"member354@GMAIL.COM"
357	"Cameron"	"Brown"	"member357@GMAIL.COM"
360	"Alex"	"Brown"	"member360@GMAIL.COM"
366	"Riley"	"Wilson"	"member366@GMAIL.COM"
369	"Parker"	"Wilson"	"member369@GMAIL.COM"
372	"Jordan"	"Lee"	"member372@GMAIL.COM"
375	"Casey"	"Lee"	"member375@GMAIL.COM"
378	"Jamie"	"Lee"	"member378@GMAIL.COM"
381	"Avery"	"Davis"	"member381@GMAIL.COM"
384	"Morgan"	"Davis"	"member384@GMAIL.COM"
387	"Cameron"	"Davis"	"member387@GMAIL.COM"
390	"Alex"	"Davis"	"member390@GMAIL.COM"
393	"Taylor"	"Martin"	"member393@GMAIL.COM"
399	"Parker"	"Martin"	"member399@GMAIL.COM"
401	"Avery"	"Johnson"	"member401@example.edu"
402	"Jordan"	"Johnson"	"member402@GMAIL.COM"
403	"Taylor"	"Johnson"	"member403@example.edu"
404	"Morgan"	"Johnson"	"member404@example.edu"
405	"Casey"	"Johnson"	"member405@GMAIL.COM"
406	"Riley"	"Johnson"	"member406@example.edu"
407	"Cameron"	"Johnson"	
408	"Jamie"	"Johnson"	"member408@GMAIL.COM"
409	"Parker"	"Johnson"	"member409@example.edu"
410	"Alex"	"Johnson"	"member410@example.edu"
411	"Avery"	"Smith"	"member411@GMAIL.COM"
414	"Morgan"	"Smith"	"member414@GMAIL.COM"
417	"Cameron"	"Smith"	"member417@GMAIL.COM"
420	"Alex"	"Smith"	"member420@GMAIL.COM"
421	"Avery"	"Jones"	"member421@example.edu"
422	"Jordan"	"Jones"	"member422@example.edu"
423	"Taylor"	"Jones"	"member423@GMAIL.COM"
424	"Morgan"	"Jones"	"member424@example.edu"
425	"Casey"	"Jones"	"member425@example.edu"
426	"Riley"	"Jones"	"member426@GMAIL.COM"
427	"Cameron"	"Jones"	"member427@example.edu"
428	"Jamie"	"Jones"	"member428@example.edu"
429	"Parker"	"Jones"	
430	"Alex"	"Jones"	"member430@example.edu"
432	"Jordan"	"Patel"	"member432@GMAIL.COM"
435	"Casey"	"Patel"	"member435@GMAIL.COM"
438	"Jamie"	"Patel"	"member438@GMAIL.COM"
441	"Avery"	"Garcia"	"member441@GMAIL.COM"
444	"Morgan"	"Garcia"	"member444@GMAIL.COM"
447	"Cameron"	"Garcia"	"member447@GMAIL.COM"
450	"Alex"	"Garcia"	"member450@GMAIL.COM"
453	"Taylor"	"Brown"	"member453@GMAIL.COM"
456	"Riley"	"Brown"	"member456@GMAIL.COM"
459	"Parker"	"Brown"	"member459@GMAIL.COM"
465	"Casey"	"Wilson"	"member465@GMAIL.COM"
468	"Jamie"	"Wilson"	"member468@GMAIL.COM"
471	"Avery"	"Lee"	"member471@GMAIL.COM"
474	"Morgan"	"Lee"	"member474@GMAIL.COM"
477	"Cameron"	"Lee"	"member477@GMAIL.COM"
480	"Alex"	"Lee"	"member480@GMAIL.COM"
483	"Taylor"	"Davis"	"member483@GMAIL.COM"
486	"Riley"	"Davis"	"member486@GMAIL.COM"
489	"Parker"	"Davis"	"member489@GMAIL.COM"
492	"Jordan"	"Martin"	"member492@GMAIL.COM"
498	"Jamie"	"Martin"	"member498@GMAIL.COM"
501	"Avery"	"Johnson"	"member501@GMAIL.COM"
502	"Jordan"	"Johnson"	"member502@example.edu"
503	"Taylor"	"Johnson"	"member503@example.edu"
504	"Morgan"	"Johnson"	"member504@GMAIL.COM"
505	"Casey"	"Johnson"	"member505@example.edu"
506	"Riley"	"Johnson"	
507	"Cameron"	"Johnson"	"member507@GMAIL.COM"
508	"Jamie"	"Johnson"	"member508@example.edu"
509	"Parker"	"Johnson"	"member509@example.edu"
510	"Alex"	"Johnson"	"member510@GMAIL.COM"
513	"Taylor"	"Smith"	"member513@GMAIL.COM"
516	"Riley"	"Smith"	"member516@GMAIL.COM"
519	"Parker"	"Smith"	"member519@GMAIL.COM"
521	"Avery"	"Jones"	"member521@example.edu"
522	"Jordan"	"Jones"	"member522@GMAIL.COM"
523	"Taylor"	"Jones"	"member523@example.edu"
524	"Morgan"	"Jones"	"member524@example.edu"
525	"Casey"	"Jones"	"member525@GMAIL.COM"
526	"Riley"	"Jones"	"member526@example.edu"
527	"Cameron"	"Jones"	"member527@example.edu"
528	"Jamie"	"Jones"	
529	"Parker"	"Jones"	"member529@example.edu"
530	"Alex"	"Jones"	"member530@example.edu"
531	"Avery"	"Patel"	"member531@GMAIL.COM"
534	"Morgan"	"Patel"	"member534@GMAIL.COM"
537	"Cameron"	"Patel"	"member537@GMAIL.COM"
540	"Alex"	"Patel"	"member540@GMAIL.COM"
543	"Taylor"	"Garcia"	"member543@GMAIL.COM"
546	"Riley"	"Garcia"	"member546@GMAIL.COM"
549	"Parker"	"Garcia"	"member549@GMAIL.COM"
552	"Jordan"	"Brown"	"member552@GMAIL.COM"
555	"Casey"	"Brown"	"member555@GMAIL.COM"
558	"Jamie"	"Brown"	"member558@GMAIL.COM"
564	"Morgan"	"Wilson"	"member564@GMAIL.COM"
567	"Cameron"	"Wilson"	"member567@GMAIL.COM"
570	"Alex"	"Wilson"	"member570@GMAIL.COM"
573	"Taylor"	"Lee"	"member573@GMAIL.COM"
576	"Riley"	"Lee"	"member576@GMAIL.COM"
579	"Parker"	"Lee"	"member579@GMAIL.COM"
582	"Jordan"	"Davis"	"member582@GMAIL.COM"
585	"Casey"	"Davis"	"member585@GMAIL.COM"
588	"Jamie"	"Davis"	"member588@GMAIL.COM"
591	"Avery"	"Martin"	"member591@GMAIL.COM"
597	"Cameron"	"Martin"	"member597@GMAIL.COM"
600	"Alex"	"Martin"	"member600@GMAIL.COM"
601	"Avery"	"Johnson"	"member601@example.edu"
602	"Jordan"	"Johnson"	"member602@example.edu"
603	"Taylor"	"Johnson"	"member603@GMAIL.COM"
604	"Morgan"	"Johnson"	"member604@example.edu"
605	"Casey"	"Johnson"	
606	"Riley"	"Johnson"	"member606@GMAIL.COM"
607	"Cameron"	"Johnson"	"member607@example.edu"
608	"Jamie"	"Johnson"	"member608@example.edu"
609	"Parker"	"Johnson"	"member609@GMAIL.COM"
610	"Alex"	"Johnson"	"member610@example.edu"
612	"Jordan"	"Smith"	"member612@GMAIL.COM"
615	"Casey"	"Smith"	"member615@GMAIL.COM"
618	"Jamie"	"Smith"	"member618@GMAIL.COM"
621	"Avery"	"Jones"	"member621@GMAIL.COM"
622	"Jordan"	"Jones"	"member622@example.edu"
623	"Taylor"	"Jones"	"member623@example.edu"
624	"Morgan"	"Jones"	"member624@GMAIL.COM"
625	"Casey"	"Jones"	"member625@example.edu"
626	"Riley"	"Jones"	"member626@example.edu"
627	"Cameron"	"Jones"	
628	"Jamie"	"Jones"	"member628@example.edu"
629	"Parker"	"Jones"	"member629@example.edu"
630	"Alex"	"Jones"	"member630@GMAIL.COM"
633	"Taylor"	"Patel"	"member633@GMAIL.COM"
636	"Riley"	"Patel"	"member636@GMAIL.COM"
639	"Parker"	"Patel"	"member639@GMAIL.COM"
642	"Jordan"	"Garcia"	"member642@GMAIL.COM"
645	"Casey"	"Garcia"	"member645@GMAIL.COM"
648	"Jamie"	"Garcia"	"member648@GMAIL.COM"
651	"Avery"	"Brown"	"member651@GMAIL.COM"
654	"Morgan"	"Brown"	"member654@GMAIL.COM"
657	"Cameron"	"Brown"	"member657@GMAIL.COM"
663	"Taylor"	"Wilson"	"member663@GMAIL.COM"
666	"Riley"	"Wilson"	"member666@GMAIL.COM"
669	"Parker"	"Wilson"	"member669@GMAIL.COM"
672	"Jordan"	"Lee"	"member672@GMAIL.COM"
675	"Casey"	"Lee"	"member675@GMAIL.COM"
678	"Jamie"	"Lee"	"member678@GMAIL.COM"
681	"Avery"	"Davis"	"member681@GMAIL.COM"
684	"Morgan"	"Davis"	"member684@GMAIL.COM"
687	"Cameron"	"Davis"	"member687@GMAIL.COM"
690	"Alex"	"Davis"	"member690@GMAIL.COM"
696	"Riley"	"Martin"	"member696@GMAIL.COM"
699	"Parker"	"Martin"	"member699@GMAIL.COM"
701	"Avery"	"Johnson"	"member701@example.edu"
702	"Jordan"	"Johnson"	"member702@GMAIL.COM"
703	"Taylor"	"Johnson"	"member703@example.edu"
704	"Morgan"	"Johnson"	
705	"Casey"	"Johnson"	"member705@GMAIL.COM"
706	"Riley"	"Johnson"	"member706@example.edu"
707	"Cameron"	"Johnson"	"member707@example.edu"
708	"Jamie"	"Johnson"	"member708@GMAIL.COM"
709	"Parker"	"Johnson"	"member709@example.edu"
710	"Alex"	"Johnson"	"member710@example.edu"
711	"Avery"	"Smith"	"member711@GMAIL.COM"
714	"Morgan"	"Smith"	"member714@GMAIL.COM"
717	"Cameron"	"Smith"	"member717@GMAIL.COM"
720	"Alex"	"Smith"	"member720@GMAIL.COM"
721	"Avery"	"Jones"	"member721@example.edu"
722	"Jordan"	"Jones"	"member722@example.edu"
723	"Taylor"	"Jones"	"member723@GMAIL.COM"
724	"Morgan"	"Jones"	"member724@example.edu"
725	"Casey"	"Jones"	"member725@example.edu"
726	"Riley"	"Jones"	
727	"Cameron"	"Jones"	"member727@example.edu"
728	"Jamie"	"Jones"	"member728@example.edu"
729	"Parker"	"Jones"	"member729@GMAIL.COM"
730	"Alex"	"Jones"	"member730@example.edu"
732	"Jordan"	"Patel"	"member732@GMAIL.COM"
735	"Casey"	"Patel"	"member735@GMAIL.COM"
738	"Jamie"	"Patel"	"member738@GMAIL.COM"
741	"Avery"	"Garcia"	"member741@GMAIL.COM"
744	"Morgan"	"Garcia"	"member744@GMAIL.COM"
747	"Cameron"	"Garcia"	"member747@GMAIL.COM"
750	"Alex"	"Garcia"	"member750@GMAIL.COM"
753	"Taylor"	"Brown"	"member753@GMAIL.COM"
756	"Riley"	"Brown"	"member756@GMAIL.COM"
762	"Jordan"	"Wilson"	"member762@GMAIL.COM"
765	"Casey"	"Wilson"	"member765@GMAIL.COM"
768	"Jamie"	"Wilson"	"member768@GMAIL.COM"
771	"Avery"	"Lee"	"member771@GMAIL.COM"
774	"Morgan"	"Lee"	"member774@GMAIL.COM"
777	"Cameron"	"Lee"	"member777@GMAIL.COM"
780	"Alex"	"Lee"	"member780@GMAIL.COM"
783	"Taylor"	"Davis"	"member783@GMAIL.COM"
786	"Riley"	"Davis"	"member786@GMAIL.COM"
789	"Parker"	"Davis"	"member789@GMAIL.COM"
795	"Casey"	"Martin"	"member795@GMAIL.COM"
798	"Jamie"	"Martin"	"member798@GMAIL.COM"
801	"Avery"	"Johnson"	"member801@GMAIL.COM"
802	"Jordan"	"Johnson"	"member802@example.edu"
803	"Taylor"	"Johnson"	
804	"Morgan"	"Johnson"	"member804@GMAIL.COM"
805	"Casey"	"Johnson"	"member805@example.edu"
806	"Riley"	"Johnson"	"member806@example.edu"
807	"Cameron"	"Johnson"	"member807@GMAIL.COM"
808	"Jamie"	"Johnson"	"member808@example.edu"
809	"Parker"	"Johnson"	"member809@example.edu"
810	"Alex"	"Johnson"	"member810@GMAIL.COM"
813	"Taylor"	"Smith"	"member813@GMAIL.COM"
816	"Riley"	"Smith"	"member816@GMAIL.COM"
819	"Parker"	"Smith"	"member819@GMAIL.COM"
821	"Avery"	"Jones"	"member821@example.edu"
822	"Jordan"	"Jones"	"member822@GMAIL.COM"
823	"Taylor"	"Jones"	"member823@example.edu"
824	"Morgan"	"Jones"	"member824@example.edu"
825	"Casey"	"Jones"	
826	"Riley"	"Jones"	"member826@example.edu"
827	"Cameron"	"Jones"	"member827@example.edu"
828	"Jamie"	"Jones"	"member828@GMAIL.COM"
829	"Parker"	"Jones"	"member829@example.edu"
830	"Alex"	"Jones"	"member830@example.edu"
831	"Avery"	"Patel"	"member831@GMAIL.COM"
834	"Morgan"	"Patel"	"member834@GMAIL.COM"
837	"Cameron"	"Patel"	"member837@GMAIL.COM"
840	"Alex"	"Patel"	"member840@GMAIL.COM"
843	"Taylor"	"Garcia"	"member843@GMAIL.COM"
846	"Riley"	"Garcia"	"member846@GMAIL.COM"
849	"Parker"	"Garcia"	"member849@GMAIL.COM"
852	"Jordan"	"Brown"	"member852@GMAIL.COM"
855	"Casey"	"Brown"	"member855@GMAIL.COM"
861	"Avery"	"Wilson"	"member861@GMAIL.COM"
864	"Morgan"	"Wilson"	"member864@GMAIL.COM"
867	"Cameron"	"Wilson"	"member867@GMAIL.COM"
870	"Alex"	"Wilson"	"member870@GMAIL.COM"
873	"Taylor"	"Lee"	"member873@GMAIL.COM"
876	"Riley"	"Lee"	"member876@GMAIL.COM"
879	"Parker"	"Lee"	"member879@GMAIL.COM"
882	"Jordan"	"Davis"	"member882@GMAIL.COM"
885	"Casey"	"Davis"	"member885@GMAIL.COM"
888	"Jamie"	"Davis"	"member888@GMAIL.COM"
894	"Morgan"	"Martin"	"member894@GMAIL.COM"
897	"Cameron"	"Martin"	"member897@GMAIL.COM"
900	"Alex"	"Martin"	"member900@GMAIL.COM"
901	"Avery"	"Johnson"	"member901@example.edu"
902	"Jordan"	"Johnson"	
903	"Taylor"	"Johnson"	"member903@GMAIL.COM"
904	"Morgan"	"Johnson"	"member904@example.edu"
905	"Casey"	"Johnson"	"member905@example.edu"
906	"Riley"	"Johnson"	"member906@GMAIL.COM"
907	"Cameron"	"Johnson"	"member907@example.edu"
908	"Jamie"	"Johnson"	"member908@example.edu"
909	"Parker"	"Johnson"	"member909@GMAIL.COM"
910	"Alex"	"Johnson"	"member910@example.edu"
912	"Jordan"	"Smith"	"member912@GMAIL.COM"
915	"Casey"	"Smith"	"member915@GMAIL.COM"
918	"Jamie"	"Smith"	"member918@GMAIL.COM"
921	"Avery"	"Jones"	"member921@GMAIL.COM"
922	"Jordan"	"Jones"	"member922@example.edu"
923	"Taylor"	"Jones"	"member923@example.edu"
924	"Morgan"	"Jones"	
925	"Casey"	"Jones"	"member925@example.edu"
926	"Riley"	"Jones"	"member926@example.edu"
927	"Cameron"	"Jones"	"member927@GMAIL.COM"
928	"Jamie"	"Jones"	"member928@example.edu"
929	"Parker"	"Jones"	"member929@example.edu"
930	"Alex"	"Jones"	"member930@GMAIL.COM"
933	"Taylor"	"Patel"	"member933@GMAIL.COM"
936	"Riley"	"Patel"	"member936@GMAIL.COM"
939	"Parker"	"Patel"	"member939@GMAIL.COM"
942	"Jordan"	"Garcia"	"member942@GMAIL.COM"
945	"Casey"	"Garcia"	"member945@GMAIL.COM"
948	"Jamie"	"Garcia"	"member948@GMAIL.COM"
951	"Avery"	"Brown"	"member951@GMAIL.COM"
954	"Morgan"	"Brown"	"member954@GMAIL.COM"
960	"Alex"	"Brown"	"member960@GMAIL.COM"
963	"Taylor"	"Wilson"	"member963@GMAIL.COM"
966	"Riley"	"Wilson"	"member966@GMAIL.COM"
969	"Parker"	"Wilson"	"member969@GMAIL.COM"
972	"Jordan"	"Lee"	"member972@GMAIL.COM"
975	"Casey"	"Lee"	"member975@GMAIL.COM"
978	"Jamie"	"Lee"	"member978@GMAIL.COM"
981	"Avery"	"Davis"	"member981@GMAIL.COM"
984	"Morgan"	"Davis"	"member984@GMAIL.COM"
987	"Cameron"	"Davis"	"member987@GMAIL.COM"
993	"Taylor"	"Martin"	"member993@GMAIL.COM"
996	"Riley"	"Martin"	"member996@GMAIL.COM"
999	"Parker"	"Martin"	"member999@GMAIL.COM"
1001	"Avery"	"Johnson"	
1002	"Jordan"	"Johnson"	"member1002@GMAIL.COM"
1003	"Taylor"	"Johnson"	"member1003@example.edu"
1004	"Morgan"	"Johnson"	"member1004@example.edu"
1005	"Casey"	"Johnson"	"member1005@GMAIL.COM"
1006	"Riley"	"Johnson"	"member1006@example.edu"
1007	"Cameron"	"Johnson"	"member1007@example.edu"
1008	"Jamie"	"Johnson"	"member1008@GMAIL.COM"
1009	"Parker"	"Johnson"	"member1009@example.edu"
1010	"Alex"	"Johnson"	"member1010@example.edu"
1011	"Avery"	"Smith"	"member1011@GMAIL.COM"
1014	"Morgan"	"Smith"	"member1014@GMAIL.COM"
1017	"Cameron"	"Smith"	"member1017@GMAIL.COM"
1020	"Alex"	"Smith"	"member1020@GMAIL.COM"
1021	"Avery"	"Jones"	"member1021@example.edu"
1022	"Jordan"	"Jones"	"member1022@example.edu"
1023	"Taylor"	"Jones"	
1024	"Morgan"	"Jones"	"member1024@example.edu"
1025	"Casey"	"Jones"	"member1025@example.edu"
1026	"Riley"	"Jones"	"member1026@GMAIL.COM"
1027	"Cameron"	"Jones"	"member1027@example.edu"
1028	"Jamie"	"Jones"	"member1028@example.edu"
1029	"Parker"	"Jones"	"member1029@GMAIL.COM"
1030	"Alex"	"Jones"	"member1030@example.edu"
1032	"Jordan"	"Patel"	"member1032@GMAIL.COM"
1035	"Casey"	"Patel"	"member1035@GMAIL.COM"
1038	"Jamie"	"Patel"	"member1038@GMAIL.COM"
1041	"Avery"	"Garcia"	"member1041@GMAIL.COM"
1044	"Morgan"	"Garcia"	"member1044@GMAIL.COM"
1047	"Cameron"	"Garcia"	"member1047@GMAIL.COM"
1050	"Alex"	"Garcia"	"member1050@GMAIL.COM"
1053	"Taylor"	"Brown"	"member1053@GMAIL.COM"
1059	"Parker"	"Brown"	"member1059@GMAIL.COM"
1062	"Jordan"	"Wilson"	"member1062@GMAIL.COM"
1065	"Casey"	"Wilson"	"member1065@GMAIL.COM"
1068	"Jamie"	"Wilson"	"member1068@GMAIL.COM"
1071	"Avery"	"Lee"	"member1071@GMAIL.COM"
1074	"Morgan"	"Lee"	"member1074@GMAIL.COM"
1077	"Cameron"	"Lee"	"member1077@GMAIL.COM"
1080	"Alex"	"Lee"	"member1080@GMAIL.COM"
1083	"Taylor"	"Davis"	"member1083@GMAIL.COM"
1086	"Riley"	"Davis"	"member1086@GMAIL.COM"
1092	"Jordan"	"Martin"	"member1092@GMAIL.COM"
1095	"Casey"	"Martin"	"member1095@GMAIL.COM"
1098	"Jamie"	"Martin"	"member1098@GMAIL.COM"
1101	"Avery"	"Johnson"	"member1101@GMAIL.COM"
1102	"Jordan"	"Johnson"	"member1102@example.edu"
1103	"Taylor"	"Johnson"	"member1103@example.edu"
1104	"Morgan"	"Johnson"	"member1104@GMAIL.COM"
1105	"Casey"	"Johnson"	"member1105@example.edu"
1106	"Riley"	"Johnson"	"member1106@example.edu"
1107	"Cameron"	"Johnson"	"member1107@GMAIL.COM"
1108	"Jamie"	"Johnson"	"member1108@example.edu"
1109	"Parker"	"Johnson"	"member1109@example.edu"
1110	"Alex"	"Johnson"	"member1110@GMAIL.COM"
1113	"Taylor"	"Smith"	"member1113@GMAIL.COM"
1116	"Riley"	"Smith"	"member1116@GMAIL.COM"
1119	"Parker"	"Smith"	"member1119@GMAIL.COM"
1121	"Avery"	"Jones"	"member1121@example.edu"
1122	"Jordan"	"Jones"	
1123	"Taylor"	"Jones"	"member1123@example.edu"
1124	"Morgan"	"Jones"	"member1124@example.edu"
1125	"Casey"	"Jones"	"member1125@GMAIL.COM"
1126	"Riley"	"Jones"	"member1126@example.edu"
1127	"Cameron"	"Jones"	"member1127@example.edu"
1128	"Jamie"	"Jones"	"member1128@GMAIL.COM"
1129	"Parker"	"Jones"	"member1129@example.edu"
1130	"Alex"	"Jones"	"member1130@example.edu"
1131	"Avery"	"Patel"	"member1131@GMAIL.COM"
1134	"Morgan"	"Patel"	"member1134@GMAIL.COM"
1137	"Cameron"	"Patel"	"member1137@GMAIL.COM"
1140	"Alex"	"Patel"	"member1140@GMAIL.COM"
1143	"Taylor"	"Garcia"	"member1143@GMAIL.COM"
1146	"Riley"	"Garcia"	"member1146@GMAIL.COM"
1149	"Parker"	"Garcia"	"member1149@GMAIL.COM"
1152	"Jordan"	"Brown"	"member1152@GMAIL.COM"
1158	"Jamie"	"Brown"	"member1158@GMAIL.COM"
1161	"Avery"	"Wilson"	"member1161@GMAIL.COM"
1164	"Morgan"	"Wilson"	"member1164@GMAIL.COM"
1167	"Cameron"	"Wilson"	"member1167@GMAIL.COM"
1170	"Alex"	"Wilson"	"member1170@GMAIL.COM"
1173	"Taylor"	"Lee"	"member1173@GMAIL.COM"
1176	"Riley"	"Lee"	"member1176@GMAIL.COM"
1179	"Parker"	"Lee"	"member1179@GMAIL.COM"
1182	"Jordan"	"Davis"	"member1182@GMAIL.COM"
1185	"Casey"	"Davis"	"member1185@GMAIL.COM"
1191	"Avery"	"Martin"	"member1191@GMAIL.COM"
1194	"Morgan"	"Martin"	"member1194@GMAIL.COM"
1197	"Cameron"	"Martin"	"member1197@GMAIL.COM"
1200	"Alex"	"Martin"	"member1200@GMAIL.COM"
1201	"Avery"	"Johnson"	"member1201@example.edu"
1202	"Jordan"	"Johnson"	"member1202@example.edu"
1203	"Taylor"	"Johnson"	"member1203@GMAIL.COM"
1204	"Morgan"	"Johnson"	"member1204@example.edu"
1205	"Casey"	"Johnson"	"member1205@example.edu"
1206	"Riley"	"Johnson"	"member1206@GMAIL.COM"
1207	"Cameron"	"Johnson"	"member1207@example.edu"
1208	"Jamie"	"Johnson"	"member1208@example.edu"
1209	"Parker"	"Johnson"	"member1209@GMAIL.COM"
1210	"Alex"	"Johnson"	
1212	"Jordan"	"Smith"	"member1212@GMAIL.COM"
1215	"Casey"	"Smith"	"member1215@GMAIL.COM"
1218	"Jamie"	"Smith"	"member1218@GMAIL.COM"
1221	"Avery"	"Jones"	
1222	"Jordan"	"Jones"	"member1222@example.edu"
1223	"Taylor"	"Jones"	"member1223@example.edu"
1224	"Morgan"	"Jones"	"member1224@GMAIL.COM"
1225	"Casey"	"Jones"	"member1225@example.edu"
1226	"Riley"	"Jones"	"member1226@example.edu"
1227	"Cameron"	"Jones"	"member1227@GMAIL.COM"
1228	"Jamie"	"Jones"	"member1228@example.edu"
1229	"Parker"	"Jones"	"member1229@example.edu"
1230	"Alex"	"Jones"	"member1230@GMAIL.COM"
1233	"Taylor"	"Patel"	"member1233@GMAIL.COM"
1236	"Riley"	"Patel"	"member1236@GMAIL.COM"
1239	"Parker"	"Patel"	"member1239@GMAIL.COM"
1242	"Jordan"	"Garcia"	"member1242@GMAIL.COM"
1245	"Casey"	"Garcia"	"member1245@GMAIL.COM"
1248	"Jamie"	"Garcia"	"member1248@GMAIL.COM"
1251	"Avery"	"Brown"	"member1251@GMAIL.COM"
1257	"Cameron"	"Brown"	"member1257@GMAIL.COM"
1260	"Alex"	"Brown"	"member1260@GMAIL.COM"
1263	"Taylor"	"Wilson"	"member1263@GMAIL.COM"
1266	"Riley"	"Wilson"	"member1266@GMAIL.COM"
1269	"Parker"	"Wilson"	"member1269@GMAIL.COM"
1272	"Jordan"	"Lee"	"member1272@GMAIL.COM"
1275	"Casey"	"Lee"	"member1275@GMAIL.COM"
1278	"Jamie"	"Lee"	"member1278@GMAIL.COM"
1281	"Avery"	"Davis"	"member1281@GMAIL.COM"
1284	"Morgan"	"Davis"	"member1284@GMAIL.COM"
1290	"Alex"	"Davis"	"member1290@GMAIL.COM"
1293	"Taylor"	"Martin"	"member1293@GMAIL.COM"
1296	"Riley"	"Martin"	"member1296@GMAIL.COM"
1299	"Parker"	"Martin"	"member1299@GMAIL.COM"
1301	"Avery"	"Johnson"	"member1301@example.edu"
1302	"Jordan"	"Johnson"	"member1302@GMAIL.COM"
1303	"Taylor"	"Johnson"	"member1303@example.edu"
1304	"Morgan"	"Johnson"	"member1304@example.edu"
1305	"Casey"	"Johnson"	"member1305@GMAIL.COM"
1306	"Riley"	"Johnson"	"member1306@example.edu"
1307	"Cameron"	"Johnson"	"member1307@example.edu"
1308	"Jamie"	"Johnson"	"member1308@GMAIL.COM"
1309	"Parker"	"Johnson"	
1310	"Alex"	"Johnson"	"member1310@example.edu"
1311	"Avery"	"Smith"	"member1311@GMAIL.COM"
1314	"Morgan"	"Smith"	"member1314@GMAIL.COM"
1317	"Cameron"	"Smith"	"member1317@GMAIL.COM"
1321	"Avery"	"Jones"	"member1321@example.edu"
1322	"Jordan"	"Jones"	"member1322@example.edu"
1323	"Taylor"	"Jones"	"member1323@GMAIL.COM"
1324	"Morgan"	"Jones"	"member1324@example.edu"
1325	"Casey"	"Jones"	"member1325@example.edu"
1326	"Riley"	"Jones"	"member1326@GMAIL.COM"
1327	"Cameron"	"Jones"	"member1327@example.edu"
1328	"Jamie"	"Jones"	"member1328@example.edu"
1329	"Parker"	"Jones"	"member1329@GMAIL.COM"
1330	"Alex"	"Jones"	"member1330@example.edu"
1332	"Jordan"	"Patel"	"member1332@GMAIL.COM"
1335	"Casey"	"Patel"	"member1335@GMAIL.COM"
1338	"Jamie"	"Patel"	"member1338@GMAIL.COM"
1341	"Avery"	"Garcia"	"member1341@GMAIL.COM"
1344	"Morgan"	"Garcia"	"member1344@GMAIL.COM"
1347	"Cameron"	"Garcia"	"member1347@GMAIL.COM"
1350	"Alex"	"Garcia"	"member1350@GMAIL.COM"
1356	"Riley"	"Brown"	"member1356@GMAIL.COM"
1359	"Parker"	"Brown"	"member1359@GMAIL.COM"
1362	"Jordan"	"Wilson"	"member1362@GMAIL.COM"
1365	"Casey"	"Wilson"	"member1365@GMAIL.COM"
1368	"Jamie"	"Wilson"	"member1368@GMAIL.COM"
1371	"Avery"	"Lee"	"member1371@GMAIL.COM"
1374	"Morgan"	"Lee"	"member1374@GMAIL.COM"
1377	"Cameron"	"Lee"	"member1377@GMAIL.COM"
1380	"Alex"	"Lee"	"member1380@GMAIL.COM"
1383	"Taylor"	"Davis"	"member1383@GMAIL.COM"
1389	"Parker"	"Davis"	"member1389@GMAIL.COM"
1392	"Jordan"	"Martin"	"member1392@GMAIL.COM"
1395	"Casey"	"Martin"	"member1395@GMAIL.COM"
1398	"Jamie"	"Martin"	"member1398@GMAIL.COM"
1401	"Avery"	"Johnson"	"member1401@GMAIL.COM"
1402	"Jordan"	"Johnson"	"member1402@example.edu"
1403	"Taylor"	"Johnson"	"member1403@example.edu"
1404	"Morgan"	"Johnson"	"member1404@GMAIL.COM"
1405	"Casey"	"Johnson"	"member1405@example.edu"
1406	"Riley"	"Johnson"	"member1406@example.edu"
1407	"Cameron"	"Johnson"	"member1407@GMAIL.COM"
1408	"Jamie"	"Johnson"	
1409	"Parker"	"Johnson"	"member1409@example.edu"
1410	"Alex"	"Johnson"	"member1410@GMAIL.COM"
1413	"Taylor"	"Smith"	"member1413@GMAIL.COM"
1416	"Riley"	"Smith"	"member1416@GMAIL.COM"
1421	"Avery"	"Jones"	"member1421@example.edu"
1422	"Jordan"	"Jones"	"member1422@GMAIL.COM"
1423	"Taylor"	"Jones"	"member1423@example.edu"
1424	"Morgan"	"Jones"	"member1424@example.edu"
1425	"Casey"	"Jones"	"member1425@GMAIL.COM"
1426	"Riley"	"Jones"	"member1426@example.edu"
1427	"Cameron"	"Jones"	"member1427@example.edu"
1428	"Jamie"	"Jones"	"member1428@GMAIL.COM"
1429	"Parker"	"Jones"	"member1429@example.edu"
1430	"Alex"	"Jones"	
1431	"Avery"	"Patel"	"member1431@GMAIL.COM"
1434	"Morgan"	"Patel"	"member1434@GMAIL.COM"
1437	"Cameron"	"Patel"	"member1437@GMAIL.COM"
1440	"Alex"	"Patel"	"member1440@GMAIL.COM"
1443	"Taylor"	"Garcia"	"member1443@GMAIL.COM"
1446	"Riley"	"Garcia"	"member1446@GMAIL.COM"
1449	"Parker"	"Garcia"	"member1449@GMAIL.COM"
1455	"Casey"	"Brown"	"member1455@GMAIL.COM"
1458	"Jamie"	"Brown"	"member1458@GMAIL.COM"
1461	"Avery"	"Wilson"	"member1461@GMAIL.COM"
1464	"Morgan"	"Wilson"	"member1464@GMAIL.COM"
1467	"Cameron"	"Wilson"	"member1467@GMAIL.COM"
1470	"Alex"	"Wilson"	"member1470@GMAIL.COM"
1473	"Taylor"	"Lee"	"member1473@GMAIL.COM"
1476	"Riley"	"Lee"	"member1476@GMAIL.COM"
1479	"Parker"	"Lee"	"member1479@GMAIL.COM"
1482	"Jordan"	"Davis"	"member1482@GMAIL.COM"
1488	"Jamie"	"Davis"	"member1488@GMAIL.COM"
1491	"Avery"	"Martin"	"member1491@GMAIL.COM"
1494	"Morgan"	"Martin"	"member1494@GMAIL.COM"
1497	"Cameron"	"Martin"	"member1497@GMAIL.COM"
1500	"Alex"	"Martin"	"member1500@GMAIL.COM"
1501	"Avery"	"Johnson"	"member1501@example.edu"
1502	"Jordan"	"Johnson"	"member1502@example.edu"
1503	"Taylor"	"Johnson"	"member1503@GMAIL.COM"
1504	"Morgan"	"Johnson"	"member1504@example.edu"
1505	"Casey"	"Johnson"	"member1505@example.edu"
1506	"Riley"	"Johnson"	"member1506@GMAIL.COM"
1507	"Cameron"	"Johnson"	
1508	"Jamie"	"Johnson"	"member1508@example.edu"
1509	"Parker"	"Johnson"	"member1509@GMAIL.COM"
1510	"Alex"	"Johnson"	"member1510@example.edu"
1512	"Jordan"	"Smith"	"member1512@GMAIL.COM"
1515	"Casey"	"Smith"	"member1515@GMAIL.COM"
1521	"Avery"	"Jones"	"member1521@GMAIL.COM"
1522	"Jordan"	"Jones"	"member1522@example.edu"
1523	"Taylor"	"Jones"	"member1523@example.edu"
1524	"Morgan"	"Jones"	"member1524@GMAIL.COM"
1525	"Casey"	"Jones"	"member1525@example.edu"
1526	"Riley"	"Jones"	"member1526@example.edu"
1527	"Cameron"	"Jones"	"member1527@GMAIL.COM"
1528	"Jamie"	"Jones"	"member1528@example.edu"
1529	"Parker"	"Jones"	
1530	"Alex"	"Jones"	"member1530@GMAIL.COM"
1533	"Taylor"	"Patel"	"member1533@GMAIL.COM"
1536	"Riley"	"Patel"	"member1536@GMAIL.COM"
1539	"Parker"	"Patel"	"member1539@GMAIL.COM"
1542	"Jordan"	"Garcia"	"member1542@GMAIL.COM"
1545	"Casey"	"Garcia"	"member1545@GMAIL.COM"
1548	"Jamie"	"Garcia"	"member1548@GMAIL.COM"
1554	"Morgan"	"Brown"	"member1554@GMAIL.COM"
1557	"Cameron"	"Brown"	"member1557@GMAIL.COM"
1560	"Alex"	"Brown"	"member1560@GMAIL.COM"
1563	"Taylor"	"Wilson"	"member1563@GMAIL.COM"
1566	"Riley"	"Wilson"	"member1566@GMAIL.COM"
1569	"Parker"	"Wilson"	"member1569@GMAIL.COM"
1572	"Jordan"	"Lee"	"member1572@GMAIL.COM"
1575	"Casey"	"Lee"	"member1575@GMAIL.COM"
1578	"Jamie"	"Lee"	"member1578@GMAIL.COM"
1581	"Avery"	"Davis"	"member1581@GMAIL.COM"
1587	"Cameron"	"Davis"	"member1587@GMAIL.COM"
1590	"Alex"	"Davis"	"member1590@GMAIL.COM"
1593	"Taylor"	"Martin"	"member1593@GMAIL.COM"
1596	"Riley"	"Martin"	"member1596@GMAIL.COM"
1599	"Parker"	"Martin"	"member1599@GMAIL.COM"
1601	"Avery"	"Johnson"	"member1601@example.edu"
1602	"Jordan"	"Johnson"	"member1602@GMAIL.COM"
1603	"Taylor"	"Johnson"	"member1603@example.edu"
1604	"Morgan"	"Johnson"	"member1604@example.edu"
1605	"Casey"	"Johnson"	"member1605@GMAIL.COM"
1606	"Riley"	"Johnson"	
1607	"Cameron"	"Johnson"	"member1607@example.edu"
1608	"Jamie"	"Johnson"	"member1608@GMAIL.COM"
1609	"Parker"	"Johnson"	"member1609@example.edu"
1610	"Alex"	"Johnson"	"member1610@example.edu"
1611	"Avery"	"Smith"	"member1611@GMAIL.COM"
1614	"Morgan"	"Smith"	"member1614@GMAIL.COM"
1620	"Alex"	"Smith"	"member1620@GMAIL.COM"
1621	"Avery"	"Jones"	"member1621@example.edu"
1622	"Jordan"	"Jones"	"member1622@example.edu"
1623	"Taylor"	"Jones"	"member1623@GMAIL.COM"
1624	"Morgan"	"Jones"	"member1624@example.edu"
1625	"Casey"	"Jones"	"member1625@example.edu"
1626	"Riley"	"Jones"	"member1626@GMAIL.COM"
1627	"Cameron"	"Jones"	"member1627@example.edu"
1628	"Jamie"	"Jones"	
1629	"Parker"	"Jones"	"member1629@GMAIL.COM"
1630	"Alex"	"Jones"	"member1630@example.edu"
1632	"Jordan"	"Patel"	"member1632@GMAIL.COM"
1635	"Casey"	"Patel"	"member1635@GMAIL.COM"
1638	"Jamie"	"Patel"	"member1638@GMAIL.COM"
1641	"Avery"	"Garcia"	"member1641@GMAIL.COM"
1644	"Morgan"	"Garcia"	"member1644@GMAIL.COM"
1647	"Cameron"	"Garcia"	"member1647@GMAIL.COM"
1653	"Taylor"	"Brown"	"member1653@GMAIL.COM"
1656	"Riley"	"Brown"	"member1656@GMAIL.COM"
1659	"Parker"	"Brown"	"member1659@GMAIL.COM"
1662	"Jordan"	"Wilson"	"member1662@GMAIL.COM"
1665	"Casey"	"Wilson"	"member1665@GMAIL.COM"
1668	"Jamie"	"Wilson"	"member1668@GMAIL.COM"
1671	"Avery"	"Lee"	"member1671@GMAIL.COM"
1674	"Morgan"	"Lee"	"member1674@GMAIL.COM"
1677	"Cameron"	"Lee"	"member1677@GMAIL.COM"
1680	"Alex"	"Lee"	"member1680@GMAIL.COM"
1686	"Riley"	"Davis"	"member1686@GMAIL.COM"
1689	"Parker"	"Davis"	"member1689@GMAIL.COM"
1692	"Jordan"	"Martin"	"member1692@GMAIL.COM"
1695	"Casey"	"Martin"	"member1695@GMAIL.COM"
1698	"Jamie"	"Martin"	"member1698@GMAIL.COM"
1701	"Avery"	"Johnson"	"member1701@GMAIL.COM"
1702	"Jordan"	"Johnson"	"member1702@example.edu"
1703	"Taylor"	"Johnson"	"member1703@example.edu"
1704	"Morgan"	"Johnson"	"member1704@GMAIL.COM"
1705	"Casey"	"Johnson"	
1706	"Riley"	"Johnson"	"member1706@example.edu"
1707	"Cameron"	"Johnson"	"member1707@GMAIL.COM"
1708	"Jamie"	"Johnson"	"member1708@example.edu"
1709	"Parker"	"Johnson"	"member1709@example.edu"
1710	"Alex"	"Johnson"	"member1710@GMAIL.COM"
1713	"Taylor"	"Smith"	"member1713@GMAIL.COM"
1719	"Parker"	"Smith"	"member1719@GMAIL.COM"
1721	"Avery"	"Jones"	"member1721@example.edu"
1722	"Jordan"	"Jones"	"member1722@GMAIL.COM"
1723	"Taylor"	"Jones"	"member1723@example.edu"
1724	"Morgan"	"Jones"	"member1724@example.edu"
1725	"Casey"	"Jones"	"member1725@GMAIL.COM"
1726	"Riley"	"Jones"	"member1726@example.edu"
1727	"Cameron"	"Jones"	
1728	"Jamie"	"Jones"	"member1728@GMAIL.COM"
1729	"Parker"	"Jones"	"member1729@example.edu"
1730	"Alex"	"Jones"	"member1730@example.edu"
1731	"Avery"	"Patel"	"member1731@GMAIL.COM"
1734	"Morgan"	"Patel"	"member1734@GMAIL.COM"
1737	"Cameron"	"Patel"	"member1737@GMAIL.COM"
1740	"Alex"	"Patel"	"member1740@GMAIL.COM"
1743	"Taylor"	"Garcia"	"member1743@GMAIL.COM"
1746	"Riley"	"Garcia"	"member1746@GMAIL.COM"
1752	"Jordan"	"Brown"	"member1752@GMAIL.COM"
1755	"Casey"	"Brown"	"member1755@GMAIL.COM"
1758	"Jamie"	"Brown"	"member1758@GMAIL.COM"
1761	"Avery"	"Wilson"	"member1761@GMAIL.COM"
1764	"Morgan"	"Wilson"	"member1764@GMAIL.COM"
1767	"Cameron"	"Wilson"	"member1767@GMAIL.COM"
1770	"Alex"	"Wilson"	"member1770@GMAIL.COM"
1773	"Taylor"	"Lee"	"member1773@GMAIL.COM"
1776	"Riley"	"Lee"	"member1776@GMAIL.COM"
1779	"Parker"	"Lee"	"member1779@GMAIL.COM"
1785	"Casey"	"Davis"	"member1785@GMAIL.COM"
1788	"Jamie"	"Davis"	"member1788@GMAIL.COM"
1791	"Avery"	"Martin"	"member1791@GMAIL.COM"
1794	"Morgan"	"Martin"	"member1794@GMAIL.COM"
1797	"Cameron"	"Martin"	"member1797@GMAIL.COM"
1800	"Alex"	"Martin"	"member1800@GMAIL.COM"
1801	"Avery"	"Johnson"	"member1801@example.edu"
1802	"Jordan"	"Johnson"	"member1802@example.edu"
1803	"Taylor"	"Johnson"	"member1803@GMAIL.COM"
1804	"Morgan"	"Johnson"	
1805	"Casey"	"Johnson"	"member1805@example.edu"
1806	"Riley"	"Johnson"	"member1806@GMAIL.COM"
1807	"Cameron"	"Johnson"	"member1807@example.edu"
1808	"Jamie"	"Johnson"	"member1808@example.edu"
1809	"Parker"	"Johnson"	"member1809@GMAIL.COM"
1810	"Alex"	"Johnson"	"member1810@example.edu"
1812	"Jordan"	"Smith"	"member1812@GMAIL.COM"
1818	"Jamie"	"Smith"	"member1818@GMAIL.COM"
1821	"Avery"	"Jones"	"member1821@GMAIL.COM"
1822	"Jordan"	"Jones"	"member1822@example.edu"
1823	"Taylor"	"Jones"	"member1823@example.edu"
1824	"Morgan"	"Jones"	"member1824@GMAIL.COM"
1825	"Casey"	"Jones"	"member1825@example.edu"
1826	"Riley"	"Jones"	
1827	"Cameron"	"Jones"	"member1827@GMAIL.COM"
1828	"Jamie"	"Jones"	"member1828@example.edu"
1829	"Parker"	"Jones"	"member1829@example.edu"
1830	"Alex"	"Jones"	"member1830@GMAIL.COM"
1833	"Taylor"	"Patel"	"member1833@GMAIL.COM"
1836	"Riley"	"Patel"	"member1836@GMAIL.COM"
1839	"Parker"	"Patel"	"member1839@GMAIL.COM"
1842	"Jordan"	"Garcia"	"member1842@GMAIL.COM"
1845	"Casey"	"Garcia"	"member1845@GMAIL.COM"
1851	"Avery"	"Brown"	"member1851@GMAIL.COM"
1854	"Morgan"	"Brown"	"member1854@GMAIL.COM"
1857	"Cameron"	"Brown"	"member1857@GMAIL.COM"
1860	"Alex"	"Brown"	"member1860@GMAIL.COM"
1863	"Taylor"	"Wilson"	"member1863@GMAIL.COM"
1866	"Riley"	"Wilson"	"member1866@GMAIL.COM"
1869	"Parker"	"Wilson"	"member1869@GMAIL.COM"
1872	"Jordan"	"Lee"	"member1872@GMAIL.COM"
1875	"Casey"	"Lee"	"member1875@GMAIL.COM"
1878	"Jamie"	"Lee"	"member1878@GMAIL.COM"
1884	"Morgan"	"Davis"	"member1884@GMAIL.COM"
1887	"Cameron"	"Davis"	"member1887@GMAIL.COM"
1890	"Alex"	"Davis"	"member1890@GMAIL.COM"
1893	"Taylor"	"Martin"	"member1893@GMAIL.COM"
1896	"Riley"	"Martin"	"member1896@GMAIL.COM"
1899	"Parker"	"Martin"	"member1899@GMAIL.COM"
1901	"Avery"	"Johnson"	"member1901@example.edu"
1902	"Jordan"	"Johnson"	"member1902@GMAIL.COM"
1903	"Taylor"	"Johnson"	
1904	"Morgan"	"Johnson"	"member1904@example.edu"
1905	"Casey"	"Johnson"	"member1905@GMAIL.COM"
1906	"Riley"	"Johnson"	"member1906@example.edu"
1907	"Cameron"	"Johnson"	"member1907@example.edu"
1908	"Jamie"	"Johnson"	"member1908@GMAIL.COM"
1909	"Parker"	"Johnson"	"member1909@example.edu"
1910	"Alex"	"Johnson"	"member1910@example.edu"
1911	"Avery"	"Smith"	"member1911@GMAIL.COM"
1917	"Cameron"	"Smith"	"member1917@GMAIL.COM"
1920	"Alex"	"Smith"	"member1920@GMAIL.COM"
1921	"Avery"	"Jones"	"member1921@example.edu"
1922	"Jordan"	"Jones"	"member1922@example.edu"
1923	"Taylor"	"Jones"	"member1923@GMAIL.COM"
1924	"Morgan"	"Jones"	"member1924@example.edu"
1925	"Casey"	"Jones"	
1926	"Riley"	"Jones"	"member1926@GMAIL.COM"
1927	"Cameron"	"Jones"	"member1927@example.edu"
1928	"Jamie"	"Jones"	"member1928@example.edu"
1929	"Parker"	"Jones"	"member1929@GMAIL.COM"
1930	"Alex"	"Jones"	"member1930@example.edu"
1932	"Jordan"	"Patel"	"member1932@GMAIL.COM"
1935	"Casey"	"Patel"	"member1935@GMAIL.COM"
1938	"Jamie"	"Patel"	"member1938@GMAIL.COM"
1941	"Avery"	"Garcia"	"member1941@GMAIL.COM"
1944	"Morgan"	"Garcia"	"member1944@GMAIL.COM"
1950	"Alex"	"Garcia"	"member1950@GMAIL.COM"
1953	"Taylor"	"Brown"	"member1953@GMAIL.COM"
1956	"Riley"	"Brown"	"member1956@GMAIL.COM"
1959	"Parker"	"Brown"	"member1959@GMAIL.COM"
1962	"Jordan"	"Wilson"	"member1962@GMAIL.COM"
1965	"Casey"	"Wilson"	"member1965@GMAIL.COM"
1968	"Jamie"	"Wilson"	"member1968@GMAIL.COM"
1971	"Avery"	"Lee"	"member1971@GMAIL.COM"
1974	"Morgan"	"Lee"	"member1974@GMAIL.COM"
1977	"Cameron"	"Lee"	"member1977@GMAIL.COM"
1983	"Taylor"	"Davis"	"member1983@GMAIL.COM"
1986	"Riley"	"Davis"	"member1986@GMAIL.COM"
1989	"Parker"	"Davis"	"member1989@GMAIL.COM"
1992	"Jordan"	"Martin"	"member1992@GMAIL.COM"
1995	"Casey"	"Martin"	"member1995@GMAIL.COM"
1998	"Jamie"	"Martin"	"member1998@GMAIL.COM"
2001	"Avery"	"Johnson"	"member2001@GMAIL.COM"
2002	"Jordan"	"Johnson"	
2003	"Taylor"	"Johnson"	"member2003@example.edu"
2004	"Morgan"	"Johnson"	"member2004@GMAIL.COM"
2005	"Casey"	"Johnson"	"member2005@example.edu"
2006	"Riley"	"Johnson"	"member2006@example.edu"
2007	"Cameron"	"Johnson"	"member2007@GMAIL.COM"
2008	"Jamie"	"Johnson"	"member2008@example.edu"
2009	"Parker"	"Johnson"	"member2009@example.edu"
2010	"Alex"	"Johnson"	"member2010@GMAIL.COM"
2016	"Riley"	"Smith"	"member2016@GMAIL.COM"
2019	"Parker"	"Smith"	"member2019@GMAIL.COM"
2021	"Avery"	"Jones"	"member2021@example.edu"
2022	"Jordan"	"Jones"	"member2022@GMAIL.COM"
2023	"Taylor"	"Jones"	"member2023@example.edu"
2024	"Morgan"	"Jones"	
2025	"Casey"	"Jones"	"member2025@GMAIL.COM"
2026	"Riley"	"Jones"	"member2026@example.edu"
2027	"Cameron"	"Jones"	"member2027@example.edu"
2028	"Jamie"	"Jones"	"member2028@GMAIL.COM"
2029	"Parker"	"Jones"	"member2029@example.edu"
2030	"Alex"	"Jones"	"member2030@example.edu"
2031	"Avery"	"Patel"	"member2031@GMAIL.COM"
2034	"Morgan"	"Patel"	"member2034@GMAIL.COM"
2037	"Cameron"	"Patel"	"member2037@GMAIL.COM"
2040	"Alex"	"Patel"	"member2040@GMAIL.COM"
2043	"Taylor"	"Garcia"	"member2043@GMAIL.COM"
2049	"Parker"	"Garcia"	"member2049@GMAIL.COM"
2052	"Jordan"	"Brown"	"member2052@GMAIL.COM"
2055	"Casey"	"Brown"	"member2055@GMAIL.COM"
2058	"Jamie"	"Brown"	"member2058@GMAIL.COM"
2061	"Avery"	"Wilson"	"member2061@GMAIL.COM"
2064	"Morgan"	"Wilson"	"member2064@GMAIL.COM"
2067	"Cameron"	"Wilson"	"member2067@GMAIL.COM"
2070	"Alex"	"Wilson"	"member2070@GMAIL.COM"
2073	"Taylor"	"Lee"	"member2073@GMAIL.COM"
2076	"Riley"	"Lee"	"member2076@GMAIL.COM"
2082	"Jordan"	"Davis"	"member2082@GMAIL.COM"
2085	"Casey"	"Davis"	"member2085@GMAIL.COM"
2088	"Jamie"	"Davis"	"member2088@GMAIL.COM"
2091	"Avery"	"Martin"	"member2091@GMAIL.COM"
2094	"Morgan"	"Martin"	"member2094@GMAIL.COM"
2097	"Cameron"	"Martin"	"member2097@GMAIL.COM"
2100	"Alex"	"Martin"	"member2100@GMAIL.COM"
2101	"Avery"	"Johnson"	
2102	"Jordan"	"Johnson"	"member2102@example.edu"
2103	"Taylor"	"Johnson"	"member2103@GMAIL.COM"
2104	"Morgan"	"Johnson"	"member2104@example.edu"
2105	"Casey"	"Johnson"	"member2105@example.edu"
2106	"Riley"	"Johnson"	"member2106@GMAIL.COM"
2107	"Cameron"	"Johnson"	"member2107@example.edu"
2108	"Jamie"	"Johnson"	"member2108@example.edu"
2109	"Parker"	"Johnson"	"member2109@GMAIL.COM"
2110	"Alex"	"Johnson"	"member2110@example.edu"
2115	"Casey"	"Smith"	"member2115@GMAIL.COM"
2118	"Jamie"	"Smith"	"member2118@GMAIL.COM"
2121	"Avery"	"Jones"	"member2121@GMAIL.COM"
2122	"Jordan"	"Jones"	"member2122@example.edu"
2123	"Taylor"	"Jones"	
2124	"Morgan"	"Jones"	"member2124@GMAIL.COM"
2125	"Casey"	"Jones"	"member2125@example.edu"
2126	"Riley"	"Jones"	"member2126@example.edu"
2127	"Cameron"	"Jones"	"member2127@GMAIL.COM"
2128	"Jamie"	"Jones"	"member2128@example.edu"
2129	"Parker"	"Jones"	"member2129@example.edu"
2130	"Alex"	"Jones"	"member2130@GMAIL.COM"
2133	"Taylor"	"Patel"	"member2133@GMAIL.COM"
2136	"Riley"	"Patel"	"member2136@GMAIL.COM"
2139	"Parker"	"Patel"	"member2139@GMAIL.COM"
2142	"Jordan"	"Garcia"	"member2142@GMAIL.COM"
2148	"Jamie"	"Garcia"	"member2148@GMAIL.COM"
2151	"Avery"	"Brown"	"member2151@GMAIL.COM"
2154	"Morgan"	"Brown"	"member2154@GMAIL.COM"
2157	"Cameron"	"Brown"	"member2157@GMAIL.COM"
2160	"Alex"	"Brown"	"member2160@GMAIL.COM"
2163	"Taylor"	"Wilson"	"member2163@GMAIL.COM"
2166	"Riley"	"Wilson"	"member2166@GMAIL.COM"
2169	"Parker"	"Wilson"	"member2169@GMAIL.COM"
2172	"Jordan"	"Lee"	"member2172@GMAIL.COM"
2175	"Casey"	"Lee"	"member2175@GMAIL.COM"
2181	"Avery"	"Davis"	"member2181@GMAIL.COM"
2184	"Morgan"	"Davis"	"member2184@GMAIL.COM"
2187	"Cameron"	"Davis"	"member2187@GMAIL.COM"
2190	"Alex"	"Davis"	"member2190@GMAIL.COM"
2193	"Taylor"	"Martin"	"member2193@GMAIL.COM"
2196	"Riley"	"Martin"	"member2196@GMAIL.COM"
2199	"Parker"	"Martin"	"member2199@GMAIL.COM"
2201	"Avery"	"Johnson"	"member2201@example.edu"
2202	"Jordan"	"Johnson"	"member2202@GMAIL.COM"
2203	"Taylor"	"Johnson"	"member2203@example.edu"
2204	"Morgan"	"Johnson"	"member2204@example.edu"
2205	"Casey"	"Johnson"	"member2205@GMAIL.COM"
2206	"Riley"	"Johnson"	"member2206@example.edu"
2207	"Cameron"	"Johnson"	"member2207@example.edu"
2208	"Jamie"	"Johnson"	"member2208@GMAIL.COM"
2209	"Parker"	"Johnson"	"member2209@example.edu"
2210	"Alex"	"Johnson"	"member2210@example.edu"
2214	"Morgan"	"Smith"	"member2214@GMAIL.COM"
2217	"Cameron"	"Smith"	"member2217@GMAIL.COM"
2220	"Alex"	"Smith"	"member2220@GMAIL.COM"
2221	"Avery"	"Jones"	"member2221@example.edu"
2222	"Jordan"	"Jones"	
2223	"Taylor"	"Jones"	"member2223@GMAIL.COM"
2224	"Morgan"	"Jones"	"member2224@example.edu"
2225	"Casey"	"Jones"	"member2225@example.edu"
2226	"Riley"	"Jones"	"member2226@GMAIL.COM"
2227	"Cameron"	"Jones"	"member2227@example.edu"
2228	"Jamie"	"Jones"	"member2228@example.edu"
2229	"Parker"	"Jones"	"member2229@GMAIL.COM"
2230	"Alex"	"Jones"	"member2230@example.edu"
2232	"Jordan"	"Patel"	"member2232@GMAIL.COM"
2235	"Casey"	"Patel"	"member2235@GMAIL.COM"
2238	"Jamie"	"Patel"	"member2238@GMAIL.COM"
2241	"Avery"	"Garcia"	"member2241@GMAIL.COM"
2247	"Cameron"	"Garcia"	"member2247@GMAIL.COM"
2250	"Alex"	"Garcia"	"member2250@GMAIL.COM"
2253	"Taylor"	"Brown"	"member2253@GMAIL.COM"