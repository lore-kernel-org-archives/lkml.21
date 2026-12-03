Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256154;
	b=Ara3bxS5kZCjLxodNYPOp+kzGO4MsF7OUOtaIGkiEZEVoI5S4SEL/1Asvd7w508MD1Rx
	 HQzM94GSRKb4NXRKDRm8jdLb+q8Uyy3roWV0RTVcCXWzr678tGKftVtVcwbnrEXH8M65z
	 0KsEvBqmYHzfLZCZhfR62yNGPJnNbDbgJrAX9sriJuFcspWODKRwqNNCSuL/TUIyZBHL4
	 DOdjDcjYLmcV7+XDd3IRJ1dZ9GhqaySAyeDuVoECmvN980ACGjrvi9aLxIlYmPMD4a0co
	 41qSUrPEuTF/0fQhdzZdhPWq5S5rlCesoHPGctoA665tKfAAhG6f16xAu5iqFHSkpJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lgAtHM15zSrwPzlD3vSsQD902+JZSy3fa6bxb+UI474=;
	b=ALOFc3iCdmxLt4srx+0Z/qlzFUOIZugs/+mYooRaxDdNIQ48IKIpPLXUS0BulFPeA8NC
	 zKuwejX6R5E4iUNMyZ2I59bSTrtQT0za4Bl03IEggkLrroHEvun0nGc0Gi+4WSE99cd3V
	 NyQiOMxD4fxV9TGlJLwBDa+Q0ReCf/ZhVslpW24f+PCahij0CmFuvllZ4JrA/B/NteRdH
	 cCQsAVOqIFNwYJg4kkW09pQyFcq5OsSGmC7pbONx6X8RdbOMgHM7H6a5Wadwz+PIIsM+7
	 sHNCdve3vI/XO1LDH6k5nfGlCxfT4zu0bNr9Rnjkocs0kp4vPUL6m2szbudZDnQfAqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mWQiT6gQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD75F606A690;
	Thu,  3 Dec 2026 00:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD75F606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mWQiT6gQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LGiJ32795255;
	Thu, 3 Dec 2026 00:02:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=lgAtHM15zSr
	wPzlD3vSsQD902+JZSy3fa6bxb+UI474=; b=mWQiT6gQ30JT7qkP0CLz6HlsHZA
	QDNVsJ2eojI5d6YkGLPXkujFqczSB7ok1PcxlKTLzKRqVlIUtQ+gquU0q3/fm555
	g1C5vytcBxTFMY3syW/OWG28AckTwjsuZBlZ22PVzJFyFRpnRZ4vSg5tL37KVkg+
	MpAz/adJXKlShLepOV/zUwwasePlvXfWIq1gXobGniDIGPkQXZZ6Oz6inlzinXBf
	FeXmVlavyYcpce/ggwtKrDgkqLIjNRd9U3z65nkLpzY+GxOZ03cSWr9iDa5I2PXe
	qMnjZgPS5skOy6/wpr50Q/cNFlpaXRw86Xl/4G6IGlXV0LtkNUkkIsrsxgg==
Received: from nalasppmta01.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq2t8r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 00:02:22 +0000 (GMT)
Received: from pps.filterd (nalasppmta01.qualcomm.com [127.0.0.1])
	by NALASPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3024LA1854296;
	Thu, 3 Dec 2026 00:02:22 GMT
Received: from hu-devc-lv-u22-c.qualcomm.com (hu-subashab-lv.qualcomm.com [10.81.24.15])
	by NALASPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B302Lxk1854543
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 00:02:21 +0000 (GMT)
Received: by hu-devc-lv-u22-c.qualcomm.com (Postfix, from userid 212624)
	id 876D3AD9; Wed,  2 Dec 2026 16:02:21 -0800 (PST)
From: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
To: sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org,
        Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
Subject: [PATCH net v6 1/5] net: qualcomm: rmnet: Account for V5 checksum header in headroom
Date: Wed,  2 Dec 2026 16:01:48 -0800
Message-Id: <20261203000152.2083717-2-subash.a.kasiviswanathan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203000152.2083717-1-subash.a.kasiviswanathan@oss.qualcomm.com>
References: <20261203000152.2083717-1-subash.a.kasiviswanathan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10b18e cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=S7Ml1HACSiscvrRVoNkA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA5NSBTYWx0ZWRfXy03flM4A/ckw
 Og+w44QD5GMPpAFptTdhqJaoumighlWrVS14jvrCkhsXz5+d6SFQ5Nbjd5YG4T5YDtyWGpKw7lY
 HoNETjOc1TemCitxzgXmRFx1J8dk7Pw=
X-Proofpoint-ORIG-GUID: 33QxyPoihE05Nze2Tob2g6BcwuYqZW0A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA5NSBTYWx0ZWRfX+ND83skLxjlr
 l1SOdHOqapx6uWrHGZHF6lRMp7sZfJDa3RL8D9Drve+qVPVRGgYTiilomJK/qBYtCINwvPLD8re
 CE/34kpv2Tr1FjfQ/TXoSOf21hgt9UYh6YUlUXOCbMiwEmzm3ERLIlsvaRpe8JskgJdRtjLxcQw
 kbKIJ42/XmpxpX4zhLxxTyrwe2urVlUFU+B7XWu0J55L0aO7WEUH76RwQhNYauu6DjU+qHOSTqe
 DawAakfnks0z3Y+vY6rigI3sV/hJzhe3/8CIQjJXsn/5bHCA7/WRkYvPwVtXCFvg9+uG5Fj/Tnj
 0uAh67fErWJkIVSVz3A1gEugR51tV3wdkayic4p4NnM3FNqsEF+/0UG3Jg/0Hro4w5I2QRZmPl+
 UqVGuQ+ZJGHHiwHsH+2uMngmToyk6/PjXV9EE79b/QSs623XV4O+evjcV3NvnrFE/NHmtkSzSqM
 zZK2j5k2ZakiywSNIhg==
X-Proofpoint-GUID: 33QxyPoihE05Nze2Tob2g6BcwuYqZW0A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020095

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
v6: no change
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

