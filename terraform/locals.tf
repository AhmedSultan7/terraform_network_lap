data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  azs = slice(data.aws_availability_zones.available.names, 0, var.az_count)

  # First /24 index per tier -> public: 1,2  app: 11,12  db: 21,22
  tiers = {
    public      = 1
    private-app = 11
    private-db  = 21
  }

  # Keys look like "public-a", "private-app-b", "private-db-a"
  subnets = merge([
    for tier, base in local.tiers : {
      for idx, az in local.azs :
      "${tier}-${substr("abcdefgh", idx, 1)}" => {
        tier = tier
        az   = az
        cidr = cidrsubnet(var.vpc_cidr, 8, base + idx)
      }
    }
  ]...)

  public_subnets = { for k, v in local.subnets : k => v if v.tier == "public" }
  app_subnets    = { for k, v in local.subnets : k => v if v.tier == "private-app" }
  db_subnets     = { for k, v in local.subnets : k => v if v.tier == "private-db" }
}