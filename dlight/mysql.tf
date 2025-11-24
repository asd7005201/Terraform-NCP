########################################
# Cloud DB for MySQL - tachyon-service
########################################
# - 고객사의 기존 Cloud DB for MySQL 인스턴스를 Terraform으로 관리하기 위한 리소스
# - 실제 생성은 콘솔에서 이미 완료되어 있고, terraform import 로 상태만 맞춰둔 상태
# - 주의: 사용자 계정, DB 이름, host_ip 등의 값은 실제 운영 값과 일치해야 함

resource "ncloud_mysql" "tachyon_service" {
  # 이미 import 된 인스턴스
  # terraform import ncloud_mysql.tachyon_service 111637245

  # 생성 시 필수 인수들 (문서 기준)
  subnet_no          = "268180"                # Cloud DB가 속한 Subnet 번호 (state에서 확인한 값)
  service_name       = "tachyon-service"       # Cloud DB 서비스 이름
  server_name_prefix = "tachyon-server"        # 내부 DB 서버 이름 prefix
  user_name          = "tachyon"               # 기본 접속 계정명 (실제 운영 계정과 일치 필요)
  user_password      = var.tachyon_mysql_password  # DB 계정 비밀번호 (민감정보, tfvars로 관리)
  database_name      = "tachyon"               # 기본 생성 DB 이름
  host_ip            = "%"                    # 접속 허용 IP/CIDR (운영 환경에 맞게 제한 권장)

  # MySQL 이미지 (G3, 8.0.42 계열)
  image_product_code = var.mysql_image_product_code

# Cloud DB 특성상 Terraform이 관리하기 애매한 필드가 많기 때문에
# 아래 필드 변경은 무시(ignore)하여, 콘솔에서의 운영 변경과 충돌하지 않도록 함
  lifecycle {
    ignore_changes = [
      subnet_no,
      service_name,
      server_name_prefix,
      user_name,
      user_password,
      database_name,
      host_ip,
      backup_time,
      backup_file_retention_period,
      engine_version_code,
      is_backup,
      is_ha,
      is_multi_zone,
      is_storage_encryption,
      port,
      mysql_config_list,
      mysql_server_list,
      access_control_group_no_list,
      vpc_no,
      region_code,
      image_product_code,
    ]
  }
}

########################################
# Cloud DB for MySQL - tachyon-service2
########################################

resource "ncloud_mysql" "tachyon_service2" {
  # terraform import ncloud_mysql.tachyon_service2 111637329

  subnet_no          = "268180"
  service_name       = "tachyon-service2"
  server_name_prefix = "tachyon-server2"
  user_name          = "tachyon"                  
  user_password      = var.tachyon2_mysql_password
  database_name      = "tachyon2"                 
  host_ip            = "%"

  image_product_code = var.mysql_image_product_code

# Cloud DB 특성상 Terraform이 관리하기 애매한 필드가 많기 때문에
# 아래 필드 변경은 무시(ignore)하여, 콘솔에서의 운영 변경과 충돌하지 않도록 함
  lifecycle {
    ignore_changes = [
      subnet_no,
      service_name,
      server_name_prefix,
      user_name,
      user_password,
      database_name,
      host_ip,

      backup_time,
      backup_file_retention_period,
      engine_version_code,
      is_backup,
      is_ha,
      is_multi_zone,
      is_storage_encryption,
      port,
      mysql_config_list,
      mysql_server_list,
      access_control_group_no_list,
      vpc_no,
      region_code,
      image_product_code,
    ]
  }
}
