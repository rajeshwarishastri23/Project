env                 = "staging"
vpc_cidr            = "10.20.0.0/16"
azs                 = ["us-east-1a", "us-east-1b"]
kubernetes_version  = "1.31"
node_instance_types = ["t3.medium"]
node_min_size       = 2
node_max_size       = 4
