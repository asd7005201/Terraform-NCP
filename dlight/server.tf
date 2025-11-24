// server.tf
//
// - tachyon 프로젝트에서 사용하는 주요 서버 인스턴스를 정의
//   1) Public Bastion 서버: 외부에서 SSH 접속용
//   2) AI 서버: AI/연산용 서버
//   3) Dev 서버: 내부 개발/운영용 서버
// - 각 서버의 NIC/ACG는 기존 상태(state)를 그대로 유지하여, 재생성되지 않도록 구성

resource "ncloud_server" "tachyon_pub_bastion" {
  name      = "tachyon-pub-bastion"                // 퍼블릭 베스천 서버 이름
  subnet_no = ncloud_subnet.tachyon_pub_sub.id     // Public Subnet (실제 subnet_no = 270551)
  zone      = var.zone                             // 서버가 위치할 가용 영역

  # variables.tf 에 실제 값이 이미 들어 있음
  server_image_product_code = var.server_image_product_code_rocky96  // OS 이미지 (Rocky 9.6 등)
  server_product_code       = var.server_product_code_c2_g3a         // 서버 스펙 (vCPU/RAM 조합 코드)

  login_key_name = var.login_key_name              // SSH 접속 키 이름

  # NIC/ACG는 state(computed) 값 그대로 사용 (따라서 여기서 별도 정의하지 않음)
  # network_interface 블록 선언 X
}

########################################
# 2. tachyon-ai 서버 (현재 실제 subnet = pri-bastion)
########################################

resource "ncloud_server" "tachyon_ai" {
  name      = "tachyon-ai"
  subnet_no = ncloud_subnet.tachyon_pri_bastion.id  
  zone      = var.zone

  server_image_product_code = var.server_image_product_code_rocky96
  server_product_code       = var.server_product_code_c2_g3a

  login_key_name = var.login_key_name

  # NIC/ACG는 state(computed) 값 그대로 사용
}

########################################
# 3. tachyon-dev 서버 (현재 실제 subnet = pri-bastion)
########################################

resource "ncloud_server" "tachyon_dev" {
  name      = "tachyon-dev"
  subnet_no = ncloud_subnet.tachyon_pri_bastion.id 
  zone      = var.zone

  server_image_product_code = var.server_image_product_code_rocky96
  server_product_code       = var.server_product_code_c2_g3a

  login_key_name = var.login_key_name

  # NIC/ACG는 state(computed) 값 그대로 사용
}
