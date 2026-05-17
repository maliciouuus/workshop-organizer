-- Crée le rôle postgres s'il n'existe pas (requis par le dump legacy)
DO $$ BEGIN
  IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'postgres') THEN
    CREATE ROLE postgres SUPERUSER;
  END IF;
END $$;
