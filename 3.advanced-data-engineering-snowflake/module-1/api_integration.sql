USE ROLE accountadmin;
CREATE DATABASE course_repo;
USE SCHEMA public;

-- Create credentials
CREATE OR REPLACE SECRET course_repo.public.github_pat
  TYPE = password
  USERNAME = ''
  PASSWORD = '';

-- Create the API integration
CREATE OR REPLACE API INTEGRATION
  API_PROVIDER = git_https_api
  API_ALLOWED_PREFIXES = ('') -- URL to your GitHub profile
  ALLOWED_AUTHENTICATION_SECRETS = ()
  ENABLED = TRUE;

-- Create the git repository object
CREATE OR REPLACE GIT REPOSITORY COURSE_REPO.PUBLIC.ADVANCED_DATA_ENGINEERING_SNOWFLAKE
  API_INTEGRATION = GITHUB_API_INTEGRATION -- Name of the API integration defined above
  ORIGIN = 'https://github.com/benmhara/advanced-data-engineering-snowflake.git' -- Insert URL of forked repo
  GIT_CREDENTIALS = ADMIN_DB.GITHUB_INTEGRATION.github_secrets;

DROP GIT REPOSITORY ADVANCED_DATA_ENGINEERING_SNOWFLAKECOURSE_REPO;

-- List the git repositories
SHOW GIT REPOSITORIES;