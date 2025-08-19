Restart Virtuoso staging Docker instance: `docker restart my_virtdb` or use the docker container id, i.e., `docker restart d67620b6cdd9`.

If no one is available to help, go to [Arbutus](https://arbutus.cloud.computecanada.ca/project/instances/) and soft reboot the instance.

<img width="1647" height="661" alt="image" src="https://github.com/user-attachments/assets/a944b7f3-bb53-4c18-900f-ddaa1f926c01" />

Then SSH in and do:

```
sudo -i
cd /srv/webapps/virtuoso
docker ps -a 
(find the docker container name/id)
docker restart [docker container name/id]
```

If soft rebooting does not work, a user with admin privileges may be needed.