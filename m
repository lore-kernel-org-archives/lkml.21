Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603450;
	b=bLPv0pZ5MSc4VS5EObgMGuVLPZIEVKW8obstRAAxnnVlaX7UMAZuRNGokXTmICAbjhwn
	 z6rze4DX7uCIplrcOdWGNBIsfnbsA1KNXZoSr0y5GJYF/wBMJw88kedT4lSvk8GGF+9H1
	 2WY3tsb1HpnTiM/rU7NX6tvdeKqd2rs5KRPc29GaIFJaPFCabXn5U23wyOigK3q1Kf3bw
	 0D5IQGL2c/tgGGCYQIuPVmo1FHp0y6KUKGiJWQKlOVxDQRsn1bq/WrwzUdZ9EW32e90Oo
	 C5zRU0NCCitvEA5OR27caVoxswfaJwxEpC/KMruYuaCEZaar0wHEjbHgDs341w7UQbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
	b=InL19+hY2W972a7d9Sf/AFKpYeKGh2HNJjhyDCh1ergtbzTXsJiCpEL+cKEegi6Fq1LR
	 tCApdVtkVJpua3vFc90i7p27YIStUF1Skx625LRnFfORHZueZ6l90cNAa9TC/9B6T4wGq
	 sEw4EGP03AQgZiLAYMWL45rsu4fQDgM2eIY4u8TVjkQqgchhh2/LtEVRy8hYUI5KBNuA6
	 e9O0J0N9VTG4sBtskU4A1jrJXJlXYn2fGFc8hAekQEJMIzpzQtrhsdwtYgtjRhK/zmMGm
	 wVI7doi4PfoP4l1jID7YLepMhlEpy6dbVMG0dK7b3eVPnegQoB37e0p1MmDlu5d72aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UDPsj74E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnInnSmd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD6A606A687
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD6A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UDPsj74E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnInnSmd
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmm33460791
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Qu8KcTVqZ+y
	hZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=; b=UDPsj74EyhhXAdU2sL6NEAqlA9Q
	CS+C7yr2VjdVqPQrLsh5+Ucr7bHso/VmeNLuT8Tncg0aG3oaTqpRQ6B0dPR3BrJE
	CqONAvhXhHe2ZbBV4wcYoWNYt/25/bYuq/ADtJ2r7+N9UUs9VzuWomUdvybjIcwk
	nYcb8w692cOqSTR/Q/yyiB5C5mQlij2spq+NggsAzAU9Cr2MqZVNyGcqo56Ubj9Y
	jbyRWFqs8zaWgimJraI9WMy3rRB6JNW41JbM8rEhWDj/LPgAwsiTcptbIZIsR+Er
	FE+Vo2YxdBz4w9x7FJG6iZwigmw2BbGvCxdmTwtVaktVxAcroEyGJNwQRaA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9vyj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:28 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd7f167882so439306137.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603448; x=1798208248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
        b=XnInnSmdDv1rIs18Eg01tk++S7+/dv0zoSpcTWgBW+ngNjz0uRjvUt3v+5hPngAcMs
         FhNqZZMEYSztxLVg/jjVqlfdzEKutxv37jOw4zLxR8Zgw87e5FWWsIo5xMNJi/RPtalb
         gaFDDYDlHNpLzr5dyElF1VXMj6WUXrIivTE2/mzG3uqcJnVbBP6NYPD2Vy3d7R3xYcYS
         TgbHYD9u5qiTBty+ohyGg1KkcvXy31JiBS8jsxNrB0CiT2/FH7JTpbPrbXZAwm4vhQSZ
         pNcVna6BE2YqTssyENw9kxovJQImr2VbTC3Q4DexKMTcdFlHSd5mXowpQvD650tZYeSC
         RIdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603448; x=1798208248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
        b=Vhfu8UEFOoQ027tLgJuoQuxcDwYfoc6AE6/6ZEmdqf+mZV8loUh+UMuhTcPVg0yu0j
         zIegXhH5ENsltLRU/bdLpSM4XpDkf2vrDhYB8flp2WCBr84YrLtsny/KWGnAlI9o2Bpu
         E9wrzs9IYuaSrbQBfvonF7pmHqD8Czyn3E5uOYyjGp4tgfTvkgMIi0ups83FnfB1RnmL
         xsiAaab5G20c9hj3EDO4Qt2eQbyzlbTwpZCglu6GCNbtapg+GgDI9yYeTuirGycAro10
         YtQtDqNabQFjgvMAAhcx/RB5SJcDbcn29CAMvG4axRZiIYzypSGaLLlHPA8OiKbM7UaV
         Vlkg==
X-Forwarded-Encrypted: i=1; AL+hErGqUPH0DwAdXjbdxuKHH4jAKr6mzKT/eGfDFdHteF35pevFBRARKJUzGktX9kqi2jh/Ath9SfhOUGBFg7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAg1rJ+F25BEPFRAyRazXPTYsIkf0eLVH/IqhTQ6wUznR0bxZU
	8ArwLeZ8mNM477hcxyALvn4bW9uwX2axDQAr8WqXKXrbxXiHhKcZ3tP7QHpZwVvwQnBH/MoZ/NH
	dZ8GFrZsKyxwrm0e7Dbd4fqibUvB1Xks2AD5N/xcRhx8Lh/+e0eLud/sAIxYDAV4V82E=
X-Gm-Gg: AZFdTZcfDB79ukTDyIeR6oLTh3ponVez1QcR+FrD1uJnXtMRZ++gm6Uf/8qj+/Mvdvn
	8zCDdtGjJ42Ff3T0pXmBtopp/KKjEMZiF8loXKgtL1Qnx7EDtBzYV2efb4MIy3Zb9QFgamZ0geQ
	sRivOrt5rOkSrr5pZobDyQi6z+xQWpYinfo8TgONNcclA+KgAK8AweAacbfy296bbzVBSRsLj5U
	mivVGfcfDa+M2RDHLXIWGyN2UsKbxZOcT9z1omlzsVjhozBMvEzHKZzoR6Apnk/Xt94sk38UVTC
	e4A239mcWUFJgWSNYNVVObJD8wI2QsBqZrFJ0v9ARBSnRLX8jQKnPzwY2hXtcN6y2Eq0l3PToTU
	+Vnc7Uv2xCmQNqn03+lEggOyQaiH1iuCvnF3o0zANHJfNG8XEquibuMgRmWE7rsyzi/DUUiQkY6
	jPBl1fAW57
X-Received: by 2002:a05:6102:5806:b0:7db:7f61:7b7 with SMTP id ada2fe7eead31-7dd7d252fa9mr947304137.37.1797603448265;
        Fri, 18 Dec 2026 06:17:28 -0800 (PST)
X-Received: by 2002:a05:6102:5806:b0:7db:7f61:7b7 with SMTP id ada2fe7eead31-7dd7d252fa9mr947257137.37.1797603447758;
        Fri, 18 Dec 2026 06:17:27 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:26 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v3 09/10] arm64: dts: qcom: sc7280: add the Titan camera NoC node
Date: Fri, 18 Dec 2026 16:17:03 +0200
Message-Id: <20261218141704.3506896-10-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-GUID: KL8pgtcMnK-p8Zx7w49lLKYVxgSozKUU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX+8HNXszZzuzv
 6n1exJzftt9gZ0w0cEevHewyRWU+KUa2mvarRlZeUXD9byEqrw7CwSy9KxV/qareEfIan+WRjud
 8FcAqwJCZi8/hUu72YdWZ67dBS1Bkr8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX6LjjbKUEfecz
 JnIZUSMZU+r8QYQuS1DguHIi47q4n/16ZiQR3JNVWwyEU3k4PBLZ24QGnJH9dI7vNZjTDWLgG8s
 6xY9wE9SCLYhZJxtMyOSoq9pyzyyaiQK6wOIy3xhGtuNrRFMrP7zBGyiLQRpBz0BRykWOhVLCkR
 4sXbGKrPEdjCZ2DIf+d9deW9G3iN7x3MRL+dPRWrucXoRkcVZM0BTg1ofB2IcIT4lx3huzDjz/d
 1ZnPYX4POH5UdYMmcOjCUnSdsFwGOLtUGd6k718Rjp8msczUkA27kqVhCyzk6Nog4rermc9L7TV
 o2x+rpjb87fCYh3mMg7nQhErvqDWvOY1uOP0GFVAKnp/O19ydqclQDYe66XG9vx8qA3awAFKEaG
 94l6OfsvcNZmim0UxoBbEZVGPFT0fYeNqjBnw66DwF+EVOkauTNj8gvQtuMSf61h1lIQqQlN1oA
 Us0vt6bgEVPBCONs3Kw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b254078 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=fx3xC-Cc4u6Mp8KCQTEA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: KL8pgtcMnK-p8Zx7w49lLKYVxgSozKUU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

The node is disabled by default.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e..a15f6d5c4e0c 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5184,6 +5184,65 @@ cci1_i2c1: i2c-bus@1 {
 			};
 		};
 
+		cam_icc: interconnect@ac9f000 {
+			compatible = "qcom,sc7280-camicc";
+			reg = <0 0x0ac9f000 0 0x10000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "ahb",
+				      "axi";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SC7280_CX>;
+			power-domain-names = "top", "cx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &cnoc2 SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			status = "disabled";
+
+			cam_icc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-150000000 {
+					opp-hz = /bits/ 64 <150000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-240000000 {
+					opp-hz = /bits/ 64 <240000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+
+				opp-320000000 {
+					opp-hz = /bits/ 64 <320000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+				};
+
+				opp-480000000 {
+					opp-hz = /bits/ 64 <480000000>;
+					required-opps = <&rpmhpd_opp_turbo>;
+				};
+			};
+		};
+
 		camss: isp@acb3000 {
 			compatible = "qcom,sc7280-camss";
 
-- 
2.34.1

