env                 = "prod"
vpc_cidr            = "10.30.0.0/16"
azs                 = ["us-east-1a", "us-east-1b", "us-east-1c"]
kubernetes_version  = "1.31"
node_instance_types = ["t3.medium"]
node_min_size       = 3
node_max_size       = 6
