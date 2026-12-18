module "dev-infra"{

    source = "./infra-app"
    env = "dev"

    bucker_name = "infra-app-bucket"
    instance_type ="t2.micro"
}

# anthoer workspace
module "dev-infra"{

    source = "./infra-app"
    env = "dev"

    bucker_name = "infra-app-bucket"
    instance_type ="t2.micro"
}
