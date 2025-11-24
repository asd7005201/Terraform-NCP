// provider.tf
//
// - Naver Cloud Platform(NCP) Terraform provider 설정 파일
// - 공통으로 사용할 리전/인증 정보를 정의
// - 실제 액세스 키는 variables/terraform.tfvars 에서 주입

provider "ncloud" {
  support_vpc = true                     // VPC 기반 리소스 사용 여부 (반드시 true)
  region      = var.region               // 리전 코드 (예: KR, JP 등) – variables.tf에서 관리
  access_key  = var.ncloud_access_key    // NCP Access Key (민감정보, tfvars로 분리)
  secret_key  = var.ncloud_secret_key    // NCP Secret Key (민감정보, tfvars로 분리)
}
