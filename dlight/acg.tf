// acg.tf
//
// - VPC 내 서버/서비스별 Access Control Group(ACG) 정의 파일
// - 공통 outbound 규칙과, 서버별(inbound) ACG를 분리해서 관리
// - 원칙: Outbound는 기본적으로 any 허용, Inbound는 서비스/소스 IP 별로 최소 허용


# 공통: outbound any
locals {
  default_outbound_rules = [
    {
      protocol    = "TCP"
      ip_block    = "0.0.0.0/0"
      port_range  = "1-65535"
      description = null
    },
    {
      protocol    = "UDP"
      ip_block    = "0.0.0.0/0"
      port_range  = "1-65535"
      description = null
    },
    {
      protocol    = "ICMP"
      ip_block    = "0.0.0.0/0"
      port_range  = null
      description = null
    }
  ]
}

# 1) bastion ACG
# - 외부/내부 모두에서 SSH(22) 및 NLB/ALB에서 접근이 필요한 베스천 서버용 ACG
# - Inbound: 특정 사무실 IP, NLB/ALB, 모니터링 IP 등만 허용
# - Outbound: 공통 outbound(any) 규칙 사용

resource "ncloud_access_control_group" "tachyon_pub_bastion" {
  name   = "tachyon-pub-bastion"
  vpc_no = ncloud_vpc.dlight.id
}

resource "ncloud_access_control_group_rule" "tachyon_pub_bastion_rule" {
  access_control_group_no = ncloud_access_control_group.tachyon_pub_bastion.id

  // Inbound
  inbound {
    protocol    = "TCP"
    ip_block    = "10.0.19.0/26"
    port_range  = "1-65535"
    description = "alb"
  }

  inbound {
    protocol    = "TCP"
    ip_block    = "218.146.20.203/32"
    port_range  = "22"
    description = "디라이트"
  }

  inbound {
    protocol    = "TCP"
    ip_block    = "115.92.157.9/32"
    port_range  = "22"
    description = ""
  }

  inbound {
    protocol    = "TCP"
    ip_block    = "49.50.135.177/32"
    port_range  = "1-65535"
    description = "nlb"
  }

  inbound {
    protocol    = "TCP"
    ip_block    = "211.44.192.110/32"
    port_range  = "22"
    description = "ACME"
  }

  inbound {
    protocol    = "ICMP"
    ip_block    = "0.0.0.0/0"
    port_range  = null
    description = ""
  }

  inbound {
    protocol    = "TCP"
    ip_block    = "112.173.75.97/32"
    port_range  = "22"
    description = "디라이트"
  }

  // Outbound any
  dynamic "outbound" {
    for_each = local.default_outbound_rules
    content {
      protocol    = outbound.value.protocol
      ip_block    = outbound.value.ip_block
      port_range  = outbound.value.port_range
      description = outbound.value.description
    }
  }
}

# 2) tachyon-ai ACG

resource "ncloud_access_control_group" "tachyon_ai" {
  name   = "tachyon-ai"
  vpc_no = ncloud_vpc.dlight.id
}

resource "ncloud_access_control_group_rule" "tachyon_ai_rule" {
  access_control_group_no = ncloud_access_control_group.tachyon_ai.id

  # 실제 상태: bastion ACG -> ai ACG, TCP 22
  inbound {
    protocol                       = "TCP"
    port_range                     = "22"
    source_access_control_group_no = ncloud_access_control_group.tachyon_pub_bastion.id
  }

  dynamic "outbound" {
    for_each = local.default_outbound_rules
    content {
      protocol   = outbound.value.protocol
      ip_block   = outbound.value.ip_block
      port_range = outbound.value.port_range
    }
  }
}

# 3) tachyon-dev ACG

resource "ncloud_access_control_group" "tachyon_dev" {
  name   = "tachyon-dev"
  vpc_no = ncloud_vpc.dlight.id
}

resource "ncloud_access_control_group_rule" "tachyon_dev_rule" {
  access_control_group_no = ncloud_access_control_group.tachyon_dev.id

  # ssh (22) from bastion
  inbound {
    protocol                       = "TCP"
    port_range                     = "22"
    source_access_control_group_no = ncloud_access_control_group.tachyon_pub_bastion.id
  }

  # qgx-back (8090) from bastion
  inbound {
    protocol                       = "TCP"
    port_range                     = "8090"
    source_access_control_group_no = ncloud_access_control_group.tachyon_pub_bastion.id
  }

  dynamic "outbound" {
    for_each = local.default_outbound_rules
    content {
      protocol   = outbound.value.protocol
      ip_block   = outbound.value.ip_block
      port_range = outbound.value.port_range
    }
  }
}


