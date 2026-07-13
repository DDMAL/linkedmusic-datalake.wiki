# Server Access

How to get onto the Virtuoso server (SSH), obtain the permissions you need, and open an `isql` shell. This is the canonical home for the SSH/Docker-permission steps that other ops pages refer to.

> For querying the endpoint from a browser instead, see [[Accessing the SPARQL Endpoint|Accessing the Virtuoso SPARQL Endpoint]].

## 1. SSH into the server

[This guide](https://wiki.internal.simssa.ca/wiki/Network#SSH_Configurations) in the DDMAL Wiki gives step-by-step instructions for SSHing into all of our servers. You will need the [McGill VPN](https://www.mcgill.ca/it/files/it/channels/attach/working_remotely_setup_guide.pdf) to reach the DDMAL Wiki if you are not on McGill Wi-Fi.

Once your SSH config is set up, connect to production with:

```bash
ssh <virtuoso-host>
```

`<virtuoso-host>` is whatever you named the server in your SSH config — it's just a local nickname (e.g. `virtuoso`). Substitute your own alias wherever `<virtuoso-host>` appears in these guides.

## 2. Get the permissions you need

Two things are required to add/remove data and to use the `isql` shell:

- **A Virtuoso account with `dba` permissions.** These are the same credentials you use for Virtuoso Conductor on the web. Contact the Virtuoso admin (Liam), or Dylan or Hanwen, for access or a new account.
- **Membership in the `docker` and `virtuoso-users` groups** on the server. Give the admin the username you SSH in with. A system admin (Hanwen, Dylan) can add you:

  ```bash
  sudo usermod -aG docker <USERNAME>
  sudo usermod -aG virtuoso-users <USERNAME>
  ```

Verify your Docker permissions by running `docker ps` — it should list the running containers without a permission error.

## 3. Open the `isql` shell

The Virtuoso container is named `my_virtdb`. Enter its `isql` shell with:

```bash
docker exec -it my_virtdb isql 1111 <DBA_USERNAME>
```

Then enter your password.

## 4. Confirm it works

Run a quick test query. In `isql`, every SPARQL statement must be prefixed with the `SPARQL` keyword and closed with `;`:

```SQL
SPARQL
  SELECT (COUNT(*) AS ?diammCount)
    WHERE { GRAPH <https://linkedmusic.ca/graphs/diamm/> { ?s ?p ?o } };
```

You should get a non-zero count. For more on working inside `isql`, see [[ISQL Reference|ISQL (Virtuoso)]].
