// versions.tf
//
// - Terraform 및 Provider 최소 버전 요구사항 정의
// - ncloud provider 4.x 계열, Terraform 1.3 이상에서 동작하도록 설정

terraform {
  required_providers {
    ncloud = {
      source  = "NaverCloudPlatform/ncloud"
      version = "~> 4.0"   # 4.x 메이저 버전 사용 (5.x 로 올리면 breaking change 가능성 있음)
    }
  }

  required_version = ">= 1.3"  # 이 버전 이상 Terraform에서만 실행
}
