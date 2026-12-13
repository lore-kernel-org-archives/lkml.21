Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148539;
	b=DwkdyVUsd/bLWiq0j3xxMdlIk8D6i9rSaF5TJhXvCWP4tLeDPEPH7a/DV2FC++V+zzR2
	 ymuAYrDnttobaIBY9p1ZpPIhsIQ1Iw8g0fUhMudw2LhAdUOvcvd64ERNKfSHTi/jlravT
	 4MjbK5TL35dxs+dGYGOg3oQFu/OBx21DMcCdsEffwp7R6/LQl4eeO+40eb+wuaniBmGRa
	 hFbC0MaNfnbfLgmktXbTOqLYzmkcP4lS1Kle8sBB1vMnrXY7ivwif/s3eEOEo6azSGws2
	 lKnI3Jxgjji4Sbdip7nh/suCr2KzgiMOX4TVnMZG1SPWGBLs5Mab24XgBu20W0FX6DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2XkKtPgGKh8CZsUdMnO2GgJCz7vTjbpw3l5IigS6wrE=;
	b=Lvbp7yBi4g83XqC2CSWt4sEnMyn50uZSZD9CHBB8aDXaM/VP5xEedNRJMUMG0TkqciOw
	 hb5FAWTST7T8U820R4MLHqJ84BKkBCvSvXKIM4BKv6h8PEs7JvL2D3fewR5KjOxLaWTxp
	 a2jrHf4NbL5s2ICfh69Zom5BKPXb3wwo2Sb5JetuOoLUmAYUnV82Q5QN7PgOS5sy4vP/g
	 JI8T90codpMgepcpYiT8UIaqGcOhRnPOobAAG9tXUz5ijbIyrYQUbCIfOdyUfdmFmMADV
	 Jr6Hq6EsTUkKcXCqXNC1d2bI+zkYmdYdTJ9VUDvFVCc4BdGZ/PimWPgKlaqzgnzsTFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jsbWrTvg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCJxmgCA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F93606A685
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F93606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jsbWrTvg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCJxmgCA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD3wTbd1284616
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2XkKtPgGKh8
	CZsUdMnO2GgJCz7vTjbpw3l5IigS6wrE=; b=jsbWrTvgvPCsgi3aaHk0WQMo1F5
	9s1CWWI2u1GR6BQMAifjkJsjnMQeOGLcOSaZE+W6WvhKG/VRtbKdehQHrY60jtIU
	qmBbCHXg/ol6uQ7Zi1L73OyacdLWGRg2h/+QJcXRRxWTim5TrFhsP0yudFv8R9De
	vZOWb5R0sRrX/tCCodX5VYm+ZmlFdPUnLrWiosLgLwx4N7HCDOcsyqWlwEoB+Mpz
	FRmJ2jWboOJi6Sb//VO+iRnizcDSPYgciGxe2pqst5YPoq9pNjDzwF31P3aRY9U+
	kdy0zEn0vhwclvRZ19L3p9J76p3ktzlNMItEvBMgGfNX1UlIBYtaKs146Og==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj327ur-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:37 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so2895992eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148537; x=1797753337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2XkKtPgGKh8CZsUdMnO2GgJCz7vTjbpw3l5IigS6wrE=;
        b=XCJxmgCA/oOPETjHC+cJIyr8xkFqXwu9agSWsG1Eob+r1LcpwQ0lmrnQv6GMQBYYUP
         7tE9LFWshdydsOXhmrx0g00TQ2ELQzj3XnymBvjPsPb9lSIPF1i9SiCijPEbbILjaNi1
         Nz/0yZ8lx/9iXU8aFh2w3+nmHoYNNB8d/0Jnqa0QIxEjs0euludR14dpJHUEkPMXYwYQ
         7GmwoAk+DZCz+PKiM9q5S1AWQAdFut/eVoir8V6HAZVjELeme28LMKD7sG+4Gi3MTl5z
         1hDWcJQgadEvfxdxONb+WnpovZl1SK+xb/t2Rhnvt8tUDFzs1cnMCnMzlrZjsB7lJ2Az
         T0YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148537; x=1797753337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2XkKtPgGKh8CZsUdMnO2GgJCz7vTjbpw3l5IigS6wrE=;
        b=kt0WSLmgyEew/Q/L/CusAnAfE9k8dIPU6YpSAdn7POR3ZWx5Sr40SUJBg0z6J3KqQW
         hFuu7pwI5iqjxWo6wsGvjk7qEuE1kL6+Kf5grNGJy+hEKe+FGrNwSEb5Es55HTrqLbWN
         fd2leGWBmyjoqjIuveK/+nfzdsLiNY3EyDJyEDSXFcHYE5sP1dShCQuEtSanBVLD5a20
         l31oZe/qW7NHDIOfSahnZkuC8WySEVyy69tT4NjUF7O1yj4xsterOKtNLteV6VOPGau0
         N+deqvLATegnvdyS8ndCV5oNkpdc8B/XVvId/AII/9EnQhxHKn9MAl4D0AfbieSrZ3jS
         U4Fg==
X-Forwarded-Encrypted: i=1; AL+hErFqiYAbtIrQSQCt5VenkSVnGkXPAQly1JNU3mipDoIHs9thVYFfeIzfVCg7kKYZNjUnV7jPVbrwmqr7F5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEilfwriNr4juGJjjgvoIboM+zvQJYQvdIRSB08v67WQ8E0x1Rs
	U2vZ9e5xHHxeiU7RWZnJmr5avyf2josCwwPnOzw3povVEsee3JngGnH6vn+gssqG9KoOnDxrW5a
	PbZfMitQOSeBqIPUINHW+6QjWuKfdFrpCwrYIHfhk13rIO+UJ0i++uWdhxw7e06i/4SU=
X-Gm-Gg: AZFdTZdeCMEvtHkdd60PCes1ZdQnn7iWSCYZv7AnQ+tNXIo7lsHhQlSTsxMyHZD7Esb
	SsXJH0EQ7h4sKvFBkalDkJVhMqhN5JhJqiBKe1HMFSK6Nqhbi/RPVpErA+VTxG7yFlBtp3npkPc
	odij12BSXa2o6fi+CKMSvvQ6td1ERRRpV7ia7Os30ZG80e1Rb6t8Nzx8k8LOPhCU1vywN34mGV3
	UZqFL+Nc818Biytsr5XxJ8LBuiN1ElhZCXpOdrvfVFFDDXyLY90Y8DXOny4QQGCXkjZxnh5f9ua
	OC2qi5pUxMg6dMnQW2dh3SAlGeGRfplrk1RgeDWRJK6311fxPxokub9AbRpFLOLsE3hoEMvd2/c
	3mzZ3ShFRivDakZD81o8noeR19UbzD0RgD1RgT8jY33Xu0F1L8EnSjOt8jN+63T+hVGq5mmd3/8
	o7P0KSa2Gf2D5p3bcW7HUQFm9llcnfbyCOBkifkwS/mSQ=
X-Received: by 2002:a05:7300:6d2c:b0:389:b54f:f1d6 with SMTP id 5a478bee46e88-389fc9a0b7dmr3452041eec.39.1797148537113;
        Sat, 12 Dec 2026 23:55:37 -0800 (PST)
X-Received: by 2002:a05:7300:6d2c:b0:389:b54f:f1d6 with SMTP id 5a478bee46e88-389fc9a0b7dmr3452012eec.39.1797148536635;
        Sat, 12 Dec 2026 23:55:36 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:36 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 09/14] arm64: dts: qcom: milos: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:36 +0800
Message-ID: <20261213075441.37369-10-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: gBvAbPPSCAY25LEocdg-WtB_znlUZDVP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX10eT84BWDEhI
 OP8mCjcXXUxGIFTYN/9V6ahCmt7gCr2YdfGJf6U3hgzil2BITLu0V6LK/aoPvz0+VtrNp+oHqcH
 XVc+zJ/SHIkn7K9ATnSRUsWpqbmhi2EpjIZPRHJ0pUVvHHS858dM8eFbHQT6ZdDALe+IUMIm3g5
 q4v+XDJPtEfTHR74/MXNOCb3q1lAaKlOO/WSu9lR6RuQ7FSbPzLqcfgH6UTTtE3LtzpCSDQDXJ5
 tY79GMFGbhKyQXj8UpAVz1zBxwJ6jANShxLY6ZsCYNZtXZ8QcO11en800bdU4ch4ipQx4rsV/OD
 GP3R4LaIIJARjuf21oIHA4cwbsJGI1jDKjzchJxZg+wlJAfqeYzwhT6kGAWxYCsr7Jl1N8otM11
 GVJCIbOFHs4RmtgtdIuH1q6IBmq69CUEUx+4b2inGMaqL4KsZus+TXWgkLRE5/dB5T1CEUiFdPW
 7+gVP06ccHXh7EWlSBA==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1e4f79 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX991N/j4ozYVl
 2fZkiwrJdaD4AnYiibCqGOfBLgRZtNX8JF4nREa+z8QTXEZnDry03dyDvWu14VjB7YMhbuJt9Yf
 +TNMSEsVav5FjllM7QEXFX16Z/or6LY=
X-Proofpoint-ORIG-GUID: gBvAbPPSCAY25LEocdg-WtB_znlUZDVP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: a6a2c01db720 ("arm64: dts: qcom: milos: Add fastrpc nodes")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/milos.dtsi | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/milos.dtsi b/arch/arm64/boot/dts/qcom/milos.dtsi
index 216254b51903..f3cb97ffb024 100644
--- a/arch/arm64/boot/dts/qcom/milos.dtsi
+++ b/arch/arm64/boot/dts/qcom/milos.dtsi
@@ -3785,30 +3785,30 @@ compute-cb@8 {
 
 					/* note: secure cb9 in downstream */
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x0c0c 0x0>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x0c0d 0x0>;
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x0c0e 0x0>;
 						dma-coherent;
 					};
 
-					compute-cb@15 {
+					compute-cb@f {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <15>;
+						reg = <0xf>;
 						iommus = <&apps_smmu 0x0c0f 0x0>;
 						dma-coherent;
 					};
-- 
2.43.0

