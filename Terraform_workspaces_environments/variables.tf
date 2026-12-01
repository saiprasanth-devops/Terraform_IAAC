variable "envvariables"{


    type = map(string)

    default = {


        dev = "t3.medium"
        sit = "t2.micro"
        uat = "t.3micro"
    }
}


#terraform workspace list
#terraform workspace new dev
#terraform workspace select dev
# Subcommands:
#     delete    Delete a workspace
#     list      List Workspaces
#     new       Create a new workspace
#     select    Select a workspace
#     show      Show the name of the current workspace