# ADR 0007: SSM Session Manager, no SSH
**Status:** accepted
**Decision:** Bastion and runner hosts have no public IP and no inbound rules. Access and Ansible connect through SSM (`community.aws.aws_ssm`). IMDSv2 required.
**Consequences:** No key management or open ports; needs SSM endpoints or NAT, and an S3 bucket for Ansible file transfer.
