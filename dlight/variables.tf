// variables.tf
//
// - Terraform 전체에서 공통으로 사용하는 변수 정의
// - NCP 인증 정보, 리전/존, 서버/NKS/SES/MySQL 스펙 및 계정 정보를 한 곳에서 관리
// - 민감정보(Access Key, Password 등)는 terraform.tfvars 에서 주입하는 것을 권장


// NCP API 인증 정보 (민감정보, tfvars 로 주입)
variable "ncloud_access_key" {
  type      = string
  sensitive = true
}

variable "ncloud_secret_key" {
  type      = string
  sensitive = true
}

// 리전/존 기본값
variable "region" {
  type    = string
  default = "KR"
}

variable "zone" {
  type    = string
  default = "KR-1"
}

// 서버/클러스터 공통 SSH 키 이름
variable "login_key_name" {
  type    = string
  default = "tachyon-key"
}

// HTTPS 인증서 번호 (WAF/LB 등에서 사용)
variable "tachyon_cert_no" {
  type = string
}

// Cloud DB for MySQL 관리자 계정 정보
variable "tachyon_mysql_admin_id" {
  type = string
}

variable "tachyon_mysql_admin_password" {
  type      = string
  sensitive = true
}

// SES(OpenSearch) 클러스터 계정 비밀번호
variable "tachyon_ses_user_password" {
  type      = string
  sensitive = true
}

// NKS 클러스터/노드 스펙
variable "nks_cluster_type" {
  type    = string
  default = "SVR.VNKS.STAND.C002.M008.G003"
}

variable "nks_node_product_code" {
  type    = string
  default = "SVR.VSVR.AMD.HICPU.C002.M004.G003"
}

// 일반 서버 이미지/스펙 (Rocky 9.6 / c2.g3a)
variable "server_image_product_code_rocky96" {
  type    = string
  default = "SW.VSVR.OS.LNX64.ROCKY.09.G003"
}

variable "server_product_code_c2_g3a" {
  type    = string
  default = "SVR.VSVR.AMD.HICPU.C002.M004.G003"
}


// SES(OpenSearch) 관련 변수들

# 콘솔에서 SES OS 이미지 코드 확인 후 여기 넣기
variable "ses_os_image_code" {
  type        = string
  description = "SES 클러스터에서 사용할 OS 이미지 코드 (콘솔에서 확인)"
  default     = ""  # TODO: 실제 코드로 채우기
}

# SES Search Engine 버전 코드 (예: OPENSEARCH_2_18)
variable "ses_version_code" {
  type        = string
  description = "SES Search Engine 버전 코드"
  default     = "OPENSEARCH_2_18"  # 실제 콘솔 값과 다르면 plan 에서 diff 로 보일 거라, 그때 맞춰주면 됨
}

# SES Search Engine 유저 이름 (예: admin)
variable "ses_user_name" {
  type        = string
  description = "SES Search Engine 계정 이름"
  default     = "admin"  # 실제 값과 다르면 나중에 수정
}

# SES 노드 product code (manager/data 공통 사용)
variable "ses_node_product_code" {
  type        = string
  description = "SES manager/data node product code (콘솔에서 확인)"
  default     = ""  # TODO: 실제 코드로 채우기
}


# MySQL 관련 변수들
# Cloud DB for MySQL 이미지 (API 응답 확인한 값)
variable "mysql_image_product_code" {
  type    = string
  default = "SW.VMYSL.OS.LNX64.ROCKY.08.MYSQL.B050.G003"
}

# 각 CDB의 계정 비밀번호 (tfvars 로 주입 추천)
variable "tachyon_mysql_password" {
  type      = string
  sensitive = true
}

variable "tachyon2_mysql_password" {
  type      = string
  sensitive = true
}
