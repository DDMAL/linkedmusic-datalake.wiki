# OpenRefine Reconciliation Fundamentals

- Refer to [OpenRefine Manual's Reconciling page](https://openrefine.org/docs/manual/reconciling) for all OpenRefine reconciliation functions.
- Useful YouTube link: [YouTube Tutorial](https://www.youtube.com/watch?v=wfS1qTKFQoI&ab_channel=WikimedianinResidence-UniversityofEdinburgh)
- We currently use only the WikiData reconciliation service for all works.

# Augment OpenRefine's Capacity

- Refer to [OpenRefine Manual's Increasing memory allocation section](https://openrefine.org/docs/manual/installing#increasing-memory-allocation)
- You must adjust the memory size before working with large files.
- Recommend size is 8GB (8192MB), choose a capable machine to work.

#  Extracting and Applying Steps

### Extracting
- You can extract a sequence of steps in OpenRefine to streamline future reconciliation of the same dataset.
<img width="1440" height="778" alt="01" src="https://github.com/user-attachments/assets/edf8c970-84f2-4c3a-8231-e94e69178076" />

- Select a sequence of steps you want to keep
<img width="1440" height="778" alt="02" src="https://github.com/user-attachments/assets/5de9a5e1-0859-400c-b352-b777eefe78b8" />

- A .json file should appear in your browser's download folder. This contains all the steps you chose. Keep this for further use.

> Do not change what's inside that file unless you know what you're doing.

### Applying

- You can apply the sequence of steps that you kept to redo reconciliation or to reconcile an updated version of the same dataset, provided all column names are the same.
<img width="1440" height="778" alt="03" src="https://github.com/user-attachments/assets/183862b1-23a1-438d-8fdc-5cd67bfa0205" />

- Choose the .json file that contains the steps you want to perform on your project.
<img width="1440" height="778" alt="04" src="https://github.com/user-attachments/assets/e115cfb1-9520-48c9-9cca-4a5ac3a4c38d" />
<img width="800" height="448" alt="05" src="https://github.com/user-attachments/assets/b62da3d3-ae05-4afb-83bf-bab379530be1" />
<img width="1440" height="778" alt="06" src="https://github.com/user-attachments/assets/94e79ce7-f0e0-4e2a-a44b-4beb478493e6" />

- Now wait until OpenRefine is finished, and the sequence of steps will be applied.
