Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035823;
	b=ghdErb9FfoG9B0MI8j1sbRTeL0p4TmP+7zbkQvvgmt6qWrC+ChLCCKgOFVDtZb9yxrEb
	 VFzcVSYPNiuHoYAwWteLSzhdjfRU7ZStbzpo3bWZZ/i02c0q2jcK3bE6OW6+76am4YA27
	 GCCkFzPH6XQHO9YxVhyfaiC5aliiiw525z06yY/73LQPL262Gzgi4iatpimMhyj9UUBAN
	 7Br5hPlZRYKEUsNVUHK1Lya1O6UOiyG4tRO5LCgqpLsfuXt+5QJw1rgYf5lPtFWY4GT0M
	 lV0QJZaQLKSdh7hu1XBmEMihUMskIbZvcGRUt7AUVbFbTBGAOZVggm9Vg+XN0TJL17Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
	b=a8Bpqn4dHHceI+WHGzSvQdfP8oJjw70kXvBfmnjKdQ6TywqGuDEFWtLGEhlQIC1JKlzF
	 GG/NY1cN23al9+KTAavcDQ9DTGcnRMjcESKQyl5AYoAnCQrNAF1DffW1fk4sW2TkmMFFn
	 KV60e5W5kUGwDp6tyYhdOmLj9FbmmXwBg+D6KxVYQL9WXqHAorXnOZAx6hrQ7Q8xsSQ8v
	 WeG0R7LUWg3VHVriig7IfRw7QO/MVnT5GhOn4RL29FbLLwo0EPG5C+5ZZ2pgn9BC9JNTG
	 jxP7Sq5ocNmpnqyM/ikGFC+q5LDHl2nHVYTskIDTMnvhDWKs6SLrdDTyKAYuqB7xvwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV7yXnfX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YbwUQ73T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EA5606A689
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0EA5606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV7yXnfX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YbwUQ73T
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3isU1431390
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=WV1LIWnVkjb
	BLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=; b=IV7yXnfXjZOvbWc87REDN+zJs+2
	FyWPoUUpPQNftBcyla+HUE7HTDiFyS+BbUNuJgrDp3/pJ01lfbo7arM5n6SE6+zK
	kbxJoftaZ9jiHi1zND0bhWsrBDFXquFWi9FPjuRMjp/ZW948iAixdwQvfPCw1Y8r
	T5tixnP8UgftaDREbOI1Q4LxmmLg3eSsiX0G+yFzxf7fBH0ZQMSKJeEdDJxlbGG6
	jBNWfl9y7Vd6ivtRuUM1GCFOejC4+eKcMDsmwF+oowF69sw7pMMk3dxEFP/w+BZD
	s5vTPBDl2iDb8y666pE4xV39vbDwvQBOxQZYoZ6XNhCsuTzGwhMOKybzyVQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dr5ev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:22 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94960131b4eso937264885a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035821; x=1796640621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
        b=YbwUQ73TPvB3Wqm5Qjiuk1Bk+Ny9D6+4R/eeT7x/uUMtdI0D9y75X0Sj6QVXYd6xms
         f585+P50P0Se2EhJcnrAmf2RhLTs/sceEim6Nk5+rxIGUWAJJm71VhPQALwdGx42NwrZ
         ZdCszCLGTMtNNt7ChsE2qs6KJB0xTG+FTYMpQwnCg5I3tpvk9DMTCcPHFJo4bFmlwDZ/
         BO0hYhIZfVE5xavJJHgKLmXowzTqHrrf6a2zekDHqQ93YePrfmdtZ6mjzmmaAIBwSuEm
         X+AqRiuGuo2yJCjOW6dTwTbP+DB+nH7IqNLrev25V5nWiY4m5U2MwQtdpZceYuaWpx95
         UQyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035821; x=1796640621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
        b=DGHK+RceAvvrhOyYVUjc41uLZt6Ll0/oFV6qRWGVljcreh+YzWXyWVk8ii1AfMi/FZ
         yY+B7MRRHryJZP/Jd5eQU+19RW67037fxmxNYFy8V1OxlJ/YXdQEz2ftSLUU1YMm3wn2
         yMp0e3Q2i3N0Q6zTjiBPT/SvxUf1x5bslXTOgyO/rfdGK8v0PWF1xprRGqLZ1C+mqn/j
         0qWpZXse5pAiG7jUieAfSHeLI3SSTqasVOa1PzzGvQxAgnaORW/LkBUwpfa10quUooLI
         8psrNoLf13Y+i6XxgOtFPKgSpruahNxG8V7EG0Gd/nzhF2YK7NR6bf1riFUG9tAG7Bp8
         RAlQ==
X-Forwarded-Encrypted: i=1; AL+hErHcwkIC0pfldT31/5sB53KRUAAuhDvwo+SyFXy/vG5Jn0MmBzOnbeOt5EoC7g6akNes7cCEf+Co8ZTgLeQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z915lWbZLFaHVAAWntv/3m+7lcWUy3BrIi0HxpKQdxNbUyBVxnd
	CIEPJEtI385swkUSPxcENVbkaHDNo2VA8EuGpEkZm3PZycQYD+tnbCMpAQQZlLTYQq2vfcSF4e4
	4Tebz4tXTXFMibESvibGAh3B8BYLxH7u1Ni6OgsChrPXY6VLbmHxHWCSdxLjuUPaSCtc=
X-Gm-Gg: AZFdTZef5a2tO10KLN2tIIlUqur3Uwj3SnRRu4j4xN+lp5hWaBj4YxbymKfNVPFhU9t
	e1fASCfH32Lac2Rv/h4ZMPPe7RYKfi53opuQ+W0FBY0W1CVpnCB0DdU7z7x2fzSvB6+/vMG6rcq
	w7oZpuEe4k8xn+qya4Rh9vivQqWrmiFseK9uXTDZ52RY8G/STE+/qHEAdWmvTVkIshNm2FP0rKU
	bd5oHLzsYimOCYhmVjmQm1t1wTG0RLpP451PTzrOyM5mCOEC+lS7/z+fE+A34Vp/zN988w8W5Ts
	D6OcblNORUDBgb23Qs8zKDDmUoIBi7f9CkO1u3fVpPaIhpSOYe0oGfPYpZaqHtUs2a4E+QscBFe
	uro22K6qNBumTZpfL/z28CR4afhvheqCx84ZKJbCwjlzkyjVq2W3ynQ51M+Zqvv4zolpS8zWVFQ
	==
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5623980085a.24.1796035821030;
        Mon, 30 Nov 2026 02:50:21 -0800 (PST)
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5623976785a.24.1796035820570;
        Mon, 30 Nov 2026 02:50:20 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:19 -0800 (PST)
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
Subject: [PATCH 10/10] arm64: dts: qcom: sa8775p: add the Titan camera NoC node
Date: Mon, 30 Nov 2026 12:49:55 +0200
Message-Id: <20261130104955.1288089-11-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: N1dT3CN7jRJmoKOxdcj8Yb6DioVHdZ0u
X-Proofpoint-GUID: N1dT3CN7jRJmoKOxdcj8Yb6DioVHdZ0u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX97bng4q0TdOT
 it1zXDpEIIsXZ81vCLrgoy+Dzpz71n55cGu9ySg8QzR8YGTlTIeq2gcz4crYIhuANipAsEUyC+v
 CH3pdDFGCqButbuQ2jWCSjPMIqOjtYHT9xW40MxBEuIUquWm+qAQVDdVbrWvEpyuLe2sBP+FTv0
 U244Jul/O4PopM4DuBvXJpnB6neqXsgQldF6IhYu9jsomAudx1fQfLk+3CyFOhjOINhOrY4/M9z
 4tvW7DeKKK/GkeAMJO3F8QG2qLnwhGBZpS/sFzE4YW/8cVsEdjNwWG58r6D2C4AtYTFbOlcr652
 otkKz++41pNvg9lakhNtppdI/lZeNxWPbS+Isl+JQMzDB0eizuuXAB8bvj9jc+WrCF/fKVoHaAY
 HpNQhdcadDPrNhaq7ikZjEESMq1IxZtTxEsq3XhATiRK8vOVMsT3RPDZzWtTxsKbgG/J20efcap
 kblIH3OmfCcEh91BKCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX0lzhBEJhvA9y
 HdYI2405s/P0BdErnD6uHllXc02QUgwYL/kvls3/VoVJYFVQ8bdXVGG/nWJvEMWhMkIZeCiY3Jc
 sqyyg/5O3NiOJEF5bSmxK/z96FBe+aQ=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d54ee cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=GqJqK0DqGAcY9q4-nOMA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi |  6 +++
 arch/arm64/boot/dts/qcom/lemans.dtsi        | 58 +++++++++++++++++++++
 2 files changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
index 91c97a55f278..ad7463a701ba 100644
--- a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
@@ -3,6 +3,11 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+#include <dt-bindings/clock/qcom,sa8775p-gcc.h>
+#include <dt-bindings/interconnect/qcom,sa8775p-rpmh.h>
+#include <dt-bindings/power/qcom-rpmpd.h>
+
 #include "lemans.dtsi"
 
 /delete-node/ &xbl_boot_mem;
@@ -21,6 +26,7 @@
 /delete-node/ &pil_video_mem;
 /delete-node/ &scmi_mem;
 /delete-node/ &firmware_reserved_mem;
+/delete-node/ &camnoc;
 
 / {
 	clocks {
diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index e298747c06bc..18148e1582e3 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -3348,6 +3348,64 @@ cci3_i2c1: i2c-bus@1 {
 			};
 		};
 
+		camnoc: interconnect@ac1a000 {
+			compatible = "qcom,sa8775p-cam-icc";
+			reg = <0x0 0x0ac1a000 0x0 0x9400>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_FAST_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "slow_ahb_src",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "fast_ahb_src",
+				      "cpas_fast_ahb",
+				      "camnoc_axi",
+				      "camnoc_axi_src";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SA8775P_MMCX>,
+					<&rpmhpd SA8775P_MXC>;
+			power-domain-names = "top", "mmcx", "mxc";
+
+			operating-points-v2 = <&camnoc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC 0
+					 &config_noc SLAVE_CAMERA_CFG 0>,
+					<&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>;
+			interconnect-names = "cfg", "hf";
+
+			#interconnect-cells = <2>;
+
+			camnoc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>,
+							<&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_nom>,
+							<&rpmhpd_opp_nom>;
+				};
+			};
+		};
+
 		camss: isp@ac78000 {
 			compatible = "qcom,sa8775p-camss";
 
-- 
2.25.1

