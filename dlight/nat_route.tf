// nat_route.tf
//
// - 인터넷으로 나가는 공용 IP가 필요한 프라이빗 서브넷을 위해
//   NAT Gateway를 생성하고, 기본 프라이빗 라우트 테이블에 연결하는 파일
// - VPC: ncloud_vpc.dlight
//   - NATGW: tachyon-natgw
//   - 대상: 프라이빗 서브넷들의 0.0.0.0/0 트래픽

// NAT Gateway 리소스
resource "ncloud_nat_gateway" "tachyon_natgw" {
  vpc_no    = ncloud_vpc.dlight.id                  // NATGW를 생성할 VPC
  subnet_no = ncloud_subnet.tachyon_pub_natgw.id    // NATGW가 위치할 Public Subnet
  zone      = var.zone                              // 가용 영역 (예: KR-2)
  name      = "tachyon-natgw"                       // 콘솔에 표시될 NATGW 이름
}

// dlight-vpc의 기본 프라이빗 라우트 테이블에 라우트 추가
resource "ncloud_route" "dlight_default_private_nat" {
  route_table_no         = "263268"                         // 기존 프라이빗 라우트 테이블 번호 (사전 확인된 값)
  destination_cidr_block = "0.0.0.0/0"                      // 외부(인터넷)로 나가는 전체 트래픽
  target_type            = "NATGW"                          // 대상 타입: NAT Gateway
  target_no              = ncloud_nat_gateway.tachyon_natgw.id
  target_name            = "tachyon-natgw"                  // 콘솔에서 보이는 타겟 이름
}
