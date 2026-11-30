# Lab Architecture

The lab uses AWS-native services for detection and automated response:

1. Terraform provisions the VPC, target EC2 instance, GuardDuty, AWS Config, Security Hub, and Lambda resources.
2. GuardDuty identifies reconnaissance activity and publishes findings to EventBridge.
3. EventBridge invokes the isolation Lambda for matching GuardDuty finding types.
4. Lambda tags the target instance and removes ingress rules from its associated security groups.
5. AWS Config and Security Hub provide compliance context and findings for the environment.
