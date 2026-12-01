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
