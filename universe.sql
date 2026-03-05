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
-- Name: astronomer; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.astronomer (
    astronomer_id integer NOT NULL,
    name character varying(100) NOT NULL,
    nationality character varying(100),
    birth_year integer,
    death_year integer,
    notes text
);


ALTER TABLE public.astronomer OWNER TO freecodecamp;

--
-- Name: astronomer_astronomer_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.astronomer_astronomer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.astronomer_astronomer_id_seq OWNER TO freecodecamp;

--
-- Name: astronomer_astronomer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.astronomer_astronomer_id_seq OWNED BY public.astronomer.astronomer_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_type character varying(100),
    distance_from_earth numeric(12,2),
    notes text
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
    distance_from_earth numeric(12,2),
    visible boolean,
    notes text,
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
    planet_type character varying(100),
    atmosphere text,
    notes text,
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
    constellation character varying(100),
    discovery_year integer,
    notes text,
    galaxy_id integer,
    visible boolean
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
-- Name: astronomer astronomer_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronomer ALTER COLUMN astronomer_id SET DEFAULT nextval('public.astronomer_astronomer_id_seq'::regclass);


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
-- Data for Name: astronomer; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.astronomer VALUES (1, 'Nicolaus Copernicus', 'Polish', 1473, 1543, 'Formulated the heliocentric model of the universe.');
INSERT INTO public.astronomer VALUES (2, 'Galileo Galilei', 'Italian', 1564, 1642, 'Pioneered telescopic observations; discovered Jupiter’s moons.');
INSERT INTO public.astronomer VALUES (3, 'Johannes Kepler', 'German', 1571, 1630, 'Known for laws of planetary motion.');
INSERT INTO public.astronomer VALUES (4, 'Isaac Newton', 'English', 1643, 1727, 'Developed universal gravitation and classical mechanics.');
INSERT INTO public.astronomer VALUES (5, 'Edwin Hubble', 'American', 1889, 1953, 'Demonstrated the expansion of the universe; Hubble Space Telescope named after him.');
INSERT INTO public.astronomer VALUES (6, 'Carl Sagan', 'American', 1934, 1996, 'Popularized astronomy and planetary science; author of "Cosmos".');
INSERT INTO public.astronomer VALUES (7, 'Annie Jump Cannon', 'American', 1863, 1941, 'Developed stellar classification system.');
INSERT INTO public.astronomer VALUES (8, 'Henrietta Swan Leavitt', 'American', 1868, 1921, 'Discovered relation between luminosity and period of Cepheid variables.');
INSERT INTO public.astronomer VALUES (9, 'Vera Rubin', 'American', 1928, 2016, 'Provided evidence for dark matter through galaxy rotation curves.');
INSERT INTO public.astronomer VALUES (10, 'Subrahmanyan Chandrasekhar', 'Indian-American', 1910, 1995, 'Worked on stellar evolution; Chandrasekhar limit for white dwarfs.');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 0.00, 'Our home galaxy containing the Solar System.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 2.54, 'Nearest major galaxy to the Milky Way.');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 3.00, 'Part of the Local Group, smaller than Andromeda.');
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'Elliptical', 53.50, 'Supergiant elliptical galaxy in the Virgo Cluster.');
INSERT INTO public.galaxy VALUES (5, 'Sombrero Galaxy', 'Spiral', 29.30, 'Bright nucleus and large central bulge.');
INSERT INTO public.galaxy VALUES (6, 'Whirlpool Galaxy', 'Spiral', 23.00, 'Interacting galaxy with companion NGC 5195.');
INSERT INTO public.galaxy VALUES (7, 'Large Magellanic Cloud', 'Irregular', 0.16, 'Satellite galaxy of the Milky Way.');
INSERT INTO public.galaxy VALUES (8, 'Small Magellanic Cloud', 'Irregular', 0.20, 'Another satellite galaxy of the Milky Way.');
INSERT INTO public.galaxy VALUES (9, 'Centaurus A', 'Elliptical', 13.05, 'Peculiar elliptical galaxy with strong radio emissions.');
INSERT INTO public.galaxy VALUES (10, 'Pinwheel Galaxy', 'Spiral', 21.00, 'Face-on spiral galaxy in Ursa Major.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 384400.00, true, 'Earth’s only natural satellite', 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 9377.00, false, 'Mars moon, irregular shape', 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 23460.00, false, 'Smaller Mars moon', 4);
INSERT INTO public.moon VALUES (4, 'Io', 628300000.00, false, 'Volcanically active moon of Jupiter', 5);
INSERT INTO public.moon VALUES (5, 'Europa', 628300000.00, false, 'Icy surface, possible subsurface ocean', 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 628300000.00, false, 'Largest moon in solar system', 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 628300000.00, false, 'Heavily cratered Jupiter moon', 5);
INSERT INTO public.moon VALUES (8, 'Titan', 1275000000.00, false, 'Saturn’s largest moon, thick atmosphere', 6);
INSERT INTO public.moon VALUES (9, 'Rhea', 1275000000.00, false, 'Second-largest Saturn moon', 6);
INSERT INTO public.moon VALUES (10, 'Iapetus', 1275000000.00, false, 'Two-tone coloration', 6);
INSERT INTO public.moon VALUES (11, 'Dione', 1275000000.00, false, 'Saturn moon with icy cliffs', 6);
INSERT INTO public.moon VALUES (12, 'Tethys', 1275000000.00, false, 'Saturn moon with large crater', 6);
INSERT INTO public.moon VALUES (13, 'Enceladus', 1275000000.00, false, 'Saturn moon with geysers', 6);
INSERT INTO public.moon VALUES (14, 'Miranda', 2720000000.00, false, 'Uranus moon with extreme terrain', 7);
INSERT INTO public.moon VALUES (15, 'Ariel', 2720000000.00, false, 'Bright Uranus moon', 7);
INSERT INTO public.moon VALUES (16, 'Umbriel', 2720000000.00, false, 'Dark Uranus moon', 7);
INSERT INTO public.moon VALUES (17, 'Titania', 2720000000.00, false, 'Largest Uranus moon', 7);
INSERT INTO public.moon VALUES (18, 'Oberon', 2720000000.00, false, 'Second-largest Uranus moon', 7);
INSERT INTO public.moon VALUES (19, 'Triton', 4350000000.00, false, 'Neptune’s largest moon, retrograde orbit', 8);
INSERT INTO public.moon VALUES (20, 'Nereid', 5510000000.00, false, 'Highly eccentric orbit around Neptune', 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Terrestrial', 'Thin exosphere of sodium and oxygen', 'Closest planet to the Sun', 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Terrestrial', 'Carbon dioxide, sulfuric acid clouds', 'Runaway greenhouse effect', 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Terrestrial', 'Nitrogen, oxygen, trace gases', 'Supports life', 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Terrestrial', 'Carbon dioxide, thin atmosphere', 'Known as the Red Planet', 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas Giant', 'Hydrogen, helium', 'Largest planet in the Solar System', 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas Giant', 'Hydrogen, helium', 'Famous for its rings', 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice Giant', 'Hydrogen, helium, methane', 'Rotates on its side', 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Ice Giant', 'Hydrogen, helium, methane', 'Strong winds and storms', 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', 'Terrestrial', 'Unknown, possibly thin atmosphere', 'Exoplanet in habitable zone', 4);
INSERT INTO public.planet VALUES (10, 'Kepler-22b', 'Super-Earth', 'Unknown, possible water vapor', 'First confirmed habitable-zone exoplanet', 10);
INSERT INTO public.planet VALUES (11, 'Gliese 581c', 'Super-Earth', 'Unknown, possibly dense atmosphere', 'Potentially habitable exoplanet', 4);
INSERT INTO public.planet VALUES (12, 'HD 209458 b', 'Gas Giant', 'Hydrogen, sodium detected', 'First exoplanet observed transiting its star', 2);
INSERT INTO public.planet VALUES (13, 'WASP-12b', 'Hot Jupiter', 'Carbon-rich atmosphere', 'Extremely close orbit, tidally distorted', 2);
INSERT INTO public.planet VALUES (14, 'Kepler-452b', 'Super-Earth', 'Unknown, possibly Earth-like', 'Nicknamed Earth’s cousin', 10);
INSERT INTO public.planet VALUES (15, 'TRAPPIST-1e', 'Terrestrial', 'Possible thin atmosphere', 'One of seven TRAPPIST-1 planets', 5);
INSERT INTO public.planet VALUES (16, 'TRAPPIST-1f', 'Terrestrial', 'Possible water vapor', 'Located in habitable zone', 5);
INSERT INTO public.planet VALUES (17, 'TRAPPIST-1g', 'Terrestrial', 'Unknown', 'Large radius among TRAPPIST planets', 5);
INSERT INTO public.planet VALUES (18, '55 Cancri e', 'Super-Earth', 'Possibly carbon-rich atmosphere', 'Likely covered in lava oceans', 3);
INSERT INTO public.planet VALUES (19, 'LHS 1140b', 'Super-Earth', 'Unknown, possibly water-rich', 'Orbiting a red dwarf star', 6);
INSERT INTO public.planet VALUES (20, 'TOI-700d', 'Terrestrial', 'Unknown, potentially habitable', 'Discovered by TESS mission', 7);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sirius', 'Canis Major', -2000, 'Brightest star in the night sky', 1, true);
INSERT INTO public.star VALUES (2, 'Betelgeuse', 'Orion', 1836, 'Red supergiant, variable star', 1, true);
INSERT INTO public.star VALUES (3, 'Rigel', 'Orion', 1731, 'Blue supergiant, very luminous', 1, true);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 'Centaurus', 1915, 'Closest star to the Sun', 1, true);
INSERT INTO public.star VALUES (5, 'Vega', 'Lyra', -2000, 'Reference point for magnitude scale', 1, true);
INSERT INTO public.star VALUES (6, 'Polaris', 'Ursa Minor', -1000, 'North Star, used for navigation', 1, true);
INSERT INTO public.star VALUES (7, 'Aldebaran', 'Taurus', -2000, 'Orange giant, eye of the bull', 1, true);
INSERT INTO public.star VALUES (8, 'Antares', 'Scorpius', -2000, 'Red supergiant, rival of Mars', 1, true);
INSERT INTO public.star VALUES (9, 'Deneb', 'Cygnus', 1724, 'Part of the Summer Triangle', 1, true);
INSERT INTO public.star VALUES (10, 'Kepler-22b Host', 'Cygnus', 2011, 'Star hosting exoplanet Kepler-22b', 2, false);


--
-- Name: astronomer_astronomer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.astronomer_astronomer_id_seq', 10, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 10, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 10, true);


--
-- Name: astronomer astronomer_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronomer
    ADD CONSTRAINT astronomer_name_key UNIQUE (name);


--
-- Name: astronomer astronomer_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronomer
    ADD CONSTRAINT astronomer_pkey PRIMARY KEY (astronomer_id);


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

