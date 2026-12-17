Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533432;
	b=ItVHlHH4eOfNIQOAlerLJS1JwXdbmpFHbd+Vx7ZAflec/qbgyGeYU3GRUPwO3Cm1QKlx
	 3Lw5uSqzdebsaEL8GPZj4ZtGoTNAIzbwUwBTCbE9gTsbxyDmKWZ7nZ+8mYz7PqYu10s3m
	 D28y8NzjEIYmz2XUsHUfEW6GmGIi+3YMRo3iKaO6bFLdINcvp+enOCgIxC0no9MIiBUtS
	 p7oBJXpu3u3xjdQHgbbOesrXvOdT64+JUuaLNpAb575uWz9gv/+nVItFxNpuUyu6fLUkZ
	 ezcK43g4cYMO1gRFQGY9XExi3GFIWPdCMpdtoG4IwVr54VYNxztq9sUZ3EoXTWzuw7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=s8WBHW5rLAEAkP75QHu1TYlHXFYQcpI6YzugMa6XXRg=;
	b=3cThObAKzQk5kxHXREOOoRR0nGHXWPbO+Vm4eU4fl1STa0FJ7KItS8vnZ6i8GKHHwTeP
	 nYY7rFan3lsqT1Qc5EWO+R4T9D9z8A5iS9jrR75zGA+OdDZNhKzF3MShOzbw2kMLiuC8C
	 psByin31SA7Yw0OFPOqAKg/elDAJT/RFi4g0HttPVAxL6AGjET7NRk57xyG5wbuEC3LU1
	 5SlXJGlilapysRfbTQQOpuJf+ZxEZBLnLkAE6Z09h1eFSbKJzYmpsiNZDZ3NvCgpPFUF+
	 4VK3jdc6qMlk2Ad4VUuGWEQQz1jR3lCVgWlXM4wWAZ5e1HWZajaCHWQubILXidvXDog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIKVM+mc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nuy3WLjT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A136606C993
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A136606C993
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIKVM+mc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nuy3WLjT
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8mJT1169730
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:50:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=s8WBHW5rLAE
	AkP75QHu1TYlHXFYQcpI6YzugMa6XXRg=; b=AIKVM+mcIGxDI7f3DnLn4ifGVd6
	iuZEFM0uQ1ZguuBqxzJUwZKfAPRH/rIAporDe410qAhCQCzgTMbc/lhuAChyR5xV
	HrLhznXJ0fB/+8PH7jJ7Et8d7IuuYKg3anRqNRxwFWF/MRo9Ak3woF7jVefqJkDT
	YoEWZBdaJCxuILRsS/yyc0WM6b/5dovpEVeUpjzHFE5TsxuyuCy98gHFChimrpZL
	QiA5syqN8XUFjRAKSYOcBzHJcDiiNu12IpVOzE1OSOvftTNziNT4Vyb3Jx+taatD
	WES2HPmZ4CqU5lQDSGWd6Ba9OfgySFxwGTcfEsCPAL0CY1wFn1EIAU+g+qA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunt1t6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:50:30 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0a5868265so10713685ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533430; x=1798138230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s8WBHW5rLAEAkP75QHu1TYlHXFYQcpI6YzugMa6XXRg=;
        b=Nuy3WLjTknYspxMPiUaMPXiQ+DVZv/aIYreG7GZN/DJVWApcEyUzaoN2aWWCYp3zfV
         X7TDfDJf60Nhu5rj5nMgfoany+ILoHJgcp2xAL7UN7IvD6by86kiiGQnJMxqaV2jZH+X
         1ak9S3XE5FQhE/GArl0UXRB8HpV7X2rJBYGoOfIq8AGp1eHcrUXwCqCq10FUZbObBDui
         BwMwuQj990XeD2THjC7G5luLfWPoRIsay12pU23CwS6fNOQxK4Qbuhz818QpekTibHri
         oXxsbiYkgR6OFuBtzxohgrEGMbMoTX5vNCeJw9sHpfvJbFuH0lFA9wtLF1IkacE9/EUf
         BInQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533430; x=1798138230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s8WBHW5rLAEAkP75QHu1TYlHXFYQcpI6YzugMa6XXRg=;
        b=Qcl/F9EX3Zab9bU33iB+BQB3YOHKi6SFGTEOAPRrznxnVoHbsc88coJedWxiwQzWtD
         ph+ZSmwhPU81Qbl6euZKxPbseZSLj+xRBs+032QI8fPEfiWeahBBV4BvP+DCfGxuUg6n
         7VsWKIFqkmHb+u/bfyP26RI7//0LnxM+gnhu0nJaCiNF7HqcPK5fsMmqvaA/Hz0vYMqU
         aIsFPjWfTr71swGQLFBGySTYYc3MUCFCHZWqQNGs+pFKeaoctdsn74dcpVF/vHnPfvBO
         Rg6H5JZrW2FWvDJ2ZETX9CVkZZWOQQGn4PBPYO/yqvP5QmAWG6JUmcYdiwh7zZyiGxZq
         /8Hw==
X-Forwarded-Encrypted: i=1; AL+hErHhoSPeQY7sn0bCYT+kNKjpO5TJeTu/f9/ZlrSC/nxsurTihUJTPRDokmQTXAoNKBV3N7yg36k51XYuUv4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrm8XwkdYgWIdWdQjGMSBOL0kyrulfBZXixjXSPgA1SJ+lAslH
	dCuiurPIqrJZxW36TzK8JTugyTOEUA8RSpSuKjCZYdVLH/Xnz+WvR9zbf+ktXYr6flzbk+Hw5v8
	vRSz391uXCTxDCf6nhCaQURpW4lYt/QV0NwUfkBrLW19vu9qZ/+I31xoqiYL7WSadRG0=
X-Gm-Gg: AZFdTZdSRgeaTvtwW8TgHyBJsuio/cefG7n/c6iLVBcN/nMgcTykvfyXy7elJLFvpy2
	plXefHmlZwh7oFoI6qhVIlb1QqvkT04lXLiyKsNhmbo9mDgfhMGNSFvG7JyZ0Cos1jyUWzHYjqq
	mWdtNf3NkMNxRfmjNLo9aZxUuoDAer55eJvODNszOctFXkkIBqdBk9cDYLUlbMli8h1igMTWYGP
	kZQJkCAqFYaD8Pb1uPWfKkTmx2WM749n5okl63e9Glf2oUt6aLbbSvPq9GOyOi7SrYdkyC6lHrT
	AFbXPvmk4Qvy6XCuzwqbH/1FEo8ZSqlkJgt5zyRHpDq4BR6IgxomzJyqxo8Lj8Xo52jk/FGBP5d
	/tU1ylNLNoVFMC4C+tQtPVFzNOJz7Ob4ik7XoW3l+wYQF3L33qhAoZUzt2vsTM4iCF3+Vj4QQL/
	2f2LATj84/2Ono
X-Received: by 2002:a17:903:238d:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f548dc0a33mr17072055ad.71.1797533430113;
        Thu, 17 Dec 2026 10:50:30 -0800 (PST)
X-Received: by 2002:a17:903:238d:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f548dc0a33mr17071975ad.71.1797533429672;
        Thu, 17 Dec 2026 10:50:29 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:29 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 34/36] arm64: dts: qcom: glymur: Add AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:22 +0530
Message-ID: <20261217184700.2460913-35-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NSBTYWx0ZWRfX7h2hoH6mxb1E
 Y2Iccq4R5QkxNqEi39HP1FbX6dAofnl4tNBXMpu8uAsZ7xpN21VU8N/kFCebZMGGJLmVR/NUqlC
 qE9qSLjWyQGdcLr5mz8oP2y+joox9oU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NSBTYWx0ZWRfX31Pzjn3joli9
 /vnvJC2N7s9FnNm3z7eM5csUgAKnbfeCHDzyUtenh7wSBXE5Q8R2vqYBX35vpLS2kitRblrDA/q
 lX2jUgGMbnbvF5vz1ZTN1qzeYgZJobbhM/RZbwf2eo8OcVa/9ctYg6iUG8+8P7mdV+raodvR+WD
 53m+4Emr7ZMsjCWvIL40PpNIhdna4BW2nVOUELTZOhApvFjYm9uQdmK4XHlyiEjpkZRKWsSh7ns
 LEeNH5TUTXqb+V41N7hiBjwQA8HhLtyq/q3XpKB4trBTZF+ec7o8gRypFKPLQtv/OhubUGXs47S
 rZzcjVhpclYhqy8BfXAnBXLYFW+okV4wDXYZjnb4CfWwFdOCzs6RsHdsPU2mkxsGJS/20/t0xqx
 drDC/kz6s8Ircmd+yRr3w+9hGb217zPnNA0n/NW8FuNGOeQMGHxqbwUzSNwJioNE6ulqdl8pv//
 aGPV/ckJDpE7lD/SXSQ==
X-Proofpoint-GUID: vEcJ71JQhRZJJSUUI7nlgBrs-9xdhqJ3
X-Proofpoint-ORIG-GUID: vEcJ71JQhRZJJSUUI7nlgBrs-9xdhqJ3
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b242ef6 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=LBiv2gRunz1BCRsQhoIA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170075

Add the AV1E hardware AV1 encoder node with its clocks, resets, power
domains, interconnects, OPP table and the firmware stream. It is
disabled; boards enable it with their signed firmware.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 93 ++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index da7548e6f1c5..c84f1a5a8a77 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -3,6 +3,7 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <dt-bindings/clock/qcom,glymur-av1ecc.h>
 #include <dt-bindings/clock/qcom,glymur-camcc.h>
 #include <dt-bindings/clock/qcom,glymur-dispcc.h>
 #include <dt-bindings/clock/qcom,glymur-evacc.h>
@@ -8146,6 +8147,98 @@ apps_smmu: iommu@15000000 {
 			dma-coherent;
 		};
 
+		av1e: video-codec@15200000 {
+			compatible = "qcom,glymur-av1e";
+			reg = <0x0 0x15200000 0x0 0xc200>,
+			      <0x0 0x15240000 0x0 0x4000>,
+			      <0x0 0x15300000 0x0 0x100000>;
+			reg-names = "top-noc",
+				    "ubwc-rd",
+				    "ps";
+
+			clocks = <&gcc GCC_AV1E_AXI_CLK>,
+				 <&gcc GCC_QMIP_AV1E_AHB_CLK>,
+				 <&av1ecc AV1E_CC_AHB_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_CORE_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_CORE_AXI_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_XO_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_GDSC_NOC_AHB_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_CORE_AXI_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_AHB_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_CORE_APB_CLK>;
+			clock-names = "axi",
+				      "qmip-ahb",
+				      "iface",
+				      "core",
+				      "core-axi",
+				      "noc-xo",
+				      "gdsc-noc-ahb",
+				      "noc-core-axi",
+				      "noc-ahb",
+				      "core-apb";
+
+			interconnects = <&hsc_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+					 &config_noc SLAVE_AV1_ENC_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+					<&mmss_noc MASTER_AV1_ENC QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cpu-cfg",
+					     "video-mem";
+
+			interrupts = <GIC_SPI 739 IRQ_TYPE_LEVEL_HIGH>;
+
+			iommus = <&apps_smmu 0x1880 0x0>;
+
+			memory-region = <&av1_encoder_mem>;
+
+			operating-points-v2 = <&av1e_opp_table>;
+
+			power-domains = <&av1ecc AV1E_CC_CORE_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>,
+					<&rpmhpd RPMHPD_MXC>;
+			power-domain-names = "core",
+					     "mmcx",
+					     "mxc";
+
+			resets = <&av1ecc AV1E_CC_AV1E_CORE_CLK_ARES>,
+				 <&av1ecc AV1E_CC_AV1E_CORE_AXI_CLK_ARES>,
+				 <&av1ecc AV1E_CC_AV1E_GDSC_NOC_AHB_CLK_ARES>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_CORE_AXI_CLK_ARES>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_XO_CLK_ARES>;
+			reset-names = "core",
+				      "core-axi",
+				      "gdsc-noc-ahb",
+				      "noc-core-axi",
+				      "noc-xo";
+
+			status = "disabled";
+
+			av1e_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000 300000000 300000000>;
+					required-opps = <&rpmhpd_opp_low_svs>,
+							<&rpmhpd_opp_low_svs>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000 400000000 400000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>,
+							<&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-600000000 {
+					opp-hz = /bits/ 64 <600000000 600000000 600000000>;
+					required-opps = <&rpmhpd_opp_turbo>,
+							<&rpmhpd_opp_turbo>;
+				};
+			};
+
+			video-firmware {
+				iommus = <&apps_smmu 0x1882 0x0>;
+			};
+		};
+
 		av1ecc: clock-controller@15220000 {
 			compatible = "qcom,glymur-av1ecc";
 			reg = <0x0 0x15220000 0x0 0x14000>;
-- 
2.43.0

