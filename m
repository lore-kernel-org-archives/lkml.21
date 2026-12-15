Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341705;
	b=XNOk+2j16kpNm7McNNPgu2ewjm+gs/0FW+eNP8VPm0XK7U3eMiopL0k01YXlYkNP2xtf
	 nAITubxaVFmvM/mguWfw9tVPSWSJ56HHG1Jq2zEQGrFEVZVXtZwclSDcdVPlYVUeGy3Me
	 NG3A4NsvTAHTaUqlYU5jXAqHao8NtvSu46ox4l9vdRGN2fi7bU4aLk2axpvRChzHdsSER
	 LKoNsfuHLDR5pGQPRdtakC3pxypir1NPMb/CPgSeYoL8qJlc8GLWSfrsSiGaZF6ztjkjh
	 G/rN+2/dAV2qvV5qIjhWGjRnXsQMqvNLxZPiNWP35UHzJ6oqCxDCvWC8d8FWszYQXPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341705;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=;
	b=StVzNeaH006BIWgjN0yFBXdA/s5xWqflzJVkhsHP+HO5c40NWIwzqgN3ZkxbDEoyoGsM
	 03beADluEntIjMBdvGH/5iVSyRTXxDSY+XTC8XaehZMG/demT9bodvSVQkUCc6jvUENJj
	 GKkOWcg/UYZ4vdyh2JM1BWhe/V93vKtQSCKviVj+PwESM8edC0u1slf5HJ98cE3TFkK/q
	 Is5pQTJpV+ASyoaqhMZfsCt1Z3bVxlH8lhONi+7JOhm72aAS31/46XkN2YLNus8cjXWmU
	 JNTGk4qDgLFvytc6cumSCZiMcBMwYXBfX8hJJmoGwamdLESLolNSmnaVL2ba/1xF2JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohFRxZUY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ix0BfrFj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006E9606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 006E9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohFRxZUY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ix0BfrFj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD18Pm1238280
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=; b=ohFRxZUYyTisCIMg
	0x3r2iaB6rduL1IoQ6u4juIKjH8hRKKSXAZnM7LrVvdc27ZaYxXn5Dnqj+7IRjLM
	lfVZD9l424PSDzarZ2UIgAGnJhW7atmo/ijjuYKxLbwUaz/Nksv8AC+/RPyAOLiS
	xYQv3XGtD9zIC+8ksLgXu2yhSHZYTpPakspimWN9qDwu2vV7ogov5XLYE8QjdBC0
	Cf3afzrgZzYzuzszMtfi1xYyUaDjMzTPjp4SNzkwvsB3odR9E1iYX20h0AUR5fSm
	+WxsMyPAo5jhXo7nus1E+vdvWphccYXocVsmbmFr4vf3DUxGLewgUgDch/q6Yuml
	Oc1p/Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mj59c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:35:03 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so699374a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341702; x=1797946502; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=;
        b=Ix0BfrFjKyIFTsVNLbe7a0jLUnWk7EMuFypf+ebRnehn18gFCSks7PfgHcDl2nkRsT
         sm2dPLSCkKIe2h3YMH/4LvJXdCQ5cBBck/mN42BNIQ+Rv8DMdTZHXMv3PyeJORSW0pw6
         hIFjvHlARnEtJmCpOy9e0X2/AoHxhy7QK60+bWK6xRMkuhTdh3W7ljDyblyCx4df7Jc2
         CmogcIprgEf/3Xd85JdVzdSP7JVK/akr9d9Kut/lxoSe/WRHcg+mOFfVZ2lUmU8+J7KN
         QOCzVIK1D3ftMPTW6HLAY8R2yZraa4/49LCgLvrvaPgx2pPYjlIVlRFCd5qqQYar4TFy
         NhvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341702; x=1797946502;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=;
        b=mz6GAbJe9QHPPFP4B6GDrlBWP4TDaD0XOVDFFmfxGiG/ZWmCZgCUXKGNnfP1CSdosR
         e4VCjBZFAUdL89PktkHnvdMps5t/twUvXoXRJsQdBECpoZAyB1HJLouN7Hd0scb9ZHn8
         53xqH8JHWN11sG+q/VvImvuULilxFLhtvcDqQVe9TERn1va8ZkYzRB5xqh24iq7JhiRU
         QIP9UHzfrsW0tSViXZMUNDyELkUU0OVxyHBbXCd9tkfbEI4zbjryj43fbmKDVpSa8IBG
         vVMidAhRFNMUspodT2QPlr985OqpZWdN1lWAJfBQDdddk8Q4uZaYpVqShOZGjJtQmPxM
         JD1A==
X-Forwarded-Encrypted: i=1; AL+hErEvskI9wFDxdzs+F5Q1ZrBBds/hGPZ72jbFOs2a7tOFhY8d/bx5nqBeDMbQXFyIaj/i/5QB3ThaA6ofgXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVSaMY3/KhiQu1OntoVGBIXbHSOZ3bF686FTHMeOxb1ZJE485i
	DDa8uQOjtrtwCQ9Yr4KOMk/gwzQXslBup0Bhf9WlOq2uhBpwi4e0CaZcRM//BKDVeFlEANnoBxZ
	XstX3o9T7fW4NH1HdmvYVNSFVeMIL7IdrBGq632Voy7qyvDIUZBJmt5UKbZoDrSl4Lq0=
X-Gm-Gg: AZFdTZc1Lqw3eiHwxNyyCmu7JWoK9B85qq/QTNfvjbV0OB4T+Ca2vq3bukvbQKGbUbI
	mS9YvniagatBiEuG2uTWojgjNr8WMT3U3wvsFCZofm6pQ7SfYpT5m/mQg+WQeTcc8Qmbs4rY6+S
	Ng9eeggw0a4y283yALjmZQqRZ+7W0x/Z7GqZ5Gr8HUJv/3CbguLy21Al3to1iN5fZsWgTPiZe1a
	jGQNoihSMrv8F0+ahwe88X7BZX0YOgTjGjVEcD51q0M6u1sBsuJysACQQaS8HAEh1m34VUYD9ax
	f8YdYEEeyZG+C/sHx+iMP1JRWuDHMJeM/EVdh8KLuoH4WDPB9vlXigrhxlzCHofwV26Tfa49LC6
	7kME9q0xCEBmCKZMPN0ta1crSqw+SlyS+OQD/T9rO8z6z7cylp5t9Pd9ALfPjMTV+gKx/IL4duA
	==
X-Received: by 2002:a17:90b:17d1:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b931af3602mr1811565a91.14.1797341702100;
        Tue, 15 Dec 2026 05:35:02 -0800 (PST)
X-Received: by 2002:a17:90b:17d1:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b931af3602mr1811336a91.14.1797341696936;
        Tue, 15 Dec 2026 05:34:56 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:56 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:41 +0530
Subject: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=7409;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=QQ9KHVAGfXnNfcM1u3abYws3jtO+tAi3MZguVKEFpvU=;
 b=Fv+Tp9eeIx9PQwx0tqr3Ht8p4gXloizcGqUad+Ukx0D1F6jVmNOx7d6fYbzkjt3nPvlalSt4L
 /VTTJgPOSWSBNG217VAo4DNEF8yHSLtr9+sJsEGCpeZSgGzdKwaN3g0
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: fZBqiaTY7PEq0O0JpaXleO3XEw-jjE1t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/OBlO18RTst+
 n1LJ12QSXA4ecpigmfWxGtHby7ytLKKDJm5cQor6Z0IpDaanYzhl11yaEzsKWYFai7shhpFZR+I
 wXVAZo8f2+6/fH3NonouBTd9X75j4woCMe5/Gx6EdExMw4t8xYLRySAcYErfJ/i6vD9d8hX3VkC
 IfmouXECfseQC9Tntru58cy4V/Dd2gXr4XNxtq4mkAAqxfCToUvze7sFBvzJGMXGg7KJoBA/cJh
 nkyJwchVTlxtFaG6i/t/x4kdTtLHbDjsuEz76ASxWiB+7LccoFAN8mWSuYoI60vT0nmqM0HiNzc
 SBtQS0gMuX3rkAT7fX72eFfTaP2t3rDEak1zT7SMFxpi+yztYWJg1Zx9pW2LoiDQrDv2RanDo0+
 etywupO7f7MZ9FgekZ61DTF1F5rh4sfcVOxr438DGn043Q96ZyR4jzrcN7FW4iQwGl/C5AIWOH/
 KpZLy2KVFjsnUA4GiGA==
X-Proofpoint-ORIG-GUID: fZBqiaTY7PEq0O0JpaXleO3XEw-jjE1t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX9wKvPamoowGy
 fMR7ONcV17FkdNgro3annZ3jMWMBQB/06OJ2HVwyAVyT2NLf5ude0ibBj3Sg2ZoMQ0xGv8mS4Ro
 Hlqu71bHrH/HYAwyXrUvF9pGMlLBHBM=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b214207 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=XUNVTBDge4UIHmuBCOsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

From: Haritha S K <haritha.k@oss.qualcomm.com>

Unlike the CPU, the GPU does not throttle its speed
automatically when it reaches high temperatures.

Set up GPU cooling by throttling the GPU speed
when reaching 105°C.

Introduce a passive polling delay to ensure more than one "passive"
thermal point is considered when throttling the GPU thermal zones.

Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili.dtsi | 166 ++++++++++++++++++++++++++++++++++++
 1 file changed, 166 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index 2305ca2753de..535146abd4cd 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -19,6 +19,7 @@
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
 #include <dt-bindings/soc/qcom,rpmh-rsc.h>
+#include <dt-bindings/thermal/thermal.h>
 
 #include "maili-ipcc.h"
 
@@ -6575,9 +6576,17 @@ ddr-critical {
 		};
 
 		gpu-0-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 0>;
 
 			trips {
+				gpu_0_0_alert0: gpu-0-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-0-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6590,12 +6599,27 @@ gpu-0-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 1>;
 
 			trips {
+				gpu_0_1_alert0: gpu-0-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-0-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6608,12 +6632,27 @@ gpu-0-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 2>;
 
 			trips {
+				gpu_0_2_alert0: gpu-0-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-0-2-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6626,12 +6665,27 @@ gpu-0-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 3>;
 
 			trips {
+				gpu_1_0_alert0: gpu-1-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-1-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6644,12 +6698,27 @@ gpu-1-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 4>;
 
 			trips {
+				gpu_1_1_alert0: gpu-1-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-1-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6662,12 +6731,27 @@ gpu-1-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 5>;
 
 			trips {
+				gpu_1_2_alert0: gpu-1-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-1-2-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6680,12 +6764,27 @@ gpu-1-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 6>;
 
 			trips {
+				gpu_2_0_alert0: gpu-2-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-2-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6698,12 +6797,27 @@ gpu-2-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 7>;
 
 			trips {
+				gpu_2_1_alert0: gpu-2-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-2-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6716,12 +6830,27 @@ gpu-2-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 8>;
 
 			trips {
+				gpu_2_2_alert0: gpu-2-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-2-2-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6734,12 +6863,27 @@ gpu-2-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 9>;
 
 			trips {
+				gpuss_0_alert0: gpuss-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpuss-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6752,12 +6896,27 @@ gpuss-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 10>;
 
 			trips {
+				gpuss_1_alert0: gpuss-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpuss-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6770,6 +6929,13 @@ gpuss-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		mdmss-0-thermal {

-- 
2.55.0

