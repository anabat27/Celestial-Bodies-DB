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
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(60) NOT NULL,
    age integer NOT NULL,
    is_zodiac boolean,
    is_visible_from_northern_atmoshpere boolean,
    area_sq_degrees numeric(7,2),
    mythology_origin text
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(60),
    age integer NOT NULL,
    distance_from_earth numeric(15,2) NOT NULL,
    description text,
    has_black_hole boolean,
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
    name character varying(60),
    age integer NOT NULL,
    distance_from_earth numeric(15,2) NOT NULL,
    description text,
    is_spherical boolean,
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
    name character varying(60),
    age integer NOT NULL,
    distance_from_earth numeric(15,2) NOT NULL,
    no_of_rings integer,
    description text,
    has_life boolean,
    has_atmosphere boolean,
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
    name character varying(60),
    age integer NOT NULL,
    distance_from_earth numeric(15,2) NOT NULL,
    description text,
    is_spherical boolean,
    has_planets boolean,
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
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES (1, 'Orion', 3000, false, true, 594.12, 'Named after Orion, a giant hunter in Greek mythology who was placed among the stars by Zeus.');
INSERT INTO public.constellation VALUES (2, 'Taurus', 5000, true, true, 797.25, 'Associated with Zeus taking the form of a majestic white bull to kidnap Europa in Greek lore.');
INSERT INTO public.constellation VALUES (3, 'Crux', 500, false, false, 68.45, 'Known as the Southern Cross, used for navigation by southern hemisphere sailors.');
INSERT INTO public.constellation VALUES (4, 'Scorpius', 4000, true, true, 496.78, 'Represents the giant scorpion sent by Gaia to defeat Orion in ancient Greek mythology.');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600, 0.00, 'The spiral galaxy containing our Solar System.', true, false);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 2537000.00, 'The nearest major spiral galaxy to the Milky Way.', true, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000, 2730000.00, 'A spiral galaxy and third-largest member of the Local Group.', true, false);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 13200, 31100000.00, 'An unbarred spiral galaxy with a prominent central bulge.', true, true);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 4000, 23000000.00, 'A grand design spiral galaxy interacting with NGC 5195.', true, false);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 13000, 53500000.00, 'A supermassive elliptical galaxy in the Virgo Cluster.', true, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 4500, 0.38, 'Earth''s only natural satellite.', true, true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 4500, 78.30, 'The larger and inner of the two Martian moons.', false, true, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 4500, 78.30, 'The smaller and outer of the two Martian moons.', false, true, 4);
INSERT INTO public.moon VALUES (4, 'Io', 4500, 628.70, 'The most volcanically active body in the Solar System.', true, true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 4500, 628.70, 'Has a smooth ice surface with a subsurface liquid ocean.', true, true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 4500, 628.70, 'The largest moon in the Solar System, bigger than Mercury.', true, true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 4500, 628.70, 'Heavily cratered moon with an ancient surface.', true, true, 5);
INSERT INTO public.moon VALUES (8, 'Amalthea', 4500, 628.70, 'Irregularly shaped inner moon of Jupiter.', false, true, 5);
INSERT INTO public.moon VALUES (9, 'Himalia', 4500, 628.70, 'Largest irregular satellite of Jupiter.', false, false, 5);
INSERT INTO public.moon VALUES (10, 'Titan', 4500, 1275.00, 'Saturn''s largest moon with a dense nitrogen atmosphere.', true, true, 6);
INSERT INTO public.moon VALUES (11, 'Enceladus', 4500, 1275.00, 'Reflective icy moon known for its active ice geysers.', true, true, 6);
INSERT INTO public.moon VALUES (12, 'Mimas', 4500, 1275.00, 'Features the massive Herschel crater, resembling the Death Star.', true, true, 6);
INSERT INTO public.moon VALUES (13, 'Iapetus', 4500, 1275.00, 'Distinct two-tone moon with one dark and one light side.', true, true, 6);
INSERT INTO public.moon VALUES (14, 'Rhea', 4500, 1275.00, 'The second-largest moon of Saturn.', true, true, 6);
INSERT INTO public.moon VALUES (15, 'Dione', 4500, 1275.00, 'Icy moon featuring heavily cratered terrain and bright ice cliffs.', true, true, 6);
INSERT INTO public.moon VALUES (16, 'Tethys', 4500, 1275.00, 'Composed almost entirely of water ice with a huge trench.', true, true, 6);
INSERT INTO public.moon VALUES (17, 'Miranda', 4500, 2724.00, 'Uranian moon featuring extreme fractured canyons and cliffs.', true, true, 7);
INSERT INTO public.moon VALUES (18, 'Ariel', 4500, 2724.00, 'Brightest moon of Uranus with smooth plains and valleys.', true, true, 7);
INSERT INTO public.moon VALUES (19, 'Umbriel', 4500, 2724.00, 'Darkest of Uranus''s large moons with ancient craters.', true, true, 7);
INSERT INTO public.moon VALUES (20, 'Triton', 4500, 4351.00, 'Neptune''s largest moon, orbiting in a retrograde direction.', true, true, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 4500, 91.70, 0, 'The smallest planet in the Solar System and closest to the Sun.', false, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 4500, 41.40, 0, 'Second planet from the Sun with a dense, toxic atmosphere.', false, true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 4500, 0.00, 0, 'The third planet from the Sun and the only known harbor for life.', true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 4500, 78.30, 0, 'The Red Planet, known for its thin atmosphere and dusty desert landscape.', false, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 4500, 628.70, 4, 'The largest planet in the Solar System, a massive gas giant with a Great Red Spot.', false, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 4500, 1275.00, 7, 'Famous for its prominent and complex planetary ring system.', false, true, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 4500, 2724.00, 13, 'An ice giant with a distinct pale blue color due to methane in its atmosphere.', false, true, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 4500, 4351.00, 5, 'The farthest solar planet, known for its deep blue hue and strong winds.', false, true, 1);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 4850, 4.24, 0, 'An exoplanet orbiting in the habitable zone of Proxima Centauri.', false, true, 2);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri c', 4850, 4.24, 0, 'A candidate super-Earth or mini-Neptune orbiting Proxima Centauri.', false, false, 2);
INSERT INTO public.planet VALUES (11, 'PA-99-N2 b', 5000, 2537000.00, 0, 'An extragalactic candidate planet detected in the Andromeda Galaxy.', false, false, 5);
INSERT INTO public.planet VALUES (12, 'Kepler-186f', 4000, 582.00, 0, 'The first Earth-sized planet discovered in the habitable zone of another star.', false, true, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600, 0.00, 'G-type main-sequence star at the center of the Solar System.', true, true, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 4850, 4.24, 'Red dwarf star and closest star to the Sun.', true, true, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 10, 642.50, 'Red supergiant star in the constellation of Orion.', true, false, 1);
INSERT INTO public.star VALUES (4, 'Sirius', 242, 8.60, 'Brightest star in the night sky located in Canis Major.', true, false, 1);
INSERT INTO public.star VALUES (5, 'PA-99-N2', 5000, 2537000.00, 'A star candidate in the Andromeda Galaxy with a microlensing event.', true, true, 2);
INSERT INTO public.star VALUES (6, 'Var 83', 1000, 2730000.00, 'Luminous blue variable star located in the Triangulum Galaxy.', true, false, 3);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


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

