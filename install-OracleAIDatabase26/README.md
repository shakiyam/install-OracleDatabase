install-OracleAIDatabase26
==========================

Simple installation scripts for Oracle AI Database 26ai (23.26.1) Enterprise Edition single instance database.

Requirements
------------

### Oracle Linux 8 or 9 ###

Internet access is required to install the software from GitHub and Oracle Linux Yum Server.

Please refer to [Database Installation Guide for Linux](https://docs.oracle.com/en/database/oracle/oracle-database/26/ladbi/oracle-database-installation-checklist.html) for the required memory and storage space.

### Oracle Database software ###

Download Oracle AI Database 26ai (23.26.1) software from [Oracle Software Delivery Cloud](https://edelivery.oracle.com/). Then place the downloaded file in the $MEDIA folder. (You can set the environment variable $MEDIA to any value you like.)

* V1054592-01.zip

Configuration
-------------

**⚠️ IMPORTANT**: Always create a `.env` file before running provision.sh. 
Running without `.env` will use weak default passwords from `dotenv.sample`, creating a serious security risk.

Create a secure `.env` file from the sample with proper permissions:

```shell
# Create .env with restricted permissions (owner read/write only)
cp dotenv.sample .env
chmod 600 .env

# Edit the file and set a strong password (DO NOT use default 'oracle')
vi .env
```

**Security Note**: The `.env` file contains sensitive information. Always:
- Set file permissions to `600` (owner read/write only)
- Use strong, unique passwords (avoid default 'oracle')
- Never commit `.env` to version control (already in .gitignore)

Example configuration:
```shell
MEDIA=/mnt
ORACLE_BASE=/u01/app/oracle
ORACLE_CHARACTERSET=AL32UTF8
ORACLE_HOME=/u01/app/oracle/product/23.0.0/dbhome_1
ORACLE_PASSWORD=CHANGE_THIS_TO_STRONG_PASSWORD
ORACLE_PDB=pdb1
ORACLE_SAMPLESCHEMA=TRUE
ORACLE_SID=orcl
```

Provision
---------

When you run `provision.sh`, the following will be performed internally.

1. Loading environment configuration
2. Checking Oracle installation media
3. Installing Oracle Preinstallation RPM and unzip
4. Creating Oracle directories
5. Setting Oracle environment variables
6. Installing rlwrap for SQL*Plus
7. Setting oracle user password
8. Extracting Oracle Database software
9. Installing Mo template processor
10. Installing Oracle Database
11. Creating Oracle Net Listener
12. Creating database
13. Installing sample schemas (if ORACLE_SAMPLESCHEMA=TRUE)

```console
./provision.sh
```

Examples of Use
---------------

Connect to CDB root and confirm the connection.

```console
sudo su - oracle
sqlplus system/oracle
SHOW CON_NAME
```

Connect to PDB and confirm the connection. If you have sample schemas installed, browse to the sample table.

```console
sqlplus system/oracle@localhost/pdb1
SHOW CON_NAME
-- If you have sample schemas installed
SELECT JSON_OBJECT(*) FROM hr.employees WHERE rownum <= 3;
```

Author
------

[Shinichi Akiyama](https://github.com/shakiyam)

License
-------

[MIT License](https://opensource.org/licenses/MIT)
