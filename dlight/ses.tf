// ses.tf
//
// - Ncloud Search Engine Service(SES, OpenSearch) 클러스터 정의
// - 기존에 콘솔에서 생성된 SES 클러스터를 Terraform 상태로만 관리
// - search_engine / manager_node / data_node 스펙은 기존 운영 값과 동일하게 유지해야 plan diff가 안 남음

resource "ncloud_ses_cluster" "tachyon_cluster" {
  cluster_name   = "tachyon-cluster"
  vpc_no         = ncloud_vpc.dlight.id
  os_image_code  = "SW.VELST.OS.LNX64.ROCKY.08.G003"  # plan/state 에서 본 실제 값
  login_key_name = var.login_key_name

  # ----- Search Engine 설정 -----
  search_engine {
    version_code   = "2180"                 # plan 에 나온 실제 값
    user_name      = "dlight-ses"           # plan 기준 실제 계정명
    user_password  = var.tachyon_ses_user_password
    dashboard_port = 5601                   # 콘솔 설정과 동일해야 함
    # port(=9200)는 provider가 알아서 채우는 computed 값이라 안 적어도 됨
  }

  # ----- Manager node -----
  manager_node {
    is_dual_manager = false
    product_code    = "SVR.VELST.HICPU.C002.M004.NET.SSD.B050.G003"
    subnet_no       = ncloud_subnet.tachyon_opensearch.id
  }

  # ----- Master node (실제 state에 존재하던 블록) -----
  master_node {
    count        = 3
    product_code = "SVR.VELST.HICPU.C002.M004.NET.SSD.B050.G003"
    subnet_no    = ncloud_subnet.tachyon_opensearch.id
  }

  # ----- Data node -----
  data_node {
    subnet_no    = ncloud_subnet.tachyon_opensearch.id
    count        = 3
    product_code = "SVR.VELST.HICPU.C002.M004.NET.SSD.B050.G003"
    storage_size = 100
  }

  lifecycle {
    ignore_changes = [
      search_engine[0].user_password
    ]
  }
}
