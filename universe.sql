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
    name character varying(30) NOT NULL,
    description text NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years numeric(7,2) NOT NULL,
    galaxy_type character varying(30) NOT NULL,
    distance_from_earth_in_millions_of_light_years integer NOT NULL,
    amount_of_stars integer NOT NULL,
    galaxy_id integer NOT NULL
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
    name character varying(30) NOT NULL,
    description text NOT NULL,
    has_life boolean NOT NULL,
    age_in_millions_of_years numeric(7,2) NOT NULL,
    distance_from_earth_in_millions_of_light_years integer NOT NULL,
    distance_to_planet_in_light_years integer NOT NULL,
    planet_has_other_moons boolean NOT NULL,
    moon_id integer NOT NULL,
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
-- Name: other_celestial_bodies; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.other_celestial_bodies (
    name character varying(30) NOT NULL,
    description text NOT NULL,
    type character varying(30) NOT NULL,
    travels_across_systems boolean NOT NULL,
    can_be_seen_this_year boolean NOT NULL,
    visible_from_earth_every integer NOT NULL,
    discovery_year integer NOT NULL,
    other_celestial_bodies_id integer NOT NULL
);


ALTER TABLE public.other_celestial_bodies OWNER TO freecodecamp;

--
-- Name: other_celestial_bodies_other_celestial_bodies_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.other_celestial_bodies_other_celestial_bodies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.other_celestial_bodies_other_celestial_bodies_id_seq OWNER TO freecodecamp;

--
-- Name: other_celestial_bodies_other_celestial_bodies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.other_celestial_bodies_other_celestial_bodies_id_seq OWNED BY public.other_celestial_bodies.other_celestial_bodies_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    name character varying(30) NOT NULL,
    description text NOT NULL,
    has_life boolean NOT NULL,
    age_in_millions_of_years numeric(7,2) NOT NULL,
    planet_type character varying(30) NOT NULL,
    distance_from_earth_in_millions_of_light_years integer NOT NULL,
    has_moons boolean NOT NULL,
    amount_of_moons integer NOT NULL,
    planet_id integer NOT NULL,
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
    name character varying(30) NOT NULL,
    description text NOT NULL,
    age_in_mill_of_years numeric(7,2) NOT NULL,
    star_type character varying(30) NOT NULL,
    dist_from_earth_in_mill_of_light_years integer NOT NULL,
    amount_of_planets_orbiting integer NOT NULL,
    system character varying(30) NOT NULL,
    system_has_life boolean NOT NULL,
    has_planets_orbiting boolean NOT NULL,
    galaxy_id integer,
    star_id integer NOT NULL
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
-- Name: other_celestial_bodies other_celestial_bodies_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.other_celestial_bodies ALTER COLUMN other_celestial_bodies_id SET DEFAULT nextval('public.other_celestial_bodies_other_celestial_bodies_id_seq'::regclass);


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

INSERT INTO public.galaxy VALUES ('Milky Way', 'Our home galaxy containing the Solar System.', true, false, 13600.00, 'Barred Spiral', 0, 250000, 1);
INSERT INTO public.galaxy VALUES ('Andromeda', 'The nearest major galaxy to the Milky Way.', false, false, 10000.00, 'Spiral', 2, 1000000, 2);
INSERT INTO public.galaxy VALUES ('Triangulum', 'The third-largest member of the Local Group.', false, false, 12000.00, 'Spiral', 2, 40000, 3);
INSERT INTO public.galaxy VALUES ('Large Magellanic Cloud', 'A satellite galaxy of the Milky Way.', false, false, 13010.00, 'Magellanic Spiral', 0, 30000, 4);
INSERT INTO public.galaxy VALUES ('Small Magellanic Cloud', 'A dwarf galaxy near the Milky Way.', false, false, 12000.00, 'Irregular', 0, 3000, 5);
INSERT INTO public.galaxy VALUES ('Messier 87', 'A supergiant elliptical galaxy in Virgo.', false, true, 13000.00, 'Elliptical', 53, 10000000, 6);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Moon', 'The only natural satellite of Earth and the closest celestial body.', false, 4510.00, 0, 0, false, 1, 1);
INSERT INTO public.moon VALUES ('Phobos', 'The larger and innermost of the two Martian moons.', false, 4600.00, 0, 0, true, 2, 2);
INSERT INTO public.moon VALUES ('Deimos', 'The smaller and outermost of the two Martian moons.', false, 4600.00, 0, 0, true, 3, 2);
INSERT INTO public.moon VALUES ('PA-99-N2 b-i', 'A massive exomoon candidate orbiting the Andromeda gas giant.', false, 5000.00, 2, 0, true, 4, 3);
INSERT INTO public.moon VALUES ('PA-99-N2 b-ii', 'A secondary rocky moon trapped in a stable resonance orbit.', false, 5000.00, 2, 0, true, 5, 3);
INSERT INTO public.moon VALUES ('PA-99-N2 c-i', 'A small captured asteroid orbiting the super-Earth.', false, 5000.00, 2, 0, false, 6, 4);
INSERT INTO public.moon VALUES ('Var 83 b-i', 'A young volcanic exomoon subject to extreme tidal heating.', false, 5.00, 2, 0, true, 7, 5);
INSERT INTO public.moon VALUES ('Var 83 b-ii', 'An icy satellite forming in the outer ring of the hot Jupiter.', false, 5.00, 2, 0, true, 8, 5);
INSERT INTO public.moon VALUES ('Var 83 c-i', 'A scorched rocky moon constantly bombarded by stellar winds.', false, 5.00, 2, 0, false, 9, 6);
INSERT INTO public.moon VALUES ('WOH G64 b-i', 'A heavily irradiated gas-giant moon losing mass rapidly.', false, 20.00, 0, 0, true, 10, 7);
INSERT INTO public.moon VALUES ('WOH G64 b-ii', 'A small trailing moon hidden within the dense dust disk.', false, 20.00, 0, 0, true, 11, 7);
INSERT INTO public.moon VALUES ('WOH G64 c-i', 'A frozen exomoon orbiting at the far edge of the system.', false, 20.00, 0, 0, true, 12, 8);
INSERT INTO public.moon VALUES ('WOH G64 c-ii', 'A secondary icy companion in a highly eccentric orbit.', false, 20.00, 0, 0, true, 13, 8);
INSERT INTO public.moon VALUES ('HD 5980 b-i', 'A moon exposed to the extreme UV flares of its binary stars.', false, 3.00, 0, 0, true, 14, 9);
INSERT INTO public.moon VALUES ('HD 5980 b-ii', 'A dense metallic moon forming under heavy gravitational stress.', false, 3.00, 0, 0, true, 15, 9);
INSERT INTO public.moon VALUES ('HD 5980 c-i', 'A unique carbon-rich moon orbiting the terrestrial planet.', false, 3.00, 0, 0, false, 16, 10);
INSERT INTO public.moon VALUES ('HST-1 b-i', 'An extreme exomoon constantly hit by relativistic plasma.', false, 10.00, 53, 0, true, 17, 11);
INSERT INTO public.moon VALUES ('HST-1 b-ii', 'A battered satellite with a surface completely molten by jets.', false, 10.00, 53, 0, true, 18, 11);
INSERT INTO public.moon VALUES ('HST-1 c-i', 'A tiny rocky fragment orbiting the scorched chthonian core.', false, 10.00, 53, 0, true, 19, 12);
INSERT INTO public.moon VALUES ('HST-1 c-ii', 'The outermost debris moon of the decaying planetary system.', false, 10.00, 53, 0, true, 20, 12);


--
-- Data for Name: other_celestial_bodies; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.other_celestial_bodies VALUES ('Halley''s Comet', 'The most famous periodic comet in history, known for its bright appearance and regular return cycle.', 'Periodic', false, false, 75, 1705, 1);
INSERT INTO public.other_celestial_bodies VALUES ('Comet Hale-Bopp', 'One of the most widely observed comets of the 20th century, highly visible to the naked eye for a record 18 months.', 'Long-period', false, false, 2533, 1995, 2);
INSERT INTO public.other_celestial_bodies VALUES ('1I/''Oumuamua', 'The first confirmed interstellar object detected passing through our solar system, unique for its elongated shape.', 'Interstellar', true, false, 0, 2017, 3);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Earth', 'Our home planet, the only known world to support life.', true, 4540.00, 'Terrestrial', 0, true, 1, 1, 1);
INSERT INTO public.planet VALUES ('Mars', 'A cold desert world with a thin atmosphere and polar ice.', false, 4600.00, 'Terrestrial', 0, true, 2, 2, 1);
INSERT INTO public.planet VALUES ('PA-99-N2 b', 'A massive gas giant candidate detected via microlensing.', false, 5000.00, 'Gas Giant', 2, false, 0, 3, 2);
INSERT INTO public.planet VALUES ('PA-99-N2 c', 'A hypothetical inner rocky planet near its parent giant star.', false, 5000.00, 'Super-Earth', 2, false, 0, 4, 2);
INSERT INTO public.planet VALUES ('Var 83 b', 'A massive gas giant orbiting close to its extreme luminous star.', false, 5.00, 'Hot Jupiter', 2, false, 0, 5, 3);
INSERT INTO public.planet VALUES ('Var 83 c', 'A young rocky planet heavily irradiated by intense stellar winds.', false, 5.00, 'Terrestrial', 2, false, 0, 6, 3);
INSERT INTO public.planet VALUES ('WOH G64 b', 'An irradiated gas giant evaporating due to extreme heat.', false, 20.00, 'Gas Giant', 0, false, 0, 7, 4);
INSERT INTO public.planet VALUES ('WOH G64 c', 'A distant ice world orbiting at the edge of the stellar envelope.', false, 20.00, 'Ice Giant', 0, false, 0, 8, 4);
INSERT INTO public.planet VALUES ('HD 5980 b', 'A massive planet-like companion caught in intense binary flares.', false, 3.00, 'Super-Jupiter', 0, false, 0, 9, 5);
INSERT INTO public.planet VALUES ('HD 5980 c', 'A dense carbon-rich world forming in a high-metallicity region.', false, 3.00, 'Terrestrial', 0, false, 0, 10, 5);
INSERT INTO public.planet VALUES ('HST-1 b', 'A hypothetical world exposed to a giant relativistic jet.', false, 10.00, 'Gas Giant', 53, false, 0, 11, 6);
INSERT INTO public.planet VALUES ('HST-1 c', 'A scorched world losing its atmosphere near the galactic core.', false, 10.00, 'Chthonian', 53, false, 0, 12, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('Sun', 'The central star of our own Solar System.', 4600.00, 'Yellow Dwarf', 0, 8, 'Solar System', true, true, 1, 1);
INSERT INTO public.star VALUES ('PA-99-N2 Star', 'An erupting star that hosted a potential exoplanet candidate.', 5000.00, 'Red Giant', 2, 1, 'PA-99-N2', false, true, 2, 2);
INSERT INTO public.star VALUES ('Var 83', 'One of the most luminous stars known in its galaxy.', 5.00, 'Luminous Blue Variable', 2, 0, 'Var 83 System', false, false, 3, 3);
INSERT INTO public.star VALUES ('WOH G64', 'An extreme red supergiant and one of the largest known stars.', 20.00, 'Red Supergiant', 0, 0, 'WOH G64 System', false, false, 4, 4);
INSERT INTO public.star VALUES ('HD 5980', 'A massive multiple star system with huge eruptions.', 3.00, 'Wolf-Rayet', 0, 0, 'HD 5980 System', false, false, 5, 5);
INSERT INTO public.star VALUES ('HST-1', 'A famous star-like plasma knot and flare source near the core.', 10.00, 'Variable Star Burst', 53, 0, 'HST-1 System', false, false, 6, 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: other_celestial_bodies_other_celestial_bodies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.other_celestial_bodies_other_celestial_bodies_id_seq', 3, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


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
-- Name: other_celestial_bodies other_celestial_bodies_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.other_celestial_bodies
    ADD CONSTRAINT other_celestial_bodies_name_key UNIQUE (name);


--
-- Name: other_celestial_bodies other_celestial_bodies_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.other_celestial_bodies
    ADD CONSTRAINT other_celestial_bodies_pkey PRIMARY KEY (other_celestial_bodies_id);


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
-- Name: moon moo_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moo_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

