Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336570;
	b=Mr6u1FinuaiZsZSlpcNWWjLBBOK7/IkzHIQ60U74S+M9pFgQmJdCT6JqbBS7uXL/5DPa
	 5qD49iWvlku3cJah2BBXli8pbAFMihBBeYWb6UND5UuH7juES0mUNC8kj9lKHFvU0cy/L
	 uNrUIR56kyFYbrGCLwbhpNiELXqRYQ3QnBEMZ5Z6jvMn8aLsWOmVvnyZ86D6ElWQCzr+j
	 EO7fhjDtYgXmdvcMklabSr/W0rgx5UIpRTa3LJE6lZpYENSnChWqYAu89FIHmipqvxN6W
	 d2fz0b5Jlpe/sdOyTnYTM0M5wwPU0ImZsvzyxOmGlUkuQ00Y0DT5i8TRXP4p5ZNVR8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336570;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TZpOtENkcEwmBZKAzM277HrOXMhGHKfJcCMwXH+WhO0=;
	b=zVvyePMmh3HpBXyOTXOC5+kvHgEsGW52QQ/BAymQcDKEXskBd3J/NaLa0Hvy80W8m/Is
	 lfXbkgw6Kih3cW8jmYK7nTgIuC6EpMY8x0H2Xt/+UaE3d3I487mPM7Xepy/G+AAhC7bX3
	 teTExuYfD7u6jJevKfrtHUEZUSWSZcIUHb+PiPODLruhd5VdIHZ3qNfhxAAFyXbRY6Qgq
	 JHwMhfP+lK53S+nUcbr5fdOwfuW2blc0uQKe7deByQko5MaLFeskfV+xuWx3prxakEJH1
	 pSXr4THcV0kyuMEpRIqV0su1/b3lkMgYVExrmmsosA3VzKf/Q7+oNtP71Ky4Lg/B4sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nKGU5QNE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j70GF8Cv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81693606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81693606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nKGU5QNE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j70GF8Cv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA8lfB145027
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TZpOtENkcEwmBZKAzM277HrOXMhGHKfJcCMwXH+WhO0=; b=nKGU5QNE5gzJHY3P
	UmKLACTIB5FFsYqjDzwPFM/E23ByY/xo9qzJyGcuf8BUBQhXQtan1tcF6x2zvttf
	YX77Na7yYELYANTiYNlpy5WykbMk5XC71CYa2u9G8a9cBDbnCyZCS98ADxsgc9UN
	5RhuVgYZUFrnUDPOTpF2VaHLxJ/jlpIf/uWgJcm5wY9vQhUf02BFi0UO6IqZeD/m
	XFsuvJCFiQpv5eX9rkPlLGoG/1nWRuolqAJBrlqp3HlNL03p0ZudIR6BEULneI6Y
	zegQfrIRq1H1jNN3JQLYVHHOH2zop1FvUWbw/81tw23OrUddTD14efiWhIMPRKTw
	AOdeTg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhtr3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:28 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so587113a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336567; x=1797941367; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TZpOtENkcEwmBZKAzM277HrOXMhGHKfJcCMwXH+WhO0=;
        b=j70GF8CvDP8KqmoVT9i2LG0V5avJf9v+wh0kSZoOhHAq+Qb4H0pnCflPCiG5F8CUkr
         6oMl4fJVXAz1028MXw92R/iFGVIfdl7Sb6t53V0du2s9TNrcpX5cQhmwWU4+boHoA34q
         JhYOluJ8LRYb1sX5xMv9qArm2FQE0cFJkX2eFoFapWKUwZRKNdaV0K2s0J11OPVoxtud
         0hfdiMJ6Nu1+ku6mB1DIpnx/R1+PERNXqJy7uNpo5NRzqg1tG59h3tdDJwY1yz8Emt45
         qO1cgni0HlY8lSb36uk3GHX7QEyRP26v4YbD6PMJyEnMXn30UsIx+KubnCNmGO1D5/bD
         qEVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336567; x=1797941367;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TZpOtENkcEwmBZKAzM277HrOXMhGHKfJcCMwXH+WhO0=;
        b=o0WS8jH6wjFP58JxBuL908/2LeEs0gOgsqWw1eQrPh8jSpg5e3uwzmS8ZMTj6rn9YS
         saXdHud/vwnQZ7A6Jw4NRPLYPPYw1XddBd1/uyJGXK8nsTh6ysSCtnrNPCwrH70uEkv9
         ToZB5xuCQr3gblTsJDi7FdDvnFyyuQu9OL4/U7Rf2BiX4827Jv8XMYCocoHCNHrDG/wz
         6SZ2JygIX0MTLZCS2yu3jh+U0vAcJlPTjnyQ2jm3SLFTblwMq81ESZPAenl8lJZelQOY
         sf0hAkaXCNRkInwjpqkALZYR+GhX2ErRAv5x9/ehUgzQokYWaAo51LIiBS769KtxLFEz
         8ldQ==
X-Forwarded-Encrypted: i=1; AL+hErFhYMWNSapalLUweX9R4E/BHo8ZJY1xebRnyVJ+Rpl25zrMuuZv4jD/O4l4PwcE5B6rSqUIKNCWEsg0puE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuMcnzVL0PFQ9YfCwfpYtinvH7Vs80wmcBmMdsTd+NVhdHVw4t
	hGnaJ3dR1LAlg3kHr6iOSI+DQpvdD0BVPEWgW5BPlbYYOufOBgcxSnA49E4MwXI/vti7oPPMR3E
	21eTa4MTxgCX1OcoLmeOg/hrSa3537NEIulMH87xPn1W73Hv3ZqAiWwdN9lyhSj1veNw=
X-Gm-Gg: AZFdTZciDKssZYSIj8vtARE6tyN3DO53VpmlJ70XZsMvlDm5f56dAVuIu9rooXc0uEg
	sSCtai6KQZ9nqRmCJNgzhjX3pdUExM/NZnzRcE2w/Hy7fBBYkpPAXA142V00659Myn8fBRDu/AM
	6S2y9HtuU49wExgvSnv9R3G3k6fRsUN6Mi+xc40PN4IPU/GPcNpyO56PUr/ItVieXj2LsjKx/Ch
	mzLoBP+BziAkVCpEzT0ugo5B/1CJ3wHWL1RUlLsncETYkuZfVOsg5DjkkDPdjHuwfLGSDO54xDg
	lDfMccW3C8cgcpXeJB1OpX6PjPUVvBQdz/fijN7OFTWsMOCTyjLcR2QjPTIPU1frYZl/GJHX/Ui
	uxv8iE2iKbB/m2PRtrbzAngOsF2yOABvZMqnmihpsVrJfhrWF8Op+kNKrfbCMLBAp4/qc1JTuq+
	LfmP0=
X-Received: by 2002:a17:90b:448f:b0:3b8:adcd:7c57 with SMTP id 98e67ed59e1d1-3b931331377mr1790620a91.2.1797336567050;
        Tue, 15 Dec 2026 04:09:27 -0800 (PST)
X-Received: by 2002:a17:90b:448f:b0:3b8:adcd:7c57 with SMTP id 98e67ed59e1d1-3b931331377mr1790582a91.2.1797336566489;
        Tue, 15 Dec 2026 04:09:26 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:26 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:52 +0530
Subject: [PATCH 5/9] arm64: dts: qcom: maili: Add support for cambistmclkcc
 and camcc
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-maili-camss-dts-v1-5-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=2702;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=7zBV99IH/PDZOwOwFhZSkk21T7J0NR+wjFHDX8ODPMg=;
 b=PAtBIQz7N7EEroR4KcV6r+FDrkyh5s4aXesQoh9tJv71dcpCPzmCQdQSBrfTv6rHI9q8w4h/0
 5adGBvUyGyYD5mC7IkGTRZ5bDMlhZVx76tQ3M8d4IpVVadPXbDa4mhE
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: G_CnDVVoDdr6E4rDpAMFh4_el457SMcy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX4i/Rbtl3IyUj
 dypynTkJQv/ZbaFVw3uBfLeCOU0SG/OooI9I99CnNg9SZ9n2Fl0AU9L8WHyVzHYBMNV2jy1g+/9
 qyEXFBaXM6dmAJPluxxjaVBK/VaHh1pGfERCf7Q/6uiTz3t4pLOBnUGy5Qvtt95hk2DkxsHA77X
 E2TBknIthR+MfdoVyT48VRRDJF6FNWr2rf3ldNpg8iPPs4T/ksYrLXRP4r2WAM4qh9suh2SAYM1
 Fuj1fn7nWeHviyduW+jlsIfAajJqRS6uiy82mozYIQUj4wFzrN6WPiVRNHEZ1ffZv1iRncz4hTD
 8p2x7BWjLKVqG0i84fURF5TrvkcYH2JUY2OUuKuqlHJjJ3hhQMEiMXp2kmqTZlzr42UJspYNOXQ
 97CDYkqHKsolXPh/nyw3WlIR1QPo5PDT8JqqoyWoQ89shXMQ1XDgH9W1YqSNn5+vdIKyZdCzBcw
 5K+hQwZVR1C6dBzMWXQ==
X-Proofpoint-ORIG-GUID: G_CnDVVoDdr6E4rDpAMFh4_el457SMcy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXzix7c0TaA+Up
 Ahh0lwaBuXLnROl5cHJq4nMLR2ftEUc+one6LeGY/ptSyOuIpS0FnHmd61tWw5LMgeAqOP4P7c+
 z9fYaixtYWPgSjl76ZOEi6h6eCj7AY8=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b212df8 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=jTegW29I4pkgtfKLuLsA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150048

From: Taniya Das <taniya.das@oss.qualcomm.com>

Add the device nodes for the cambistmclkcc and camcc on Qualcomm
Maili SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili.dtsi | 43 +++++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index 081cf052c77aca0496c3840f1b6fe4e45be20d06..242e6336496f8bfebfb4c90ed349e34a9a9fae8e 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -3,9 +3,11 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <dt-bindings/clock/qcom,hawi-camcc.h>
 #include <dt-bindings/clock/qcom,hawi-gcc.h>
 #include <dt-bindings/clock/qcom,hawi-gpucc.h>
 #include <dt-bindings/clock/qcom,hawi-tcsrcc.h>
+#include <dt-bindings/clock/qcom,kaanapali-cambistmclkcc.h>
 #include <dt-bindings/clock/qcom,kaanapali-gxclkctl.h>
 #include <dt-bindings/clock/qcom,maili-videocc.h>
 #include <dt-bindings/clock/qcom,rpmh.h>
@@ -2047,6 +2049,25 @@ pcie_anoc: interconnect@16c0000 {
 			qcom,bcm-voters = <&apps_bcm_voter>;
 		};
 
+		cambistmclkcc: clock-controller@1760000 {
+			compatible = "qcom,maili-cambistmclkcc",
+				     "qcom,kaanapali-cambistmclkcc";
+			reg = <0x0 0x01760000 0x0 0x6000>;
+
+			clocks = <&gcc GCC_CAM_BIST_MCLK_AHB_CLK>,
+				 <&bi_tcxo_div2>,
+				 <&bi_tcxo_ao_div2>,
+				 <&sleep_clk>;
+
+			power-domains = <&rpmhpd RPMHPD_MMCX>,
+					<&rpmhpd RPMHPD_MX>;
+			required-opps = <&rpmhpd_opp_low_svs>,
+					<&rpmhpd_opp_low_svs>;
+
+			#clock-cells = <1>;
+			#reset-cells = <1>;
+		};
+
 		mmss_noc: interconnect@1780000 {
 			compatible = "qcom,maili-mmss-noc";
 			reg = <0x0 0x01780000 0x0 0x5f800>;
@@ -4017,6 +4038,28 @@ lpass_ag_noc: interconnect@8f40000 {
 			qcom,bcm-voters = <&apps_bcm_voter>;
 		};
 
+		camcc: clock-controller@956d000 {
+			compatible = "qcom,maili-camcc";
+			reg = <0x0 0x0956d000 0x0 0x80000>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&bi_tcxo_div2>,
+				 <&bi_tcxo_ao_div2>,
+				 <&sleep_clk>;
+
+			power-domains = <&rpmhpd RPMHPD_MMCX>,
+					<&rpmhpd RPMHPD_MXC>;
+			required-opps = <&rpmhpd_opp_low_svs>,
+					<&rpmhpd_opp_low_svs>;
+
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
+
+			#clock-cells = <1>;
+			#reset-cells = <1>;
+			#power-domain-cells = <1>;
+		};
+
 		usb: usb@a600000 {
 			compatible = "qcom,maili-dwc3", "qcom,snps-dwc3";
 			reg = <0x0 0x0a600000 0x0 0xfc100>;

-- 
2.34.1

