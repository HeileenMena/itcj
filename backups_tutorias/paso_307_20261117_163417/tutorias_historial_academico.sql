--
-- PostgreSQL database dump
--

\restrict Bl3U89POpvajhxlq6uqdO5b5Pbbwm1zpxGB0kQtAq2gTRtXPYUvwdR0ZJzpxMlh

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: tutorias_historial_academico; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tutorias_historial_academico (
    id bigint NOT NULL,
    student_id bigint NOT NULL,
    period_id integer NOT NULL,
    subject_code character varying(40),
    subject_name character varying(200) NOT NULL,
    grade numeric(6,2),
    result character varying(20),
    evaluation_type character varying(30),
    attempt_number integer,
    source character varying(20),
    source_record_id character varying(100),
    import_key character varying(64),
    notes text,
    recorded_at timestamp without time zone DEFAULT now() NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_tutorias_historial_intento_positivo CHECK ((attempt_number >= 1))
);


--
-- Name: tutorias_historial_academico_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.tutorias_historial_academico_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tutorias_historial_academico_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.tutorias_historial_academico_id_seq OWNED BY public.tutorias_historial_academico.id;


--
-- Name: tutorias_historial_academico id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tutorias_historial_academico ALTER COLUMN id SET DEFAULT nextval('public.tutorias_historial_academico_id_seq'::regclass);


--
-- Data for Name: tutorias_historial_academico; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.tutorias_historial_academico (id, student_id, period_id, subject_code, subject_name, grade, result, evaluation_type, attempt_number, source, source_record_id, import_key, notes, recorded_at, created_at) FROM stdin;
1601	212	5	\N	Calculo Diferencial	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1602	212	5	\N	Fundamentos de Programaci├│n	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1603	212	5	\N	Taller de ├ëtica	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1604	212	5	\N	Matem├íticas Discretas	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1605	212	5	\N	Taller de Administraci├│n	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1606	212	5	\N	Fundamentos de Investigaci├│n	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1607	212	6	\N	Calculo Integral	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1608	212	6	\N	Programaci├│n Orientada a Objetos	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1609	212	6	\N	Contabilidad Financiera	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1610	212	6	\N	Qu├¡mica	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1611	212	6	\N	Algebra Lineal	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1612	212	6	\N	Probabilidad y Estad├¡stica	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1613	212	7	\N	Calculo Vectorial	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1614	212	7	\N	Estructura de Datos	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1615	212	7	\N	Cultura Empresarial	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1616	212	7	\N	Investigaci├│n de Operaciones	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1617	212	7	\N	Sistemas Operativos	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1618	212	7	\N	F├¡sica General	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1619	212	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1620	212	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1621	212	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1622	212	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1623	212	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1624	212	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1625	213	5	\N	Calculo Diferencial	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1626	213	5	\N	Fundamentos de Programaci├│n	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1627	213	5	\N	Taller de ├ëtica	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1628	213	5	\N	Matem├íticas Discretas	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1629	213	5	\N	Taller de Administraci├│n	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1630	213	5	\N	Fundamentos de Investigaci├│n	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1631	213	6	\N	Calculo Integral	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1632	213	6	\N	Programaci├│n Orientada a Objetos	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1633	213	6	\N	Contabilidad Financiera	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1634	213	6	\N	Qu├¡mica	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1635	213	6	\N	Algebra Lineal	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1636	213	6	\N	Probabilidad y Estad├¡stica	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1637	213	7	\N	Calculo Vectorial	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1638	213	7	\N	Estructura de Datos	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1639	213	7	\N	Cultura Empresarial	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1640	213	7	\N	Investigaci├│n de Operaciones	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1641	213	7	\N	Sistemas Operativos	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1642	213	7	\N	F├¡sica General	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1643	213	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1644	213	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1645	213	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1646	213	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1647	213	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1648	213	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1649	214	5	\N	Calculo Diferencial	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1650	214	5	\N	Fundamentos de Programaci├│n	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1651	214	5	\N	Taller de ├ëtica	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1652	214	5	\N	Matem├íticas Discretas	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1653	214	5	\N	Taller de Administraci├│n	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1654	214	5	\N	Fundamentos de Investigaci├│n	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1655	214	6	\N	Calculo Integral	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1656	214	6	\N	Programaci├│n Orientada a Objetos	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1657	214	6	\N	Contabilidad Financiera	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1658	214	6	\N	Qu├¡mica	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1659	214	6	\N	Algebra Lineal	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1660	214	6	\N	Probabilidad y Estad├¡stica	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1661	214	7	\N	Calculo Vectorial	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1662	214	7	\N	Estructura de Datos	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1663	214	7	\N	Cultura Empresarial	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1664	214	7	\N	Investigaci├│n de Operaciones	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1665	214	7	\N	Sistemas Operativos	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1666	214	7	\N	F├¡sica General	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1667	214	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1668	214	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1669	214	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1670	214	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1671	214	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1672	214	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1673	215	5	\N	Calculo Diferencial	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1674	215	5	\N	Fundamentos de Programaci├│n	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1675	215	5	\N	Taller de ├ëtica	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1676	215	5	\N	Matem├íticas Discretas	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1677	215	5	\N	Taller de Administraci├│n	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1678	215	5	\N	Fundamentos de Investigaci├│n	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1679	215	6	\N	Calculo Integral	54.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1680	215	6	\N	Programaci├│n Orientada a Objetos	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1681	215	6	\N	Contabilidad Financiera	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1682	215	6	\N	Qu├¡mica	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1683	215	6	\N	Algebra Lineal	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1684	215	6	\N	Probabilidad y Estad├¡stica	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1685	215	7	\N	Calculo Vectorial	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1686	215	7	\N	Estructura de Datos	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1687	215	7	\N	Cultura Empresarial	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1688	215	7	\N	Investigaci├│n de Operaciones	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1689	215	7	\N	Sistemas Operativos	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1690	215	7	\N	F├¡sica General	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1691	215	7	\N	Calculo Integral	71.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1692	215	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1693	215	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1694	215	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1695	215	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1696	215	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1697	215	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1698	216	5	\N	Calculo Diferencial	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1699	216	5	\N	Fundamentos de Programaci├│n	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1700	216	5	\N	Taller de ├ëtica	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1701	216	5	\N	Matem├íticas Discretas	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1702	216	5	\N	Taller de Administraci├│n	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1703	216	5	\N	Fundamentos de Investigaci├│n	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1704	216	6	\N	Calculo Integral	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1705	216	6	\N	Programaci├│n Orientada a Objetos	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1706	216	6	\N	Contabilidad Financiera	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1707	216	6	\N	Qu├¡mica	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1708	216	6	\N	Algebra Lineal	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1709	216	6	\N	Probabilidad y Estad├¡stica	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1710	216	7	\N	Calculo Vectorial	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1711	216	7	\N	Estructura de Datos	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1712	216	7	\N	Cultura Empresarial	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1713	216	7	\N	Investigaci├│n de Operaciones	60.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1714	216	7	\N	Sistemas Operativos	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1715	216	7	\N	F├¡sica General	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1716	216	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1717	216	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1718	216	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1719	216	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1720	216	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1721	216	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1722	216	8	\N	Investigaci├│n de Operaciones	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1723	217	5	\N	Calculo Diferencial	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1724	217	5	\N	Fundamentos de Programaci├│n	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1725	217	5	\N	Taller de ├ëtica	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1726	217	5	\N	Matem├íticas Discretas	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1727	217	5	\N	Taller de Administraci├│n	50.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1728	217	5	\N	Fundamentos de Investigaci├│n	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1729	217	6	\N	Calculo Integral	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1730	217	6	\N	Programaci├│n Orientada a Objetos	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1731	217	6	\N	Contabilidad Financiera	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1732	217	6	\N	Qu├¡mica	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1733	217	6	\N	Algebra Lineal	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1734	217	6	\N	Probabilidad y Estad├¡stica	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1735	217	6	\N	Taller de Administraci├│n	90.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1736	217	7	\N	Calculo Vectorial	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1737	217	7	\N	Estructura de Datos	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1738	217	7	\N	Cultura Empresarial	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1739	217	7	\N	Investigaci├│n de Operaciones	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1740	217	7	\N	Sistemas Operativos	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1741	217	7	\N	F├¡sica General	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1742	217	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1743	217	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1744	217	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1745	217	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1746	217	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1747	217	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1748	218	5	\N	Calculo Diferencial	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1749	218	5	\N	Fundamentos de Programaci├│n	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1750	218	5	\N	Taller de ├ëtica	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1751	218	5	\N	Matem├íticas Discretas	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1752	218	5	\N	Taller de Administraci├│n	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1753	218	5	\N	Fundamentos de Investigaci├│n	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1754	218	6	\N	Calculo Integral	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1755	218	6	\N	Programaci├│n Orientada a Objetos	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1756	218	6	\N	Contabilidad Financiera	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1757	218	6	\N	Qu├¡mica	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1758	218	6	\N	Algebra Lineal	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1759	218	6	\N	Probabilidad y Estad├¡stica	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1760	218	7	\N	Calculo Vectorial	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1761	218	7	\N	Estructura de Datos	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1762	218	7	\N	Cultura Empresarial	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1763	218	7	\N	Investigaci├│n de Operaciones	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1764	218	7	\N	Sistemas Operativos	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1765	218	7	\N	F├¡sica General	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1766	218	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1767	218	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1768	218	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1769	218	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1770	218	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1771	218	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1772	219	5	\N	Calculo Diferencial	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1773	219	5	\N	Fundamentos de Programaci├│n	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1774	219	5	\N	Taller de ├ëtica	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1775	219	5	\N	Matem├íticas Discretas	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1776	219	5	\N	Taller de Administraci├│n	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1777	219	5	\N	Fundamentos de Investigaci├│n	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1778	219	6	\N	Calculo Integral	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1779	219	6	\N	Programaci├│n Orientada a Objetos	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1780	219	6	\N	Contabilidad Financiera	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1781	219	6	\N	Qu├¡mica	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1782	219	6	\N	Algebra Lineal	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1783	219	6	\N	Probabilidad y Estad├¡stica	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1784	219	7	\N	Calculo Vectorial	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1785	219	7	\N	Estructura de Datos	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1786	219	7	\N	Cultura Empresarial	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1787	219	7	\N	Investigaci├│n de Operaciones	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1788	219	7	\N	Sistemas Operativos	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1789	219	7	\N	F├¡sica General	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1790	219	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1791	219	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1792	219	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1793	219	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1794	219	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1795	219	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1796	220	5	\N	Calculo Diferencial	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1797	220	5	\N	Fundamentos de Programaci├│n	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1798	220	5	\N	Taller de ├ëtica	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1799	220	5	\N	Matem├íticas Discretas	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1800	220	5	\N	Taller de Administraci├│n	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1801	220	5	\N	Fundamentos de Investigaci├│n	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1802	220	6	\N	Calculo Integral	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1803	220	6	\N	Programaci├│n Orientada a Objetos	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1804	220	6	\N	Contabilidad Financiera	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1805	220	6	\N	Qu├¡mica	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1806	220	6	\N	Algebra Lineal	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1807	220	6	\N	Probabilidad y Estad├¡stica	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1808	220	7	\N	Calculo Vectorial	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1809	220	7	\N	Estructura de Datos	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1810	220	7	\N	Cultura Empresarial	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1811	220	7	\N	Investigaci├│n de Operaciones	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1812	220	7	\N	Sistemas Operativos	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1813	220	7	\N	F├¡sica General	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1814	220	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1815	220	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1816	220	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1817	220	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1818	220	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1819	220	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1820	221	5	\N	Calculo Diferencial	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1821	221	5	\N	Fundamentos de Programaci├│n	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1822	221	5	\N	Taller de ├ëtica	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1823	221	5	\N	Matem├íticas Discretas	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1824	221	5	\N	Taller de Administraci├│n	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1825	221	5	\N	Fundamentos de Investigaci├│n	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1826	221	6	\N	Calculo Integral	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1827	221	6	\N	Programaci├│n Orientada a Objetos	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1828	221	6	\N	Contabilidad Financiera	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1829	221	6	\N	Qu├¡mica	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1830	221	6	\N	Algebra Lineal	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1831	221	6	\N	Probabilidad y Estad├¡stica	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1832	221	7	\N	Calculo Vectorial	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1833	221	7	\N	Estructura de Datos	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1834	221	7	\N	Cultura Empresarial	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1835	221	7	\N	Investigaci├│n de Operaciones	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1836	221	7	\N	Sistemas Operativos	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1837	221	7	\N	F├¡sica General	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1838	221	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1839	221	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1840	221	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1841	221	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1842	221	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1843	221	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1844	222	5	\N	Calculo Diferencial	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1845	222	5	\N	Fundamentos de Programaci├│n	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1846	222	5	\N	Taller de ├ëtica	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1847	222	5	\N	Matem├íticas Discretas	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1848	222	5	\N	Taller de Administraci├│n	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1849	222	5	\N	Fundamentos de Investigaci├│n	61.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1850	222	6	\N	Calculo Integral	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1851	222	6	\N	Programaci├│n Orientada a Objetos	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1852	222	6	\N	Contabilidad Financiera	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1853	222	6	\N	Qu├¡mica	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1854	222	6	\N	Algebra Lineal	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1855	222	6	\N	Probabilidad y Estad├¡stica	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1856	222	6	\N	Fundamentos de Investigaci├│n	84.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1857	222	7	\N	Calculo Vectorial	60.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1858	222	7	\N	Estructura de Datos	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1859	222	7	\N	Cultura Empresarial	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1860	222	7	\N	Investigaci├│n de Operaciones	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1861	222	7	\N	Sistemas Operativos	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1862	222	7	\N	F├¡sica General	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1863	222	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1864	222	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1865	222	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1866	222	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1867	222	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1868	222	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1869	222	8	\N	Calculo Vectorial	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1870	223	5	\N	Calculo Diferencial	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1871	223	5	\N	Fundamentos de Programaci├│n	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1872	223	5	\N	Taller de ├ëtica	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1873	223	5	\N	Matem├íticas Discretas	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1874	223	5	\N	Taller de Administraci├│n	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1875	223	5	\N	Fundamentos de Investigaci├│n	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1876	223	6	\N	Calculo Integral	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1877	223	6	\N	Programaci├│n Orientada a Objetos	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1878	223	6	\N	Contabilidad Financiera	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1879	223	6	\N	Qu├¡mica	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1880	223	6	\N	Algebra Lineal	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1881	223	6	\N	Probabilidad y Estad├¡stica	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1882	223	7	\N	Calculo Vectorial	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1883	223	7	\N	Estructura de Datos	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1884	223	7	\N	Cultura Empresarial	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1885	223	7	\N	Investigaci├│n de Operaciones	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1886	223	7	\N	Sistemas Operativos	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1887	223	7	\N	F├¡sica General	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1888	223	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1889	223	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1890	223	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1891	223	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1892	223	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1893	223	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1894	224	5	\N	Calculo Diferencial	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1895	224	5	\N	Fundamentos de Programaci├│n	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1896	224	5	\N	Taller de ├ëtica	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1897	224	5	\N	Matem├íticas Discretas	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1898	224	5	\N	Taller de Administraci├│n	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1899	224	5	\N	Fundamentos de Investigaci├│n	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1900	224	6	\N	Calculo Integral	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1901	224	6	\N	Programaci├│n Orientada a Objetos	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1902	224	6	\N	Contabilidad Financiera	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1903	224	6	\N	Qu├¡mica	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1904	224	6	\N	Algebra Lineal	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1905	224	6	\N	Probabilidad y Estad├¡stica	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1906	224	7	\N	Calculo Vectorial	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1907	224	7	\N	Estructura de Datos	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1908	224	7	\N	Cultura Empresarial	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1909	224	7	\N	Investigaci├│n de Operaciones	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1910	224	7	\N	Sistemas Operativos	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1911	224	7	\N	F├¡sica General	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1912	224	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1913	224	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1914	224	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1915	224	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1916	224	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1917	224	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1918	225	5	\N	Calculo Diferencial	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1919	225	5	\N	Fundamentos de Programaci├│n	59.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1920	225	5	\N	Taller de ├ëtica	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1921	225	5	\N	Matem├íticas Discretas	46.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1922	225	5	\N	Taller de Administraci├│n	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1923	225	5	\N	Fundamentos de Investigaci├│n	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1924	225	6	\N	Calculo Integral	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1925	225	6	\N	Programaci├│n Orientada a Objetos	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1926	225	6	\N	Contabilidad Financiera	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1927	225	6	\N	Qu├¡mica	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1928	225	6	\N	Algebra Lineal	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1929	225	6	\N	Probabilidad y Estad├¡stica	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1930	225	6	\N	Fundamentos de Programaci├│n	81.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1931	225	7	\N	Calculo Vectorial	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1932	225	7	\N	Estructura de Datos	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1933	225	7	\N	Cultura Empresarial	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1934	225	7	\N	Investigaci├│n de Operaciones	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1935	225	7	\N	Sistemas Operativos	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1936	225	7	\N	F├¡sica General	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1937	225	7	\N	Matem├íticas Discretas	86.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1938	225	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1939	225	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1940	225	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1941	225	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1942	225	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1943	225	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1944	226	5	\N	Calculo Diferencial	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1945	226	5	\N	Fundamentos de Programaci├│n	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1946	226	5	\N	Taller de ├ëtica	49.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1947	226	5	\N	Matem├íticas Discretas	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1948	226	5	\N	Taller de Administraci├│n	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1949	226	5	\N	Fundamentos de Investigaci├│n	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1950	226	6	\N	Calculo Integral	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1951	226	6	\N	Programaci├│n Orientada a Objetos	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1952	226	6	\N	Contabilidad Financiera	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1953	226	6	\N	Qu├¡mica	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1954	226	6	\N	Algebra Lineal	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1955	226	6	\N	Probabilidad y Estad├¡stica	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1956	226	6	\N	Taller de ├ëtica	83.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1957	226	7	\N	Calculo Vectorial	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1958	226	7	\N	Estructura de Datos	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1959	226	7	\N	Cultura Empresarial	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1960	226	7	\N	Investigaci├│n de Operaciones	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1961	226	7	\N	Sistemas Operativos	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1962	226	7	\N	F├¡sica General	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1963	226	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1964	226	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1965	226	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1966	226	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1967	226	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1968	226	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1969	227	5	\N	Calculo Diferencial	45.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1970	227	5	\N	Fundamentos de Programaci├│n	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1971	227	5	\N	Taller de ├ëtica	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1972	227	5	\N	Matem├íticas Discretas	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1973	227	5	\N	Taller de Administraci├│n	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1974	227	5	\N	Fundamentos de Investigaci├│n	46.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1975	227	6	\N	Calculo Integral	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1976	227	6	\N	Programaci├│n Orientada a Objetos	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1977	227	6	\N	Contabilidad Financiera	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1978	227	6	\N	Qu├¡mica	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1979	227	6	\N	Algebra Lineal	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1980	227	6	\N	Probabilidad y Estad├¡stica	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1981	227	6	\N	Calculo Diferencial	90.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1982	227	7	\N	Calculo Vectorial	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1983	227	7	\N	Estructura de Datos	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1984	227	7	\N	Cultura Empresarial	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1985	227	7	\N	Investigaci├│n de Operaciones	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1986	227	7	\N	Sistemas Operativos	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1987	227	7	\N	F├¡sica General	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1988	227	7	\N	Fundamentos de Investigaci├│n	80.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1989	227	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1990	227	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1991	227	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1992	227	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1993	227	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1994	227	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1995	228	5	\N	Calculo Diferencial	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1996	228	5	\N	Fundamentos de Programaci├│n	46.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1997	228	5	\N	Taller de ├ëtica	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1998	228	5	\N	Matem├íticas Discretas	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
1999	228	5	\N	Taller de Administraci├│n	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2000	228	5	\N	Fundamentos de Investigaci├│n	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2001	228	6	\N	Calculo Integral	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2002	228	6	\N	Programaci├│n Orientada a Objetos	60.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2003	228	6	\N	Contabilidad Financiera	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2004	228	6	\N	Qu├¡mica	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2005	228	6	\N	Algebra Lineal	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2006	228	6	\N	Probabilidad y Estad├¡stica	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2007	228	6	\N	Fundamentos de Programaci├│n	83.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2008	228	7	\N	Calculo Vectorial	58.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2009	228	7	\N	Estructura de Datos	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2010	228	7	\N	Cultura Empresarial	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2011	228	7	\N	Investigaci├│n de Operaciones	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2012	228	7	\N	Sistemas Operativos	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2013	228	7	\N	F├¡sica General	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2014	228	7	\N	Programaci├│n Orientada a Objetos	90.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2015	228	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2016	228	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2017	228	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2018	228	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2019	228	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2020	228	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2021	228	8	\N	Calculo Vectorial	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2022	229	5	\N	Calculo Diferencial	52.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2023	229	5	\N	Fundamentos de Programaci├│n	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2024	229	5	\N	Taller de ├ëtica	68.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2025	229	5	\N	Matem├íticas Discretas	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2026	229	5	\N	Taller de Administraci├│n	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2027	229	5	\N	Fundamentos de Investigaci├│n	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2028	229	6	\N	Calculo Integral	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2029	229	6	\N	Programaci├│n Orientada a Objetos	59.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2030	229	6	\N	Contabilidad Financiera	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2031	229	6	\N	Qu├¡mica	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2032	229	6	\N	Algebra Lineal	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2033	229	6	\N	Probabilidad y Estad├¡stica	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2034	229	6	\N	Calculo Diferencial	88.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2035	229	7	\N	Calculo Vectorial	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2036	229	7	\N	Estructura de Datos	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2037	229	7	\N	Cultura Empresarial	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2038	229	7	\N	Investigaci├│n de Operaciones	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2039	229	7	\N	Sistemas Operativos	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2040	229	7	\N	F├¡sica General	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2041	229	7	\N	Programaci├│n Orientada a Objetos	84.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2042	229	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2043	229	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2044	229	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2045	229	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2046	229	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2047	229	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2048	229	8	\N	Taller de ├ëtica	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2049	230	5	\N	Calculo Diferencial	60.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2050	230	5	\N	Fundamentos de Programaci├│n	52.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2051	230	5	\N	Taller de ├ëtica	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2052	230	5	\N	Matem├íticas Discretas	52.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2053	230	5	\N	Taller de Administraci├│n	63.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2054	230	5	\N	Fundamentos de Investigaci├│n	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2055	230	6	\N	Calculo Integral	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2056	230	6	\N	Programaci├│n Orientada a Objetos	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2057	230	6	\N	Contabilidad Financiera	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2058	230	6	\N	Qu├¡mica	60.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2059	230	6	\N	Algebra Lineal	49.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2060	230	6	\N	Probabilidad y Estad├¡stica	49.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2061	230	6	\N	Calculo Diferencial	56.00	REPROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2062	230	7	\N	Calculo Vectorial	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2063	230	7	\N	Estructura de Datos	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2064	230	7	\N	Cultura Empresarial	49.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2065	230	7	\N	Investigaci├│n de Operaciones	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2066	230	7	\N	Sistemas Operativos	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2067	230	7	\N	F├¡sica General	65.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2068	230	7	\N	Qu├¡mica	55.00	REPROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2069	230	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2070	230	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2071	230	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2072	230	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2073	230	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2074	230	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2075	230	8	\N	Cultura Empresarial	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2076	231	5	\N	Calculo Diferencial	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2077	231	5	\N	Fundamentos de Programaci├│n	63.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2078	231	5	\N	Taller de ├ëtica	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2079	231	5	\N	Matem├íticas Discretas	56.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2178	234	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2080	231	5	\N	Taller de Administraci├│n	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2081	231	5	\N	Fundamentos de Investigaci├│n	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2082	231	6	\N	Calculo Integral	67.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2083	231	6	\N	Programaci├│n Orientada a Objetos	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2084	231	6	\N	Contabilidad Financiera	63.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2085	231	6	\N	Qu├¡mica	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2086	231	6	\N	Algebra Lineal	53.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2087	231	6	\N	Probabilidad y Estad├¡stica	42.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2088	231	6	\N	Fundamentos de Programaci├│n	63.00	REPROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2089	231	7	\N	Calculo Vectorial	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2090	231	7	\N	Estructura de Datos	61.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2091	231	7	\N	Cultura Empresarial	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2092	231	7	\N	Investigaci├│n de Operaciones	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2093	231	7	\N	Sistemas Operativos	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2094	231	7	\N	F├¡sica General	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2095	231	7	\N	Calculo Integral	59.00	REPROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2096	231	8	\N	Ecuaciones Diferenciales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2097	231	8	\N	M├⌐todos Num├⌐ricos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2098	231	8	\N	T├│picos Avanzados de Programaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2099	231	8	\N	Fundamentos de Base De Datos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2100	231	8	\N	Taller de Sistemas Operativos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2101	231	8	\N	Principios El├⌐ctricos y Aplicaciones Digitales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2102	231	8	\N	Estructura de Datos	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2103	232	5	\N	Fundamentos de Investigaci├│n	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2104	232	5	\N	Taller de ├ëtica	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2105	232	5	\N	C├ílculo Diferencial	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2106	232	5	\N	Taller de Herramientas Intelectuales	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2107	232	5	\N	Qu├¡mica	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2108	232	5	\N	Dibujo Industrial	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2109	232	6	\N	Electricidad y Magnetismo	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2110	232	6	\N	Propiedad de los Materiales	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2111	232	6	\N	C├ílculo Integral	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2112	232	6	\N	Ingenier├¡a de Sistema	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2113	232	6	\N	Probabilidad y Estad├¡stica	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2114	232	6	\N	An├ílisis de la Realidad Nacional	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2115	232	6	\N	Taller de Liderazgo	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2116	232	7	\N	Metrolog├¡a y Normalizaci├│n	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2117	232	7	\N	Algoritmos y Lenguajes de Programaci├│n	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2118	232	7	\N	C├ílculo Vectorial	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2119	232	7	\N	Econom├¡a Industrial	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2120	232	7	\N	Estad├¡stica Inferencial I	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2121	232	7	\N	Estudio de Trabajo I	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2122	232	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2123	232	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2124	232	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2125	232	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2126	232	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2127	232	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2128	232	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2129	233	5	\N	Fundamentos de Investigaci├│n	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2130	233	5	\N	Taller de ├ëtica	67.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2131	233	5	\N	C├ílculo Diferencial	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2132	233	5	\N	Taller de Herramientas Intelectuales	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2133	233	5	\N	Qu├¡mica	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2134	233	5	\N	Dibujo Industrial	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2135	233	6	\N	Electricidad y Magnetismo	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2136	233	6	\N	Propiedad de los Materiales	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2137	233	6	\N	C├ílculo Integral	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2138	233	6	\N	Ingenier├¡a de Sistema	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2139	233	6	\N	Probabilidad y Estad├¡stica	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2140	233	6	\N	An├ílisis de la Realidad Nacional	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2141	233	6	\N	Taller de Liderazgo	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2142	233	6	\N	Taller de ├ëtica	77.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2143	233	7	\N	Metrolog├¡a y Normalizaci├│n	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2144	233	7	\N	Algoritmos y Lenguajes de Programaci├│n	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2145	233	7	\N	C├ílculo Vectorial	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2146	233	7	\N	Econom├¡a Industrial	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2147	233	7	\N	Estad├¡stica Inferencial I	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2148	233	7	\N	Estudio de Trabajo I	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2149	233	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2150	233	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2151	233	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2152	233	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2153	233	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2154	233	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2155	233	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2156	234	5	\N	Fundamentos de Investigaci├│n	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2157	234	5	\N	Taller de ├ëtica	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2158	234	5	\N	C├ílculo Diferencial	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2159	234	5	\N	Taller de Herramientas Intelectuales	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2160	234	5	\N	Qu├¡mica	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2161	234	5	\N	Dibujo Industrial	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2162	234	6	\N	Electricidad y Magnetismo	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2163	234	6	\N	Propiedad de los Materiales	53.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2164	234	6	\N	C├ílculo Integral	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2165	234	6	\N	Ingenier├¡a de Sistema	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2166	234	6	\N	Probabilidad y Estad├¡stica	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2167	234	6	\N	An├ílisis de la Realidad Nacional	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2168	234	6	\N	Taller de Liderazgo	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2169	234	7	\N	Metrolog├¡a y Normalizaci├│n	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2170	234	7	\N	Algoritmos y Lenguajes de Programaci├│n	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2171	234	7	\N	C├ílculo Vectorial	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2172	234	7	\N	Econom├¡a Industrial	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2173	234	7	\N	Estad├¡stica Inferencial I	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2174	234	7	\N	Estudio de Trabajo I	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2175	234	7	\N	Propiedad de los Materiales	80.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2176	234	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2177	234	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2179	234	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2180	234	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2181	234	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2182	234	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2183	235	5	\N	Fundamentos de Investigaci├│n	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2184	235	5	\N	Taller de ├ëtica	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2185	235	5	\N	C├ílculo Diferencial	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2186	235	5	\N	Taller de Herramientas Intelectuales	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2187	235	5	\N	Qu├¡mica	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2188	235	5	\N	Dibujo Industrial	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2189	235	6	\N	Electricidad y Magnetismo	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2190	235	6	\N	Propiedad de los Materiales	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2191	235	6	\N	C├ílculo Integral	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2192	235	6	\N	Ingenier├¡a de Sistema	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2193	235	6	\N	Probabilidad y Estad├¡stica	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2194	235	6	\N	An├ílisis de la Realidad Nacional	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2195	235	6	\N	Taller de Liderazgo	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2196	235	7	\N	Metrolog├¡a y Normalizaci├│n	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2197	235	7	\N	Algoritmos y Lenguajes de Programaci├│n	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2198	235	7	\N	C├ílculo Vectorial	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2199	235	7	\N	Econom├¡a Industrial	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2200	235	7	\N	Estad├¡stica Inferencial I	62.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2201	235	7	\N	Estudio de Trabajo I	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2202	235	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2203	235	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2204	235	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2205	235	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2206	235	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2207	235	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2208	235	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2209	235	8	\N	Estad├¡stica Inferencial I	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2210	236	5	\N	Fundamentos de Investigaci├│n	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2211	236	5	\N	Taller de ├ëtica	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2212	236	5	\N	C├ílculo Diferencial	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2213	236	5	\N	Taller de Herramientas Intelectuales	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2214	236	5	\N	Qu├¡mica	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2215	236	5	\N	Dibujo Industrial	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2216	236	6	\N	Electricidad y Magnetismo	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2217	236	6	\N	Propiedad de los Materiales	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2218	236	6	\N	C├ílculo Integral	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2219	236	6	\N	Ingenier├¡a de Sistema	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2220	236	6	\N	Probabilidad y Estad├¡stica	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2221	236	6	\N	An├ílisis de la Realidad Nacional	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2222	236	6	\N	Taller de Liderazgo	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2223	236	7	\N	Metrolog├¡a y Normalizaci├│n	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2224	236	7	\N	Algoritmos y Lenguajes de Programaci├│n	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2225	236	7	\N	C├ílculo Vectorial	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2226	236	7	\N	Econom├¡a Industrial	47.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2227	236	7	\N	Estad├¡stica Inferencial I	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2228	236	7	\N	Estudio de Trabajo I	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2229	236	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2230	236	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2231	236	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2232	236	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2233	236	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2234	236	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2235	236	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2236	236	8	\N	Econom├¡a Industrial	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2237	237	5	\N	Fundamentos de Investigaci├│n	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2238	237	5	\N	Taller de ├ëtica	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2239	237	5	\N	C├ílculo Diferencial	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2240	237	5	\N	Taller de Herramientas Intelectuales	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2241	237	5	\N	Qu├¡mica	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2242	237	5	\N	Dibujo Industrial	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2243	237	6	\N	Electricidad y Magnetismo	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2244	237	6	\N	Propiedad de los Materiales	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2245	237	6	\N	C├ílculo Integral	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2246	237	6	\N	Ingenier├¡a de Sistema	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2247	237	6	\N	Probabilidad y Estad├¡stica	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2248	237	6	\N	An├ílisis de la Realidad Nacional	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2249	237	6	\N	Taller de Liderazgo	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2250	237	7	\N	Metrolog├¡a y Normalizaci├│n	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2251	237	7	\N	Algoritmos y Lenguajes de Programaci├│n	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2252	237	7	\N	C├ílculo Vectorial	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2253	237	7	\N	Econom├¡a Industrial	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2254	237	7	\N	Estad├¡stica Inferencial I	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2255	237	7	\N	Estudio de Trabajo I	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2256	237	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2257	237	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2258	237	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2259	237	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2260	237	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2261	237	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2262	237	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2263	238	5	\N	Fundamentos de Investigaci├│n	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2264	238	5	\N	Taller de ├ëtica	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2265	238	5	\N	C├ílculo Diferencial	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2266	238	5	\N	Taller de Herramientas Intelectuales	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2267	238	5	\N	Qu├¡mica	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2268	238	5	\N	Dibujo Industrial	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2269	238	6	\N	Electricidad y Magnetismo	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2270	238	6	\N	Propiedad de los Materiales	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2271	238	6	\N	C├ílculo Integral	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2272	238	6	\N	Ingenier├¡a de Sistema	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2273	238	6	\N	Probabilidad y Estad├¡stica	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2274	238	6	\N	An├ílisis de la Realidad Nacional	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2275	238	6	\N	Taller de Liderazgo	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2276	238	7	\N	Metrolog├¡a y Normalizaci├│n	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2277	238	7	\N	Algoritmos y Lenguajes de Programaci├│n	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2278	238	7	\N	C├ílculo Vectorial	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2279	238	7	\N	Econom├¡a Industrial	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2280	238	7	\N	Estad├¡stica Inferencial I	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2281	238	7	\N	Estudio de Trabajo I	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2282	238	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2283	238	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2284	238	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2285	238	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2286	238	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2287	238	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2288	238	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2289	239	5	\N	Fundamentos de Investigaci├│n	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2290	239	5	\N	Taller de ├ëtica	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2291	239	5	\N	C├ílculo Diferencial	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2292	239	5	\N	Taller de Herramientas Intelectuales	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2293	239	5	\N	Qu├¡mica	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2294	239	5	\N	Dibujo Industrial	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2295	239	6	\N	Electricidad y Magnetismo	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2296	239	6	\N	Propiedad de los Materiales	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2297	239	6	\N	C├ílculo Integral	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2298	239	6	\N	Ingenier├¡a de Sistema	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2299	239	6	\N	Probabilidad y Estad├¡stica	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2300	239	6	\N	An├ílisis de la Realidad Nacional	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2301	239	6	\N	Taller de Liderazgo	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2302	239	7	\N	Metrolog├¡a y Normalizaci├│n	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2303	239	7	\N	Algoritmos y Lenguajes de Programaci├│n	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2304	239	7	\N	C├ílculo Vectorial	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2305	239	7	\N	Econom├¡a Industrial	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2306	239	7	\N	Estad├¡stica Inferencial I	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2307	239	7	\N	Estudio de Trabajo I	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2308	239	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2309	239	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2310	239	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2311	239	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2312	239	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2313	239	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2314	239	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2315	240	5	\N	Fundamentos de Investigaci├│n	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2316	240	5	\N	Taller de ├ëtica	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2317	240	5	\N	C├ílculo Diferencial	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2318	240	5	\N	Taller de Herramientas Intelectuales	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2319	240	5	\N	Qu├¡mica	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2320	240	5	\N	Dibujo Industrial	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2321	240	6	\N	Electricidad y Magnetismo	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2322	240	6	\N	Propiedad de los Materiales	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2323	240	6	\N	C├ílculo Integral	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2324	240	6	\N	Ingenier├¡a de Sistema	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2325	240	6	\N	Probabilidad y Estad├¡stica	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2326	240	6	\N	An├ílisis de la Realidad Nacional	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2327	240	6	\N	Taller de Liderazgo	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2328	240	7	\N	Metrolog├¡a y Normalizaci├│n	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2329	240	7	\N	Algoritmos y Lenguajes de Programaci├│n	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2330	240	7	\N	C├ílculo Vectorial	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2331	240	7	\N	Econom├¡a Industrial	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2332	240	7	\N	Estad├¡stica Inferencial I	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2333	240	7	\N	Estudio de Trabajo I	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2334	240	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2335	240	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2336	240	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2337	240	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2338	240	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2339	240	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2340	240	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2341	241	5	\N	Fundamentos de Investigaci├│n	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2342	241	5	\N	Taller de ├ëtica	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2343	241	5	\N	C├ílculo Diferencial	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2344	241	5	\N	Taller de Herramientas Intelectuales	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2345	241	5	\N	Qu├¡mica	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2346	241	5	\N	Dibujo Industrial	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2347	241	6	\N	Electricidad y Magnetismo	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2348	241	6	\N	Propiedad de los Materiales	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2349	241	6	\N	C├ílculo Integral	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2350	241	6	\N	Ingenier├¡a de Sistema	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2351	241	6	\N	Probabilidad y Estad├¡stica	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2352	241	6	\N	An├ílisis de la Realidad Nacional	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2353	241	6	\N	Taller de Liderazgo	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2354	241	7	\N	Metrolog├¡a y Normalizaci├│n	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2355	241	7	\N	Algoritmos y Lenguajes de Programaci├│n	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2356	241	7	\N	C├ílculo Vectorial	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2357	241	7	\N	Econom├¡a Industrial	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2358	241	7	\N	Estad├¡stica Inferencial I	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2359	241	7	\N	Estudio de Trabajo I	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2360	241	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2361	241	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2362	241	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2363	241	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2364	241	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2365	241	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2366	241	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2367	242	5	\N	Fundamentos de Investigaci├│n	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2368	242	5	\N	Taller de ├ëtica	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2369	242	5	\N	C├ílculo Diferencial	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2370	242	5	\N	Taller de Herramientas Intelectuales	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2371	242	5	\N	Qu├¡mica	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2372	242	5	\N	Dibujo Industrial	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2373	242	6	\N	Electricidad y Magnetismo	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2374	242	6	\N	Propiedad de los Materiales	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2375	242	6	\N	C├ílculo Integral	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2376	242	6	\N	Ingenier├¡a de Sistema	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2377	242	6	\N	Probabilidad y Estad├¡stica	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2378	242	6	\N	An├ílisis de la Realidad Nacional	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2379	242	6	\N	Taller de Liderazgo	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2380	242	7	\N	Metrolog├¡a y Normalizaci├│n	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2381	242	7	\N	Algoritmos y Lenguajes de Programaci├│n	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2382	242	7	\N	C├ílculo Vectorial	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2383	242	7	\N	Econom├¡a Industrial	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2384	242	7	\N	Estad├¡stica Inferencial I	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2385	242	7	\N	Estudio de Trabajo I	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2386	242	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2387	242	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2388	242	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2389	242	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2390	242	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2391	242	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2392	242	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2393	243	5	\N	Fundamentos de Investigaci├│n	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2394	243	5	\N	Taller de ├ëtica	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2395	243	5	\N	C├ílculo Diferencial	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2396	243	5	\N	Taller de Herramientas Intelectuales	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2397	243	5	\N	Qu├¡mica	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2398	243	5	\N	Dibujo Industrial	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2399	243	6	\N	Electricidad y Magnetismo	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2400	243	6	\N	Propiedad de los Materiales	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2401	243	6	\N	C├ílculo Integral	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2402	243	6	\N	Ingenier├¡a de Sistema	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2403	243	6	\N	Probabilidad y Estad├¡stica	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2404	243	6	\N	An├ílisis de la Realidad Nacional	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2405	243	6	\N	Taller de Liderazgo	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2406	243	7	\N	Metrolog├¡a y Normalizaci├│n	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2407	243	7	\N	Algoritmos y Lenguajes de Programaci├│n	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2408	243	7	\N	C├ílculo Vectorial	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2409	243	7	\N	Econom├¡a Industrial	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2410	243	7	\N	Estad├¡stica Inferencial I	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2411	243	7	\N	Estudio de Trabajo I	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2412	243	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2413	243	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2414	243	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2415	243	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2416	243	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2417	243	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2418	243	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2419	244	5	\N	Fundamentos de Investigaci├│n	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2420	244	5	\N	Taller de ├ëtica	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2421	244	5	\N	C├ílculo Diferencial	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2422	244	5	\N	Taller de Herramientas Intelectuales	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2423	244	5	\N	Qu├¡mica	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2424	244	5	\N	Dibujo Industrial	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2425	244	6	\N	Electricidad y Magnetismo	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2426	244	6	\N	Propiedad de los Materiales	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2427	244	6	\N	C├ílculo Integral	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2428	244	6	\N	Ingenier├¡a de Sistema	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2429	244	6	\N	Probabilidad y Estad├¡stica	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2430	244	6	\N	An├ílisis de la Realidad Nacional	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2431	244	6	\N	Taller de Liderazgo	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2432	244	7	\N	Metrolog├¡a y Normalizaci├│n	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2433	244	7	\N	Algoritmos y Lenguajes de Programaci├│n	63.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2434	244	7	\N	C├ílculo Vectorial	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2435	244	7	\N	Econom├¡a Industrial	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2436	244	7	\N	Estad├¡stica Inferencial I	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2437	244	7	\N	Estudio de Trabajo I	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2438	244	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2439	244	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2440	244	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2441	244	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2442	244	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2443	244	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2444	244	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2445	244	8	\N	Algoritmos y Lenguajes de Programaci├│n	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2446	245	5	\N	Fundamentos de Investigaci├│n	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2447	245	5	\N	Taller de ├ëtica	53.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2448	245	5	\N	C├ílculo Diferencial	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2449	245	5	\N	Taller de Herramientas Intelectuales	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2450	245	5	\N	Qu├¡mica	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2451	245	5	\N	Dibujo Industrial	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2452	245	6	\N	Electricidad y Magnetismo	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2453	245	6	\N	Propiedad de los Materiales	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2454	245	6	\N	C├ílculo Integral	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2455	245	6	\N	Ingenier├¡a de Sistema	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2456	245	6	\N	Probabilidad y Estad├¡stica	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2457	245	6	\N	An├ílisis de la Realidad Nacional	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2458	245	6	\N	Taller de Liderazgo	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2459	245	6	\N	Taller de ├ëtica	90.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2460	245	7	\N	Metrolog├¡a y Normalizaci├│n	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2461	245	7	\N	Algoritmos y Lenguajes de Programaci├│n	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2462	245	7	\N	C├ílculo Vectorial	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2463	245	7	\N	Econom├¡a Industrial	47.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2464	245	7	\N	Estad├¡stica Inferencial I	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2465	245	7	\N	Estudio de Trabajo I	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2466	245	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2467	245	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2468	245	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2469	245	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2470	245	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2471	245	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2472	245	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2473	245	8	\N	Econom├¡a Industrial	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2474	246	5	\N	Fundamentos de Investigaci├│n	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2475	246	5	\N	Taller de ├ëtica	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2476	246	5	\N	C├ílculo Diferencial	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2477	246	5	\N	Taller de Herramientas Intelectuales	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2478	246	5	\N	Qu├¡mica	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2479	246	5	\N	Dibujo Industrial	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2480	246	6	\N	Electricidad y Magnetismo	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2481	246	6	\N	Propiedad de los Materiales	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2482	246	6	\N	C├ílculo Integral	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2483	246	6	\N	Ingenier├¡a de Sistema	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2484	246	6	\N	Probabilidad y Estad├¡stica	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2485	246	6	\N	An├ílisis de la Realidad Nacional	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2486	246	6	\N	Taller de Liderazgo	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2487	246	7	\N	Metrolog├¡a y Normalizaci├│n	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2488	246	7	\N	Algoritmos y Lenguajes de Programaci├│n	59.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2489	246	7	\N	C├ílculo Vectorial	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2490	246	7	\N	Econom├¡a Industrial	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2491	246	7	\N	Estad├¡stica Inferencial I	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2492	246	7	\N	Estudio de Trabajo I	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2493	246	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2494	246	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2495	246	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2496	246	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2497	246	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2498	246	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2499	246	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2500	246	8	\N	Algoritmos y Lenguajes de Programaci├│n	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2501	247	5	\N	Fundamentos de Investigaci├│n	52.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2502	247	5	\N	Taller de ├ëtica	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2503	247	5	\N	C├ílculo Diferencial	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2504	247	5	\N	Taller de Herramientas Intelectuales	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2505	247	5	\N	Qu├¡mica	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2506	247	5	\N	Dibujo Industrial	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2507	247	6	\N	Electricidad y Magnetismo	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2508	247	6	\N	Propiedad de los Materiales	47.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2509	247	6	\N	C├ílculo Integral	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2510	247	6	\N	Ingenier├¡a de Sistema	50.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2511	247	6	\N	Probabilidad y Estad├¡stica	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2512	247	6	\N	An├ílisis de la Realidad Nacional	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2513	247	6	\N	Taller de Liderazgo	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2514	247	6	\N	Fundamentos de Investigaci├│n	88.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2515	247	7	\N	Metrolog├¡a y Normalizaci├│n	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2516	247	7	\N	Algoritmos y Lenguajes de Programaci├│n	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2517	247	7	\N	C├ílculo Vectorial	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2518	247	7	\N	Econom├¡a Industrial	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2519	247	7	\N	Estad├¡stica Inferencial I	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2520	247	7	\N	Estudio de Trabajo I	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2521	247	7	\N	Propiedad de los Materiales	86.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2522	247	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2523	247	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2524	247	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2525	247	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2526	247	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2527	247	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2528	247	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2529	247	8	\N	Ingenier├¡a de Sistema	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2530	248	5	\N	Fundamentos de Investigaci├│n	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2531	248	5	\N	Taller de ├ëtica	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2532	248	5	\N	C├ílculo Diferencial	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2533	248	5	\N	Taller de Herramientas Intelectuales	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2534	248	5	\N	Qu├¡mica	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2535	248	5	\N	Dibujo Industrial	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2536	248	6	\N	Electricidad y Magnetismo	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2537	248	6	\N	Propiedad de los Materiales	58.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2538	248	6	\N	C├ílculo Integral	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2539	248	6	\N	Ingenier├¡a de Sistema	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2540	248	6	\N	Probabilidad y Estad├¡stica	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2541	248	6	\N	An├ílisis de la Realidad Nacional	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2542	248	6	\N	Taller de Liderazgo	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2543	248	7	\N	Metrolog├¡a y Normalizaci├│n	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2544	248	7	\N	Algoritmos y Lenguajes de Programaci├│n	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2545	248	7	\N	C├ílculo Vectorial	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2546	248	7	\N	Econom├¡a Industrial	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2547	248	7	\N	Estad├¡stica Inferencial I	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2548	248	7	\N	Estudio de Trabajo I	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2549	248	7	\N	Propiedad de los Materiales	72.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2550	248	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2551	248	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2552	248	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2553	248	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2554	248	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2555	248	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2556	248	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2557	249	5	\N	Fundamentos de Investigaci├│n	52.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2558	249	5	\N	Taller de ├ëtica	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2559	249	5	\N	C├ílculo Diferencial	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2560	249	5	\N	Taller de Herramientas Intelectuales	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2561	249	5	\N	Qu├¡mica	54.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2562	249	5	\N	Dibujo Industrial	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2563	249	6	\N	Electricidad y Magnetismo	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2564	249	6	\N	Propiedad de los Materiales	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2565	249	6	\N	C├ílculo Integral	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2566	249	6	\N	Ingenier├¡a de Sistema	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2567	249	6	\N	Probabilidad y Estad├¡stica	45.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2568	249	6	\N	An├ílisis de la Realidad Nacional	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2569	249	6	\N	Taller de Liderazgo	49.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2570	249	6	\N	Fundamentos de Investigaci├│n	65.00	REPROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2571	249	7	\N	Metrolog├¡a y Normalizaci├│n	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2572	249	7	\N	Algoritmos y Lenguajes de Programaci├│n	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2573	249	7	\N	C├ílculo Vectorial	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2574	249	7	\N	Econom├¡a Industrial	61.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2575	249	7	\N	Estad├¡stica Inferencial I	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2576	249	7	\N	Estudio de Trabajo I	43.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2577	249	7	\N	Probabilidad y Estad├¡stica	59.00	REPROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2578	249	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2579	249	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2580	249	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2581	249	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2582	249	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2583	249	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2584	249	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2585	249	8	\N	Econom├¡a Industrial	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2586	250	5	\N	Fundamentos de Investigaci├│n	65.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2587	250	5	\N	Taller de ├ëtica	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2588	250	5	\N	C├ílculo Diferencial	46.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2589	250	5	\N	Taller de Herramientas Intelectuales	58.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2590	250	5	\N	Qu├¡mica	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2591	250	5	\N	Dibujo Industrial	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2592	250	6	\N	Electricidad y Magnetismo	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2593	250	6	\N	Propiedad de los Materiales	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2594	250	6	\N	C├ílculo Integral	60.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2595	250	6	\N	Ingenier├¡a de Sistema	49.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2596	250	6	\N	Probabilidad y Estad├¡stica	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2597	250	6	\N	An├ílisis de la Realidad Nacional	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2598	250	6	\N	Taller de Liderazgo	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2599	250	6	\N	Fundamentos de Investigaci├│n	79.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2600	250	7	\N	Metrolog├¡a y Normalizaci├│n	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2601	250	7	\N	Algoritmos y Lenguajes de Programaci├│n	66.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2602	250	7	\N	C├ílculo Vectorial	60.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2603	250	7	\N	Econom├¡a Industrial	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2604	250	7	\N	Estad├¡stica Inferencial I	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2605	250	7	\N	Estudio de Trabajo I	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2606	250	7	\N	C├ílculo Integral	71.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2607	250	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2608	250	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2609	250	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2610	250	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2611	250	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2612	250	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2613	250	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2614	250	8	\N	Algoritmos y Lenguajes de Programaci├│n	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2615	251	5	\N	Fundamentos de Investigaci├│n	62.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2616	251	5	\N	Taller de ├ëtica	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2617	251	5	\N	C├ílculo Diferencial	52.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2618	251	5	\N	Taller de Herramientas Intelectuales	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2619	251	5	\N	Qu├¡mica	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2620	251	5	\N	Dibujo Industrial	61.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 1	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2621	251	6	\N	Electricidad y Magnetismo	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2622	251	6	\N	Propiedad de los Materiales	48.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2623	251	6	\N	C├ílculo Integral	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2624	251	6	\N	Ingenier├¡a de Sistema	59.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2625	251	6	\N	Probabilidad y Estad├¡stica	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2626	251	6	\N	An├ílisis de la Realidad Nacional	61.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2627	251	6	\N	Taller de Liderazgo	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2628	251	6	\N	Fundamentos de Investigaci├│n	49.00	REPROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 2	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2629	251	7	\N	Metrolog├¡a y Normalizaci├│n	53.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2630	251	7	\N	Algoritmos y Lenguajes de Programaci├│n	46.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2631	251	7	\N	C├ílculo Vectorial	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2632	251	7	\N	Econom├¡a Industrial	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2633	251	7	\N	Estad├¡stica Inferencial I	57.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2634	251	7	\N	Estudio de Trabajo I	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2635	251	7	\N	Propiedad de los Materiales	77.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2636	251	8	\N	Procesos de Fabricaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2637	251	8	\N	F├¡sica I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2638	251	8	\N	├ülgebra Lineal	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2639	251	8	\N	Investigaci├│n de Operaciones	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2640	251	8	\N	Estad├¡stica Inferencial II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2641	251	8	\N	Estudio de Trabajo II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2642	251	8	\N	Higiene y Seguridad Industrial	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2643	251	8	\N	Metrolog├¡a y Normalizaci├│n	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2644	252	5	\N	Din├ímica	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2645	252	5	\N	C├ílculo Vectorial	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2646	252	5	\N	Electricidad y Magnetismo	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2647	252	5	\N	Dibujo Electromec├ínico	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2648	252	5	\N	Procesos de Manufactura	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2649	252	6	\N	An├ílisis y S├¡ntesis de Mecanismos	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2650	252	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2651	252	6	\N	An├ílisis de Circuitos en CD	48.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2652	252	6	\N	Termodin├ímica	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2653	252	6	\N	Mec├ínica de Materiales	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2654	252	6	\N	El├⌐ctronica Anal├│gica	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2655	252	7	\N	Dise├▒o de Elementos de Maquinas	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2656	252	7	\N	Mec├ínica de Fluidos	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2657	252	7	\N	An├ílisis de Circuitos de CA	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2658	252	7	\N	Transferencia de Calor	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2659	252	7	\N	Electr├│nica Digital	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2660	252	7	\N	An├ílisis de Circuitos en CD	86.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2661	252	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2662	252	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2663	252	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2664	252	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2665	252	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2666	252	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2667	253	5	\N	Din├ímica	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2668	253	5	\N	C├ílculo Vectorial	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2669	253	5	\N	Electricidad y Magnetismo	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2670	253	5	\N	Dibujo Electromec├ínico	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2671	253	5	\N	Procesos de Manufactura	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2672	253	6	\N	An├ílisis y S├¡ntesis de Mecanismos	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2673	253	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	43.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2674	253	6	\N	An├ílisis de Circuitos en CD	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2675	253	6	\N	Termodin├ímica	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2676	253	6	\N	Mec├ínica de Materiales	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2677	253	6	\N	El├⌐ctronica Anal├│gica	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2678	253	7	\N	Dise├▒o de Elementos de Maquinas	61.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2679	253	7	\N	Mec├ínica de Fluidos	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2680	253	7	\N	An├ílisis de Circuitos de CA	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2681	253	7	\N	Transferencia de Calor	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2682	253	7	\N	Electr├│nica Digital	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2683	253	7	\N	Ecuaciones Diferenciales y Transformada de Laplace	91.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2684	253	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2685	253	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2686	253	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2687	253	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2688	253	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2689	253	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2690	253	8	\N	Dise├▒o de Elementos de Maquinas	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2691	254	5	\N	Din├ímica	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2692	254	5	\N	C├ílculo Vectorial	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2693	254	5	\N	Electricidad y Magnetismo	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2694	254	5	\N	Dibujo Electromec├ínico	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2695	254	5	\N	Procesos de Manufactura	59.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2696	254	6	\N	An├ílisis y S├¡ntesis de Mecanismos	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2697	254	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2698	254	6	\N	An├ílisis de Circuitos en CD	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2699	254	6	\N	Termodin├ímica	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2700	254	6	\N	Mec├ínica de Materiales	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2701	254	6	\N	El├⌐ctronica Anal├│gica	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2702	254	6	\N	Procesos de Manufactura	78.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2703	254	7	\N	Dise├▒o de Elementos de Maquinas	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2704	254	7	\N	Mec├ínica de Fluidos	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2705	254	7	\N	An├ílisis de Circuitos de CA	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2706	254	7	\N	Transferencia de Calor	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2707	254	7	\N	Electr├│nica Digital	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2708	254	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2709	254	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2710	254	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2711	254	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2712	254	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2713	254	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2714	255	5	\N	Din├ímica	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2715	255	5	\N	C├ílculo Vectorial	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2716	255	5	\N	Electricidad y Magnetismo	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2717	255	5	\N	Dibujo Electromec├ínico	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2718	255	5	\N	Procesos de Manufactura	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2719	255	6	\N	An├ílisis y S├¡ntesis de Mecanismos	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2720	255	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2721	255	6	\N	An├ílisis de Circuitos en CD	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2722	255	6	\N	Termodin├ímica	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2723	255	6	\N	Mec├ínica de Materiales	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2724	255	6	\N	El├⌐ctronica Anal├│gica	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2725	255	7	\N	Dise├▒o de Elementos de Maquinas	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2726	255	7	\N	Mec├ínica de Fluidos	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2727	255	7	\N	An├ílisis de Circuitos de CA	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2728	255	7	\N	Transferencia de Calor	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2729	255	7	\N	Electr├│nica Digital	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2730	255	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2731	255	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2732	255	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2733	255	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2734	255	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2735	255	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2736	256	5	\N	Din├ímica	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2737	256	5	\N	C├ílculo Vectorial	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2738	256	5	\N	Electricidad y Magnetismo	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2739	256	5	\N	Dibujo Electromec├ínico	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2740	256	5	\N	Procesos de Manufactura	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2741	256	6	\N	An├ílisis y S├¡ntesis de Mecanismos	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2742	256	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2743	256	6	\N	An├ílisis de Circuitos en CD	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2744	256	6	\N	Termodin├ímica	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2745	256	6	\N	Mec├ínica de Materiales	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2746	256	6	\N	El├⌐ctronica Anal├│gica	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2747	256	7	\N	Dise├▒o de Elementos de Maquinas	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2748	256	7	\N	Mec├ínica de Fluidos	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2749	256	7	\N	An├ílisis de Circuitos de CA	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2750	256	7	\N	Transferencia de Calor	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2751	256	7	\N	Electr├│nica Digital	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2752	256	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2753	256	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2754	256	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2755	256	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2756	256	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2757	256	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2758	257	5	\N	Din├ímica	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2759	257	5	\N	C├ílculo Vectorial	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2760	257	5	\N	Electricidad y Magnetismo	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2761	257	5	\N	Dibujo Electromec├ínico	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2762	257	5	\N	Procesos de Manufactura	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2763	257	6	\N	An├ílisis y S├¡ntesis de Mecanismos	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2764	257	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2765	257	6	\N	An├ílisis de Circuitos en CD	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2766	257	6	\N	Termodin├ímica	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2767	257	6	\N	Mec├ínica de Materiales	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2768	257	6	\N	El├⌐ctronica Anal├│gica	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2769	257	7	\N	Dise├▒o de Elementos de Maquinas	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2770	257	7	\N	Mec├ínica de Fluidos	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2771	257	7	\N	An├ílisis de Circuitos de CA	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2772	257	7	\N	Transferencia de Calor	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2773	257	7	\N	Electr├│nica Digital	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2774	257	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2775	257	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2776	257	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2777	257	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2778	257	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2779	257	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2780	258	5	\N	Din├ímica	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2781	258	5	\N	C├ílculo Vectorial	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2782	258	5	\N	Electricidad y Magnetismo	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2783	258	5	\N	Dibujo Electromec├ínico	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2784	258	5	\N	Procesos de Manufactura	51.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2785	258	6	\N	An├ílisis y S├¡ntesis de Mecanismos	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2786	258	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2787	258	6	\N	An├ílisis de Circuitos en CD	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2788	258	6	\N	Termodin├ímica	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2789	258	6	\N	Mec├ínica de Materiales	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2790	258	6	\N	El├⌐ctronica Anal├│gica	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2791	258	6	\N	Procesos de Manufactura	81.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2792	258	7	\N	Dise├▒o de Elementos de Maquinas	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2793	258	7	\N	Mec├ínica de Fluidos	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2794	258	7	\N	An├ílisis de Circuitos de CA	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2795	258	7	\N	Transferencia de Calor	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2796	258	7	\N	Electr├│nica Digital	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2797	258	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2798	258	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2799	258	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2800	258	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2801	258	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2802	258	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2803	259	5	\N	Din├ímica	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2804	259	5	\N	C├ílculo Vectorial	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2805	259	5	\N	Electricidad y Magnetismo	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2806	259	5	\N	Dibujo Electromec├ínico	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2807	259	5	\N	Procesos de Manufactura	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2808	259	6	\N	An├ílisis y S├¡ntesis de Mecanismos	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2809	259	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2810	259	6	\N	An├ílisis de Circuitos en CD	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2811	259	6	\N	Termodin├ímica	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2812	259	6	\N	Mec├ínica de Materiales	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2813	259	6	\N	El├⌐ctronica Anal├│gica	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2814	259	7	\N	Dise├▒o de Elementos de Maquinas	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2815	259	7	\N	Mec├ínica de Fluidos	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2816	259	7	\N	An├ílisis de Circuitos de CA	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2817	259	7	\N	Transferencia de Calor	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2818	259	7	\N	Electr├│nica Digital	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2819	259	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2820	259	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2821	259	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2822	259	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2823	259	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2824	259	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2825	260	5	\N	Din├ímica	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2826	260	5	\N	C├ílculo Vectorial	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2827	260	5	\N	Electricidad y Magnetismo	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2828	260	5	\N	Dibujo Electromec├ínico	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2829	260	5	\N	Procesos de Manufactura	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2830	260	6	\N	An├ílisis y S├¡ntesis de Mecanismos	68.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2831	260	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2832	260	6	\N	An├ílisis de Circuitos en CD	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2833	260	6	\N	Termodin├ímica	49.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2834	260	6	\N	Mec├ínica de Materiales	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2835	260	6	\N	El├⌐ctronica Anal├│gica	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2836	260	7	\N	Dise├▒o de Elementos de Maquinas	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2837	260	7	\N	Mec├ínica de Fluidos	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2838	260	7	\N	An├ílisis de Circuitos de CA	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2839	260	7	\N	Transferencia de Calor	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2840	260	7	\N	Electr├│nica Digital	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2841	260	7	\N	An├ílisis y S├¡ntesis de Mecanismos	80.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2842	260	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2843	260	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2844	260	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2845	260	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2846	260	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2847	260	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2848	260	8	\N	Termodin├ímica	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2849	261	5	\N	Din├ímica	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2850	261	5	\N	C├ílculo Vectorial	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2851	261	5	\N	Electricidad y Magnetismo	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2852	261	5	\N	Dibujo Electromec├ínico	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2853	261	5	\N	Procesos de Manufactura	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2854	261	6	\N	An├ílisis y S├¡ntesis de Mecanismos	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2855	261	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2856	261	6	\N	An├ílisis de Circuitos en CD	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2857	261	6	\N	Termodin├ímica	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2858	261	6	\N	Mec├ínica de Materiales	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2859	261	6	\N	El├⌐ctronica Anal├│gica	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2860	261	7	\N	Dise├▒o de Elementos de Maquinas	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2861	261	7	\N	Mec├ínica de Fluidos	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2911	263	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2862	261	7	\N	An├ílisis de Circuitos de CA	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2863	261	7	\N	Transferencia de Calor	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2864	261	7	\N	Electr├│nica Digital	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2865	261	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2866	261	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2867	261	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2868	261	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2869	261	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2870	261	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2871	262	5	\N	Din├ímica	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2872	262	5	\N	C├ílculo Vectorial	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2873	262	5	\N	Electricidad y Magnetismo	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2874	262	5	\N	Dibujo Electromec├ínico	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2875	262	5	\N	Procesos de Manufactura	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2876	262	6	\N	An├ílisis y S├¡ntesis de Mecanismos	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2877	262	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2878	262	6	\N	An├ílisis de Circuitos en CD	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2879	262	6	\N	Termodin├ímica	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2880	262	6	\N	Mec├ínica de Materiales	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2881	262	6	\N	El├⌐ctronica Anal├│gica	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2882	262	7	\N	Dise├▒o de Elementos de Maquinas	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2883	262	7	\N	Mec├ínica de Fluidos	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2884	262	7	\N	An├ílisis de Circuitos de CA	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2885	262	7	\N	Transferencia de Calor	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2886	262	7	\N	Electr├│nica Digital	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2887	262	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2888	262	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2889	262	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2890	262	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2891	262	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2892	262	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2893	263	5	\N	Din├ímica	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2894	263	5	\N	C├ílculo Vectorial	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2895	263	5	\N	Electricidad y Magnetismo	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2896	263	5	\N	Dibujo Electromec├ínico	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2897	263	5	\N	Procesos de Manufactura	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2898	263	6	\N	An├ílisis y S├¡ntesis de Mecanismos	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2899	263	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2900	263	6	\N	An├ílisis de Circuitos en CD	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2901	263	6	\N	Termodin├ímica	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2902	263	6	\N	Mec├ínica de Materiales	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2903	263	6	\N	El├⌐ctronica Anal├│gica	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2904	263	7	\N	Dise├▒o de Elementos de Maquinas	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2905	263	7	\N	Mec├ínica de Fluidos	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2906	263	7	\N	An├ílisis de Circuitos de CA	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2907	263	7	\N	Transferencia de Calor	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2908	263	7	\N	Electr├│nica Digital	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2909	263	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2910	263	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2912	263	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2913	263	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2914	263	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2915	264	5	\N	Din├ímica	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2916	264	5	\N	C├ílculo Vectorial	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2917	264	5	\N	Electricidad y Magnetismo	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2918	264	5	\N	Dibujo Electromec├ínico	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2919	264	5	\N	Procesos de Manufactura	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2920	264	6	\N	An├ílisis y S├¡ntesis de Mecanismos	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2921	264	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2922	264	6	\N	An├ílisis de Circuitos en CD	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2923	264	6	\N	Termodin├ímica	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2924	264	6	\N	Mec├ínica de Materiales	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2925	264	6	\N	El├⌐ctronica Anal├│gica	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2926	264	7	\N	Dise├▒o de Elementos de Maquinas	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2927	264	7	\N	Mec├ínica de Fluidos	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2928	264	7	\N	An├ílisis de Circuitos de CA	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2929	264	7	\N	Transferencia de Calor	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2930	264	7	\N	Electr├│nica Digital	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2931	264	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2932	264	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2933	264	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2934	264	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2935	264	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2936	264	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2937	265	5	\N	Din├ímica	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2938	265	5	\N	C├ílculo Vectorial	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2939	265	5	\N	Electricidad y Magnetismo	45.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2940	265	5	\N	Dibujo Electromec├ínico	48.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2941	265	5	\N	Procesos de Manufactura	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2942	265	6	\N	An├ílisis y S├¡ntesis de Mecanismos	63.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2943	265	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	47.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2944	265	6	\N	An├ílisis de Circuitos en CD	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2945	265	6	\N	Termodin├ímica	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2946	265	6	\N	Mec├ínica de Materiales	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2947	265	6	\N	El├⌐ctronica Anal├│gica	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2948	265	6	\N	Electricidad y Magnetismo	88.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2949	265	7	\N	Dise├▒o de Elementos de Maquinas	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2950	265	7	\N	Mec├ínica de Fluidos	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2951	265	7	\N	An├ílisis de Circuitos de CA	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2952	265	7	\N	Transferencia de Calor	49.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2953	265	7	\N	Electr├│nica Digital	43.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2954	265	7	\N	An├ílisis y S├¡ntesis de Mecanismos	81.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2955	265	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2956	265	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2957	265	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2958	265	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2959	265	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3009	267	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2960	265	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2961	265	8	\N	Transferencia de Calor	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2962	266	5	\N	Din├ímica	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2963	266	5	\N	C├ílculo Vectorial	62.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2964	266	5	\N	Electricidad y Magnetismo	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2965	266	5	\N	Dibujo Electromec├ínico	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2966	266	5	\N	Procesos de Manufactura	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2967	266	6	\N	An├ílisis y S├¡ntesis de Mecanismos	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2968	266	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2969	266	6	\N	An├ílisis de Circuitos en CD	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2970	266	6	\N	Termodin├ímica	66.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2971	266	6	\N	Mec├ínica de Materiales	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2972	266	6	\N	El├⌐ctronica Anal├│gica	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2973	266	6	\N	C├ílculo Vectorial	87.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2974	266	7	\N	Dise├▒o de Elementos de Maquinas	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2975	266	7	\N	Mec├ínica de Fluidos	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2976	266	7	\N	An├ílisis de Circuitos de CA	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2977	266	7	\N	Transferencia de Calor	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2978	266	7	\N	Electr├│nica Digital	53.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2979	266	7	\N	Termodin├ímica	80.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2980	266	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2981	266	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2982	266	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2983	266	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2984	266	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2985	266	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2986	266	8	\N	Electr├│nica Digital	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2987	267	5	\N	Din├ímica	57.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2988	267	5	\N	C├ílculo Vectorial	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2989	267	5	\N	Electricidad y Magnetismo	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2990	267	5	\N	Dibujo Electromec├ínico	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2991	267	5	\N	Procesos de Manufactura	64.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2992	267	6	\N	An├ílisis y S├¡ntesis de Mecanismos	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2993	267	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2994	267	6	\N	An├ílisis de Circuitos en CD	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2995	267	6	\N	Termodin├ímica	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2996	267	6	\N	Mec├ínica de Materiales	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2997	267	6	\N	El├⌐ctronica Anal├│gica	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2998	267	6	\N	Din├ímica	73.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
2999	267	7	\N	Dise├▒o de Elementos de Maquinas	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3000	267	7	\N	Mec├ínica de Fluidos	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3001	267	7	\N	An├ílisis de Circuitos de CA	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3002	267	7	\N	Transferencia de Calor	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3003	267	7	\N	Electr├│nica Digital	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3004	267	7	\N	Procesos de Manufactura	89.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3005	267	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3006	267	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3007	267	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3008	267	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3010	267	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3011	268	5	\N	Din├ímica	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3012	268	5	\N	C├ílculo Vectorial	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3013	268	5	\N	Electricidad y Magnetismo	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3014	268	5	\N	Dibujo Electromec├ínico	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3015	268	5	\N	Procesos de Manufactura	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3016	268	6	\N	An├ílisis y S├¡ntesis de Mecanismos	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3017	268	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3018	268	6	\N	An├ílisis de Circuitos en CD	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3019	268	6	\N	Termodin├ímica	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3020	268	6	\N	Mec├ínica de Materiales	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3021	268	6	\N	El├⌐ctronica Anal├│gica	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3022	268	7	\N	Dise├▒o de Elementos de Maquinas	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3023	268	7	\N	Mec├ínica de Fluidos	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3024	268	7	\N	An├ílisis de Circuitos de CA	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3025	268	7	\N	Transferencia de Calor	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3026	268	7	\N	Electr├│nica Digital	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3027	268	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3028	268	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3029	268	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3030	268	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3031	268	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3032	268	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3033	269	5	\N	Din├ímica	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3034	269	5	\N	C├ílculo Vectorial	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3035	269	5	\N	Electricidad y Magnetismo	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3036	269	5	\N	Dibujo Electromec├ínico	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3037	269	5	\N	Procesos de Manufactura	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3038	269	6	\N	An├ílisis y S├¡ntesis de Mecanismos	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3039	269	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3040	269	6	\N	An├ílisis de Circuitos en CD	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3041	269	6	\N	Termodin├ímica	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3042	269	6	\N	Mec├ínica de Materiales	46.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3043	269	6	\N	El├⌐ctronica Anal├│gica	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3044	269	7	\N	Dise├▒o de Elementos de Maquinas	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3045	269	7	\N	Mec├ínica de Fluidos	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3046	269	7	\N	An├ílisis de Circuitos de CA	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3047	269	7	\N	Transferencia de Calor	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3048	269	7	\N	Electr├│nica Digital	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3049	269	7	\N	Mec├ínica de Materiales	68.00	REPROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3050	269	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3051	269	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3052	269	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3053	269	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3054	269	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3055	269	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3056	269	8	\N	Mec├ínica de Materiales	\N	\N	RECURSACION	3	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3057	270	5	\N	Din├ímica	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3058	270	5	\N	C├ílculo Vectorial	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3059	270	5	\N	Electricidad y Magnetismo	64.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3060	270	5	\N	Dibujo Electromec├ínico	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3061	270	5	\N	Procesos de Manufactura	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3062	270	6	\N	An├ílisis y S├¡ntesis de Mecanismos	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3063	270	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	56.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3064	270	6	\N	An├ílisis de Circuitos en CD	68.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3065	270	6	\N	Termodin├ímica	64.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3066	270	6	\N	Mec├ínica de Materiales	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3067	270	6	\N	El├⌐ctronica Anal├│gica	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3068	270	6	\N	Electricidad y Magnetismo	85.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3069	270	7	\N	Dise├▒o de Elementos de Maquinas	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3070	270	7	\N	Mec├ínica de Fluidos	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3071	270	7	\N	An├ílisis de Circuitos de CA	48.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3072	270	7	\N	Transferencia de Calor	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3073	270	7	\N	Electr├│nica Digital	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3074	270	7	\N	Ecuaciones Diferenciales y Transformada de Laplace	86.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3075	270	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3076	270	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3077	270	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3078	270	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3079	270	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3080	270	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3081	270	8	\N	An├ílisis de Circuitos de CA	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3082	271	5	\N	Din├ímica	53.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3083	271	5	\N	C├ílculo Vectorial	43.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3084	271	5	\N	Electricidad y Magnetismo	60.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3085	271	5	\N	Dibujo Electromec├ínico	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3086	271	5	\N	Procesos de Manufactura	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3087	271	6	\N	An├ílisis y S├¡ntesis de Mecanismos	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3088	271	6	\N	Ecuaciones Diferenciales y Transformada de Laplace	64.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3089	271	6	\N	An├ílisis de Circuitos en CD	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3090	271	6	\N	Termodin├ímica	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3091	271	6	\N	Mec├ínica de Materiales	53.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3092	271	6	\N	El├⌐ctronica Anal├│gica	49.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3093	271	6	\N	Din├ímica	82.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3094	271	7	\N	Dise├▒o de Elementos de Maquinas	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3095	271	7	\N	Mec├ínica de Fluidos	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3096	271	7	\N	An├ílisis de Circuitos de CA	62.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3097	271	7	\N	Transferencia de Calor	65.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3098	271	7	\N	Electr├│nica Digital	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3099	271	7	\N	Ecuaciones Diferenciales y Transformada de Laplace	73.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3100	271	8	\N	M├íquinas y Equipos T├⌐rmicos I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3101	271	8	\N	Sistemas y M├íquinas de Fluidos	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3102	271	8	\N	M├íquinas El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3103	271	8	\N	Instalaciones El├⌐ctricas	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3104	271	8	\N	Taller de Investigaci├│n I	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3105	271	8	\N	Dise├▒o e Ingenier├¡a Asistido por Computadora	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3106	271	8	\N	An├ílisis de Circuitos de CA	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3107	272	5	\N	Funci├│n Administrativa II	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3108	272	5	\N	Estad├¡stica II	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3109	272	5	\N	Derecho Empresarial	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3110	272	5	\N	Comportamiento Organizacional	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3111	272	5	\N	Din├ímica Social	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3112	272	5	\N	Contabilidad Gerencial	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3113	272	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3114	272	6	\N	Producci├│n	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3115	272	6	\N	M├⌐todos Cuantitativos para Administraci├│n	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3116	272	6	\N	Fundamentos de Mercadotecnia	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3117	272	6	\N	Econom├¡a Empresarial	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3118	272	6	\N	Matem├íticas Financieras	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3119	272	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3120	272	7	\N	Derecho Fiscal	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3121	272	7	\N	Mezcla de Mercadotecnia	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3122	272	7	\N	Macroeconom├¡a	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3123	272	7	\N	Administraci├│n Financiera	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3124	272	7	\N	Desarrollo Sustentable	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3125	272	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3126	272	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3127	272	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3128	272	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3129	272	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3130	272	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3131	273	5	\N	Funci├│n Administrativa II	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3132	273	5	\N	Estad├¡stica II	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3133	273	5	\N	Derecho Empresarial	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3134	273	5	\N	Comportamiento Organizacional	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3135	273	5	\N	Din├ímica Social	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3136	273	5	\N	Contabilidad Gerencial	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3137	273	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3138	273	6	\N	Producci├│n	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3139	273	6	\N	M├⌐todos Cuantitativos para Administraci├│n	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3140	273	6	\N	Fundamentos de Mercadotecnia	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3141	273	6	\N	Econom├¡a Empresarial	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3142	273	6	\N	Matem├íticas Financieras	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3143	273	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3144	273	7	\N	Derecho Fiscal	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3145	273	7	\N	Mezcla de Mercadotecnia	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3146	273	7	\N	Macroeconom├¡a	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3147	273	7	\N	Administraci├│n Financiera	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3148	273	7	\N	Desarrollo Sustentable	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3149	273	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3150	273	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3151	273	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3152	273	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3153	273	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3154	273	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3155	274	5	\N	Funci├│n Administrativa II	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3156	274	5	\N	Estad├¡stica II	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3157	274	5	\N	Derecho Empresarial	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3158	274	5	\N	Comportamiento Organizacional	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3159	274	5	\N	Din├ímica Social	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3160	274	5	\N	Contabilidad Gerencial	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3161	274	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3162	274	6	\N	Producci├│n	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3163	274	6	\N	M├⌐todos Cuantitativos para Administraci├│n	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3164	274	6	\N	Fundamentos de Mercadotecnia	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3165	274	6	\N	Econom├¡a Empresarial	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3166	274	6	\N	Matem├íticas Financieras	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3167	274	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3168	274	7	\N	Derecho Fiscal	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3169	274	7	\N	Mezcla de Mercadotecnia	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3170	274	7	\N	Macroeconom├¡a	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3171	274	7	\N	Administraci├│n Financiera	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3172	274	7	\N	Desarrollo Sustentable	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3173	274	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3174	274	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3175	274	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3176	274	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3177	274	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3178	274	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3179	275	5	\N	Funci├│n Administrativa II	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3180	275	5	\N	Estad├¡stica II	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3181	275	5	\N	Derecho Empresarial	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3182	275	5	\N	Comportamiento Organizacional	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3183	275	5	\N	Din├ímica Social	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3184	275	5	\N	Contabilidad Gerencial	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3185	275	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3186	275	6	\N	Producci├│n	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3187	275	6	\N	M├⌐todos Cuantitativos para Administraci├│n	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3188	275	6	\N	Fundamentos de Mercadotecnia	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3189	275	6	\N	Econom├¡a Empresarial	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3190	275	6	\N	Matem├íticas Financieras	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3191	275	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3192	275	7	\N	Derecho Fiscal	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3193	275	7	\N	Mezcla de Mercadotecnia	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3194	275	7	\N	Macroeconom├¡a	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3195	275	7	\N	Administraci├│n Financiera	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3196	275	7	\N	Desarrollo Sustentable	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3197	275	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3198	275	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3199	275	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3200	275	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3201	275	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3202	275	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3203	276	5	\N	Funci├│n Administrativa II	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3204	276	5	\N	Estad├¡stica II	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3205	276	5	\N	Derecho Empresarial	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3206	276	5	\N	Comportamiento Organizacional	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3207	276	5	\N	Din├ímica Social	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3208	276	5	\N	Contabilidad Gerencial	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3209	276	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3210	276	6	\N	Producci├│n	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3211	276	6	\N	M├⌐todos Cuantitativos para Administraci├│n	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3212	276	6	\N	Fundamentos de Mercadotecnia	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3213	276	6	\N	Econom├¡a Empresarial	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3214	276	6	\N	Matem├íticas Financieras	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3215	276	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3216	276	7	\N	Derecho Fiscal	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3217	276	7	\N	Mezcla de Mercadotecnia	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3218	276	7	\N	Macroeconom├¡a	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3219	276	7	\N	Administraci├│n Financiera	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3220	276	7	\N	Desarrollo Sustentable	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3221	276	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3222	276	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3223	276	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3224	276	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3225	276	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3226	276	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3227	277	5	\N	Funci├│n Administrativa II	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3228	277	5	\N	Estad├¡stica II	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3229	277	5	\N	Derecho Empresarial	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3230	277	5	\N	Comportamiento Organizacional	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3231	277	5	\N	Din├ímica Social	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3232	277	5	\N	Contabilidad Gerencial	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3233	277	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3234	277	6	\N	Producci├│n	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3235	277	6	\N	M├⌐todos Cuantitativos para Administraci├│n	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3236	277	6	\N	Fundamentos de Mercadotecnia	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3237	277	6	\N	Econom├¡a Empresarial	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3238	277	6	\N	Matem├íticas Financieras	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3239	277	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3240	277	7	\N	Derecho Fiscal	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3241	277	7	\N	Mezcla de Mercadotecnia	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3242	277	7	\N	Macroeconom├¡a	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3243	277	7	\N	Administraci├│n Financiera	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3244	277	7	\N	Desarrollo Sustentable	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3245	277	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3246	277	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3247	277	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3248	277	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3249	277	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3250	277	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3251	278	5	\N	Funci├│n Administrativa II	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3252	278	5	\N	Estad├¡stica II	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3253	278	5	\N	Derecho Empresarial	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3254	278	5	\N	Comportamiento Organizacional	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3255	278	5	\N	Din├ímica Social	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3256	278	5	\N	Contabilidad Gerencial	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3257	278	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3258	278	6	\N	Producci├│n	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3259	278	6	\N	M├⌐todos Cuantitativos para Administraci├│n	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3260	278	6	\N	Fundamentos de Mercadotecnia	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3261	278	6	\N	Econom├¡a Empresarial	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3262	278	6	\N	Matem├íticas Financieras	52.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3263	278	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3264	278	7	\N	Derecho Fiscal	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3265	278	7	\N	Mezcla de Mercadotecnia	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3266	278	7	\N	Macroeconom├¡a	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3267	278	7	\N	Administraci├│n Financiera	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3268	278	7	\N	Desarrollo Sustentable	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3269	278	7	\N	Matem├íticas Financieras	76.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3270	278	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3271	278	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3272	278	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3273	278	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3274	278	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3275	278	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3276	279	5	\N	Funci├│n Administrativa II	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3277	279	5	\N	Estad├¡stica II	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3278	279	5	\N	Derecho Empresarial	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3279	279	5	\N	Comportamiento Organizacional	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3280	279	5	\N	Din├ímica Social	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3281	279	5	\N	Contabilidad Gerencial	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3282	279	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3283	279	6	\N	Producci├│n	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3284	279	6	\N	M├⌐todos Cuantitativos para Administraci├│n	50.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3285	279	6	\N	Fundamentos de Mercadotecnia	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3286	279	6	\N	Econom├¡a Empresarial	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3287	279	6	\N	Matem├íticas Financieras	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3288	279	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3289	279	7	\N	Derecho Fiscal	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3290	279	7	\N	Mezcla de Mercadotecnia	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3291	279	7	\N	Macroeconom├¡a	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3292	279	7	\N	Administraci├│n Financiera	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3293	279	7	\N	Desarrollo Sustentable	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3294	279	7	\N	M├⌐todos Cuantitativos para Administraci├│n	77.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3295	279	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3296	279	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3297	279	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3298	279	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3299	279	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3300	279	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3301	280	5	\N	Funci├│n Administrativa II	66.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3302	280	5	\N	Estad├¡stica II	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3303	280	5	\N	Derecho Empresarial	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3304	280	5	\N	Comportamiento Organizacional	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3305	280	5	\N	Din├ímica Social	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3306	280	5	\N	Contabilidad Gerencial	64.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3307	280	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3308	280	6	\N	Producci├│n	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3309	280	6	\N	M├⌐todos Cuantitativos para Administraci├│n	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3310	280	6	\N	Fundamentos de Mercadotecnia	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3311	280	6	\N	Econom├¡a Empresarial	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3312	280	6	\N	Matem├íticas Financieras	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3313	280	6	\N	Funci├│n Administrativa II	74.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3314	280	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3315	280	7	\N	Derecho Fiscal	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3316	280	7	\N	Mezcla de Mercadotecnia	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3317	280	7	\N	Macroeconom├¡a	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3318	280	7	\N	Administraci├│n Financiera	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3319	280	7	\N	Desarrollo Sustentable	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3320	280	7	\N	Contabilidad Gerencial	72.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3321	280	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3322	280	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3323	280	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3324	280	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3325	280	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3326	280	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3327	281	5	\N	Funci├│n Administrativa II	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3328	281	5	\N	Estad├¡stica II	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3329	281	5	\N	Derecho Empresarial	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3330	281	5	\N	Comportamiento Organizacional	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3331	281	5	\N	Din├ímica Social	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3332	281	5	\N	Contabilidad Gerencial	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3333	281	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3334	281	6	\N	Producci├│n	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3335	281	6	\N	M├⌐todos Cuantitativos para Administraci├│n	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3336	281	6	\N	Fundamentos de Mercadotecnia	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3337	281	6	\N	Econom├¡a Empresarial	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3338	281	6	\N	Matem├íticas Financieras	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3339	281	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	67.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3340	281	7	\N	Derecho Fiscal	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3341	281	7	\N	Mezcla de Mercadotecnia	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3342	281	7	\N	Macroeconom├¡a	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3343	281	7	\N	Administraci├│n Financiera	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3344	281	7	\N	Desarrollo Sustentable	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3345	281	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3346	281	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3347	281	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3348	281	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3349	281	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3350	281	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3351	281	8	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3352	282	5	\N	Funci├│n Administrativa II	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3353	282	5	\N	Estad├¡stica II	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3354	282	5	\N	Derecho Empresarial	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3355	282	5	\N	Comportamiento Organizacional	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3356	282	5	\N	Din├ímica Social	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3357	282	5	\N	Contabilidad Gerencial	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3358	282	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3359	282	6	\N	Producci├│n	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3360	282	6	\N	M├⌐todos Cuantitativos para Administraci├│n	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3361	282	6	\N	Fundamentos de Mercadotecnia	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3362	282	6	\N	Econom├¡a Empresarial	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3363	282	6	\N	Matem├íticas Financieras	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3364	282	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3365	282	7	\N	Derecho Fiscal	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3366	282	7	\N	Mezcla de Mercadotecnia	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3367	282	7	\N	Macroeconom├¡a	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3368	282	7	\N	Administraci├│n Financiera	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3369	282	7	\N	Desarrollo Sustentable	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3370	282	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3371	282	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3372	282	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3373	282	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3374	282	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3375	282	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3376	283	5	\N	Funci├│n Administrativa II	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3377	283	5	\N	Estad├¡stica II	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3378	283	5	\N	Derecho Empresarial	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3379	283	5	\N	Comportamiento Organizacional	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3380	283	5	\N	Din├ímica Social	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3381	283	5	\N	Contabilidad Gerencial	42.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3382	283	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3383	283	6	\N	Producci├│n	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3384	283	6	\N	M├⌐todos Cuantitativos para Administraci├│n	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3385	283	6	\N	Fundamentos de Mercadotecnia	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3386	283	6	\N	Econom├¡a Empresarial	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3387	283	6	\N	Matem├íticas Financieras	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3388	283	6	\N	Contabilidad Gerencial	91.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3389	283	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3390	283	7	\N	Derecho Fiscal	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3391	283	7	\N	Mezcla de Mercadotecnia	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3392	283	7	\N	Macroeconom├¡a	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3393	283	7	\N	Administraci├│n Financiera	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3394	283	7	\N	Desarrollo Sustentable	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3395	283	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3396	283	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3397	283	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3398	283	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3399	283	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3400	283	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3401	284	5	\N	Funci├│n Administrativa II	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3402	284	5	\N	Estad├¡stica II	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3403	284	5	\N	Derecho Empresarial	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3404	284	5	\N	Comportamiento Organizacional	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3405	284	5	\N	Din├ímica Social	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3406	284	5	\N	Contabilidad Gerencial	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3407	284	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3408	284	6	\N	Producci├│n	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3409	284	6	\N	M├⌐todos Cuantitativos para Administraci├│n	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3410	284	6	\N	Fundamentos de Mercadotecnia	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3411	284	6	\N	Econom├¡a Empresarial	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3412	284	6	\N	Matem├íticas Financieras	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3413	284	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3414	284	7	\N	Derecho Fiscal	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3415	284	7	\N	Mezcla de Mercadotecnia	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3416	284	7	\N	Macroeconom├¡a	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3417	284	7	\N	Administraci├│n Financiera	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3418	284	7	\N	Desarrollo Sustentable	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3419	284	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3420	284	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3421	284	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3422	284	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3423	284	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3424	284	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3425	285	5	\N	Funci├│n Administrativa II	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3426	285	5	\N	Estad├¡stica II	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3427	285	5	\N	Derecho Empresarial	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3428	285	5	\N	Comportamiento Organizacional	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3429	285	5	\N	Din├ímica Social	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3430	285	5	\N	Contabilidad Gerencial	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3431	285	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3432	285	6	\N	Producci├│n	50.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3433	285	6	\N	M├⌐todos Cuantitativos para Administraci├│n	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3434	285	6	\N	Fundamentos de Mercadotecnia	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3435	285	6	\N	Econom├¡a Empresarial	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3436	285	6	\N	Matem├íticas Financieras	61.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3437	285	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3438	285	7	\N	Derecho Fiscal	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3439	285	7	\N	Mezcla de Mercadotecnia	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3440	285	7	\N	Macroeconom├¡a	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3441	285	7	\N	Administraci├│n Financiera	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3442	285	7	\N	Desarrollo Sustentable	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3443	285	7	\N	Producci├│n	79.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3444	285	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3445	285	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3446	285	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3447	285	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3448	285	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3449	285	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3450	285	8	\N	Matem├íticas Financieras	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3451	286	5	\N	Funci├│n Administrativa II	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3452	286	5	\N	Estad├¡stica II	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3453	286	5	\N	Derecho Empresarial	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3454	286	5	\N	Comportamiento Organizacional	65.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3455	286	5	\N	Din├ímica Social	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3456	286	5	\N	Contabilidad Gerencial	64.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3457	286	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3458	286	6	\N	Producci├│n	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3459	286	6	\N	M├⌐todos Cuantitativos para Administraci├│n	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3460	286	6	\N	Fundamentos de Mercadotecnia	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3461	286	6	\N	Econom├¡a Empresarial	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3462	286	6	\N	Matem├íticas Financieras	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3463	286	6	\N	Comportamiento Organizacional	89.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3464	286	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3465	286	7	\N	Derecho Fiscal	63.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3466	286	7	\N	Mezcla de Mercadotecnia	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3467	286	7	\N	Macroeconom├¡a	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3468	286	7	\N	Administraci├│n Financiera	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3469	286	7	\N	Desarrollo Sustentable	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3470	286	7	\N	Contabilidad Gerencial	78.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3471	286	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3472	286	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3473	286	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3474	286	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3475	286	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3476	286	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3477	286	8	\N	Derecho Fiscal	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3478	287	5	\N	Funci├│n Administrativa II	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3479	287	5	\N	Estad├¡stica II	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3480	287	5	\N	Derecho Empresarial	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3481	287	5	\N	Comportamiento Organizacional	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3482	287	5	\N	Din├ímica Social	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3483	287	5	\N	Contabilidad Gerencial	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3484	287	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3485	287	6	\N	Producci├│n	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3486	287	6	\N	M├⌐todos Cuantitativos para Administraci├│n	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3487	287	6	\N	Fundamentos de Mercadotecnia	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3488	287	6	\N	Econom├¡a Empresarial	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3489	287	6	\N	Matem├íticas Financieras	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3490	287	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3491	287	7	\N	Derecho Fiscal	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3492	287	7	\N	Mezcla de Mercadotecnia	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3493	287	7	\N	Macroeconom├¡a	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3494	287	7	\N	Administraci├│n Financiera	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3495	287	7	\N	Desarrollo Sustentable	44.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3496	287	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3497	287	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3498	287	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3499	287	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3500	287	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3501	287	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3502	287	8	\N	Desarrollo Sustentable	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3503	288	5	\N	Funci├│n Administrativa II	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3504	288	5	\N	Estad├¡stica II	49.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3505	288	5	\N	Derecho Empresarial	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3506	288	5	\N	Comportamiento Organizacional	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3507	288	5	\N	Din├ímica Social	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3508	288	5	\N	Contabilidad Gerencial	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3509	288	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3510	288	6	\N	Producci├│n	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3511	288	6	\N	M├⌐todos Cuantitativos para Administraci├│n	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3512	288	6	\N	Fundamentos de Mercadotecnia	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3513	288	6	\N	Econom├¡a Empresarial	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3514	288	6	\N	Matem├íticas Financieras	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3515	288	6	\N	Estad├¡stica II	90.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3516	288	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3517	288	7	\N	Derecho Fiscal	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3518	288	7	\N	Mezcla de Mercadotecnia	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3519	288	7	\N	Macroeconom├¡a	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3520	288	7	\N	Administraci├│n Financiera	65.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3521	288	7	\N	Desarrollo Sustentable	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3522	288	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3523	288	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3524	288	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3525	288	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3526	288	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3527	288	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3528	288	8	\N	Administraci├│n Financiera	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3529	289	5	\N	Funci├│n Administrativa II	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3530	289	5	\N	Estad├¡stica II	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3531	289	5	\N	Derecho Empresarial	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3532	289	5	\N	Comportamiento Organizacional	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3533	289	5	\N	Din├ímica Social	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3534	289	5	\N	Contabilidad Gerencial	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3535	289	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3536	289	6	\N	Producci├│n	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3537	289	6	\N	M├⌐todos Cuantitativos para Administraci├│n	66.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3538	289	6	\N	Fundamentos de Mercadotecnia	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3539	289	6	\N	Econom├¡a Empresarial	52.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3540	289	6	\N	Matem├íticas Financieras	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3541	289	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3542	289	7	\N	Derecho Fiscal	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3543	289	7	\N	Mezcla de Mercadotecnia	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3544	289	7	\N	Macroeconom├¡a	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3545	289	7	\N	Administraci├│n Financiera	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3546	289	7	\N	Desarrollo Sustentable	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3926	307	7	\N	Comercio Electr├│nico	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3547	289	7	\N	M├⌐todos Cuantitativos para Administraci├│n	83.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3548	289	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3549	289	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3550	289	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3551	289	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3552	289	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3553	289	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3554	289	8	\N	Econom├¡a Empresarial	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3555	290	5	\N	Funci├│n Administrativa II	53.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3556	290	5	\N	Estad├¡stica II	58.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3557	290	5	\N	Derecho Empresarial	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3558	290	5	\N	Comportamiento Organizacional	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3559	290	5	\N	Din├ímica Social	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3560	290	5	\N	Contabilidad Gerencial	52.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3561	290	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3562	290	6	\N	Producci├│n	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3563	290	6	\N	M├⌐todos Cuantitativos para Administraci├│n	64.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3564	290	6	\N	Fundamentos de Mercadotecnia	67.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3565	290	6	\N	Econom├¡a Empresarial	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3566	290	6	\N	Matem├íticas Financieras	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3567	290	6	\N	Funci├│n Administrativa II	55.00	REPROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3568	290	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	50.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3569	290	7	\N	Derecho Fiscal	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3570	290	7	\N	Mezcla de Mercadotecnia	49.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3571	290	7	\N	Macroeconom├¡a	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3572	290	7	\N	Administraci├│n Financiera	46.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3573	290	7	\N	Desarrollo Sustentable	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3574	290	7	\N	M├⌐todos Cuantitativos para Administraci├│n	78.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3575	290	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3576	290	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3577	290	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3578	290	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3579	290	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3580	290	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3581	290	8	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3582	291	5	\N	Funci├│n Administrativa II	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3583	291	5	\N	Estad├¡stica II	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3584	291	5	\N	Derecho Empresarial	63.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3585	291	5	\N	Comportamiento Organizacional	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3586	291	5	\N	Din├ímica Social	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3587	291	5	\N	Contabilidad Gerencial	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 3	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3588	291	6	\N	Gesti├│n Estrat├⌐gica del Capital Humano	62.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3589	291	6	\N	Producci├│n	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3590	291	6	\N	M├⌐todos Cuantitativos para Administraci├│n	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3591	291	6	\N	Fundamentos de Mercadotecnia	45.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3592	291	6	\N	Econom├¡a Empresarial	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3593	291	6	\N	Matem├íticas Financieras	50.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3594	291	6	\N	Derecho Empresarial	78.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 4	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3595	291	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano II	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3596	291	7	\N	Derecho Fiscal	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3597	291	7	\N	Mezcla de Mercadotecnia	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3598	291	7	\N	Macroeconom├¡a	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3599	291	7	\N	Administraci├│n Financiera	58.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3600	291	7	\N	Desarrollo Sustentable	44.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3601	291	7	\N	Gesti├│n Estrat├⌐gica del Capital Humano	56.00	REPROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3602	291	8	\N	Gesti├│n de la Producci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3603	291	8	\N	Procesos Estructurales	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3604	291	8	\N	Taller de Investigaci├│n	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3605	291	8	\N	Sistemas de Informaci├│n de Mercadotecnia	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3606	291	8	\N	Innovaci├│n y Emprendedurismo	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3607	291	8	\N	Administraci├│n Financiera II	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3608	291	8	\N	Administraci├│n Financiera	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3609	292	5	\N	Finanzas en las Organizaciones	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3610	292	5	\N	Estad├¡stica Inferencial II	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3611	292	5	\N	Ingenier├¡a de Procesos	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3612	292	5	\N	Gesti├│n del Capital Humano	45.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3613	292	5	\N	Taller de Investigaci├│n I	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3614	292	5	\N	Mercadotecnia	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3615	292	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3616	292	6	\N	El Emprendedor y la Innovaci├│n	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3617	292	6	\N	Gesti├│n de la Producci├│n I	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3618	292	6	\N	Dise├▒o Organizacional	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3619	292	6	\N	Taller de Investigaci├│n II	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3620	292	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3621	292	6	\N	Gesti├│n del Capital Humano	73.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3622	292	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3623	292	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3624	292	7	\N	Gesti├│n de la Producci├│n II	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3625	292	7	\N	Gesti├│n Estrat├⌐gica	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3626	292	7	\N	Desarrollo Sustentable	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3627	292	7	\N	Comercio Electr├│nico	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3628	292	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3629	293	5	\N	Finanzas en las Organizaciones	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3630	293	5	\N	Estad├¡stica Inferencial II	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3631	293	5	\N	Ingenier├¡a de Procesos	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3632	293	5	\N	Gesti├│n del Capital Humano	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3633	293	5	\N	Taller de Investigaci├│n I	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3634	293	5	\N	Mercadotecnia	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3635	293	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3636	293	6	\N	El Emprendedor y la Innovaci├│n	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3637	293	6	\N	Gesti├│n de la Producci├│n I	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3638	293	6	\N	Dise├▒o Organizacional	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3639	293	6	\N	Taller de Investigaci├│n II	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3640	293	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3641	293	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3642	293	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3643	293	7	\N	Gesti├│n de la Producci├│n II	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3644	293	7	\N	Gesti├│n Estrat├⌐gica	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3645	293	7	\N	Desarrollo Sustentable	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3646	293	7	\N	Comercio Electr├│nico	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3647	293	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3648	294	5	\N	Finanzas en las Organizaciones	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3649	294	5	\N	Estad├¡stica Inferencial II	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3650	294	5	\N	Ingenier├¡a de Procesos	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3651	294	5	\N	Gesti├│n del Capital Humano	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3652	294	5	\N	Taller de Investigaci├│n I	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3653	294	5	\N	Mercadotecnia	68.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3654	294	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3655	294	6	\N	El Emprendedor y la Innovaci├│n	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3656	294	6	\N	Gesti├│n de la Producci├│n I	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3657	294	6	\N	Dise├▒o Organizacional	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3658	294	6	\N	Taller de Investigaci├│n II	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3659	294	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3660	294	6	\N	Mercadotecnia	82.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3661	294	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3662	294	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3663	294	7	\N	Gesti├│n de la Producci├│n II	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3664	294	7	\N	Gesti├│n Estrat├⌐gica	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3665	294	7	\N	Desarrollo Sustentable	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3666	294	7	\N	Comercio Electr├│nico	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3667	294	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3668	295	5	\N	Finanzas en las Organizaciones	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3669	295	5	\N	Estad├¡stica Inferencial II	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3670	295	5	\N	Ingenier├¡a de Procesos	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3671	295	5	\N	Gesti├│n del Capital Humano	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3672	295	5	\N	Taller de Investigaci├│n I	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3673	295	5	\N	Mercadotecnia	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3674	295	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3675	295	6	\N	El Emprendedor y la Innovaci├│n	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3676	295	6	\N	Gesti├│n de la Producci├│n I	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3677	295	6	\N	Dise├▒o Organizacional	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3678	295	6	\N	Taller de Investigaci├│n II	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3679	295	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3680	295	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3681	295	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3682	295	7	\N	Gesti├│n de la Producci├│n II	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3683	295	7	\N	Gesti├│n Estrat├⌐gica	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3684	295	7	\N	Desarrollo Sustentable	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3685	295	7	\N	Comercio Electr├│nico	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3686	295	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3687	296	5	\N	Finanzas en las Organizaciones	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3688	296	5	\N	Estad├¡stica Inferencial II	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3689	296	5	\N	Ingenier├¡a de Procesos	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3690	296	5	\N	Gesti├│n del Capital Humano	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3691	296	5	\N	Taller de Investigaci├│n I	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3692	296	5	\N	Mercadotecnia	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3693	296	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3694	296	6	\N	El Emprendedor y la Innovaci├│n	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3695	296	6	\N	Gesti├│n de la Producci├│n I	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3696	296	6	\N	Dise├▒o Organizacional	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3697	296	6	\N	Taller de Investigaci├│n II	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3698	296	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3699	296	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3700	296	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3701	296	7	\N	Gesti├│n de la Producci├│n II	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3702	296	7	\N	Gesti├│n Estrat├⌐gica	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3703	296	7	\N	Desarrollo Sustentable	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3704	296	7	\N	Comercio Electr├│nico	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3705	296	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3706	297	5	\N	Finanzas en las Organizaciones	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3707	297	5	\N	Estad├¡stica Inferencial II	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3708	297	5	\N	Ingenier├¡a de Procesos	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3709	297	5	\N	Gesti├│n del Capital Humano	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3710	297	5	\N	Taller de Investigaci├│n I	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3711	297	5	\N	Mercadotecnia	58.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3712	297	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3713	297	6	\N	El Emprendedor y la Innovaci├│n	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3714	297	6	\N	Gesti├│n de la Producci├│n I	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3715	297	6	\N	Dise├▒o Organizacional	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3716	297	6	\N	Taller de Investigaci├│n II	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3717	297	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3718	297	6	\N	Mercadotecnia	91.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3719	297	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3720	297	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3721	297	7	\N	Gesti├│n de la Producci├│n II	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3722	297	7	\N	Gesti├│n Estrat├⌐gica	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3723	297	7	\N	Desarrollo Sustentable	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3724	297	7	\N	Comercio Electr├│nico	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3725	297	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3726	298	5	\N	Finanzas en las Organizaciones	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3727	298	5	\N	Estad├¡stica Inferencial II	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3728	298	5	\N	Ingenier├¡a de Procesos	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3729	298	5	\N	Gesti├│n del Capital Humano	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3730	298	5	\N	Taller de Investigaci├│n I	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3731	298	5	\N	Mercadotecnia	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3732	298	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3733	298	6	\N	El Emprendedor y la Innovaci├│n	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3734	298	6	\N	Gesti├│n de la Producci├│n I	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3735	298	6	\N	Dise├▒o Organizacional	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3736	298	6	\N	Taller de Investigaci├│n II	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3737	298	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3738	298	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3739	298	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3740	298	7	\N	Gesti├│n de la Producci├│n II	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3741	298	7	\N	Gesti├│n Estrat├⌐gica	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3742	298	7	\N	Desarrollo Sustentable	57.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3743	298	7	\N	Comercio Electr├│nico	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3744	298	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3745	298	8	\N	Desarrollo Sustentable	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3746	299	5	\N	Finanzas en las Organizaciones	52.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3747	299	5	\N	Estad├¡stica Inferencial II	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3748	299	5	\N	Ingenier├¡a de Procesos	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3749	299	5	\N	Gesti├│n del Capital Humano	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3750	299	5	\N	Taller de Investigaci├│n I	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3751	299	5	\N	Mercadotecnia	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3752	299	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3753	299	6	\N	El Emprendedor y la Innovaci├│n	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3754	299	6	\N	Gesti├│n de la Producci├│n I	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3755	299	6	\N	Dise├▒o Organizacional	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3756	299	6	\N	Taller de Investigaci├│n II	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3757	299	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3758	299	6	\N	Finanzas en las Organizaciones	91.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3759	299	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3760	299	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3761	299	7	\N	Gesti├│n de la Producci├│n II	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3762	299	7	\N	Gesti├│n Estrat├⌐gica	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3763	299	7	\N	Desarrollo Sustentable	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3764	299	7	\N	Comercio Electr├│nico	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3765	299	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3766	300	5	\N	Finanzas en las Organizaciones	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3767	300	5	\N	Estad├¡stica Inferencial II	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3768	300	5	\N	Ingenier├¡a de Procesos	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3769	300	5	\N	Gesti├│n del Capital Humano	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3770	300	5	\N	Taller de Investigaci├│n I	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3771	300	5	\N	Mercadotecnia	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3772	300	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3773	300	6	\N	El Emprendedor y la Innovaci├│n	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3774	300	6	\N	Gesti├│n de la Producci├│n I	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3775	300	6	\N	Dise├▒o Organizacional	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3776	300	6	\N	Taller de Investigaci├│n II	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3777	300	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3778	300	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3779	300	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3780	300	7	\N	Gesti├│n de la Producci├│n II	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3781	300	7	\N	Gesti├│n Estrat├⌐gica	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3782	300	7	\N	Desarrollo Sustentable	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3783	300	7	\N	Comercio Electr├│nico	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3784	300	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3785	301	5	\N	Finanzas en las Organizaciones	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3786	301	5	\N	Estad├¡stica Inferencial II	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3787	301	5	\N	Ingenier├¡a de Procesos	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3788	301	5	\N	Gesti├│n del Capital Humano	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3789	301	5	\N	Taller de Investigaci├│n I	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3790	301	5	\N	Mercadotecnia	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3791	301	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3792	301	6	\N	El Emprendedor y la Innovaci├│n	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3793	301	6	\N	Gesti├│n de la Producci├│n I	44.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3794	301	6	\N	Dise├▒o Organizacional	80.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3795	301	6	\N	Taller de Investigaci├│n II	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3796	301	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3797	301	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3798	301	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3799	301	7	\N	Gesti├│n de la Producci├│n II	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3800	301	7	\N	Gesti├│n Estrat├⌐gica	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3801	301	7	\N	Desarrollo Sustentable	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3802	301	7	\N	Comercio Electr├│nico	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3803	301	7	\N	Gesti├│n de la Producci├│n I	89.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3804	301	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3805	302	5	\N	Finanzas en las Organizaciones	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3806	302	5	\N	Estad├¡stica Inferencial II	66.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3807	302	5	\N	Ingenier├¡a de Procesos	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3808	302	5	\N	Gesti├│n del Capital Humano	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3809	302	5	\N	Taller de Investigaci├│n I	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3810	302	5	\N	Mercadotecnia	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3811	302	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3812	302	6	\N	El Emprendedor y la Innovaci├│n	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3813	302	6	\N	Gesti├│n de la Producci├│n I	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3814	302	6	\N	Dise├▒o Organizacional	68.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3815	302	6	\N	Taller de Investigaci├│n II	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3816	302	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3817	302	6	\N	Estad├¡stica Inferencial II	91.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3818	302	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3819	302	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3820	302	7	\N	Gesti├│n de la Producci├│n II	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3821	302	7	\N	Gesti├│n Estrat├⌐gica	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3822	302	7	\N	Desarrollo Sustentable	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3823	302	7	\N	Comercio Electr├│nico	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3824	302	7	\N	Dise├▒o Organizacional	82.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3825	302	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3826	303	5	\N	Finanzas en las Organizaciones	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3827	303	5	\N	Estad├¡stica Inferencial II	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3828	303	5	\N	Ingenier├¡a de Procesos	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3829	303	5	\N	Gesti├│n del Capital Humano	55.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3830	303	5	\N	Taller de Investigaci├│n I	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3831	303	5	\N	Mercadotecnia	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3832	303	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3833	303	6	\N	El Emprendedor y la Innovaci├│n	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3834	303	6	\N	Gesti├│n de la Producci├│n I	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3835	303	6	\N	Dise├▒o Organizacional	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3836	303	6	\N	Taller de Investigaci├│n II	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3837	303	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	56.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3838	303	6	\N	Gesti├│n del Capital Humano	83.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3839	303	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3840	303	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3841	303	7	\N	Gesti├│n de la Producci├│n II	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3842	303	7	\N	Gesti├│n Estrat├⌐gica	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3843	303	7	\N	Desarrollo Sustentable	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3844	303	7	\N	Comercio Electr├│nico	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3845	303	7	\N	Sistemas de Informaci├│n de la Mercadotecnia	78.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3846	303	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3847	304	5	\N	Finanzas en las Organizaciones	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3848	304	5	\N	Estad├¡stica Inferencial II	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3849	304	5	\N	Ingenier├¡a de Procesos	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3850	304	5	\N	Gesti├│n del Capital Humano	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3851	304	5	\N	Taller de Investigaci├│n I	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3852	304	5	\N	Mercadotecnia	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3853	304	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3854	304	6	\N	El Emprendedor y la Innovaci├│n	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3855	304	6	\N	Gesti├│n de la Producci├│n I	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3856	304	6	\N	Dise├▒o Organizacional	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3857	304	6	\N	Taller de Investigaci├│n II	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3858	304	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3859	304	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3860	304	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3861	304	7	\N	Gesti├│n de la Producci├│n II	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3862	304	7	\N	Gesti├│n Estrat├⌐gica	94.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3863	304	7	\N	Desarrollo Sustentable	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3864	304	7	\N	Comercio Electr├│nico	81.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3865	304	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3866	305	5	\N	Finanzas en las Organizaciones	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3867	305	5	\N	Estad├¡stica Inferencial II	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3868	305	5	\N	Ingenier├¡a de Procesos	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3869	305	5	\N	Gesti├│n del Capital Humano	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3870	305	5	\N	Taller de Investigaci├│n I	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3871	305	5	\N	Mercadotecnia	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3872	305	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3873	305	6	\N	El Emprendedor y la Innovaci├│n	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3874	305	6	\N	Gesti├│n de la Producci├│n I	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3875	305	6	\N	Dise├▒o Organizacional	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3876	305	6	\N	Taller de Investigaci├│n II	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3877	305	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3878	305	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	68.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3879	305	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3880	305	7	\N	Gesti├│n de la Producci├│n II	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3881	305	7	\N	Gesti├│n Estrat├⌐gica	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3882	305	7	\N	Desarrollo Sustentable	43.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3883	305	7	\N	Comercio Electr├│nico	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3884	305	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3885	305	8	\N	Calidad Aplicada a la Gesti├│n Empresarial	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3886	306	5	\N	Finanzas en las Organizaciones	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3887	306	5	\N	Estad├¡stica Inferencial II	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3888	306	5	\N	Ingenier├¡a de Procesos	55.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3889	306	5	\N	Gesti├│n del Capital Humano	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3890	306	5	\N	Taller de Investigaci├│n I	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3891	306	5	\N	Mercadotecnia	71.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3892	306	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	42.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3893	306	6	\N	El Emprendedor y la Innovaci├│n	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3894	306	6	\N	Gesti├│n de la Producci├│n I	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3895	306	6	\N	Dise├▒o Organizacional	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3896	306	6	\N	Taller de Investigaci├│n II	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3897	306	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3898	306	6	\N	Ingenier├¡a de Procesos	79.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3899	306	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3900	306	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	43.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3901	306	7	\N	Gesti├│n de la Producci├│n II	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3902	306	7	\N	Gesti├│n Estrat├⌐gica	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3903	306	7	\N	Desarrollo Sustentable	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3904	306	7	\N	Comercio Electr├│nico	79.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3905	306	7	\N	Administraci├│n de la Salud y Seguridad Ocupacional	85.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3906	306	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3907	306	8	\N	Formulaci├│n y Evaluaci├│n de Proyectos	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3908	307	5	\N	Finanzas en las Organizaciones	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3909	307	5	\N	Estad├¡stica Inferencial II	55.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3910	307	5	\N	Ingenier├¡a de Procesos	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3911	307	5	\N	Gesti├│n del Capital Humano	60.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3912	307	5	\N	Taller de Investigaci├│n I	59.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3913	307	5	\N	Mercadotecnia	91.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3914	307	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3915	307	6	\N	El Emprendedor y la Innovaci├│n	59.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3916	307	6	\N	Gesti├│n de la Producci├│n I	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3917	307	6	\N	Dise├▒o Organizacional	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3918	307	6	\N	Taller de Investigaci├│n II	68.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3919	307	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3920	307	6	\N	Estad├¡stica Inferencial II	75.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3921	307	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	89.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3922	307	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3923	307	7	\N	Gesti├│n de la Producci├│n II	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3924	307	7	\N	Gesti├│n Estrat├⌐gica	77.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3925	307	7	\N	Desarrollo Sustentable	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3927	307	7	\N	El Emprendedor y la Innovaci├│n	71.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3928	307	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3929	307	8	\N	Taller de Investigaci├│n II	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3930	308	5	\N	Finanzas en las Organizaciones	83.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3931	308	5	\N	Estad├¡stica Inferencial II	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3932	308	5	\N	Ingenier├¡a de Procesos	48.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3933	308	5	\N	Gesti├│n del Capital Humano	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3934	308	5	\N	Taller de Investigaci├│n I	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3935	308	5	\N	Mercadotecnia	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3936	308	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3937	308	6	\N	El Emprendedor y la Innovaci├│n	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3938	308	6	\N	Gesti├│n de la Producci├│n I	45.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3939	308	6	\N	Dise├▒o Organizacional	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3940	308	6	\N	Taller de Investigaci├│n II	75.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3941	308	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	98.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3942	308	6	\N	Ingenier├¡a de Procesos	82.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3943	308	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	74.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3944	308	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	57.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3945	308	7	\N	Gesti├│n de la Producci├│n II	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3946	308	7	\N	Gesti├│n Estrat├⌐gica	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3947	308	7	\N	Desarrollo Sustentable	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3948	308	7	\N	Comercio Electr├│nico	61.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3949	308	7	\N	Gesti├│n de la Producci├│n I	74.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3950	308	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3951	308	8	\N	Formulaci├│n y Evaluaci├│n de Proyectos	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3952	309	5	\N	Finanzas en las Organizaciones	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3953	309	5	\N	Estad├¡stica Inferencial II	73.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3954	309	5	\N	Ingenier├¡a de Procesos	58.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3955	309	5	\N	Gesti├│n del Capital Humano	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3956	309	5	\N	Taller de Investigaci├│n I	96.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3957	309	5	\N	Mercadotecnia	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3958	309	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	45.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3959	309	6	\N	El Emprendedor y la Innovaci├│n	61.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3960	309	6	\N	Gesti├│n de la Producci├│n I	63.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3961	309	6	\N	Dise├▒o Organizacional	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3962	309	6	\N	Taller de Investigaci├│n II	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3963	309	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3964	309	6	\N	Ingenier├¡a de Procesos	76.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3965	309	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	72.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3966	309	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	100.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3967	309	7	\N	Gesti├│n de la Producci├│n II	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3968	309	7	\N	Gesti├│n Estrat├⌐gica	45.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3969	309	7	\N	Desarrollo Sustentable	50.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3970	309	7	\N	Comercio Electr├│nico	87.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3971	309	7	\N	Administraci├│n de la Salud y Seguridad Ocupacional	60.00	REPROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3972	309	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3973	309	8	\N	Gesti├│n Estrat├⌐gica	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3974	310	5	\N	Finanzas en las Organizaciones	61.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3975	310	5	\N	Estad├¡stica Inferencial II	43.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3976	310	5	\N	Ingenier├¡a de Procesos	49.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3977	310	5	\N	Gesti├│n del Capital Humano	65.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3978	310	5	\N	Taller de Investigaci├│n I	52.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3979	310	5	\N	Mercadotecnia	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3980	310	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	84.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3981	310	6	\N	El Emprendedor y la Innovaci├│n	95.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3982	310	6	\N	Gesti├│n de la Producci├│n I	85.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3983	310	6	\N	Dise├▒o Organizacional	88.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3984	310	6	\N	Taller de Investigaci├│n II	76.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3985	310	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3986	310	6	\N	Finanzas en las Organizaciones	83.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3987	310	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	67.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3988	310	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	93.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3989	310	7	\N	Gesti├│n de la Producci├│n II	47.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3990	310	7	\N	Gesti├│n Estrat├⌐gica	49.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3991	310	7	\N	Desarrollo Sustentable	43.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3992	310	7	\N	Comercio Electr├│nico	92.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3993	310	7	\N	Estad├¡stica Inferencial II	51.00	REPROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3994	310	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3995	310	8	\N	Calidad Aplicada a la Gesti├│n Empresarial	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3996	311	5	\N	Finanzas en las Organizaciones	97.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3997	311	5	\N	Estad├¡stica Inferencial II	82.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3998	311	5	\N	Ingenier├¡a de Procesos	48.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
3999	311	5	\N	Gesti├│n del Capital Humano	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4000	311	5	\N	Taller de Investigaci├│n I	78.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4001	311	5	\N	Mercadotecnia	99.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 5	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4002	311	6	\N	Administraci├│n de la Salud y Seguridad Ocupacional	52.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4003	311	6	\N	El Emprendedor y la Innovaci├│n	86.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4004	311	6	\N	Gesti├│n de la Producci├│n I	55.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4005	311	6	\N	Dise├▒o Organizacional	44.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4006	311	6	\N	Taller de Investigaci├│n II	52.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4007	311	6	\N	Sistemas de Informaci├│n de la Mercadotecnia	48.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4008	311	6	\N	Ingenier├¡a de Procesos	80.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 6	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4009	311	7	\N	Calidad Aplicada a la Gesti├│n Empresarial	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4010	311	7	\N	Formulaci├│n y Evaluaci├│n de Proyectos	59.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4011	311	7	\N	Gesti├│n de la Producci├│n II	70.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4012	311	7	\N	Gesti├│n Estrat├⌐gica	47.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4013	311	7	\N	Desarrollo Sustentable	66.00	REPROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4014	311	7	\N	Comercio Electr├│nico	90.00	APROBADA	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4015	311	7	\N	Administraci├│n de la Salud y Seguridad Ocupacional	82.00	APROBADA	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 7	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4016	311	8	\N	Cadena de Suministros	\N	\N	ORDINARIO	1	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
4017	311	8	\N	Formulaci├│n y Evaluaci├│n de Proyectos	\N	\N	RECURSACION	2	synthetic	\N	\N	Datos ficticios; semestre 8	2026-11-14 07:36:28.193759	2026-11-14 07:36:28.193759
\.


--
-- Name: tutorias_historial_academico_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.tutorias_historial_academico_id_seq', 4017, true);


--
-- Name: tutorias_historial_academico tutorias_historial_academico_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tutorias_historial_academico
    ADD CONSTRAINT tutorias_historial_academico_pkey PRIMARY KEY (id);


--
-- Name: ix_tutorias_historial_alumno_periodo; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_tutorias_historial_alumno_periodo ON public.tutorias_historial_academico USING btree (student_id, period_id);


--
-- Name: ix_tutorias_historial_materia; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_tutorias_historial_materia ON public.tutorias_historial_academico USING btree (student_id, subject_code);


--
-- Name: uq_tutorias_historial_import_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_tutorias_historial_import_key ON public.tutorias_historial_academico USING btree (import_key);


--
-- Name: tutorias_historial_academico tutorias_historial_academico_period_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tutorias_historial_academico
    ADD CONSTRAINT tutorias_historial_academico_period_id_fkey FOREIGN KEY (period_id) REFERENCES public.core_academic_periods(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tutorias_historial_academico tutorias_historial_academico_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tutorias_historial_academico
    ADD CONSTRAINT tutorias_historial_academico_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.core_users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- PostgreSQL database dump complete
--

\unrestrict Bl3U89POpvajhxlq6uqdO5b5Pbbwm1zpxGB0kQtAq2gTRtXPYUvwdR0ZJzpxMlh

