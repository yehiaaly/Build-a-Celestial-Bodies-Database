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
    star_count integer NOT NULL,
    spiral_arms integer,
    diameter_kly numeric(10,2),
    history text,
    is_active boolean,
    has_black_hole boolean,
    galaxy_cluster_id integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_cluster; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_cluster (
    galaxy_cluster_id integer NOT NULL,
    name character varying(100) NOT NULL,
    count_of_galaxies integer NOT NULL,
    avg_age_myr integer,
    total_mass_solar numeric(15,2),
    description text,
    is_observable boolean,
    has_dark_matter boolean
);


ALTER TABLE public.galaxy_cluster OWNER TO freecodecamp;

--
-- Name: galaxy_cluster_galaxy_cluster_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_cluster_galaxy_cluster_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_cluster_galaxy_cluster_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_cluster_galaxy_cluster_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_cluster_galaxy_cluster_id_seq OWNED BY public.galaxy_cluster.galaxy_cluster_id;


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
    craters_count integer NOT NULL,
    revolution_days integer,
    orbital_radius numeric(12,2),
    geological_info text,
    has_liquid_water boolean,
    tidally_locked boolean,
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
    name character varying(100) NOT NULL,
    orbital_period integer NOT NULL,
    day_length integer,
    gravity_m_s2 numeric(5,2),
    climate_summary text,
    has_atmosphere boolean,
    is_habitable boolean,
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
    name character varying(100) NOT NULL,
    surface_temp integer NOT NULL,
    luminosity_class integer,
    mass_ratio numeric(10,2),
    spectral_notes text,
    is_main_sequence boolean,
    will_supernova boolean,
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
-- Name: galaxy_cluster galaxy_cluster_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_cluster ALTER COLUMN galaxy_cluster_id SET DEFAULT nextval('public.galaxy_cluster_galaxy_cluster_id_seq'::regclass);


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

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 400, 4, 100.50, 'Formed 13.6 billion years ago.', false, true, 1);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 1000, 2, 220.00, 'The nearest major galaxy to us.', true, true, 1);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 40, 2, 60.00, 'Smallest spiral galaxy in Local Group.', false, false, 1);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 2000, 0, 980.00, 'Giant elliptical galaxy.', true, true, 2);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 800, 0, 50.00, 'Has an unusually large central bulge.', true, true, 2);
INSERT INTO public.galaxy VALUES (6, 'Dragonfly 44', 1, 0, 60.00, 'Ultra-diffuse galaxy.', false, false, 3);


--
-- Data for Name: galaxy_cluster; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_cluster VALUES (1, 'Local Group', 54, 13000, 1.50, 'Our home cluster in the universe.', true, true);
INSERT INTO public.galaxy_cluster VALUES (2, 'Virgo Cluster', 1300, 12000, 12.00, 'A large cluster of galaxies.', true, true);
INSERT INTO public.galaxy_cluster VALUES (3, 'Coma Cluster', 1000, 14000, 15.50, 'Contains over 1,000 identified galaxies.', false, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 5000, 27, 384400.00, 'Impact craters and maria.', false, true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 150, 0, 9377.00, 'Heavily cratered surface.', false, true, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 80, 1, 23460.00, 'Smooth surface due to regolith.', false, true, 4);
INSERT INTO public.moon VALUES (4, 'Io', 1000, 1, 421700.00, 'Most volcanic body in solar system.', false, true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 50, 3, 670900.00, 'Icy crust over liquid ocean.', true, true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 3000, 7, 1070400.00, 'Largest moon in solar system.', true, true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 6000, 16, 1882700.00, 'Ancient cratered surface.', true, true, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 200, 15, 1221870.00, 'Thick nitrogen atmosphere.', true, true, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 100, 1, 238000.00, 'Active cryovolcanism.', true, true, 6);
INSERT INTO public.moon VALUES (10, 'Triton', 400, 5, 354759.00, 'Retrograde orbit.', false, true, 10);
INSERT INTO public.moon VALUES (11, 'Titania', 300, 8, 435910.00, 'Largest moon of Uranus.', false, true, 11);
INSERT INTO public.moon VALUES (12, 'Rhea', 1500, 4, 527103.00, 'Second largest moon of Saturn.', false, true, 6);
INSERT INTO public.moon VALUES (13, 'Dione', 1200, 2, 377396.00, 'Ice-rock composition.', false, true, 6);
INSERT INTO public.moon VALUES (14, 'Iapetus', 1100, 79, 3560820.00, 'Distinct two-tone coloring.', false, true, 6);
INSERT INTO public.moon VALUES (15, 'Mimas', 2000, 0, 185539.00, 'Features Herschel crater.', false, true, 6);
INSERT INTO public.moon VALUES (16, 'Amalthea', 40, 0, 181365.00, 'Irregularly shaped moon.', false, true, 5);
INSERT INTO public.moon VALUES (17, 'Charon', 600, 6, 19591.00, 'Orbits Pluto system.', false, true, 12);
INSERT INTO public.moon VALUES (18, 'Ariel', 500, 2, 191020.00, 'Signs of geological activity.', false, true, 11);
INSERT INTO public.moon VALUES (19, 'Umbriel', 2500, 4, 266000.00, 'Lowest bond albedo.', false, true, 11);
INSERT INTO public.moon VALUES (20, 'Oberon', 2200, 13, 583520.00, 'Heavily cratered icy moon.', false, true, 11);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 88, 1407, 3.70, 'Extremely thin atmosphere.', false, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 225, 5832, 8.87, 'Runaway greenhouse effect.', true, false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 365, 24, 9.81, 'Nitrogen-oxygen atmosphere.', true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 687, 25, 3.71, 'Thin CO2 atmosphere.', true, false, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 4333, 10, 24.79, 'Gas giant with storms.', true, false, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 10759, 11, 10.44, 'Extensive ring system.', true, false, 1);
INSERT INTO public.planet VALUES (7, 'Kepler-186f', 130, 24, 10.20, 'Earth-sized exoplanet.', true, true, 4);
INSERT INTO public.planet VALUES (8, 'Osiris', 3, 40, 15.50, 'Evaporating atmosphere.', true, false, 5);
INSERT INTO public.planet VALUES (9, 'Proxima B', 11, 30, 11.00, 'Orbiting nearest star.', true, true, 2);
INSERT INTO public.planet VALUES (10, 'Neptune', 60190, 16, 11.15, 'Ice giant with high winds.', true, false, 1);
INSERT INTO public.planet VALUES (11, 'Uranus', 30687, 17, 8.69, 'Coldest planetary atmosphere.', true, false, 1);
INSERT INTO public.planet VALUES (12, '51 Pegasi b', 4, 20, 12.00, 'First exoplanet found.', true, false, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 5778, 5, 1.00, 'Yellow dwarf, G-type.', true, false, 1);
INSERT INTO public.star VALUES (2, 'Sirius A', 9940, 5, 2.00, 'Brightest star in our night sky.', true, false, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 3500, 1, 11.50, 'Red supergiant in Orion constellation.', false, true, 1);
INSERT INTO public.star VALUES (4, 'Alpheratz', 13800, 3, 3.60, 'Hot blue-white subgiant star.', true, false, 2);
INSERT INTO public.star VALUES (5, 'Helvetios', 5500, 5, 1.10, 'Similar to our Sun, located in Andromeda.', true, false, 2);
INSERT INTO public.star VALUES (6, 'M87-V1', 15000, 1, 20.00, 'Massive variable star in Messier 87.', false, true, 4);


--
-- Name: galaxy_cluster_galaxy_cluster_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_cluster_galaxy_cluster_id_seq', 3, true);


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
-- Name: galaxy_cluster galaxy_cluster_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_cluster
    ADD CONSTRAINT galaxy_cluster_name_key UNIQUE (name);


--
-- Name: galaxy_cluster galaxy_cluster_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_cluster
    ADD CONSTRAINT galaxy_cluster_pkey PRIMARY KEY (galaxy_cluster_id);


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
-- Name: galaxy galaxy_galaxy_cluster_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_cluster_id_fkey FOREIGN KEY (galaxy_cluster_id) REFERENCES public.galaxy_cluster(galaxy_cluster_id);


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

