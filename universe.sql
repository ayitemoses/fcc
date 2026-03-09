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
    name character varying(30),
    surface numeric NOT NULL,
    description text,
    is_spherical boolean,
    galaxy_types character varying(30)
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
    name character varying(30),
    moon_types character varying(30),
    surface integer,
    planet_id integer NOT NULL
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
    name character varying(30),
    distance_from_earth integer,
    age_in_millions_of_years integer,
    has_life boolean,
    planet_types character varying(30),
    planet_id integer NOT NULL,
    star_id integer NOT NULL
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
    name character varying(30),
    galaxy_id integer NOT NULL,
    star_types character varying(30),
    star_life character varying(30)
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
-- Name: star_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star_type (
    star_type_id integer NOT NULL,
    type_name character varying(30) NOT NULL,
    description text NOT NULL,
    name character varying(30)
);


ALTER TABLE public.star_type OWNER TO freecodecamp;

--
-- Name: star_type_star_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_type_star_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_type_star_type_id_seq OWNER TO freecodecamp;

--
-- Name: star_type_star_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_type_star_type_id_seq OWNED BY public.star_type.star_type_id;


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
-- Name: star_type star_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_type ALTER COLUMN star_type_id SET DEFAULT nextval('public.star_type_star_type_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (3, 'Milky Way', 1000, 'Our home galaxy', true, 'Spiral');
INSERT INTO public.galaxy VALUES (4, 'Andromeda', 1200, 'Nearest large galaxy to the Milky Way', true, 'Spial');
INSERT INTO public.galaxy VALUES (5, 'Triangulum', 900, 'Small spiral galaxy in the Local Group', true, 'Siral');
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 800, 'Galaxy with a bright nucleus and large central bulge', true, 'lliptical');
INSERT INTO public.galaxy VALUES (7, 'Whirlpool', 950, 'Famous interacting spiral galaxy', true, 'Spira');
INSERT INTO public.galaxy VALUES (8, 'Messier 87', 1100, 'Supergiant elliptical galaxy', true, 'Elliptical');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Lunar-Earth', 3474, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Martian-Phobos', 22, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Martian-Deimos', 12, 4);
INSERT INTO public.moon VALUES (4, 'Europa', 'Galilean-Europa', 3122, 7);
INSERT INTO public.moon VALUES (5, 'Ganymede', 'Galilean-Ganymede', 5268, 7);
INSERT INTO public.moon VALUES (6, 'Callisto', 'Galilean-Callisto', 4821, 7);
INSERT INTO public.moon VALUES (7, 'Titan', 'Saturn-Titan', 5150, 8);
INSERT INTO public.moon VALUES (8, 'Enceladus', 'Saturn-Enceladus', 504, 8);
INSERT INTO public.moon VALUES (9, 'Mimas', 'Saturn-Mimas', 396, 8);
INSERT INTO public.moon VALUES (10, 'Triton', 'Neptune-Triton', 2706, 9);
INSERT INTO public.moon VALUES (11, 'Proteus', 'Neptune-Proteus', 420, 9);
INSERT INTO public.moon VALUES (12, 'Nereid', 'Neptune-Nereid', 340, 9);
INSERT INTO public.moon VALUES (13, 'Charon', 'Pluto-Charon', 1212, 10);
INSERT INTO public.moon VALUES (14, 'Styx', 'Pluto-Styx', 16, 10);
INSERT INTO public.moon VALUES (15, 'Nix', 'Pluto-Nix', 49, 10);
INSERT INTO public.moon VALUES (16, 'Kerberos', 'Pluto-Kerberos', 19, 10);
INSERT INTO public.moon VALUES (17, 'Hydra', 'Pluto-Hydra', 41, 10);
INSERT INTO public.moon VALUES (18, 'Luna-VegaI', 'VegaI-Luna', 3000, 11);
INSERT INTO public.moon VALUES (19, 'Luna-VegaII', 'VegaII-Luna', 3100, 12);
INSERT INTO public.moon VALUES (20, 'RigelMoon', 'RigelI-Moon', 3500, 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Mercury', NULL, NULL, NULL, 'Terrestrial-Mercury', 1, 24);
INSERT INTO public.planet VALUES ('Venus', NULL, NULL, NULL, 'Terrestrial-Venus', 2, 24);
INSERT INTO public.planet VALUES ('Earth', NULL, NULL, NULL, 'Terrestrial-Earth', 3, 24);
INSERT INTO public.planet VALUES ('Mars', NULL, NULL, NULL, 'Terrestrial-Mars', 4, 24);
INSERT INTO public.planet VALUES ('Proxima b', NULL, NULL, NULL, 'Exoplanet-ProximaB', 5, 26);
INSERT INTO public.planet VALUES ('Proxima c', NULL, NULL, NULL, 'Exoplanet-ProximaC', 6, 26);
INSERT INTO public.planet VALUES ('Rigel I', NULL, NULL, NULL, 'GasGiant-RigelI', 7, 27);
INSERT INTO public.planet VALUES ('Rigel II', NULL, NULL, NULL, 'GasGiant-RigelII', 8, 27);
INSERT INTO public.planet VALUES ('Betelgeuse I', NULL, NULL, NULL, 'SuperGas-BetelgeuseI', 9, 28);
INSERT INTO public.planet VALUES ('Betelgeuse II', NULL, NULL, NULL, 'SuperGas-BetelgeuseII', 10, 28);
INSERT INTO public.planet VALUES ('Vega I', NULL, NULL, NULL, 'IceGiant-VegaI', 11, 29);
INSERT INTO public.planet VALUES ('Vega II', NULL, NULL, NULL, 'IceGiant-VegaII', 12, 29);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (24, 'Sun', 3, 'G-type', 'Main Sequence');
INSERT INTO public.star VALUES (25, 'Sirius', 3, 'A-typ', 'Main Sequence');
INSERT INTO public.star VALUES (26, 'Proxima Centauri', 4, 'M-type', 'Main Sequence');
INSERT INTO public.star VALUES (27, 'Rigel', 5, 'B-type', 'Supergiant');
INSERT INTO public.star VALUES (28, 'Betelgeuse', 6, '-type', 'Red Supergiant');
INSERT INTO public.star VALUES (29, 'Vega', 7, 'A-type', 'Main Sequence');


--
-- Data for Name: star_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star_type VALUES (1, 'G-type', 'Yellow stars like our Sun', NULL);
INSERT INTO public.star_type VALUES (2, 'A-type', 'White or bluish-white stars', NULL);
INSERT INTO public.star_type VALUES (3, 'M-type', 'Red dwarfs, most common stars', NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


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

SELECT pg_catalog.setval('public.star_star_id_seq', 29, true);


--
-- Name: star_type_star_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_type_star_type_id_seq', 3, true);


--
-- Name: galaxy galaxy_galaxy_types_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_types_key UNIQUE (galaxy_types);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_types_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_types_key UNIQUE (moon_types);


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
-- Name: planet planet_planet_types_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_types_key UNIQUE (planet_types);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_types_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_types_key UNIQUE (star_types);


--
-- Name: star_type star_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_type
    ADD CONSTRAINT star_type_pkey PRIMARY KEY (star_type_id);


--
-- Name: star_type star_type_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_type
    ADD CONSTRAINT star_type_type_name_key UNIQUE (type_name);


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

