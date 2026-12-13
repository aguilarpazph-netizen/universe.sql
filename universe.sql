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
    name character varying(100) NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    description text,
    distance_from_earth numeric(12,2),
    has_life boolean DEFAULT false NOT NULL,
    age_in_millions_of_years integer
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km integer NOT NULL,
    distance_from_planet_km numeric(12,2),
    description text,
    is_tidally_locked boolean DEFAULT true NOT NULL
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
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(50) NOT NULL,
    radius_km integer NOT NULL,
    orbital_period_days numeric(12,2),
    has_life boolean DEFAULT false NOT NULL,
    is_spherical boolean DEFAULT true NOT NULL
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
-- Name: space_probe; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.space_probe (
    space_probe_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer,
    launch_year integer NOT NULL,
    is_active boolean DEFAULT false NOT NULL
);


ALTER TABLE public.space_probe OWNER TO freecodecamp;

--
-- Name: space_probe_space_probe_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.space_probe_space_probe_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.space_probe_space_probe_id_seq OWNER TO freecodecamp;

--
-- Name: space_probe_space_probe_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.space_probe_space_probe_id_seq OWNED BY public.space_probe.space_probe_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    star_type character varying(50) NOT NULL,
    temperature_kelvin integer NOT NULL,
    mass_solar numeric(10,3),
    is_spherical boolean DEFAULT true NOT NULL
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
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: space_probe space_probe_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_probe ALTER COLUMN space_probe_id SET DEFAULT nextval('public.space_probe_space_probe_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 'Our home galaxy containing the Solar System.', 0.00, true, 13600);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 'Nearest major spiral galaxy to the Milky Way.', 2537000.00, false, 10010);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 'Third-largest member of the Local Group.', 2730000.00, false, 12000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Lenticular', 'Bright nucleus with a prominent dust lane.', 29350000.00, false, 13250);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 'Grand-design spiral galaxy interacting with a companion.', 23160000.00, false, 400);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Elliptical', 'Supergiant elliptical galaxy with a relativistic jet.', 53490000.00, false, 13240);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 3474, 384400.00, 'Earth only natural satellite.', true);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 22, 9376.00, 'Inner and larger moon of Mars.', true);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 12, 23463.00, 'Outer and smaller moon of Mars.', true);
INSERT INTO public.moon VALUES (4, 'Io', 5, 3643, 421700.00, 'Most volcanically active body in the Solar System.', true);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 3122, 671034.00, 'Icy crust covering a subsurface ocean.', true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 5268, 1070412.00, 'Largest moon in the Solar System.', true);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 4821, 1882709.00, 'Heavily cratered ancient icy surface.', true);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 167, 181366.00, 'Irregular inner moon of Jupiter.', true);
INSERT INTO public.moon VALUES (9, 'Himalia', 5, 140, 11460000.00, 'Largest member of the Himalia group.', false);
INSERT INTO public.moon VALUES (10, 'Titan', 6, 5150, 1221870.00, 'Dense atmosphere and liquid methane lakes.', true);
INSERT INTO public.moon VALUES (11, 'Enceladus', 6, 504, 237948.00, 'South polar geysers ejecting water ice.', true);
INSERT INTO public.moon VALUES (12, 'Mimas', 6, 396, 185539.00, 'Known for the giant Herschel crater.', true);
INSERT INTO public.moon VALUES (13, 'Rhea', 6, 1528, 527108.00, 'Second-largest moon of Saturn.', true);
INSERT INTO public.moon VALUES (14, 'Iapetus', 6, 1469, 3560820.00, 'Two-tone coloration and equatorial ridge.', true);
INSERT INTO public.moon VALUES (15, 'Dione', 6, 1123, 377396.00, 'Icy moon with bright ice cliffs.', true);
INSERT INTO public.moon VALUES (16, 'Tethys', 6, 1062, 294619.00, 'Features the huge Ithaca Chasma.', true);
INSERT INTO public.moon VALUES (17, 'Titania', 7, 1578, 435910.00, 'Largest moon of Uranus.', true);
INSERT INTO public.moon VALUES (18, 'Oberon', 7, 1523, 583520.00, 'Outermost major moon of Uranus.', true);
INSERT INTO public.moon VALUES (19, 'Miranda', 7, 472, 129390.00, 'Extreme canyons and varied terrain.', true);
INSERT INTO public.moon VALUES (20, 'Triton', 8, 2707, 354759.00, 'Largest moon of Neptune with retrograde orbit.', true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 2440, 88.00, false, true);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 6052, 224.70, false, true);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 6371, 365.25, true, true);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 3390, 687.00, false, true);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas Giant', 69911, 4332.59, false, true);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas Giant', 58232, 10759.22, false, true);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice Giant', 25362, 30688.50, false, true);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice Giant', 24622, 60195.00, false, true);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 2, 'Exoplanet', 7100, 11.19, false, true);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri c', 2, 'Super-Earth', 12000, 1928.00, false, true);
INSERT INTO public.planet VALUES (11, 'Alpheratz b', 5, 'Gas Giant', 95000, 96.60, false, true);
INSERT INTO public.planet VALUES (12, 'Mirach b', 6, 'Gas Giant', 80000, 730.00, false, true);


--
-- Data for Name: space_probe; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.space_probe VALUES (1, 'Voyager 2', 5, 1977, true);
INSERT INTO public.space_probe VALUES (2, 'Cassini', 6, 1997, false);
INSERT INTO public.space_probe VALUES (3, 'Juno', 5, 2011, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G2V', 5778, 1.000, true);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M5.5Ve', 3042, 0.122, true);
INSERT INTO public.star VALUES (3, 'Sirius A', 1, 'A1V', 9940, 2.063, true);
INSERT INTO public.star VALUES (4, 'Vega', 1, 'A0V', 9602, 2.135, true);
INSERT INTO public.star VALUES (5, 'Alpheratz', 2, 'B8IVpHgMn', 13800, 3.600, true);
INSERT INTO public.star VALUES (6, 'Mirach', 2, 'M0III', 3842, 3.000, true);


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
-- Name: space_probe_space_probe_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.space_probe_space_probe_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: space_probe space_probe_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_probe
    ADD CONSTRAINT space_probe_name_key UNIQUE (name);


--
-- Name: space_probe space_probe_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_probe
    ADD CONSTRAINT space_probe_pkey PRIMARY KEY (space_probe_id);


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
-- Name: space_probe space_probe_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_probe
    ADD CONSTRAINT space_probe_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

