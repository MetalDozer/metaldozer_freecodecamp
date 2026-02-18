--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(16),
    dato_a integer NOT NULL,
    dato_b integer NOT NULL,
    dato_c numeric(4,2),
    descripcion text,
    lejos boolean,
    fea boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(16),
    dato_b integer NOT NULL,
    dato_a integer NOT NULL,
    dato_c numeric(4,2),
    descripcion text,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: noseque; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.noseque (
    col1 integer NOT NULL,
    col2 integer NOT NULL,
    col3 integer,
    noseque_id integer NOT NULL,
    name character varying(16)
);


ALTER TABLE public.noseque OWNER TO freecodecamp;

--
-- Name: noseque_noseque_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.noseque_noseque_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.noseque_noseque_id_seq OWNER TO freecodecamp;

--
-- Name: noseque_noseque_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.noseque_noseque_id_seq OWNED BY public.noseque.noseque_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(16),
    dato_a integer NOT NULL,
    dato_b integer NOT NULL,
    dato_c numeric(4,2),
    descripcion text,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(16),
    dato_a integer NOT NULL,
    dato_b integer NOT NULL,
    dato_c numeric(4,2),
    descripcion text,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: noseque noseque_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.noseque ALTER COLUMN noseque_id SET DEFAULT nextval('public.noseque_noseque_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'via_lactea', 12, 12, 23.40, 'Nuestra via', true, true);
INSERT INTO public.galaxy VALUES (2, 'via_segunda', 12, 12, 23.40, 'Nuestra via', true, true);
INSERT INTO public.galaxy VALUES (3, 'via_tercera', 12, 12, 23.40, 'Nuestra via', true, true);
INSERT INTO public.galaxy VALUES (4, 'via_cuarta', 12, 12, 23.40, 'Nuestra via', true, true);
INSERT INTO public.galaxy VALUES (5, 'via_quinta', 12, 12, 23.40, 'Nuestra via', true, true);
INSERT INTO public.galaxy VALUES (6, 'via_sexta', 12, 12, 23.40, 'Nuestra via', true, true);
INSERT INTO public.galaxy VALUES (7, 'via_septima', 12, 12, 23.40, 'Nuestra via', true, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'm_01', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (2, 'm_021', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (3, 'm_03', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (4, 'm_04', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (5, 'm_05', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (6, 'm_06', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (7, 'm_07', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (8, 'm_08', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (9, 'm_09', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (10, 'm_10', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (11, 'm_11', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (12, 'm_12', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (13, 'm_13', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (14, 'm_14', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (15, 'm_15', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (16, 'm_16', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (17, 'm_17', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (18, 'm_18', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (19, 'm_1M98', 12, 23, 4.50, 'que bonita es!', 1);
INSERT INTO public.moon VALUES (20, 'm_20', 12, 23, 4.50, 'que bonita es!', 1);


--
-- Data for Name: noseque; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.noseque VALUES (1, 12, 13, 1, 'caca01');
INSERT INTO public.noseque VALUES (1, 12, 13, 2, 'caca02');
INSERT INTO public.noseque VALUES (1, 12, 13, 3, 'caca03');
INSERT INTO public.noseque VALUES (1, 12, 13, 4, 'caca04');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'pl_01', 234, 233, 34.22, 'Redondo', 2);
INSERT INTO public.planet VALUES (2, 'pl_02', 234, 233, 34.22, 'Redondo', 2);
INSERT INTO public.planet VALUES (3, 'pl_03', 234, 233, 34.22, 'Redondo', 2);
INSERT INTO public.planet VALUES (4, 'pl_04', 234, 233, 34.22, 'Redondo', 2);
INSERT INTO public.planet VALUES (5, 'pl_05', 234, 233, 34.22, 'Redondo', 2);
INSERT INTO public.planet VALUES (6, 'pl_06', 234, 233, 34.22, 'Redondo', 2);
INSERT INTO public.planet VALUES (7, 'pl_07', 234, 233, 34.22, 'Redondo', 2);
INSERT INTO public.planet VALUES (8, 'pl_08', 234, 233, 34.22, 'Redondo', 2);
INSERT INTO public.planet VALUES (9, 'pl_09', 234, 233, 34.22, 'Redondo', 2);
INSERT INTO public.planet VALUES (10, 'pl_10', 234, 233, 34.22, 'Redondo', 2);
INSERT INTO public.planet VALUES (11, 'pl_11', 234, 233, 34.22, 'Redondo', 2);
INSERT INTO public.planet VALUES (12, 'pl_12', 234, 233, 34.22, 'Redondo', 2);
INSERT INTO public.planet VALUES (13, 'pl_13', 234, 233, 34.22, 'Redondo', 2);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'e_01', 32, 43, 54.40, 'Muy bonita', 1);
INSERT INTO public.star VALUES (2, 'e_02', 32, 43, 54.40, 'Muy bonita', 1);
INSERT INTO public.star VALUES (3, 'e_03', 32, 43, 54.40, 'Muy bonita', 1);
INSERT INTO public.star VALUES (4, 'e_04', 32, 43, 54.40, 'Muy bonita', 1);
INSERT INTO public.star VALUES (5, 'e_05', 32, 43, 54.40, 'Muy bonita', 1);
INSERT INTO public.star VALUES (6, 'e_06', 32, 43, 54.40, 'Muy bonita', 1);
INSERT INTO public.star VALUES (7, 'e_07', 32, 43, 54.40, 'Muy bonita', 1);
INSERT INTO public.star VALUES (8, 'e_08', 32, 43, 54.40, 'Muy bonita', 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: noseque_noseque_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.noseque_noseque_id_seq', 4, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: noseque noseque_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.noseque
    ADD CONSTRAINT noseque_name_key UNIQUE (name);


--
-- Name: noseque noseque_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.noseque
    ADD CONSTRAINT noseque_pkey PRIMARY KEY (noseque_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

