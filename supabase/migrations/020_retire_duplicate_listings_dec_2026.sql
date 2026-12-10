-- 020: retire 23 more duplicate listings (2026-12-09). Applied to production
-- through the REST API on 2026-12-09; this file records exactly what ran.
-- Found while clearing Search Console "Duplicate" errors. Operator asked to get
-- rid of agencies listed twice.
--
-- Same rules as 013: a pair is merged only with real evidence it is one
-- agency: same NPI; same name in the same city; same phone; same suite; or the
-- NPI registry has exactly one Georgia organization by that name. Kept:
-- claimed > verified > has callbacks > on the Aug 2026 state list. On a tie
-- the more complete row is kept and takes the clean name from the retired copy.
-- No claimed, verified, premium or callback listing is retired. Blank phone,
-- website, email, address and NPI fields on the kept row are filled from the
-- retired copy. Retired rows stay (is_active = false); their URLs forward.
--
-- NOT merged: Aveanna (6 offices) and Maxim (3 offices), real branches;
-- Aspire Home Care (two different NPIs); A Premium Healthcare Solution
-- (Conyers vs Macon, not in the NPI registry); ACE Healthcare (Norcross state-
-- list row vs a College Park hospice NPI, no shared phone or address).

BEGIN;

-- passion: same NPI 1922782671, both McDonough
UPDATE public.providers SET address = $v$1700 NEIGHBORHOOD WALK, MCDONOUGH, GA 30252-8644$v$, name = $v$Passion 4 Purpose Home Care$v$ WHERE id = 'e3bf68c1-888d-4988-80d3-489b6bafcdf8';
UPDATE public.providers SET is_active = false WHERE id = 'f38ea409-d0f7-4709-bbe5-5e4d5f7f3301' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$passion-4-purpose-home-care-llc-mcdonough-2671$v$, $v$passion$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
-- heavenly-global-health-care-services-llc-norcross-7054: same name, both Norcross
UPDATE public.providers SET name = $v$Heavenly Global Healthcare$v$ WHERE id = 'a1ea7198-740f-44a2-92ba-83e31407e32c';
UPDATE public.providers SET is_active = false WHERE id = '25006b57-81bb-4b2c-852f-08192ba7a804' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$heavenly-global-healthcarecherokee$v$, $v$heavenly-global-health-care-services-llc-norcross-7054$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
UPDATE public.providers SET is_active = false WHERE id = '00aee27d-b9a8-4513-8787-1f129d558e86' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$royal-hands-healthcare$v$, $v$royal-hands-healthcare-services-inc-riverdale-7635$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
-- mac-healthcarecobb: same name, both Mableton
UPDATE public.providers SET address = $v$1201 PARKTOWN DRIVE, MABLETON, GA 30126-5561$v$, npi = $v$1538884366$v$, npi_enumeration_date = $v$2022-10-04$v$, npi_taxonomy = $v$Nursing Care$v$, npi_official_name = $v$CHIAMAKA IBETO$v$, npi_official_title = $v$Owner$v$ WHERE id = '33af8706-7ea7-48e7-989d-55af4add79d4';
UPDATE public.providers SET is_active = false WHERE id = 'a064bfa6-43c0-4c17-aa5d-8d3e97a67598' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$mac-healthcare-services-llc-mableton-4366$v$, $v$mac-healthcarecobb$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
-- epic-home-caresvcscherokee: same name, both Kennesaw
UPDATE public.providers SET website = $v$https://www.epichomecarega.com$v$, address = $v$2060 JACKSON RIDGE COVE, KENNESAW, GA 30144-3149$v$, npi = $v$1447893037$v$, npi_enumeration_date = $v$2019-10-25$v$, npi_taxonomy = $v$Home Health$v$, npi_official_name = $v$UYI IREDIA$v$, npi_official_title = $v$Owner$v$ WHERE id = 'f5a921fb-e9e5-4f0e-89d9-186bdc8e75f9';
UPDATE public.providers SET is_active = false WHERE id = 'b62b423d-44d5-42b5-a8bd-02e3f1f50aaa' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$epic-home-care-services-llc-kennesaw-3037$v$, $v$epic-home-caresvcscherokee$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
UPDATE public.providers SET is_active = false WHERE id = 'db678107-004e-452c-bdca-39e46efe2d15' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$hartyour-choice-caregiverscherokee$v$, $v$your-choice-caregivers-llc-atlanta-4942$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
-- elvin-home-carecobb: same NPI 1609311786
UPDATE public.providers SET address = $v$45 SOUTH AVE SE # 6, MARIETTA, GA 30060-2538$v$ WHERE id = '9a2c91a7-30a7-4386-ba25-276c058824f6';
UPDATE public.providers SET is_active = false WHERE id = 'cdc47287-6092-4ba2-96e2-30f5c08a555c' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$elvin-home-care-inc-marietta-1786$v$, $v$elvin-home-carecobb$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
-- omni-healthcare-services-llc-lithia-springs-4n86: same NPI 1477107365
UPDATE public.providers SET phone = $v$(678) 637-6249$v$ WHERE id = '5c07989b-b99a-4849-b857-d6a0d2f3bac3';
UPDATE public.providers SET is_active = false WHERE id = '03b2bb8d-574f-4b4c-86d7-79617d22b232' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$omni-healthcare-servicescarroll$v$, $v$omni-healthcare-services-llc-lithia-springs-4n86$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
UPDATE public.providers SET is_active = false WHERE id = 'b473414d-f6fa-48f8-b579-b251ed92390d' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$nursecareglynn$v$, $v$georgia-nursecare-llc-brunswick-8646$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
-- slb-healthcarebarrow: same NPI 1710633094
UPDATE public.providers SET address = $v$3243 BRENT WAY, DECATUR, GA 30032-2458$v$ WHERE id = '5fb35d25-579f-48e7-9910-b40e5d6d9a6e';
UPDATE public.providers SET is_active = false WHERE id = '62f9881a-eb39-491b-8529-c85332ab29df' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$slb-healthcare-llc-decatur-3094$v$, $v$slb-healthcarebarrow$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
UPDATE public.providers SET is_active = false WHERE id = 'ad4f0ed0-9b4e-4b9e-95fc-94e7ce27a04e' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$one-touch-homecaregrady$v$, $v$one-touch-home-care-agency-llc-cairo-8402$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
UPDATE public.providers SET is_active = false WHERE id = '7f0830ff-e3cd-4e1c-82b3-2862856e423e' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$one-touch-home-care-baker$v$, $v$one-touch-home-care-agency-llc-cairo-8402$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
-- anderson-assist-home-care-llc-atlanta-4309: same NPI 1306624309
UPDATE public.providers SET name = $v$Anderson Assist Home Care$v$ WHERE id = '341cd35d-9f95-44a8-993f-e2aea20df30d';
UPDATE public.providers SET is_active = false WHERE id = '532810ea-db98-4dbc-9da6-2738b4b1cb9c' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$clarkeanderson-assist-home-carefulton$v$, $v$anderson-assist-home-care-llc-atlanta-4309$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
UPDATE public.providers SET is_active = false WHERE id = '87393236-90ad-4b0e-8b20-c4f55b084d53' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$agape-family-healthcarecobb$v$, $v$agape-family-healthcare-services-inc$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
UPDATE public.providers SET is_active = false WHERE id = '2aa9ff2a-aa20-4e31-ac03-4ac950cbf544' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$brightstar-care-of-coastal-camden$v$, $v$brightstar-care-coastal-care-solutions-llc$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
-- passion-for-people-homecaregwinnett: same name, same suite 1970 Main St E Ste B, Snellville
UPDATE public.providers SET npi = $v$1033831383$v$, npi_enumeration_date = $v$2022-09-14$v$, npi_taxonomy = $v$In Home Supportive Care$v$, npi_official_name = $v$LATONYA TEAGLE$v$, npi_official_title = $v$Owner$v$ WHERE id = '220f9315-3a78-4981-8518-0ac9f02fefc1';
UPDATE public.providers SET is_active = false WHERE id = '7a4bd9dd-00cf-4b07-9047-6114d9b2ddc4' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$passion-for-people-home-healthcare-services-llc-snellville-1383$v$, $v$passion-for-people-homecaregwinnett$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
-- mir-home-caredouglas: same phone (770) 455-6400, both Chamblee
UPDATE public.providers SET address = $v$2202 Chamblee Tucker Road, Suite AChamblee, Georgia 30341$v$ WHERE id = '39c775fd-4988-43c2-beb2-ef4a6fc50a87';
UPDATE public.providers SET is_active = false WHERE id = '91e36630-6e5c-4f5f-a180-fdf4ebbf21a6' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$mri-care$v$, $v$mir-home-caredouglas$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
-- effinghamnew-generations-health-servicesbarrow: same name, both Stockbridge
UPDATE public.providers SET website = $v$https://www.nghsga.com$v$, address = $v$1065 JODECO ROAD, STOCKBRIDGE, GA 30281-4953$v$ WHERE id = '6f0adfa9-b687-43bd-b45e-fa646ac928ca';
UPDATE public.providers SET is_active = false WHERE id = '20ec01ba-a563-44d4-8b8d-565c4ea05bd8' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$new-generation-health-svcs-inc-stockbridge-5351$v$, $v$effinghamnew-generations-health-servicesbarrow$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
UPDATE public.providers SET is_active = false WHERE id = '08d890a8-b0ed-4a78-a09b-ab95f30ca703' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$brighter-days-home-carecobb$v$, $v$brighter-days-homecare-agency-mableton-7809$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
-- dunn-harris-healthcarecobb: NPI registry: one GA org by this name
UPDATE public.providers SET address = $v$1185 HIGHTOWER TRAIL, UNIT 5003211, ATLANTA, GA 31150-3132$v$, npi = $v$1578114898$v$, npi_enumeration_date = $v$2019-09-27$v$, npi_taxonomy = $v$Nursing Care$v$, npi_official_name = $v$NAKISHA HARRIS$v$, npi_official_title = $v$Owner$v$ WHERE id = 'e9c1999b-017f-413c-bb20-d84b4e384000';
UPDATE public.providers SET is_active = false WHERE id = '3e29d1d2-48d1-4411-ab11-15920867ab81' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$dunn-harris-healthcare-services-llc-atlanta-4898$v$, $v$dunn-harris-healthcarecobb$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
-- whiteemerge-life-careclayton: NPI registry: one GA org, located Decatur, phone 678-266-8878
UPDATE public.providers SET address = $v$929 DEXTER DR, STOCKBRIDGE, GA 30281-5750$v$, npi = $v$1912538869$v$, npi_enumeration_date = $v$2020-01-30$v$, npi_taxonomy = $v$Nursing Care$v$, npi_official_name = $v$HAKEEM ABDULLAH$v$, npi_official_title = $v$Owner$v$ WHERE id = '86d81e53-37d3-4357-8285-06ccd54fa9c3';
UPDATE public.providers SET is_active = false WHERE id = 'a823f573-9264-44b3-8b72-0dcf353aadf6' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$emerge-lifecare-stockbridge-8869$v$, $v$whiteemerge-life-careclayton$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
UPDATE public.providers SET is_active = false WHERE id = 'e1a78fc8-aa39-49dd-a6ef-b166c179b7cc' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$glory-healthcareclayton$v$, $v$glory-healthcare-services-llc-loganville-0746$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;
-- precious-angel-homecare-services-inc-alpharetta-9693: NPI registry: one GA org, phone 404-490-9355
UPDATE public.providers SET name = $v$Precious Angel Homecare Services$v$ WHERE id = '988c9961-ed13-4084-aadf-01f8ac2ecfc9';
UPDATE public.providers SET is_active = false WHERE id = '44a5bee9-b312-4019-92e2-61ba56144ff0' AND is_active;
INSERT INTO public.provider_slug_redirects (old_slug, new_slug, reason) VALUES ($v$newtonprecious-angel-homecarepaulding$v$, $v$precious-angel-homecare-services-inc-alpharetta-9693$v$, 'duplicate listing 2026-12-09') ON CONFLICT (old_slug) DO NOTHING;

COMMIT;
