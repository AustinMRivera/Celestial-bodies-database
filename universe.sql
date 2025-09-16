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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    comet_code character varying(10) NOT NULL,
    name character varying(100) NOT NULL,
    orbit_period_years integer NOT NULL,
    perihelion_distance_au numeric(10,2),
    origin text,
    is_active boolean NOT NULL,
    is_periodic boolean
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    galaxy_code character varying(10) NOT NULL,
    name character varying(100) NOT NULL,
    age_millions integer NOT NULL,
    distance_light_years numeric(10,2),
    description text,
    is_spiral boolean NOT NULL,
    has_black_hole boolean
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
    moon_code character varying(10) NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km integer,
    distance_from_planet_km numeric(10,2),
    composition text,
    has_water boolean NOT NULL,
    is_tidal_locked boolean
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
    planet_code character varying(10) NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    radius_km integer,
    orbit_period_days numeric(10,2),
    surface_type text,
    has_atmosphere boolean NOT NULL,
    is_habitable boolean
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
    star_code character varying(10) NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    mass_solar_units integer,
    temperature_kelvin numeric(7,2),
    spectral_type text,
    is_binary boolean NOT NULL,
    is_visible boolean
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'C1', 'Halley', 76, 0.59, 'Oort Cloud', true, true);
INSERT INTO public.comet VALUES (2, 'C2', 'Hale-Bopp', 2530, 0.91, 'Oort Cloud', false, true);
INSERT INTO public.comet VALUES (3, 'C3', 'Hyakutake', 70000, 0.23, 'Oort Cloud', true, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'G1', 'Milky Way', 13000, 0.00, 'Our galaxy', true, true);
INSERT INTO public.galaxy VALUES (2, 'G2', 'Andromeda', 10000, 2537.00, 'Nearest spiral', true, true);
INSERT INTO public.galaxy VALUES (3, 'G3', 'Triangulum', 8000, 3000.00, 'Small spiral', true, false);
INSERT INTO public.galaxy VALUES (4, 'G4', 'Whirlpool', 9000, 3100.00, 'Famous spiral', true, true);
INSERT INTO public.galaxy VALUES (5, 'G5', 'Sombrero', 11000, 3200.00, 'Bright galaxy', false, true);
INSERT INTO public.galaxy VALUES (6, 'G6', 'Pinwheel', 7000, 2100.00, 'Large face-on', true, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'M1', 'Luna', 1, 3474, 384400.00, 'Rock', true, true);
INSERT INTO public.moon VALUES (2, 'M2', 'Phobos', 2, 22, 9377.00, 'Rock', false, true);
INSERT INTO public.moon VALUES (3, 'M3', 'Deimos', 2, 12, 23460.00, 'Rock', false, true);
INSERT INTO public.moon VALUES (4, 'M4', 'Io', 3, 3643, 421700.00, 'Rock', false, true);
INSERT INTO public.moon VALUES (5, 'M5', 'Europa', 3, 3122, 670900.00, 'Ice', true, true);
INSERT INTO public.moon VALUES (6, 'M6', 'Ganymede', 3, 5268, 1070400.00, 'Ice', true, true);
INSERT INTO public.moon VALUES (7, 'M7', 'Callisto', 3, 4821, 1882700.00, 'Ice', true, false);
INSERT INTO public.moon VALUES (8, 'M8', 'Titan', 4, 5149, 1221870.00, 'Ice', true, true);
INSERT INTO public.moon VALUES (9, 'M9', 'Rhea', 4, 1527, 527108.00, 'Ice', false, true);
INSERT INTO public.moon VALUES (10, 'M10', 'Iapetus', 4, 1470, 3561300.00, 'Ice', false, false);
INSERT INTO public.moon VALUES (11, 'M11', 'Titania', 5, 1577, 435910.00, 'Ice', true, true);
INSERT INTO public.moon VALUES (12, 'M12', 'Oberon', 5, 1523, 583520.00, 'Ice', false, false);
INSERT INTO public.moon VALUES (13, 'M13', 'Triton', 6, 2707, 354759.00, 'Ice', true, true);
INSERT INTO public.moon VALUES (14, 'M14', 'Nereid', 6, 340, 5513800.00, 'Ice', false, false);
INSERT INTO public.moon VALUES (15, 'M15', 'Charon', 7, 1212, 19591.00, 'Ice', true, true);
INSERT INTO public.moon VALUES (16, 'M16', 'Nix', 7, 50, 48694.00, 'Rock', false, false);
INSERT INTO public.moon VALUES (17, 'M17', 'Hydra', 7, 65, 64783.00, 'Rock', false, false);
INSERT INTO public.moon VALUES (18, 'M18', 'Kerberos', 7, 10, 57783.00, 'Rock', false, false);
INSERT INTO public.moon VALUES (19, 'M19', 'Styx', 7, 16, 42658.00, 'Rock', false, false);
INSERT INTO public.moon VALUES (20, 'M20', 'Dysnomia', 8, 700, 37350.00, 'Ice', true, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'P1', 'Earth', 1, 6371, 365.25, 'Terrestrial', true, true);
INSERT INTO public.planet VALUES (2, 'P2', 'Mars', 1, 3389, 687.00, 'Terrestrial', true, false);
INSERT INTO public.planet VALUES (3, 'P3', 'Jupiter', 1, 69911, 4333.00, 'Gas Giant', true, false);
INSERT INTO public.planet VALUES (4, 'P4', 'Saturn', 1, 58232, 10759.00, 'Gas Giant', true, false);
INSERT INTO public.planet VALUES (5, 'P5', 'Uranus', 2, 25362, 30687.00, 'Ice Giant', true, false);
INSERT INTO public.planet VALUES (6, 'P6', 'Neptune', 2, 24622, 60190.00, 'Ice Giant', true, false);
INSERT INTO public.planet VALUES (7, 'P7', 'Proxima b', 1, 7149, 11.00, 'Terrestrial', true, true);
INSERT INTO public.planet VALUES (8, 'P8', 'Kepler-22b', 3, 12000, 290.00, 'Terrestrial', true, true);
INSERT INTO public.planet VALUES (9, 'P9', 'HD 189733b', 4, 130000, 2.00, 'Gas Giant', true, false);
INSERT INTO public.planet VALUES (10, 'P10', 'Gliese 581g', 5, 8000, 37.00, 'Terrestrial', true, true);
INSERT INTO public.planet VALUES (11, 'P11', 'TRAPPIST-1e', 6, 6000, 6.00, 'Terrestrial', true, true);
INSERT INTO public.planet VALUES (12, 'P12', '55 Cancri e', 6, 14000, 0.74, 'Super-Earth', true, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'S1', 'Sun', 1, 1, 5778.00, 'G2V', false, true);
INSERT INTO public.star VALUES (2, 'S2', 'Betelgeuse', 1, 20, 3500.00, 'M2I', false, true);
INSERT INTO public.star VALUES (3, 'S3', 'Sirius', 1, 2, 9940.00, 'A1V', true, true);
INSERT INTO public.star VALUES (4, 'S4', 'Vega', 2, 2, 9600.00, 'A0V', false, true);
INSERT INTO public.star VALUES (5, 'S5', 'Altair', 2, 1, 7500.00, 'A7V', false, true);
INSERT INTO public.star VALUES (6, 'S6', 'Deneb', 3, 19, 8500.00, 'A2I', true, true);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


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

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comet comet_comet_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_comet_code_key UNIQUE (comet_code);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_galaxy_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_code_key UNIQUE (galaxy_code);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_code_key UNIQUE (moon_code);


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
-- Name: planet planet_planet_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_code_key UNIQUE (planet_code);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_code_key UNIQUE (star_code);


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

