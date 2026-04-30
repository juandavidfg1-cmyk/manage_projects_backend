--
-- PostgreSQL database dump
--

\restrict aUJhVOd1DhOGB7C95rCe58n7NBmccImzsjCQD3NjYgL55orxyzG38fxOSZlYEbp

-- Dumped from database version 16.13
-- Dumped by pg_dump version 16.13

-- Started on 2026-04-30 00:19:08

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
-- TOC entry 218 (class 1259 OID 16457)
-- Name: project_activities; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.project_activities (
    id integer NOT NULL,
    project_id integer NOT NULL,
    name character varying(255) NOT NULL,
    budget_at_completion numeric NOT NULL,
    planned_progress numeric NOT NULL,
    actual_progress numeric NOT NULL,
    actual_cost numeric NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.project_activities OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16456)
-- Name: project_activities_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.project_activities ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.project_activities_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 216 (class 1259 OID 16448)
-- Name: projects; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.projects (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.projects OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 16447)
-- Name: projects_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.projects ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.projects_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 4792 (class 0 OID 16457)
-- Dependencies: 218
-- Data for Name: project_activities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.project_activities (id, project_id, name, budget_at_completion, planned_progress, actual_progress, actual_cost, created_at) FROM stdin;
2	1	Development	20000	50	60	11000	2026-04-28 21:30:33.734562
3	1	Testing	15000	30	20	5000	2026-04-28 21:30:33.734562
4	2	UI Design	8000	100	80	9000	2026-04-28 21:30:33.734562
5	2	Backend Development	25000	60	40	20000	2026-04-28 21:30:33.734562
6	2	Integration	12000	40	20	7000	2026-04-28 21:30:33.734562
7	3	Planning	5000	0	0	0	2026-04-28 21:30:33.734562
8	3	Database Migration	18000	50	0	3000	2026-04-28 21:30:33.734562
9	3	Deployment	10000	20	10	0	2026-04-28 21:30:33.734562
14	3	prueba	10.0	20.0	30.0	40.0	2026-04-28 21:42:09.342575
1	3	prueba update	1110.0	2222.0	33330.0	4440.0	2026-04-28 21:30:33.734562
15	1	sadsad	12.0	12.0	12.0	12.0	2026-04-29 22:32:55.28734
\.


--
-- TOC entry 4790 (class 0 OID 16448)
-- Dependencies: 216
-- Data for Name: projects; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.projects (id, name, description, created_at) FROM stdin;
1	ERP System	Enterprise resource planning implementation	2026-04-28 21:30:14.314708
2	Mobile App	Mobile application development	2026-04-28 21:30:14.314708
3	Cloud Migration	Infrastructure migration to cloud	2026-04-28 21:30:14.314708
\.


--
-- TOC entry 4798 (class 0 OID 0)
-- Dependencies: 217
-- Name: project_activities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.project_activities_id_seq', 18, true);


--
-- TOC entry 4799 (class 0 OID 0)
-- Dependencies: 215
-- Name: projects_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.projects_id_seq', 4, true);


--
-- TOC entry 4644 (class 2606 OID 16464)
-- Name: project_activities project_activities_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_activities
    ADD CONSTRAINT project_activities_pkey PRIMARY KEY (id);


--
-- TOC entry 4642 (class 2606 OID 16455)
-- Name: projects projects_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_pkey PRIMARY KEY (id);


--
-- TOC entry 4645 (class 2606 OID 16465)
-- Name: project_activities project_activities_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_activities
    ADD CONSTRAINT project_activities_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id);


-- Completed on 2026-04-30 00:19:09

--
-- PostgreSQL database dump complete
--

\unrestrict aUJhVOd1DhOGB7C95rCe58n7NBmccImzsjCQD3NjYgL55orxyzG38fxOSZlYEbp

