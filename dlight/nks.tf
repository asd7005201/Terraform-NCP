variable "nks_k8s_version" {
  type    = string
  default = "1.33.4-nks.2"  # 기본 Kubernetes 버전 (필요 시 변수로 오버라이드 가능)
}

resource "ncloud_nks_cluster" "tachyon" {
  name        = "tachyon-cluster"            # 클러스터 이름
  vpc_no      = ncloud_vpc.dlight.id         # 클러스터가 생성될 VPC
  zone        = var.zone                     # 가용 영역

  cluster_type   = var.nks_cluster_type      # 클러스터 타입 (예: SVR, HPC 등) – variables.tf에서 관리
  k8s_version    = var.nks_k8s_version       # Kubernetes 버전
  login_key_name = var.login_key_name        # 워커 노드에 접속할 SSH 키 이름

  lb_private_subnet_no = ncloud_subnet.tachyon_pri_lb.id  # 내부 LB용 Subnet
  lb_public_subnet_no  = ncloud_subnet.tachyon_pub_lb.id  # 외부 LB용 Subnet

  subnet_no_list = [
    ncloud_subnet.tachyon_nks_worker1.id,
    ncloud_subnet.tachyon_nks_worker2.id,
  ]
  
# 클러스터 생성 후 콘솔에서 변경될 수 있는 항목은 Terraform이 무시하도록 설정
  lifecycle {
    ignore_changes = [
      access_entries,
      log,
    ]
  }
}

# 기본 노드풀 정의
resource "ncloud_nks_node_pool" "tachyon_default_np" {
  cluster_uuid   = ncloud_nks_cluster.tachyon.uuid  # 상단에서 정의한 클러스터 UUID 참조
  node_pool_name = "tachyon-node-pool"              # 노드풀 이름 (실제 값에 맞춰 이미 정의됨)
  node_count     = 2
  product_code   = var.nks_node_product_code

  subnet_no_list = [
    ncloud_subnet.tachyon_nks_worker1.id,
  ]

  autoscale {
    enabled = false
    min     = 0
    max     = 0
  }

# 노드 스펙 코드 변경은 콘솔에서 조정될 수 있으므로 Terraform에서는 변경 감지만 무시
  lifecycle {
    ignore_changes = [
      server_spec_code,
    ]
  }
}




