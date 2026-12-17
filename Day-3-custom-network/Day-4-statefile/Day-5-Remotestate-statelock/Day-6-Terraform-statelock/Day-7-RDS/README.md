# Day 7: RDS

This example creates a private MySQL 8.0 RDS instance in a new VPC in
`us-east-1`. The instance uses the `db.t3.micro` class, encrypted storage, and
AWS-managed master credentials stored in Secrets Manager. It is not publicly
accessible; MySQL traffic is allowed only from inside the VPC.

The database, VPC, and managed secret incur AWS charges while they exist. Check
current regional pricing before applying. Terraform state is stored locally in
this directory and can contain infrastructure metadata; keep it private.

From this directory, with AWS credentials configured:

```powershell
terraform init
terraform plan
terraform apply
terraform output
```

To remove the resources after use:

```powershell
terraform destroy
```

The instance endpoint is private. Connect from a host in the VPC. Retrieve the
master credentials from Secrets Manager using the ARN in the
`master_secret_arn` output.
