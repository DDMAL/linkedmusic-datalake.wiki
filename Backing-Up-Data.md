As of 9 June 2025, we are backing up our LinkedMusic data in Arbutus' Object Storage. To access it, log into [Arbutus](https://arbutus.cloud.computecanada.ca/project/). Select `Object Store` from the sidebar on the left, then click `Containers` and select `virtuoso`. Data should be uploaded to this directory. Note that this is only suitable for data that will be infrequently accessed. See the relevant [DDMAL Wiki page](https://wiki.internal.simssa.ca/wiki/Digital_Research_Alliance_of_Canada#Cloud_Storage) or [DRAC's object storage page](https://docs.alliancecan.ca/wiki/Arbutus_object_storage) for more details.

The current folder structure of the object storage is as follows:
```
old_folders/
    ArchiveForReconciledEntries/
    csv2rdf_documentation/
    esea/
    Prompt_Engineering/
backup_2025-06-09/
backup_2025-08-18/
```

With `old_folders/` containing an archive of folders that were removed from the repository, and with the `backup_YYYY-MM-DD/` folders containing a backup of the data made on that day, with varying formats.