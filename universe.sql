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
    name character varying(30) NOT NULL,
    type character varying(20),
    size integer,
    magnitude numeric(5,2)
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
-- Name: lunar_sys; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.lunar_sys (
    lunar_sys_id integer NOT NULL,
    moon_id integer NOT NULL,
    planet_id integer NOT NULL,
    name character varying(20) NOT NULL
);


ALTER TABLE public.lunar_sys OWNER TO freecodecamp;

--
-- Name: lunar_sys_lunar_sys_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.lunar_sys_lunar_sys_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.lunar_sys_lunar_sys_id_seq OWNER TO freecodecamp;

--
-- Name: lunar_sys_lunar_sys_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.lunar_sys_lunar_sys_id_seq OWNED BY public.lunar_sys.lunar_sys_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(20) NOT NULL,
    year_discovered integer,
    is_tidally_locked boolean,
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
    name character varying(20) NOT NULL,
    distance numeric(11,7),
    is_gas boolean,
    is_rocky boolean,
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
    name character varying(20) NOT NULL,
    color text,
    size numeric(8,2),
    is_visible boolean,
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
-- Name: lunar_sys lunar_sys_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.lunar_sys ALTER COLUMN lunar_sys_id SET DEFAULT nextval('public.lunar_sys_lunar_sys_id_seq'::regclass);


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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred spiral', 80000, 126.43);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Barred spiral', 152000, 354.30);
INSERT INTO public.galaxy VALUES (3, 'IC 1101', 'Lenticular', 500000, 98.55);
INSERT INTO public.galaxy VALUES (4, 'NGC 3923', 'Shell', 155000, 66.21);
INSERT INTO public.galaxy VALUES (5, 'Hoags Object', 'Ring', 148000, 78.39);
INSERT INTO public.galaxy VALUES (6, 'NGC 1427A', 'Irregular', 75700, 110.15);


--
-- Data for Name: lunar_sys; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.lunar_sys VALUES (1, 1, 1, 'Terrestrial');
INSERT INTO public.lunar_sys VALUES (2, 2, 5, 'Martian');
INSERT INTO public.lunar_sys VALUES (3, 3, 5, 'Martian');
INSERT INTO public.lunar_sys VALUES (4, 4, 6, 'Jovian');
INSERT INTO public.lunar_sys VALUES (5, 5, 6, 'Jovian');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', NULL, true, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 1877, true, 5);
INSERT INTO public.moon VALUES (3, 'Deimos', 1877, true, 5);
INSERT INTO public.moon VALUES (4, 'Io', 1610, true, 6);
INSERT INTO public.moon VALUES (5, 'Europa', 1610, true, 6);
INSERT INTO public.moon VALUES (6, 'Ganymede', 1610, true, 6);
INSERT INTO public.moon VALUES (7, 'Callisto', 1610, true, 6);
INSERT INTO public.moon VALUES (8, 'Amalthea', 1892, true, 6);
INSERT INTO public.moon VALUES (9, 'Mimas', 1789, true, 2);
INSERT INTO public.moon VALUES (10, 'Enceladus', 1789, true, 2);
INSERT INTO public.moon VALUES (11, 'Tethys', 1684, true, 2);
INSERT INTO public.moon VALUES (12, 'Dione', 1684, true, 2);
INSERT INTO public.moon VALUES (13, 'Rhea', 1672, true, 2);
INSERT INTO public.moon VALUES (14, 'Titan', 1655, true, 2);
INSERT INTO public.moon VALUES (15, 'Iapetus', 1671, true, 2);
INSERT INTO public.moon VALUES (16, 'Miranda', 1948, true, 12);
INSERT INTO public.moon VALUES (17, 'Ariel', 1851, true, 12);
INSERT INTO public.moon VALUES (18, 'Umbriel', 1851, true, 12);
INSERT INTO public.moon VALUES (19, 'Titania', 1787, true, 12);
INSERT INTO public.moon VALUES (20, 'Oberon', 1787, true, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 0.0000000, false, true, 1);
INSERT INTO public.planet VALUES (2, 'Saturn', 0.0000880, true, false, 1);
INSERT INTO public.planet VALUES (3, 'Neptune', 0.0002900, false, false, 1);
INSERT INTO public.planet VALUES (4, 'Venus', 0.0000026, false, true, 1);
INSERT INTO public.planet VALUES (5, 'Mars', 0.0000042, false, true, 1);
INSERT INTO public.planet VALUES (6, 'Jupiter', 0.0000480, true, false, 1);
INSERT INTO public.planet VALUES (7, 'Proxima Centauri B', 4.2000000, false, true, 3);
INSERT INTO public.planet VALUES (8, 'TRAPPIST-1e', 40.0000000, false, true, 5);
INSERT INTO public.planet VALUES (9, '55 Cancri e', 41.0000000, false, true, 2);
INSERT INTO public.planet VALUES (10, 'Kepler-452b', 1400.0000000, false, true, 7);
INSERT INTO public.planet VALUES (11, 'Mercury', 0.0000061, false, true, 1);
INSERT INTO public.planet VALUES (12, 'Uranus', 0.0001800, false, false, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Yellow', 1.39, true, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'Blue-white', 2.50, true, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Red', 1200.00, true, 1);
INSERT INTO public.star VALUES (4, 'Alpheratz', 'Blue-white', 3.80, false, 1);
INSERT INTO public.star VALUES (5, 'Mirach', 'Red', 112.00, true, 1);
INSERT INTO public.star VALUES (6, 'Almach', 'Orange', 76.00, false, 1);
INSERT INTO public.star VALUES (7, 'Delta Andromedae', 'Orange', 18.00, true, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 12, true);


--
-- Name: lunar_sys_lunar_sys_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.lunar_sys_lunar_sys_id_seq', 5, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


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
-- Name: lunar_sys lunar_sys_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.lunar_sys
    ADD CONSTRAINT lunar_sys_pkey PRIMARY KEY (lunar_sys_id);


--
-- Name: lunar_sys lunar_systems_lunar_system_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.lunar_sys
    ADD CONSTRAINT lunar_systems_lunar_system_id_key UNIQUE (lunar_sys_id);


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
-- Name: lunar_sys lunar_systems_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.lunar_sys
    ADD CONSTRAINT lunar_systems_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: lunar_sys lunar_systems_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.lunar_sys
    ADD CONSTRAINT lunar_systems_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

