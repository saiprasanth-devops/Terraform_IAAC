The main purpose of the terraform workspaces are we isolated the environments separately.
for example : we have dev,sit,prod we have the space code but using the terraform workspace new dev or sit or prod we can create the workspace.
Below are the list of commands used:

#terraform workspace list

#terraform workspace new dev

#terraform workspace select dev

Subcommands:

    delete    Delete a workspace
    
    list      List Workspaces
    
    new       Create a new workspace
    
    select    Select a workspace
    
    show      Show the name of the current workspace


state file: the state file create multiple state file based on the workspaces/environments 
<img width="1611" height="577" alt="image" src="https://github.com/user-attachments/assets/cf6cecfe-0099-4abb-b75b-1d6752923161" />

<img width="1592" height="506" alt="image" src="https://github.com/user-attachments/assets/047103e9-5dba-4d6e-9eb8-516cacb623dd" />

Here based on the environment it will create the file , before running the terraform script we need to select the particular workspace.
<img width="1075" height="357" alt="image" src="https://github.com/user-attachments/assets/65834bd6-34be-494b-b6fd-82a9fce2d353" />


