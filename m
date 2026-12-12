Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057174;
	b=SSQ7q82UELQknMeVGZ8NGo8aMzvcJVeA5tTgFy0Ub10vxJbBtjWqpMv+7qIuJ/pB9Xhs
	 XdrdLUFgb0QOCH/XJ/HkZeRWu4Lt3atlAshHonugWznIqRrTQRYmcM4oIGc6wvaRwQjW0
	 8A5UXm9f4KMnK9OBrMTdTK+tz85UpSHSmHe2b/mbjDajweF4dFAKUbsyOnk4VY3B9R/p9
	 0+KfP5LtgYP9MoXdMx8iAw185mvsRUYnFWnZEhtElr5cCcD7NM0YvFqmoh5pG0F5ZZ8G5
	 B6MTcwpUy7Wi2f9Gzthu89Yp5BNmzr7+F6Oi9J8CRxY6Os1WEPiUL/eoKH+VhH7IrwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fRcLsH76HjQdXGa6D1v3VNNtP4zAKPvdkOJhEvFnq0U=;
	b=Bu01jyrGC0m5qn8cwGcvP0XQSw/ynxogve73KHNPvbIW9o7nwqK6+qMh3tQgf4Rel7OS
	 3B2OEGj1EXO1sLtlJoqp37/AhLg9IBzqu8VwQ09NlblrLrUAv+fmyDWUWTpGAXkPLIcYR
	 0mEEDuOdJk3KpdHOMWx0weELnb24rp9DA03Ka1U4h6wI9vEKF9pYaGTl+3fHiYY1oIKSP
	 6hXn2ZqiiOcs0Qr4xo79fT51ty2JkIJEZixNJEcTJ6bCUCd2cOCJSNz5CNFHfA0k3Gw21
	 +S1bd4QDjCuKlgSKTrkLQ9SPRHODY1ZBu5Gruf1emcXOk9F0v1qV2yvdSnM2FfdSvxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lmi+V7pj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD3B606A31D;
	Sat, 12 Dec 2026 06:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lmi+V7pj
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58XeY2106631;
	Sat, 12 Dec 2026 06:32:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=fRcLsH76HjQ
	dXGa6D1v3VNNtP4zAKPvdkOJhEvFnq0U=; b=Lmi+V7pje70EKWttrd92GyNTYR2
	2wU2kL9MkAJIG4+aotBli8Ym8GY0EjPiJSnsiMGULW2RmTDY/CAXAWgK6Y4M/8u7
	6zbf0Pgoa3ImGPhEhWWjstFwgYtxvCABUSAvMw+vKlDIj8awQMqCi1SwxX4Q0DUI
	i5x9n4QeKRgi+QU+Y+aPWnC/yXRy6aXf6xQJYxScYtgySt72IvY7y2bNw0j2+DXR
	k4+SUwjI5zcKVqeypoT5xRcDNH/bfc+OdqfEDvzCJoi16MbRWwUKOzxde+DgY1si
	riqQqeK7YTkxQpMhZXUsvHf9+sVq2ldTLu87xw3pcAf2hXwaJk+MPaZXhdw==
Received: from nalasppmta05.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj3055t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 06:32:44 +0000 (GMT)
Received: from pps.filterd (nalasppmta05.qualcomm.com [127.0.0.1])
	by NALASPPMTA05.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC6WhLY691487;
	Sat, 12 Dec 2026 06:32:43 GMT
Received: from hu-devc-lv-u22-c.qualcomm.com (hu-subashab-lv.qualcomm.com [10.81.24.15])
	by NALASPPMTA05.qualcomm.com (PPS) with ESMTPS id 6BC6WhF5691480
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 06:32:43 +0000 (GMT)
Received: by hu-devc-lv-u22-c.qualcomm.com (Postfix, from userid 212624)
	id 39D11AC6; Fri, 11 Dec 2026 22:32:43 -0800 (PST)
From: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
To: sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org,
        willemb@google.com,
        Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
Subject: [PATCH net-next v7 1/5] net: qualcomm: rmnet: Account for V5 checksum header in headroom
Date: Fri, 11 Dec 2026 22:32:14 -0800
Message-Id: <20261212063218.630945-2-subash.a.kasiviswanathan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>
References: <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: ZLm_zMIex0AhZaM301SR-AlS2EEBZTuq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX43BsRP2xdCFH
 NCPPGy3D5r5Mg7qd1JeRjrAV3oQKb8bf+WJY+dXdnxINX1p/6Xb2vltxGNhp9ClI8OsRIQW7Acc
 WdyEGW9pzvGVLKFMgw1wpgNTQSg2m2RjcRm15jYK/mgdDJqOa6MhN0LqMQghPg8v66i7Lov6rWQ
 OrRizXGGsY6tW1NK8FF76m3vEn9f1kU0IjAkpYdwpKE/D1s/JKIGHwBbdf5XsR2+OypEfVM11nn
 7szCRRgIly/Gf30ZdOPE3K4Q6eti4J3uGDhPIm5kyxbSfcxA09esQ79iDDlVOtRWeZvFZWO8llb
 f2ffL2hNkkzHfg6Imhs3XAKrJcBwHFFgushDe8hPmj4lDdzOePIUuIWLB/De24tBQJQj3OJtmAZ
 hMJ/SC7xOMxOTYsn0z9vL0fn7J12N8PbhUNCozZHubI86JCpGTzSMLJsCFu0lKPy1jxkQ/cERFN
 YO1m5CoGVCg++TkfUVw==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1cea8c cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=S7Ml1HACSiscvrRVoNkA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX4KR5SOuHOgmK
 kjd+aFQ16nmLgzn3gNlRID34ex293t8fHB56garLak00YW2wHRnwCfkc5QmZvhScVgXGpMTSmh9
 Ue9qnI+8agbbUnVD2f+RclOKcQI2Qg4=
X-Proofpoint-ORIG-GUID: ZLm_zMIex0AhZaM301SR-AlS2EEBZTuq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120025

rmnet_vnd_headroom() only reserves space for the V4 egress checksum
header. A device using V5 checksum offload therefore gets an MTU which
is too large for the real device once the V5 header is added on egress.

Include the V5 checksum header in the headroom calculation when the V5
egress checksum flag is set.

Fixes: b6e5d27e32ef ("net: ethernet: rmnet: Add support for MAPv5 egress packets")
Co-developed-by: Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>
Signed-off-by: Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>
Signed-off-by: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
---
v7: no change
v6: https://lore.kernel.org/all/20261203000152.2083717-2-subash.a.kasiviswanathan@oss.qualcomm.com/
v5: https://lore.kernel.org/all/20261117060737.2764327-2-subash.a.kasiviswanathan@oss.qualcomm.com/

 drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
index 5f921cddf82b..fd10aa418be7 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c
@@ -74,6 +74,8 @@ static int rmnet_vnd_headroom(struct rmnet_port *port)
 
 	if (port->data_format & RMNET_FLAGS_EGRESS_MAP_CKSUMV4)
 		headroom += sizeof(struct rmnet_map_ul_csum_header);
+	else if (port->data_format & RMNET_FLAGS_EGRESS_MAP_CKSUMV5)
+		headroom += sizeof(struct rmnet_map_v5_csum_header);
 
 	return headroom;
 }
-- 
2.34.1

