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
    name character varying(30) NOT NULL,
    catalog_name character varying(30) NOT NULL,
    orbital_period_years numeric,
    is_periodic boolean DEFAULT true NOT NULL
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
    name character varying(50),
    notes text,
    catalog_name character varying(20) NOT NULL,
    galaxy_type character varying(30)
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
    name character varying(50),
    notes text,
    surface_gravity numeric,
    potentially_habitable boolean,
    planet_id integer,
    catalog_name character varying(20) NOT NULL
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
    name character varying(50),
    mass integer,
    radius integer,
    notes text,
    surface_gravity numeric,
    potentially_habitable boolean,
    star_id integer,
    catalog_name character varying(20) NOT NULL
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
    name character varying(50),
    mass integer,
    luminosity_in_lm numeric,
    surface_temperature_in_k integer,
    radius_in_km integer,
    notes text,
    surface_gravity_in_m_s2 numeric,
    galaxy_id integer NOT NULL,
    catalog_name character varying(20) NOT NULL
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

INSERT INTO public.comet VALUES (1, 'Halley', '1P/Halley', 75.3, true);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 'C/1995 O1', 2533, true);
INSERT INTO public.comet VALUES (3, 'NEOWISE', 'C/2020 F3', 6766, true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', NULL, 'N/A', 'Spiral');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', NULL, 'NGC 224', 'Spiral');
INSERT INTO public.galaxy VALUES (3, 'Eye of God', NULL, 'NGC 1232', 'Spiral');
INSERT INTO public.galaxy VALUES (4, 'Small Magellanic Cloud', NULL, 'NGC 292', 'Irregular');
INSERT INTO public.galaxy VALUES (5, 'Triangulum', 'Third-largest member of the Local Group', 'NGC 598', 'Spiral');
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 'Bright unbarred spiral galaxy in Virgo', 'NGC 4594', 'Spiral');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth only natural satellite', 1.62, false, 1, 'SOL-III-I');
INSERT INTO public.moon VALUES (2, 'Phobos', 'Larger and closer moon of Mars', 0.0057, false, 4, 'Mars I');
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller outer moon of Mars', 0.003, false, 4, 'Mars II');
INSERT INTO public.moon VALUES (4, 'Io', 'Most geologically active object in the Solar System', 1.796, false, 5, 'Jupiter I');
INSERT INTO public.moon VALUES (5, 'Europa', 'Smoothest surface of any known solid object', 1.314, true, 5, 'Jupiter II');
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in the Solar System', 1.428, false, 5, 'Jupiter III');
INSERT INTO public.moon VALUES (7, 'Callisto', 'Second-largest moon of Jupiter', 1.235, false, 5, 'Jupiter IV');
INSERT INTO public.moon VALUES (8, 'Amalthea', 'Third moon of Jupiter in order of distance', 0.02, false, 5, 'Jupiter V');
INSERT INTO public.moon VALUES (9, 'Titan', 'Largest moon of Saturn with a dense atmosphere', 1.352, true, 6, 'Saturn VI');
INSERT INTO public.moon VALUES (10, 'Enceladus', 'Covered by fresh, clean ice with geysers', 0.113, true, 6, 'Saturn II');
INSERT INTO public.moon VALUES (11, 'Mimas', 'Smallest astronomical body rounded by self-gravitation', 0.064, false, 6, 'Saturn I');
INSERT INTO public.moon VALUES (12, 'Rhea', 'Second-largest moon of Saturn', 0.264, false, 6, 'Saturn V');
INSERT INTO public.moon VALUES (13, 'Iapetus', 'Known for its dramatic two-tone coloration', 0.223, false, 6, 'Saturn VIII');
INSERT INTO public.moon VALUES (14, 'Dione', 'Composed primarily of water ice', 0.232, false, 6, 'Saturn IV');
INSERT INTO public.moon VALUES (15, 'Tethys', 'Mid-sized moon of Saturn', 0.146, false, 6, 'Saturn III');
INSERT INTO public.moon VALUES (16, 'Titania', 'Largest of the moons of Uranus', 0.379, false, 7, 'Uranus III');
INSERT INTO public.moon VALUES (17, 'Oberon', 'Outermost major moon of Uranus', 0.346, false, 7, 'Uranus IV');
INSERT INTO public.moon VALUES (18, 'Ariel', 'Fourth-largest of the 27 known moons of Uranus', 0.269, false, 7, 'Uranus I');
INSERT INTO public.moon VALUES (19, 'Triton', 'Largest natural satellite of Neptune', 0.779, false, 8, 'Neptune I');
INSERT INTO public.moon VALUES (20, 'Charon', 'Largest of the five known natural satellites of Pluto', 0.288, false, 9, 'Pluto I');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 597217, 6371, NULL, 9.8, true, 1, 'N/A');
INSERT INTO public.planet VALUES (2, 'Mercury', 33011, 2439, 'Closest planet to the Sun', 3.7, false, 1, 'SOL-I');
INSERT INTO public.planet VALUES (3, 'Venus', 486750, 6051, 'Second planet from the Sun', 8.87, false, 1, 'SOL-II');
INSERT INTO public.planet VALUES (4, 'Mars', 64171, 3389, 'The Red Planet', 3.71, false, 1, 'SOL-IV');
INSERT INTO public.planet VALUES (5, 'Jupiter', 189819000, 69911, 'Largest planet in the Solar System', 24.79, false, 1, 'SOL-V');
INSERT INTO public.planet VALUES (6, 'Saturn', 56834000, 58232, 'Famous for its prominent ring system', 10.44, false, 1, 'SOL-VI');
INSERT INTO public.planet VALUES (7, 'Uranus', 8681300, 25362, 'Ice giant with tilted axis', 8.69, false, 1, 'SOL-VII');
INSERT INTO public.planet VALUES (8, 'Neptune', 10241300, 24622, 'Farthest known major planet from the Sun', 11.15, false, 1, 'SOL-VIII');
INSERT INTO public.planet VALUES (9, 'Pluto', 1303, 1188, 'Dwarf planet in the Kuiper belt', 0.62, false, 1, '134340 Pluto');
INSERT INTO public.planet VALUES (10, 'Ceres', 93, 473, 'Largest object in the asteroid belt', 0.28, false, 1, '1 Ceres');
INSERT INTO public.planet VALUES (11, 'Proxima Centauri b', 639000, 7160, 'Exoplanet orbiting Proxima Centauri', 11.0, true, 1, 'Alpha Cen Cb');
INSERT INTO public.planet VALUES (12, 'Kepler-452b', 2986000, 10380, 'Super-Earth exoplanet', 19.6, true, 1, 'KOI-7016.01');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1988475, 5777, 3828, 695500, NULL, 274, 1, 'N/A');
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 244600, 17, 3042, 107280, 'Closest known star to the Sun', 158, 1, 'HIP 70890');
INSERT INTO public.star VALUES (3, 'Sirius A', 4018000, 25400, 9940, 1190000, 'Brightest star in the night sky', 213, 1, 'Alpha CMa');
INSERT INTO public.star VALUES (4, 'Betelgeuse', 21880000, 126000000, 3500, 617100000, 'Red supergiant in Orion', 0.005, 1, 'Alpha Ori');
INSERT INTO public.star VALUES (5, 'Vega', 4246000, 40120, 9602, 1643200, 'Bright star in Lyra', 100, 1, 'Alpha Lyr');
INSERT INTO public.star VALUES (6, 'Rigel', 41770000, 120000000, 12100, 54890000, 'Blue supergiant in Orion', 1.4, 1, 'Beta Ori');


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
-- Name: comet comet_catalog_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_catalog_name_key UNIQUE (catalog_name);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_catalog_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_catalog_name_key UNIQUE (catalog_name);


--
-- Name: galaxy galaxy_catalog_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_catalog_name_key1 UNIQUE (catalog_name);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key1 UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_catalog_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_catalog_name_key UNIQUE (catalog_name);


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
-- Name: planet planet_catalog_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_catalog_name_key UNIQUE (catalog_name);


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
-- Name: star star_catalog_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_catalog_name_key UNIQUE (catalog_name);


--
-- Name: star star_catalog_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_catalog_name_key1 UNIQUE (catalog_name);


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

