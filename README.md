# Getting Started

1. In a terminal: `cds watch mtx/sidecar`
2. In a second terminal: 
```
cds subscribe t1 --to http://localhost:4005 -u yves:
cds watch --profile local-multitenancy
```
3. Use `alice:` to log in into http://localhost:4004/#Books-manage

## Learn More

The project contains these folders and files:

File or Folder | Purpose
---------|----------
`app/` | content for UI frontends goes here
`db/` | your domain models and data go here
`srv/` | your service models and code go here
`package.json` | project metadata and configuration
`README.md` | this getting started guide


Learn more at https://cap.cloud.sap/docs/get-started/.
