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
-- Name: fifth_table; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.fifth_table (
    fifth_table_id integer NOT NULL,
    name character varying(30) NOT NULL,
    bool_1 boolean,
    bool_2 boolean,
    description text,
    int_1 integer,
    int_2 integer,
    numer_1 numeric
);


ALTER TABLE public.fifth_table OWNER TO freecodecamp;

--
-- Name: fifth_table_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.fifth_table_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.fifth_table_id_seq OWNER TO freecodecamp;

--
-- Name: fifth_table_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.fifth_table_id_seq OWNED BY public.fifth_table.fifth_table_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth_in_million_km numeric,
    number_of_stars integer,
    number_of_moons integer,
    is_spherical boolean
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
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth_in_million_km numeric,
    number_of_black_spots integer,
    number_of_white_spots integer,
    is_spherical boolean,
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth_in_million_km numeric,
    number_of_moons integer,
    number_of_black_spots integer,
    is_spherical boolean,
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
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth_in_million_km numeric,
    number_of_white_spots integer,
    number_of_black_spots integer,
    is_spherical boolean,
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
-- Name: fifth_table fifth_table_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.fifth_table ALTER COLUMN fifth_table_id SET DEFAULT nextval('public.fifth_table_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: fifth_table; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.fifth_table VALUES (1, 'test1', false, NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.fifth_table VALUES (2, 'test2', false, NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.fifth_table VALUES (3, 'test3', true, NULL, NULL, NULL, NULL, NULL);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (8, 'Via Lactea', 'maior do mundo', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (9, 'andromeda', 'ddsd', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (10, 'outra3', 'nao sei mais', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (11, 'dsds', 'edfede', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (12, 'eded', 'deereb', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (13, 'erge', 'yhyt', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (14, '43tg33g', '5gg3g', NULL, NULL, NULL, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (26, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (27, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (28, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (29, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (30, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (31, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (32, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (33, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (34, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (35, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (36, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (37, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (38, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (39, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (40, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (41, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (42, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (43, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (44, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.moon VALUES (45, 'lunao', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 15);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (14, 'Terra', 'melhr do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.planet VALUES (15, 'Ter452ra', 'melhr do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.planet VALUES (16, 'T345erra', 'melhr do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.planet VALUES (17, 'T34534erra', 'melhr do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.planet VALUES (18, 'Terra345', 'melhr do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.planet VALUES (19, 'Terra3454334345', 'melhr do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.planet VALUES (20, 'Terra45645', 'melhr do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.planet VALUES (21, 'Terrag44g54', 'melhr do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.planet VALUES (22, 'Terrah5j5j55', 'melhr do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.planet VALUES (23, 'Terrahj5j65j', 'melhr do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.planet VALUES (24, 'Terra4weg54h6', 'melhr do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.planet VALUES (25, 'Terrah5445h45h', 'melhr do mundo', NULL, NULL, NULL, NULL, NULL, 15);
INSERT INTO public.planet VALUES (26, 'Terra4h54h45h', 'melhr do mundo', NULL, NULL, NULL, NULL, NULL, 15);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (15, 'Sun', 'maior do mundo', NULL, NULL, NULL, NULL, NULL, 8);
INSERT INTO public.star VALUES (16, 'burning', 'ddsd', NULL, NULL, NULL, NULL, NULL, 9);
INSERT INTO public.star VALUES (17, 'outra3', 'nao sei mais', NULL, NULL, NULL, NULL, NULL, 10);
INSERT INTO public.star VALUES (18, 'dsds', 'edfede', NULL, NULL, NULL, NULL, NULL, 11);
INSERT INTO public.star VALUES (19, 'eded', 'deereb', NULL, NULL, NULL, NULL, NULL, 12);
INSERT INTO public.star VALUES (20, 'erge', 'yhyt', NULL, NULL, NULL, NULL, NULL, 13);
INSERT INTO public.star VALUES (21, '43tg33g', '5gg3g', NULL, NULL, NULL, NULL, NULL, 14);


--
-- Name: fifth_table_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.fifth_table_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 14, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 45, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 26, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 21, true);


--
-- Name: fifth_table fifth_table_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.fifth_table
    ADD CONSTRAINT fifth_table_id_key UNIQUE (fifth_table_id);


--
-- Name: fifth_table fifth_table_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.fifth_table
    ADD CONSTRAINT fifth_table_pkey PRIMARY KEY (fifth_table_id);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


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
-- Name: star star_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

