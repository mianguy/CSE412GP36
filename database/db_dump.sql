--
-- PostgreSQL database dump
--

\restrict Rlu4B5Oplv8IYtrmekhs94LjVcPoWcx2AvufjB1PtDJutSCxXdvTdnlARGhu1ty

-- Dumped from database version 18.6 (Homebrew)
-- Dumped by pg_dump version 18.6 (Homebrew)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: component; Type: TABLE; Schema: public; Owner: mianguyen
--

CREATE TABLE public.component (
    component_id integer NOT NULL,
    name text NOT NULL,
    kind text NOT NULL,
    stage_no integer NOT NULL,
    part text NOT NULL,
    CONSTRAINT chk_component_kind CHECK ((kind = ANY (ARRAY['Machine'::text, 'Coordinator'::text, 'Transducer'::text, 'Generator'::text]))),
    CONSTRAINT chk_component_part CHECK ((part = ANY (ARRAY['Diffusion'::text, 'Implantation'::text, 'Lithography'::text]))),
    CONSTRAINT chk_component_stage_no CHECK ((stage_no = ANY (ARRAY[1, 2])))
);


ALTER TABLE public.component OWNER TO mianguyen;

--
-- Name: component_variable; Type: TABLE; Schema: public; Owner: mianguyen
--

CREATE TABLE public.component_variable (
    component_id integer NOT NULL,
    variable_id integer NOT NULL,
    column_position integer NOT NULL
);


ALTER TABLE public.component_variable OWNER TO mianguyen;

--
-- Name: dataset_file; Type: TABLE; Schema: public; Owner: mianguyen
--

CREATE TABLE public.dataset_file (
    file_id integer NOT NULL,
    experiment_id integer NOT NULL,
    component_id integer NOT NULL,
    filename text NOT NULL,
    num_rows integer NOT NULL
);


ALTER TABLE public.dataset_file OWNER TO mianguyen;

--
-- Name: experiment; Type: TABLE; Schema: public; Owner: mianguyen
--

CREATE TABLE public.experiment (
    experiment_id integer NOT NULL,
    code text NOT NULL,
    num_pa integer NOT NULL,
    num_pb integer NOT NULL,
    num_tv integer NOT NULL,
    num_sim_steps integer NOT NULL
);


ALTER TABLE public.experiment OWNER TO mianguyen;

--
-- Name: observation; Type: TABLE; Schema: public; Owner: mianguyen
--

CREATE TABLE public.observation (
    obs_id bigint NOT NULL,
    file_id integer NOT NULL,
    variable_id integer NOT NULL,
    sim_time numeric NOT NULL,
    value numeric NOT NULL,
    fill_method text NOT NULL,
    CONSTRAINT chk_obs_fill_method CHECK ((fill_method = ANY (ARRAY['none'::text, 'forward'::text, 'backward'::text])))
);


ALTER TABLE public.observation OWNER TO mianguyen;

--
-- Name: variable; Type: TABLE; Schema: public; Owner: mianguyen
--

CREATE TABLE public.variable (
    variable_id integer NOT NULL,
    name text NOT NULL,
    role text NOT NULL,
    step_no integer,
    nominal_value numeric,
    CONSTRAINT chk_variable_role CHECK ((role = ANY (ARRAY['input_port'::text, 'output_port'::text, 'state'::text, 'parameter'::text, 'metric'::text]))),
    CONSTRAINT chk_variable_step_no CHECK (((step_no IS NULL) OR ((step_no >= 1) AND (step_no <= 6))))
);


ALTER TABLE public.variable OWNER TO mianguyen;

--
-- Data for Name: component; Type: TABLE DATA; Schema: public; Owner: mianguyen
--

COPY public.component (component_id, name, kind, stage_no, part) FROM stdin;
1	a1	Machine	1	Diffusion
2	a2	Machine	2	Diffusion
3	b1	Machine	1	Implantation
4	b2	Machine	2	Implantation
5	c1	Machine	1	Lithography
6	c2	Machine	2	Lithography
7	cd1	Coordinator	1	Diffusion
8	trl1	Transducer	2	Lithography
9	gen1	Generator	1	Implantation
\.


--
-- Data for Name: component_variable; Type: TABLE DATA; Schema: public; Owner: mianguyen
--

COPY public.component_variable (component_id, variable_id, column_position) FROM stdin;
1	1	1
1	9	2
1	16	3
2	2	1
2	10	2
2	16	3
3	3	1
3	11	2
3	16	3
4	4	1
4	12	2
4	16	3
5	5	1
5	13	2
5	16	3
6	6	1
6	14	2
6	16	3
7	9	1
7	10	2
7	15	3
8	7	1
8	8	2
8	16	3
9	15	1
9	7	2
9	8	3
\.


--
-- Data for Name: dataset_file; Type: TABLE DATA; Schema: public; Owner: mianguyen
--

COPY public.dataset_file (file_id, experiment_id, component_id, filename, num_rows) FROM stdin;
1	1	1	synthetic_exp1_a1.csv	12
2	1	2	synthetic_exp1_a2.csv	12
3	1	3	synthetic_exp1_b1.csv	12
4	1	4	synthetic_exp1_b2.csv	12
5	1	5	synthetic_exp1_c1.csv	12
6	1	6	synthetic_exp1_c2.csv	12
7	1	7	synthetic_exp1_cd1.csv	12
8	1	8	synthetic_exp1_trl1.csv	12
9	1	9	synthetic_exp1_gen1.csv	12
10	2	1	synthetic_exp2_a1.csv	12
11	2	2	synthetic_exp2_a2.csv	12
12	2	3	synthetic_exp2_b1.csv	12
13	2	4	synthetic_exp2_b2.csv	12
14	2	5	synthetic_exp2_c1.csv	12
15	2	6	synthetic_exp2_c2.csv	12
16	2	7	synthetic_exp2_cd1.csv	12
17	2	8	synthetic_exp2_trl1.csv	12
18	2	9	synthetic_exp2_gen1.csv	12
19	3	1	synthetic_exp3_a1.csv	12
20	3	2	synthetic_exp3_a2.csv	12
21	3	3	synthetic_exp3_b1.csv	12
22	3	4	synthetic_exp3_b2.csv	12
23	3	5	synthetic_exp3_c1.csv	12
24	3	6	synthetic_exp3_c2.csv	12
25	3	7	synthetic_exp3_cd1.csv	12
26	3	8	synthetic_exp3_trl1.csv	12
27	3	9	synthetic_exp3_gen1.csv	12
28	4	1	synthetic_exp4_a1.csv	12
29	4	2	synthetic_exp4_a2.csv	12
30	4	3	synthetic_exp4_b1.csv	12
31	4	4	synthetic_exp4_b2.csv	12
32	4	5	synthetic_exp4_c1.csv	12
33	4	6	synthetic_exp4_c2.csv	12
34	4	7	synthetic_exp4_cd1.csv	12
35	4	8	synthetic_exp4_trl1.csv	12
36	4	9	synthetic_exp4_gen1.csv	12
\.


--
-- Data for Name: experiment; Type: TABLE DATA; Schema: public; Owner: mianguyen
--

COPY public.experiment (experiment_id, code, num_pa, num_pb, num_tv, num_sim_steps) FROM stdin;
1	0-6-0-235	0	6	0	235
2	2-4-1-235	2	4	1	235
3	3-3-2-300	3	3	2	300
4	4-2-1-400	4	2	1	400
\.


--
-- Data for Name: observation; Type: TABLE DATA; Schema: public; Owner: mianguyen
--

COPY public.observation (obs_id, file_id, variable_id, sim_time, value, fill_method) FROM stdin;
1	1	1	0	12.50	none
2	1	9	0	3	none
3	1	16	0	4	none
325	10	1	0	12.75	none
326	10	9	0	4	none
327	10	16	0	4	none
649	19	1	0	13.00	none
650	19	9	0	5	none
651	19	16	0	4	none
973	28	1	0	13.25	none
974	28	9	0	6	none
975	28	16	0	4	none
37	2	2	0	14.00	none
38	2	10	0	4	none
39	2	16	0	5	none
361	11	2	0	14.25	none
362	11	10	0	5	none
363	11	16	0	5	none
685	20	2	0	14.50	none
686	20	10	0	6	none
687	20	16	0	5	none
1009	29	2	0	14.75	none
1010	29	10	0	7	none
1011	29	16	0	5	none
73	3	3	0	18.50	none
74	3	11	0	5	none
75	3	16	0	6	none
397	12	3	0	18.75	none
398	12	11	0	6	none
399	12	16	0	6	none
721	21	3	0	19.00	none
722	21	11	0	7	none
723	21	16	0	6	none
1045	30	3	0	19.25	none
1046	30	11	0	0	none
1047	30	16	0	6	none
109	4	4	0	21.00	none
110	4	12	0	6	none
111	4	16	0	7	none
433	13	4	0	21.25	none
434	13	12	0	7	none
435	13	16	0	7	none
757	22	4	0	21.50	none
758	22	12	0	0	none
759	22	16	0	7	none
1081	31	4	0	21.75	none
1082	31	12	0	1	none
1083	31	16	0	7	none
145	5	5	0	16.00	none
146	5	13	0	7	none
147	5	16	0	8	none
469	14	5	0	16.25	none
470	14	13	0	0	none
471	14	16	0	8	none
793	23	5	0	16.50	none
794	23	13	0	1	none
795	23	16	0	8	none
1117	32	5	0	16.75	none
1118	32	13	0	2	none
1119	32	16	0	8	none
181	6	6	0	19.00	none
182	6	14	0	0	none
183	6	16	0	9	none
505	15	6	0	19.25	none
506	15	14	0	1	none
507	15	16	0	9	none
829	24	6	0	19.50	none
830	24	14	0	2	none
831	24	16	0	9	none
1153	33	6	0	19.75	none
1154	33	14	0	3	none
1155	33	16	0	9	none
217	7	9	0	0	none
218	7	10	0	1	none
219	7	15	0	10	none
541	16	9	0	1	none
542	16	10	0	2	none
543	16	15	0	10	none
865	25	9	0	2	none
866	25	10	0	3	none
867	25	15	0	10	none
1189	34	9	0	3	none
1190	34	10	0	4	none
1191	34	15	0	10	none
253	8	7	0	12	none
254	8	8	0	13	none
255	8	16	0	11	none
577	17	7	0	13	none
578	17	8	0	14	none
579	17	16	0	11	none
901	26	7	0	14	none
902	26	8	0	15	none
903	26	16	0	11	none
1225	35	7	0	15	none
1226	35	8	0	16	none
1227	35	16	0	11	none
290	9	7	0	13	none
291	9	8	0	14	none
289	9	15	0	10	none
614	18	7	0	14	none
615	18	8	0	15	none
613	18	15	0	10	none
938	27	7	0	15	none
939	27	8	0	16	none
937	27	15	0	10	none
1262	36	7	0	16	none
1263	36	8	0	17	none
1261	36	15	0	10	none
4	1	1	1	12.50	none
5	1	9	1	4	none
6	1	16	1	6	none
328	10	1	1	12.75	none
329	10	9	1	5	none
330	10	16	1	6	none
652	19	1	1	13.00	none
653	19	9	1	6	none
654	19	16	1	6	none
976	28	1	1	13.25	none
977	28	9	1	7	none
978	28	16	1	6	none
40	2	2	1	14.00	none
41	2	10	1	5	none
42	2	16	1	7	none
364	11	2	1	14.25	none
365	11	10	1	6	none
366	11	16	1	7	none
688	20	2	1	14.50	none
689	20	10	1	7	none
690	20	16	1	7	none
1012	29	2	1	14.75	none
1013	29	10	1	0	none
1014	29	16	1	7	none
76	3	3	1	18.50	none
77	3	11	1	6	none
78	3	16	1	8	none
400	12	3	1	18.75	none
401	12	11	1	7	none
402	12	16	1	8	none
724	21	3	1	19.00	none
725	21	11	1	0	none
726	21	16	1	8	none
1048	30	3	1	19.25	none
1049	30	11	1	1	none
1050	30	16	1	8	none
112	4	4	1	21.00	none
113	4	12	1	7	none
114	4	16	1	9	none
436	13	4	1	21.25	none
437	13	12	1	0	none
438	13	16	1	9	none
760	22	4	1	21.50	none
761	22	12	1	1	none
762	22	16	1	9	none
1084	31	4	1	21.75	none
1085	31	12	1	2	none
1086	31	16	1	9	none
148	5	5	1	16.00	none
149	5	13	1	0	none
150	5	16	1	10	none
472	14	5	1	16.25	none
473	14	13	1	1	none
474	14	16	1	10	none
796	23	5	1	16.50	none
797	23	13	1	2	none
798	23	16	1	10	none
1120	32	5	1	16.75	none
1121	32	13	1	3	none
1122	32	16	1	10	none
184	6	6	1	19.00	none
185	6	14	1	1	none
186	6	16	1	11	none
508	15	6	1	19.25	none
509	15	14	1	2	none
510	15	16	1	11	none
832	24	6	1	19.50	none
833	24	14	1	3	none
834	24	16	1	11	none
1156	33	6	1	19.75	none
1157	33	14	1	4	none
1158	33	16	1	11	none
220	7	9	1	1	none
221	7	10	1	2	none
222	7	15	1	12	none
544	16	9	1	2	none
545	16	10	1	3	none
546	16	15	1	12	none
868	25	9	1	3	none
869	25	10	1	4	none
870	25	15	1	12	none
1192	34	9	1	4	none
1193	34	10	1	5	none
1194	34	15	1	12	none
256	8	7	1	14	none
257	8	8	1	15	none
258	8	16	1	13	none
580	17	7	1	15	none
581	17	8	1	16	none
582	17	16	1	13	none
904	26	7	1	16	none
905	26	8	1	17	none
906	26	16	1	13	none
1228	35	7	1	17	none
1229	35	8	1	18	none
1230	35	16	1	13	none
293	9	7	1	15	none
294	9	8	1	16	none
292	9	15	1	12	none
617	18	7	1	16	none
618	18	8	1	17	none
616	18	15	1	12	none
941	27	7	1	17	none
942	27	8	1	18	none
940	27	15	1	12	none
1265	36	7	1	18	none
1266	36	8	1	19	none
1264	36	15	1	12	none
7	1	1	2	12.50	none
8	1	9	2	5	none
9	1	16	2	8	none
331	10	1	2	12.75	none
332	10	9	2	6	none
333	10	16	2	8	none
655	19	1	2	13.00	none
656	19	9	2	7	none
657	19	16	2	8	none
979	28	1	2	13.25	none
980	28	9	2	0	none
981	28	16	2	8	none
43	2	2	2	14.00	none
44	2	10	2	6	none
45	2	16	2	9	none
367	11	2	2	14.25	none
368	11	10	2	7	none
369	11	16	2	9	none
691	20	2	2	14.50	none
692	20	10	2	0	none
693	20	16	2	9	none
1015	29	2	2	14.75	none
1016	29	10	2	1	none
1017	29	16	2	9	none
79	3	3	2	18.50	none
80	3	11	2	7	none
81	3	16	2	10	none
403	12	3	2	18.75	none
404	12	11	2	0	none
405	12	16	2	10	none
727	21	3	2	19.00	none
728	21	11	2	1	none
729	21	16	2	10	none
1051	30	3	2	19.25	none
1052	30	11	2	2	none
1053	30	16	2	10	none
115	4	4	2	21.00	none
116	4	12	2	0	none
117	4	16	2	11	none
439	13	4	2	21.25	none
440	13	12	2	1	none
441	13	16	2	11	none
763	22	4	2	21.50	none
764	22	12	2	2	none
765	22	16	2	11	none
1087	31	4	2	21.75	none
1088	31	12	2	3	none
1089	31	16	2	11	none
151	5	5	2	16.00	none
152	5	13	2	1	none
153	5	16	2	12	none
475	14	5	2	16.25	none
476	14	13	2	2	none
477	14	16	2	12	none
799	23	5	2	16.50	none
800	23	13	2	3	none
801	23	16	2	12	none
1123	32	5	2	16.75	none
1124	32	13	2	4	none
1125	32	16	2	12	none
187	6	6	2	19.00	none
188	6	14	2	2	none
189	6	16	2	13	none
511	15	6	2	19.25	none
512	15	14	2	3	none
513	15	16	2	13	none
835	24	6	2	19.50	none
836	24	14	2	4	none
837	24	16	2	13	none
1159	33	6	2	19.75	none
1160	33	14	2	5	none
1161	33	16	2	13	none
223	7	9	2	2	none
224	7	10	2	3	none
225	7	15	2	14	none
547	16	9	2	3	none
548	16	10	2	4	none
549	16	15	2	14	none
871	25	9	2	4	none
872	25	10	2	5	none
873	25	15	2	14	none
1195	34	9	2	5	none
1196	34	10	2	6	none
1197	34	15	2	14	none
259	8	7	2	16	none
260	8	8	2	17	none
261	8	16	2	0	none
583	17	7	2	17	none
584	17	8	2	18	none
585	17	16	2	0	none
907	26	7	2	18	none
908	26	8	2	19	none
909	26	16	2	0	none
1231	35	7	2	19	none
1232	35	8	2	20	none
1233	35	16	2	0	none
296	9	7	2	17	none
297	9	8	2	18	none
295	9	15	2	14	none
620	18	7	2	18	none
621	18	8	2	19	none
619	18	15	2	14	none
944	27	7	2	19	none
945	27	8	2	20	none
943	27	15	2	14	none
1268	36	7	2	20	none
1269	36	8	2	21	none
1267	36	15	2	14	none
10	1	1	3	12.50	none
11	1	9	3	6	none
12	1	16	3	10	none
334	10	1	3	12.75	none
335	10	9	3	7	none
336	10	16	3	10	none
658	19	1	3	13.00	none
659	19	9	3	0	none
660	19	16	3	10	none
982	28	1	3	13.25	none
983	28	9	3	1	none
984	28	16	3	10	none
46	2	2	3	14.00	none
47	2	10	3	7	none
48	2	16	3	11	none
370	11	2	3	14.25	none
371	11	10	3	0	none
372	11	16	3	11	none
694	20	2	3	14.50	none
695	20	10	3	1	none
696	20	16	3	11	none
1018	29	2	3	14.75	none
1019	29	10	3	2	none
1020	29	16	3	11	none
82	3	3	3	18.50	none
83	3	11	3	0	none
84	3	16	3	12	none
406	12	3	3	18.75	none
407	12	11	3	1	none
408	12	16	3	12	none
730	21	3	3	19.00	none
731	21	11	3	2	none
732	21	16	3	12	none
1054	30	3	3	19.25	none
1055	30	11	3	3	none
1056	30	16	3	12	none
118	4	4	3	21.00	none
119	4	12	3	1	none
120	4	16	3	13	none
442	13	4	3	21.25	none
443	13	12	3	2	none
444	13	16	3	13	none
766	22	4	3	21.50	none
767	22	12	3	3	none
768	22	16	3	13	none
1090	31	4	3	21.75	none
1091	31	12	3	4	none
1092	31	16	3	13	none
154	5	5	3	16.00	none
155	5	13	3	2	none
156	5	16	3	14	none
478	14	5	3	16.25	none
479	14	13	3	3	none
480	14	16	3	14	none
802	23	5	3	16.50	none
803	23	13	3	4	none
804	23	16	3	14	none
1126	32	5	3	16.75	none
1127	32	13	3	5	none
1128	32	16	3	14	none
190	6	6	3	19.00	none
191	6	14	3	3	none
192	6	16	3	0	none
514	15	6	3	19.25	none
515	15	14	3	4	none
516	15	16	3	0	none
838	24	6	3	19.50	none
839	24	14	3	5	none
840	24	16	3	0	none
1162	33	6	3	19.75	none
1163	33	14	3	6	none
1164	33	16	3	0	none
226	7	9	3	3	none
227	7	10	3	4	none
228	7	15	3	1	none
550	16	9	3	4	none
551	16	10	3	5	none
552	16	15	3	1	none
874	25	9	3	5	none
875	25	10	3	6	none
876	25	15	3	1	none
1198	34	9	3	6	none
1199	34	10	3	7	none
1200	34	15	3	1	none
262	8	7	3	18	none
263	8	8	3	19	none
264	8	16	3	2	none
586	17	7	3	19	none
587	17	8	3	20	none
588	17	16	3	2	none
910	26	7	3	20	none
911	26	8	3	21	none
912	26	16	3	2	none
1234	35	7	3	21	none
1235	35	8	3	22	none
1236	35	16	3	2	none
299	9	7	3	19	none
300	9	8	3	20	none
298	9	15	3	1	none
623	18	7	3	20	none
624	18	8	3	21	none
622	18	15	3	1	none
947	27	7	3	21	none
948	27	8	3	22	none
946	27	15	3	1	none
1271	36	7	3	22	none
1272	36	8	3	23	none
1270	36	15	3	1	none
13	1	1	4	12.50	none
14	1	9	4	7	none
15	1	16	4	12	none
337	10	1	4	12.75	none
338	10	9	4	0	none
339	10	16	4	12	none
661	19	1	4	13.00	none
662	19	9	4	1	none
663	19	16	4	12	none
985	28	1	4	13.25	none
986	28	9	4	2	none
987	28	16	4	12	none
49	2	2	4	14.00	none
50	2	10	4	0	none
51	2	16	4	13	none
373	11	2	4	14.25	none
374	11	10	4	1	none
375	11	16	4	13	none
697	20	2	4	14.50	none
698	20	10	4	2	none
699	20	16	4	13	none
1021	29	2	4	14.75	none
1022	29	10	4	3	none
1023	29	16	4	13	none
85	3	3	4	18.50	none
86	3	11	4	1	none
87	3	16	4	14	none
409	12	3	4	18.75	none
410	12	11	4	2	none
411	12	16	4	14	none
733	21	3	4	19.00	none
734	21	11	4	3	none
735	21	16	4	14	none
1057	30	3	4	19.25	none
1058	30	11	4	4	none
1059	30	16	4	14	none
121	4	4	4	21.00	none
122	4	12	4	2	none
123	4	16	4	0	none
445	13	4	4	21.25	none
446	13	12	4	3	none
447	13	16	4	0	none
769	22	4	4	21.50	none
770	22	12	4	4	none
771	22	16	4	0	none
1093	31	4	4	21.75	none
1094	31	12	4	5	none
1095	31	16	4	0	none
157	5	5	4	16.00	none
158	5	13	4	3	none
159	5	16	4	1	none
481	14	5	4	16.25	none
482	14	13	4	4	none
483	14	16	4	1	none
805	23	5	4	16.50	none
806	23	13	4	5	none
807	23	16	4	1	none
1129	32	5	4	16.75	none
1130	32	13	4	6	none
1131	32	16	4	1	none
193	6	6	4	19.00	none
194	6	14	4	4	none
195	6	16	4	2	none
517	15	6	4	19.25	none
518	15	14	4	5	none
519	15	16	4	2	none
841	24	6	4	19.50	none
842	24	14	4	6	none
843	24	16	4	2	none
1165	33	6	4	19.75	none
1166	33	14	4	7	none
1167	33	16	4	2	none
229	7	9	4	4	none
230	7	10	4	5	none
231	7	15	4	3	none
553	16	9	4	5	none
554	16	10	4	6	none
555	16	15	4	3	none
877	25	9	4	6	none
878	25	10	4	7	none
879	25	15	4	3	none
1201	34	9	4	7	none
1202	34	10	4	0	none
1203	34	15	4	3	none
265	8	7	4	20	none
266	8	8	4	21	none
267	8	16	4	4	none
589	17	7	4	21	none
590	17	8	4	22	none
591	17	16	4	4	none
913	26	7	4	22	none
914	26	8	4	23	none
915	26	16	4	4	none
1237	35	7	4	23	none
1238	35	8	4	24	none
1239	35	16	4	4	none
302	9	7	4	21	none
303	9	8	4	22	none
301	9	15	4	3	none
626	18	7	4	22	none
627	18	8	4	23	none
625	18	15	4	3	none
950	27	7	4	23	none
951	27	8	4	24	none
949	27	15	4	3	none
1274	36	7	4	24	none
1275	36	8	4	25	none
1273	36	15	4	3	none
16	1	1	5	12.50	none
17	1	9	5	0	none
18	1	16	5	14	none
340	10	1	5	12.75	none
341	10	9	5	1	none
342	10	16	5	14	none
664	19	1	5	13.00	none
665	19	9	5	2	none
666	19	16	5	14	none
988	28	1	5	13.25	none
989	28	9	5	3	none
990	28	16	5	14	none
52	2	2	5	14.00	none
53	2	10	5	1	none
54	2	16	5	0	none
376	11	2	5	14.25	none
377	11	10	5	2	none
378	11	16	5	0	none
700	20	2	5	14.50	none
701	20	10	5	3	none
702	20	16	5	0	none
1024	29	2	5	14.75	none
1025	29	10	5	4	none
1026	29	16	5	0	none
88	3	3	5	18.50	none
89	3	11	5	2	none
90	3	16	5	1	none
412	12	3	5	18.75	none
413	12	11	5	3	none
414	12	16	5	1	none
736	21	3	5	19.00	none
737	21	11	5	4	none
738	21	16	5	1	none
1060	30	3	5	19.25	none
1061	30	11	5	5	none
1062	30	16	5	1	none
124	4	4	5	21.00	none
125	4	12	5	3	none
126	4	16	5	2	none
448	13	4	5	21.25	none
449	13	12	5	4	none
450	13	16	5	2	none
772	22	4	5	21.50	none
773	22	12	5	5	none
774	22	16	5	2	none
1096	31	4	5	21.75	none
1097	31	12	5	6	none
1098	31	16	5	2	none
160	5	5	5	16.00	none
161	5	13	5	4	none
162	5	16	5	3	none
484	14	5	5	16.25	none
485	14	13	5	5	none
486	14	16	5	3	none
808	23	5	5	16.50	none
809	23	13	5	6	none
810	23	16	5	3	none
1132	32	5	5	16.75	none
1133	32	13	5	7	none
1134	32	16	5	3	none
196	6	6	5	19.00	none
197	6	14	5	5	none
198	6	16	5	4	none
520	15	6	5	19.25	none
521	15	14	5	6	none
522	15	16	5	4	none
844	24	6	5	19.50	none
845	24	14	5	7	none
846	24	16	5	4	none
1168	33	6	5	19.75	none
1169	33	14	5	0	none
1170	33	16	5	4	none
232	7	9	5	5	none
233	7	10	5	6	none
234	7	15	5	5	none
556	16	9	5	6	none
557	16	10	5	7	none
558	16	15	5	5	none
880	25	9	5	7	none
881	25	10	5	0	none
882	25	15	5	5	none
1204	34	9	5	0	none
1205	34	10	5	1	none
1206	34	15	5	5	none
268	8	7	5	22	none
269	8	8	5	23	none
270	8	16	5	6	none
592	17	7	5	23	none
593	17	8	5	24	none
594	17	16	5	6	none
916	26	7	5	24	none
917	26	8	5	25	none
918	26	16	5	6	none
1240	35	7	5	25	none
1241	35	8	5	26	none
1242	35	16	5	6	none
305	9	7	5	23	none
306	9	8	5	24	none
304	9	15	5	5	none
629	18	7	5	24	none
630	18	8	5	25	none
628	18	15	5	5	none
953	27	7	5	25	none
954	27	8	5	26	none
952	27	15	5	5	none
1277	36	7	5	26	none
1278	36	8	5	27	none
1276	36	15	5	5	none
19	1	1	6	12.50	none
20	1	9	6	1	none
21	1	16	6	1	none
343	10	1	6	12.75	none
344	10	9	6	2	none
345	10	16	6	1	none
667	19	1	6	13.00	none
668	19	9	6	3	none
669	19	16	6	1	none
991	28	1	6	13.25	none
992	28	9	6	4	none
993	28	16	6	1	none
55	2	2	6	14.00	none
56	2	10	6	2	none
57	2	16	6	2	none
379	11	2	6	14.25	none
380	11	10	6	3	none
381	11	16	6	2	none
703	20	2	6	14.50	none
704	20	10	6	4	none
705	20	16	6	2	none
1027	29	2	6	14.75	none
1028	29	10	6	5	none
1029	29	16	6	2	none
91	3	3	6	18.50	none
92	3	11	6	3	none
93	3	16	6	3	none
415	12	3	6	18.75	none
416	12	11	6	4	none
417	12	16	6	3	none
739	21	3	6	19.00	none
740	21	11	6	5	none
741	21	16	6	3	none
1063	30	3	6	19.25	none
1064	30	11	6	6	none
1065	30	16	6	3	none
127	4	4	6	21.00	none
128	4	12	6	4	none
129	4	16	6	4	none
451	13	4	6	21.25	none
452	13	12	6	5	none
453	13	16	6	4	none
775	22	4	6	21.50	none
776	22	12	6	6	none
777	22	16	6	4	none
1099	31	4	6	21.75	none
1100	31	12	6	7	none
1101	31	16	6	4	none
163	5	5	6	16.00	none
164	5	13	6	5	none
165	5	16	6	5	none
487	14	5	6	16.25	none
488	14	13	6	6	none
489	14	16	6	5	none
811	23	5	6	16.50	none
812	23	13	6	7	none
813	23	16	6	5	none
1135	32	5	6	16.75	none
1136	32	13	6	0	none
1137	32	16	6	5	none
199	6	6	6	19.00	none
200	6	14	6	6	none
201	6	16	6	6	none
523	15	6	6	19.25	none
524	15	14	6	7	none
525	15	16	6	6	none
847	24	6	6	19.50	none
848	24	14	6	0	none
849	24	16	6	6	none
1171	33	6	6	19.75	none
1172	33	14	6	1	none
1173	33	16	6	6	none
235	7	9	6	6	none
236	7	10	6	7	none
237	7	15	6	7	none
559	16	9	6	7	none
560	16	10	6	0	none
561	16	15	6	7	none
883	25	9	6	0	none
884	25	10	6	1	none
885	25	15	6	7	none
1207	34	9	6	1	none
1208	34	10	6	2	none
1209	34	15	6	7	none
271	8	7	6	24	none
272	8	8	6	25	none
273	8	16	6	8	none
595	17	7	6	25	none
596	17	8	6	26	none
597	17	16	6	8	none
919	26	7	6	26	none
920	26	8	6	27	none
921	26	16	6	8	none
1243	35	7	6	27	none
1244	35	8	6	28	none
1245	35	16	6	8	none
308	9	7	6	25	none
309	9	8	6	26	none
307	9	15	6	7	none
632	18	7	6	26	none
633	18	8	6	27	none
631	18	15	6	7	none
956	27	7	6	27	none
957	27	8	6	28	none
955	27	15	6	7	none
1280	36	7	6	28	none
1281	36	8	6	29	none
1279	36	15	6	7	none
22	1	1	7	12.50	none
23	1	9	7	2	none
24	1	16	7	3	none
346	10	1	7	12.75	none
347	10	9	7	3	none
348	10	16	7	3	none
670	19	1	7	13.00	none
671	19	9	7	4	none
672	19	16	7	3	none
994	28	1	7	13.25	none
995	28	9	7	5	none
996	28	16	7	3	none
58	2	2	7	14.00	none
59	2	10	7	3	none
60	2	16	7	4	none
382	11	2	7	14.25	none
383	11	10	7	4	none
384	11	16	7	4	none
706	20	2	7	14.50	none
707	20	10	7	5	none
708	20	16	7	4	none
1030	29	2	7	14.75	none
1031	29	10	7	6	none
1032	29	16	7	4	none
94	3	3	7	18.50	none
95	3	11	7	4	none
96	3	16	7	5	none
418	12	3	7	18.75	none
419	12	11	7	5	none
420	12	16	7	5	none
742	21	3	7	19.00	none
743	21	11	7	6	none
744	21	16	7	5	none
1066	30	3	7	19.25	none
1067	30	11	7	7	none
1068	30	16	7	5	none
130	4	4	7	21.00	none
131	4	12	7	5	none
132	4	16	7	6	none
454	13	4	7	21.25	none
455	13	12	7	6	none
456	13	16	7	6	none
778	22	4	7	21.50	none
779	22	12	7	7	none
780	22	16	7	6	none
1102	31	4	7	21.75	none
1103	31	12	7	0	none
1104	31	16	7	6	none
166	5	5	7	16.00	none
167	5	13	7	6	none
168	5	16	7	7	none
490	14	5	7	16.25	none
491	14	13	7	7	none
492	14	16	7	7	none
814	23	5	7	16.50	none
815	23	13	7	0	none
816	23	16	7	7	none
1138	32	5	7	16.75	none
1139	32	13	7	1	none
1140	32	16	7	7	none
202	6	6	7	19.00	none
203	6	14	7	7	none
204	6	16	7	8	none
526	15	6	7	19.25	none
527	15	14	7	0	none
528	15	16	7	8	none
850	24	6	7	19.50	none
851	24	14	7	1	none
852	24	16	7	8	none
1174	33	6	7	19.75	none
1175	33	14	7	2	none
1176	33	16	7	8	none
238	7	9	7	7	none
239	7	10	7	0	none
240	7	15	7	9	none
562	16	9	7	0	none
563	16	10	7	1	none
564	16	15	7	9	none
886	25	9	7	1	none
887	25	10	7	2	none
888	25	15	7	9	none
1210	34	9	7	2	none
1211	34	10	7	3	none
1212	34	15	7	9	none
274	8	7	7	26	none
275	8	8	7	27	none
276	8	16	7	10	none
598	17	7	7	27	none
599	17	8	7	28	none
600	17	16	7	10	none
922	26	7	7	28	none
923	26	8	7	29	none
924	26	16	7	10	none
1246	35	7	7	29	none
1247	35	8	7	30	none
1248	35	16	7	10	none
311	9	7	7	27	none
312	9	8	7	28	none
310	9	15	7	9	none
635	18	7	7	28	none
636	18	8	7	29	none
634	18	15	7	9	none
959	27	7	7	29	none
960	27	8	7	30	none
958	27	15	7	9	none
1283	36	7	7	30	none
1284	36	8	7	31	none
1282	36	15	7	9	none
25	1	1	8	12.50	none
26	1	9	8	3	none
27	1	16	8	5	none
349	10	1	8	12.75	none
350	10	9	8	4	none
351	10	16	8	5	none
673	19	1	8	13.00	none
674	19	9	8	5	none
675	19	16	8	5	none
997	28	1	8	13.25	none
998	28	9	8	6	none
999	28	16	8	5	none
61	2	2	8	14.00	none
62	2	10	8	4	none
63	2	16	8	6	none
385	11	2	8	14.25	none
386	11	10	8	5	none
387	11	16	8	6	none
709	20	2	8	14.50	none
710	20	10	8	6	none
711	20	16	8	6	none
1033	29	2	8	14.75	none
1034	29	10	8	7	none
1035	29	16	8	6	none
97	3	3	8	18.50	none
98	3	11	8	5	none
99	3	16	8	7	none
421	12	3	8	18.75	none
422	12	11	8	6	none
423	12	16	8	7	none
745	21	3	8	19.00	none
746	21	11	8	7	none
747	21	16	8	7	none
1069	30	3	8	19.25	none
1070	30	11	8	0	none
1071	30	16	8	7	none
133	4	4	8	21.00	none
134	4	12	8	6	none
135	4	16	8	8	none
457	13	4	8	21.25	none
458	13	12	8	7	none
459	13	16	8	8	none
781	22	4	8	21.50	none
782	22	12	8	0	none
783	22	16	8	8	none
1105	31	4	8	21.75	none
1106	31	12	8	1	none
1107	31	16	8	8	none
169	5	5	8	16.00	none
170	5	13	8	7	none
171	5	16	8	9	none
493	14	5	8	16.25	none
494	14	13	8	0	none
495	14	16	8	9	none
817	23	5	8	16.50	none
818	23	13	8	1	none
819	23	16	8	9	none
1141	32	5	8	16.75	none
1142	32	13	8	2	none
1143	32	16	8	9	none
205	6	6	8	19.00	none
206	6	14	8	0	none
207	6	16	8	10	none
529	15	6	8	19.25	none
530	15	14	8	1	none
531	15	16	8	10	none
853	24	6	8	19.50	none
854	24	14	8	2	none
855	24	16	8	10	none
1177	33	6	8	19.75	none
1178	33	14	8	3	none
1179	33	16	8	10	none
241	7	9	8	0	none
242	7	10	8	1	none
243	7	15	8	11	none
565	16	9	8	1	none
566	16	10	8	2	none
567	16	15	8	11	none
889	25	9	8	2	none
890	25	10	8	3	none
891	25	15	8	11	none
1213	34	9	8	3	none
1214	34	10	8	4	none
1215	34	15	8	11	none
277	8	7	8	28	none
278	8	8	8	29	none
279	8	16	8	12	none
601	17	7	8	29	none
602	17	8	8	30	none
603	17	16	8	12	none
925	26	7	8	30	none
926	26	8	8	31	none
927	26	16	8	12	none
1249	35	7	8	31	none
1250	35	8	8	32	none
1251	35	16	8	12	none
314	9	7	8	29	none
315	9	8	8	30	none
313	9	15	8	11	none
638	18	7	8	30	none
639	18	8	8	31	none
637	18	15	8	11	none
962	27	7	8	31	none
963	27	8	8	32	none
961	27	15	8	11	none
1286	36	7	8	32	none
1287	36	8	8	33	none
1285	36	15	8	11	none
28	1	1	9	12.50	none
29	1	9	9	4	none
30	1	16	9	7	none
352	10	1	9	12.75	none
353	10	9	9	5	none
354	10	16	9	7	none
676	19	1	9	13.00	none
677	19	9	9	6	none
678	19	16	9	7	none
1000	28	1	9	13.25	none
1001	28	9	9	7	none
1002	28	16	9	7	none
64	2	2	9	14.00	none
65	2	10	9	5	none
66	2	16	9	8	none
388	11	2	9	14.25	none
389	11	10	9	6	none
390	11	16	9	8	none
712	20	2	9	14.50	none
713	20	10	9	7	none
714	20	16	9	8	none
1036	29	2	9	14.75	none
1037	29	10	9	0	none
1038	29	16	9	8	none
100	3	3	9	18.50	none
101	3	11	9	6	none
102	3	16	9	9	none
424	12	3	9	18.75	none
425	12	11	9	7	none
426	12	16	9	9	none
748	21	3	9	19.00	none
749	21	11	9	0	none
750	21	16	9	9	none
1072	30	3	9	19.25	none
1073	30	11	9	1	none
1074	30	16	9	9	none
136	4	4	9	21.00	none
137	4	12	9	7	none
138	4	16	9	10	none
460	13	4	9	21.25	none
461	13	12	9	0	none
462	13	16	9	10	none
784	22	4	9	21.50	none
785	22	12	9	1	none
786	22	16	9	10	none
1108	31	4	9	21.75	none
1109	31	12	9	2	none
1110	31	16	9	10	none
172	5	5	9	16.00	none
173	5	13	9	0	none
174	5	16	9	11	none
496	14	5	9	16.25	none
497	14	13	9	1	none
498	14	16	9	11	none
820	23	5	9	16.50	none
821	23	13	9	2	none
822	23	16	9	11	none
1144	32	5	9	16.75	none
1145	32	13	9	3	none
1146	32	16	9	11	none
208	6	6	9	19.00	none
209	6	14	9	1	none
210	6	16	9	12	none
532	15	6	9	19.25	none
533	15	14	9	2	none
534	15	16	9	12	none
856	24	6	9	19.50	none
857	24	14	9	3	none
858	24	16	9	12	none
1180	33	6	9	19.75	none
1181	33	14	9	4	none
1182	33	16	9	12	none
244	7	9	9	1	none
245	7	10	9	2	none
246	7	15	9	13	none
568	16	9	9	2	none
569	16	10	9	3	none
570	16	15	9	13	none
892	25	9	9	3	none
893	25	10	9	4	none
894	25	15	9	13	none
1216	34	9	9	4	none
1217	34	10	9	5	none
1218	34	15	9	13	none
280	8	7	9	30	none
281	8	8	9	31	none
282	8	16	9	14	none
604	17	7	9	31	none
605	17	8	9	32	none
606	17	16	9	14	none
928	26	7	9	32	none
929	26	8	9	33	none
930	26	16	9	14	none
1252	35	7	9	33	none
1253	35	8	9	34	none
1254	35	16	9	14	none
317	9	7	9	31	none
318	9	8	9	32	none
316	9	15	9	13	none
641	18	7	9	32	none
642	18	8	9	33	none
640	18	15	9	13	none
965	27	7	9	33	none
966	27	8	9	34	none
964	27	15	9	13	none
1289	36	7	9	34	none
1290	36	8	9	35	none
1288	36	15	9	13	none
31	1	1	10	12.50	none
32	1	9	10	5	none
33	1	16	10	9	none
355	10	1	10	12.75	none
356	10	9	10	6	none
357	10	16	10	9	none
679	19	1	10	13.00	none
680	19	9	10	7	none
681	19	16	10	9	none
1003	28	1	10	13.25	none
1004	28	9	10	0	none
1005	28	16	10	9	none
67	2	2	10	14.00	none
68	2	10	10	6	none
69	2	16	10	10	none
391	11	2	10	14.25	none
392	11	10	10	7	none
393	11	16	10	10	none
715	20	2	10	14.50	none
716	20	10	10	0	none
717	20	16	10	10	none
1039	29	2	10	14.75	none
1040	29	10	10	1	none
1041	29	16	10	10	none
103	3	3	10	18.50	none
104	3	11	10	7	none
105	3	16	10	11	none
427	12	3	10	18.75	none
428	12	11	10	0	none
429	12	16	10	11	none
751	21	3	10	19.00	none
752	21	11	10	1	none
753	21	16	10	11	none
1075	30	3	10	19.25	none
1076	30	11	10	2	none
1077	30	16	10	11	none
139	4	4	10	21.00	none
140	4	12	10	0	none
141	4	16	10	12	none
463	13	4	10	21.25	none
464	13	12	10	1	none
465	13	16	10	12	none
787	22	4	10	21.50	none
788	22	12	10	2	none
789	22	16	10	12	none
1111	31	4	10	21.75	none
1112	31	12	10	3	none
1113	31	16	10	12	none
175	5	5	10	16.00	none
176	5	13	10	1	none
177	5	16	10	13	none
499	14	5	10	16.25	none
500	14	13	10	2	none
501	14	16	10	13	none
823	23	5	10	16.50	none
824	23	13	10	3	none
825	23	16	10	13	none
1147	32	5	10	16.75	none
1148	32	13	10	4	none
1149	32	16	10	13	none
211	6	6	10	19.00	none
212	6	14	10	2	none
213	6	16	10	14	none
535	15	6	10	19.25	none
536	15	14	10	3	none
537	15	16	10	14	none
859	24	6	10	19.50	none
860	24	14	10	4	none
861	24	16	10	14	none
1183	33	6	10	19.75	none
1184	33	14	10	5	none
1185	33	16	10	14	none
247	7	9	10	2	none
248	7	10	10	3	none
249	7	15	10	0	none
571	16	9	10	3	none
572	16	10	10	4	none
573	16	15	10	0	none
895	25	9	10	4	none
896	25	10	10	5	none
897	25	15	10	0	none
1219	34	9	10	5	none
1220	34	10	10	6	none
1221	34	15	10	0	none
283	8	7	10	32	none
284	8	8	10	33	none
285	8	16	10	1	none
607	17	7	10	33	none
608	17	8	10	34	none
609	17	16	10	1	none
931	26	7	10	34	none
932	26	8	10	35	none
933	26	16	10	1	none
1255	35	7	10	35	none
1256	35	8	10	36	none
1257	35	16	10	1	none
320	9	7	10	33	none
321	9	8	10	34	none
319	9	15	10	0	none
644	18	7	10	34	none
645	18	8	10	35	none
643	18	15	10	0	none
968	27	7	10	35	none
969	27	8	10	36	none
967	27	15	10	0	none
1292	36	7	10	36	none
1293	36	8	10	37	none
1291	36	15	10	0	none
34	1	1	11	12.50	none
35	1	9	11	6	none
36	1	16	11	11	none
358	10	1	11	12.75	none
359	10	9	11	7	none
360	10	16	11	11	none
682	19	1	11	13.00	none
683	19	9	11	0	none
684	19	16	11	11	none
1006	28	1	11	13.25	none
1007	28	9	11	1	none
1008	28	16	11	11	none
70	2	2	11	14.00	none
71	2	10	11	7	none
72	2	16	11	12	none
394	11	2	11	14.25	none
395	11	10	11	0	none
396	11	16	11	12	none
718	20	2	11	14.50	none
719	20	10	11	1	none
720	20	16	11	12	none
1042	29	2	11	14.75	none
1043	29	10	11	2	none
1044	29	16	11	12	none
106	3	3	11	18.50	none
107	3	11	11	0	none
108	3	16	11	13	none
430	12	3	11	18.75	none
431	12	11	11	1	none
432	12	16	11	13	none
754	21	3	11	19.00	none
755	21	11	11	2	none
756	21	16	11	13	none
1078	30	3	11	19.25	none
1079	30	11	11	3	none
1080	30	16	11	13	none
142	4	4	11	21.00	none
143	4	12	11	1	none
144	4	16	11	14	none
466	13	4	11	21.25	none
467	13	12	11	2	none
468	13	16	11	14	none
790	22	4	11	21.50	none
791	22	12	11	3	none
792	22	16	11	14	none
1114	31	4	11	21.75	none
1115	31	12	11	4	none
1116	31	16	11	14	none
178	5	5	11	16.00	none
179	5	13	11	2	none
180	5	16	11	0	none
502	14	5	11	16.25	none
503	14	13	11	3	none
504	14	16	11	0	none
826	23	5	11	16.50	none
827	23	13	11	4	none
828	23	16	11	0	none
1150	32	5	11	16.75	none
1151	32	13	11	5	none
1152	32	16	11	0	none
214	6	6	11	19.00	none
215	6	14	11	3	none
216	6	16	11	1	none
538	15	6	11	19.25	none
539	15	14	11	4	none
540	15	16	11	1	none
862	24	6	11	19.50	none
863	24	14	11	5	none
864	24	16	11	1	none
1186	33	6	11	19.75	none
1187	33	14	11	6	none
1188	33	16	11	1	none
250	7	9	11	3	none
251	7	10	11	4	none
252	7	15	11	2	none
574	16	9	11	4	none
575	16	10	11	5	none
576	16	15	11	2	none
898	25	9	11	5	none
899	25	10	11	6	none
900	25	15	11	2	none
1222	34	9	11	6	none
1223	34	10	11	7	none
1224	34	15	11	2	none
286	8	7	11	34	none
287	8	8	11	35	none
288	8	16	11	3	none
610	17	7	11	35	none
611	17	8	11	36	none
612	17	16	11	3	none
934	26	7	11	36	none
935	26	8	11	37	none
936	26	16	11	3	none
1258	35	7	11	37	none
1259	35	8	11	38	none
1260	35	16	11	3	none
323	9	7	11	35	none
324	9	8	11	36	none
322	9	15	11	2	none
647	18	7	11	36	none
648	18	8	11	37	none
646	18	15	11	2	none
971	27	7	11	37	none
972	27	8	11	38	none
970	27	15	11	2	none
1295	36	7	11	38	none
1296	36	8	11	39	none
1294	36	15	11	2	none
\.


--
-- Data for Name: variable; Type: TABLE DATA; Schema: public; Owner: mianguyen
--

COPY public.variable (variable_id, name, role, step_no, nominal_value) FROM stdin;
1	processingTime1	parameter	1	12.5
2	processingTime2	parameter	2	14.0
3	processingTime3	parameter	3	18.5
4	processingTime4	parameter	4	21.0
5	processingTime5	parameter	5	16.0
6	processingTime6	parameter	6	19.0
7	ThruputA	metric	\N	\N
8	ThruputB	metric	\N	\N
9	q_step1	state	1	0
10	q_step2	state	2	0
11	q_step3	state	3	0
12	q_step4	state	4	0
13	q_step5	state	5	0
14	q_step6	state	6	0
15	inputWafers	input_port	\N	\N
16	outputWafers	output_port	\N	\N
\.


--
-- Name: component component_name_key; Type: CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.component
    ADD CONSTRAINT component_name_key UNIQUE (name);


--
-- Name: component component_pkey; Type: CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.component
    ADD CONSTRAINT component_pkey PRIMARY KEY (component_id);


--
-- Name: component_variable component_variable_pkey; Type: CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.component_variable
    ADD CONSTRAINT component_variable_pkey PRIMARY KEY (component_id, variable_id);


--
-- Name: dataset_file dataset_file_filename_key; Type: CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.dataset_file
    ADD CONSTRAINT dataset_file_filename_key UNIQUE (filename);


--
-- Name: dataset_file dataset_file_pkey; Type: CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.dataset_file
    ADD CONSTRAINT dataset_file_pkey PRIMARY KEY (file_id);


--
-- Name: experiment experiment_code_key; Type: CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.experiment
    ADD CONSTRAINT experiment_code_key UNIQUE (code);


--
-- Name: experiment experiment_pkey; Type: CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.experiment
    ADD CONSTRAINT experiment_pkey PRIMARY KEY (experiment_id);


--
-- Name: observation observation_pkey; Type: CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.observation
    ADD CONSTRAINT observation_pkey PRIMARY KEY (obs_id);


--
-- Name: variable variable_name_key; Type: CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.variable
    ADD CONSTRAINT variable_name_key UNIQUE (name);


--
-- Name: variable variable_pkey; Type: CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.variable
    ADD CONSTRAINT variable_pkey PRIMARY KEY (variable_id);


--
-- Name: idx_file_component; Type: INDEX; Schema: public; Owner: mianguyen
--

CREATE INDEX idx_file_component ON public.dataset_file USING btree (component_id);


--
-- Name: idx_file_experiment; Type: INDEX; Schema: public; Owner: mianguyen
--

CREATE INDEX idx_file_experiment ON public.dataset_file USING btree (experiment_id);


--
-- Name: idx_obs_file; Type: INDEX; Schema: public; Owner: mianguyen
--

CREATE INDEX idx_obs_file ON public.observation USING btree (file_id);


--
-- Name: idx_obs_sim_time; Type: INDEX; Schema: public; Owner: mianguyen
--

CREATE INDEX idx_obs_sim_time ON public.observation USING btree (sim_time);


--
-- Name: idx_obs_variable; Type: INDEX; Schema: public; Owner: mianguyen
--

CREATE INDEX idx_obs_variable ON public.observation USING btree (variable_id);


--
-- Name: component_variable fk_cv_component; Type: FK CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.component_variable
    ADD CONSTRAINT fk_cv_component FOREIGN KEY (component_id) REFERENCES public.component(component_id);


--
-- Name: component_variable fk_cv_variable; Type: FK CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.component_variable
    ADD CONSTRAINT fk_cv_variable FOREIGN KEY (variable_id) REFERENCES public.variable(variable_id);


--
-- Name: dataset_file fk_file_component; Type: FK CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.dataset_file
    ADD CONSTRAINT fk_file_component FOREIGN KEY (component_id) REFERENCES public.component(component_id);


--
-- Name: dataset_file fk_file_experiment; Type: FK CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.dataset_file
    ADD CONSTRAINT fk_file_experiment FOREIGN KEY (experiment_id) REFERENCES public.experiment(experiment_id);


--
-- Name: observation fk_obs_file; Type: FK CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.observation
    ADD CONSTRAINT fk_obs_file FOREIGN KEY (file_id) REFERENCES public.dataset_file(file_id);


--
-- Name: observation fk_obs_variable; Type: FK CONSTRAINT; Schema: public; Owner: mianguyen
--

ALTER TABLE ONLY public.observation
    ADD CONSTRAINT fk_obs_variable FOREIGN KEY (variable_id) REFERENCES public.variable(variable_id);


--
-- PostgreSQL database dump complete
--

\unrestrict Rlu4B5Oplv8IYtrmekhs94LjVcPoWcx2AvufjB1PtDJutSCxXdvTdnlARGhu1ty

