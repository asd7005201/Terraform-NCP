// vpc_subnet.tf
//
// - dlight 프로젝트 전용 VPC 및 Subnet 정의
// - VPC 한 개(10.0.0.0/16) 아래에 Public/Private Subnet을 역할별로 분리
// - Subnet 이름 규칙: tachyon-<용도> 형식 (bastion, lb, cdb, nks-worker 등)

resource "ncloud_vpc" "dlight" {
  name            = "dlight-vpc"      // VPC 이름 (콘솔 표시용)
  ipv4_cidr_block = "10.0.0.0/16"    // 전체 VPC 대역
}

locals {
  # 각 Subnet에서 공통으로 사용하는 기본 Network ACL 번호
  default_nacl_no = ncloud_vpc.dlight.default_network_acl_no
}


# 1) tachyon-pub-sub (Public, 일반)
resource "ncloud_subnet" "tachyon_pub_sub" {
  vpc_no         = ncloud_vpc.dlight.id
  subnet         = "10.0.20.0/24"
  zone           = var.zone
  network_acl_no = local.default_nacl_no
  subnet_type    = "PUBLIC"
  usage_type     = "GEN"
  name           = "tachyon-pub-sub"
}

# 2) tachyon-cdb (Private, 일반)
resource "ncloud_subnet" "tachyon_cdb" {
  vpc_no         = ncloud_vpc.dlight.id
  subnet         = "10.0.19.192/27"
  zone           = var.zone
  network_acl_no = local.default_nacl_no
  subnet_type    = "PRIVATE"
  usage_type     = "GEN"
  name           = "tachyon-cdb"
}

# 3) tachyon-pri-lb (Private, LoadBalancer)
resource "ncloud_subnet" "tachyon_pri_lb" {
  vpc_no         = ncloud_vpc.dlight.id
  subnet         = "10.0.19.64/26"
  zone           = var.zone
  network_acl_no = local.default_nacl_no
  subnet_type    = "PRIVATE"
  usage_type     = "LOADB"
  name           = "tachyon-pri-lb"
}

# 4) tachyon-pub-lb (Public, LoadBalancer)
resource "ncloud_subnet" "tachyon_pub_lb" {
  vpc_no         = ncloud_vpc.dlight.id
  subnet         = "10.0.19.0/26"
  zone           = var.zone
  network_acl_no = local.default_nacl_no
  subnet_type    = "PUBLIC"
  usage_type     = "LOADB"
  name           = "tachyon-pub-lb"
}

# 5) tachyon-pub-natgw (Public, NatGateway)
resource "ncloud_subnet" "tachyon_pub_natgw" {
  vpc_no         = ncloud_vpc.dlight.id
  subnet         = "10.0.19.160/27"
  zone           = var.zone
  network_acl_no = local.default_nacl_no
  subnet_type    = "PUBLIC"
  usage_type     = "NATGW"
  name           = "tachyon-pub-natgw"
}

# 6) tachyon-pri-bastion (Private, 일반)
resource "ncloud_subnet" "tachyon_pri_bastion" {
  vpc_no         = ncloud_vpc.dlight.id
  subnet         = "10.0.19.128/27"
  zone           = var.zone
  network_acl_no = local.default_nacl_no
  subnet_type    = "PRIVATE"
  usage_type     = "GEN"
  name           = "tachyon-pri-bastion"
}

# 7) tachyon-opensearch (Private, 일반)
resource "ncloud_subnet" "tachyon_opensearch" {
  vpc_no         = ncloud_vpc.dlight.id
  subnet         = "10.0.18.0/24"
  zone           = var.zone
  network_acl_no = local.default_nacl_no
  subnet_type    = "PRIVATE"
  usage_type     = "GEN"
  name           = "tachyon-opensearch"
}

# 8) tachyon-nks-worker2 (Private, 일반)
resource "ncloud_subnet" "tachyon_nks_worker2" {
  vpc_no         = ncloud_vpc.dlight.id
  subnet         = "10.0.17.0/24"
  zone           = var.zone
  network_acl_no = local.default_nacl_no
  subnet_type    = "PRIVATE"
  usage_type     = "GEN"
  name           = "tachyon-nks-worker2"
}

# 9) tachyon-nks-worker1 (Private, 일반)
resource "ncloud_subnet" "tachyon_nks_worker1" {
  vpc_no         = ncloud_vpc.dlight.id
  subnet         = "10.0.16.0/24"
  zone           = var.zone
  network_acl_no = local.default_nacl_no
  subnet_type    = "PRIVATE"
  usage_type     = "GEN"
  name           = "tachyon-nks-worker1"
}
