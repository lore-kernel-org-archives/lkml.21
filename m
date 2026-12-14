Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247295;
	b=gLr5lwgHWxN0zpIh/8i1e1gad601y/9vo8a610FrpCQ+48wRuv+Y7C6gvWItrHRkKaSp
	 bRI0dfsW7azHVbY0ZN7fdXhc9y99H4lVJ2vxZ9DvzqfBMgFpiVPWxCO87XLVU19+ZghfT
	 13XrATjP1mFyfPcEkDKXmmYgZsEeRhDKQSqXdD7WtEqjpiFIdYLsGlrp/EAzuHWGRlS9u
	 LW3N54LewnsQUTZkcn0kS3YaGkQ+L+ZlI+LIv8haXriRzYY8GbZ1onNaNqkpVN87nGW+3
	 5DEfQBJxVKk671jIArBooIYU4+K/cr13qlp9nutc/DvJ2eVs0FqbrMUbRXq0KXPhPCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6CXldYetM0DM718o7Pj9DpsFM2sXgppRWiBb76c9kKk=;
	b=WeklZw9qh5n/Kh6vbncFAxMUvvpyzHJG95oZDbl+0Q94DVkIxHQYPTnfV4boHdq7acMO
	 JxfI1kg9gJT2rD5lwEwtU5AzNahe/BJu3t9RLBSZxpKOO82fj0ZHOjmDrn60F8ofwepKe
	 U7bLoCc/bNOxFD2T146CXcTsI/c/GRD4BSC5IIhA4a2cahe08H28B/o/63QS9JrU2ofyL
	 BV+bnrqCt7N5L3T1vgpfVjnfDDq0FK2lxJbwuTnAnOTA/IyhyMVRn4RwslNArPROgHRXW
	 GpRRuUPAbSMHIZqTz8qezXZ26FJ9KZO0yrtRrxIRXj2npoHN6PyW7nTt7VePOJnjpag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDHl6RL7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GsZykRMs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37E2606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C37E2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDHl6RL7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GsZykRMs
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHE4b1586970
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:21:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6CXldYetM0DM718o7Pj9DpsFM2sXgppRWiBb76c9kKk=; b=FDHl6RL7Fd95DNyp
	ZOio7a4FeHXSRPz6dH0adRSV2Qx/yVuENEynb0YDHnTWKAGG16WXOCTJw9e7lPsr
	4I15KnLT6J8vquyfye3kRMu6TzZAWco2kD5fzIV9XiCPSOdJanq6cfZYYz5aXC2O
	sEylQhclchS2Fi97jYD+bzcvIoBGkhSAPtc/3fszUVXbV4JdHamZEOlwxevCJGqB
	qTxBnnK3hp9ldvEwFDEd8QinEmvzsrITecQ76bfsGLLkrwrJZJGeD2Ioq7huSMiY
	XxzaUfxe+QRolGDWXogEYOpxdqlneLht1o+jZ44WYYV/nWhD+sEylewsuBafexL0
	tn6cyA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988a84-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:21:34 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1903546a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247294; x=1797852094; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6CXldYetM0DM718o7Pj9DpsFM2sXgppRWiBb76c9kKk=;
        b=GsZykRMsn6bIRwk6O4FpT2AqFpXab2mUIdfYgyQ/PqMNY/WyDfIddQSIKY9M4XwG8A
         /RutHXIa7wqU3gV/xLh/4shB0Cc5NSKstJsG4SKIyw/S01KFAshZiQK+a0oxFGIweEzZ
         LuvYoZw63brKCkZKl9hv0XcEUuOiawYijuvOadKTR4ZuBdBOgcppWe9DvPTL879jvNvT
         vRQbd/fj4AVQYK1v7qxOunRNMdPvzKIhkejVomkvO6371sN3y1rN6pZR81MDbUr5PsSF
         HiQ4EZUEYkR861aF0n2fKibaT06H6yM5zUQLgBjAWAnGkfkT4LQopSkOUX3AGwNwi++w
         G8Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247294; x=1797852094;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6CXldYetM0DM718o7Pj9DpsFM2sXgppRWiBb76c9kKk=;
        b=HJTCZ/4XHAHaYIxXL+ez+CXUrHqWpr73Dh4hOfc0HrP06yDUOWiVn7kLXwPqkoYqkE
         0mlizJWphk3BBdbsSr88AdPI5jdc0cSH5xtAaK8bxYKUrOm2wcuBPT1tJRvv7fLPr8M8
         0Yo6ZS/mKnntZ/DjiTI9/lvG0r/y7/trhCDq4V0e3Uz12A0UXnuQOuJCsubooQydgoiy
         DJZ3FzvKqSnZOV99vyVlXJBPg8RW9bk//X05x07Aw7C80Y6iKgwLU/PrieATw0QUfcpU
         fAEWrtTkLMRrwqyhUDFdlEaat6SlpOtw7yzj0eZVR1XmJH6K70k+hMz8R+fU2HapTl6T
         C2Yg==
X-Forwarded-Encrypted: i=1; AL+hErFctOJCfJiEDu7nGKulM+vqM6q9+5ToeYvO5NKMBDEe8hTyOjWgk810O18HiiCWaf/X6sWiZGHEvN+9HR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoHu8T+4CCbtYqjD5wu8U3+xj5NUKO41IqwBWjJq+wFPSzv9as
	lY3lIso/CNTdXdkS3XaL8CCOs9K3qOwfkZ0LwVNBb1l+1hGV5Qgtun6TQISgitotNH4rxw7ApRd
	yrsnuZWRsty1t7xOau9OXAHDSZu3eNReeG9e/z8Ws3cP8m2NgJLtCZK75YWNLLAIHupU=
X-Gm-Gg: AZFdTZfzmVki6UPIqsn9xqLz8+ELk4yDE+ZoUJOGAw60KdkJ1nMlBW3Q72jFOr2E+l+
	bkeMhc/jBBxclG2Dqdl5TBqHe+5kiODTAdeCFGXaBSzgWWzlrSZSrSaIYkN0QwWf/65mPYmHSoB
	VjfS1dqkCpl2mEE/tRAK7kHvYj2qERQNkdTDDrbQwGoVxClYc6OgD0mPyEbopjqFZ3YTr+xGVxX
	W3JEnnBoFzWWB814VjAWLRfGxaWIcuOBDHO4rnkEs4zGRfJ9IYAv3A8FuHqJGO3C/84j9ZssMJs
	vIDAyjSJXpk4O3yGU2eOXJfUPIxjcYR7s9BarMekQmmoaxgEPwKXsfVBQwt9p/y3ocPfmjIn/sf
	7dxiqRk6f3nUARcLHjl9ZPiYh2ZRv//MG/0p30L71RcFByT0+9BChKNTZu8q2X9mfMs3aDddw2u
	cp4XAmkt3v
X-Received: by 2002:a17:90b:5545:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b8ea034690mr4489657a91.50.1797247293597;
        Mon, 14 Dec 2026 03:21:33 -0800 (PST)
X-Received: by 2002:a17:90b:5545:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b8ea034690mr4489628a91.50.1797247293145;
        Mon, 14 Dec 2026 03:21:33 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm18164202a91.11.2026.12.14.03.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:21:32 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:51:13 +0530
Subject: [PATCH v7 3/3] arm64: dts: qcom: monaco-evk: Add SDHCI support for
 eMMC via overlay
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
Message-Id: <20261214-monaco_v7-v7-3-75d69e816c73@oss.qualcomm.com>
References: <20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com>
In-Reply-To: <20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <quic_tingwei@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, ppareek@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797247275; l=2582;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=OpIjRP4FI7WeUstvNYcf1Sbqj1qx38LRxu6dVs10SmU=;
 b=ucjrY0hZW/EehnFmyxj6xCY44+23r8VA1FRnNZAq/IIaCK0qC/29XvjTp1uFOX8mdGXckkhwa
 bP3/Nr5yvBgAn/UpsspMKVCA9x2dQbAry8z2sEcG5p0Jm+jo9Ca9MZu
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fd13e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N22O8fDcUu12RV3NbcQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: OsBe45NlkywWLjO03D-gT_USVXdq8ObI
X-Proofpoint-ORIG-GUID: OsBe45NlkywWLjO03D-gT_USVXdq8ObI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX0rxph9+YUFvx
 +mJeFJQgCXsguYeLXHCT0f3flwTbOfJrq7rtfQBoK67GDWUYV9tFKb4lhU6eEXOocQvOx1sqPH8
 tXMgNko2PmsjKc8W0900SNfIbH2ETTwiMuA4UeXuINdhRyd8ckP6ib3iuAg6u9q27jmmYQizjUD
 ON+7Ne6RklRJlvc57S3Fx2gfAP0G7cjxIki8Z5l+e+ZNUauoD4pKgLdfUKoJrWDLowXwvJjnASM
 0FcKGqdkiO3H+2sAZoPduWItc3bDgiEuCI3buJySWeRe8PBOYkq+C6034+MTW5ObyQeSH44XWSG
 QsZUR6hub6GXUASd8sYf+0pG4GfEZyv+WbMF+3CLX87eakd6Zq4iHQC91XuJuRtiIj1LGA0o1Mi
 C4HuOy7GzTm0+QtZsXGc7GmGNs0Pe2ntzOKJKC95tKL4K7e2pj8el81MRwM5VmmkjqlvvNqsAhA
 xzgBbx4J2/ikRqwOtPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX3bYyv8qsBgPa
 /6/SbwsD7V0E/KJgjj6JgDsjRXq0KKfyRCcI6x1jiL+fT649iHJ0aU0SocOhJkHti3Cikq9ZNSX
 FywM/pPvEjX7gyj3VZwv1reJt3p2JJQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140045

Although the eMMC on the Monaco EVK is soldered on the board, it is not
always connected to the host. A DIP switch on the board routes the SDHC1
data lines either to the eMMC or to the SD card slot, and both media
share the same host controller and its register space. The storage
medium is therefore selected by the DIP switch position, and only the
selected one can be described as enabled.

Add a dedicated device tree overlay that configures sdhc_1 for eMMC, to
be applied when the DIP switch selects the eMMC, complementing the SD
card overlay.

Also add the overlay to dtb-y so that the standalone .dtbo is installed
via dtbs_install, allowing the bootloader to select and apply it at
runtime, in line with [1].

Link: https://lore.kernel.org/all/20260428123725.3457865-1-vudupa@qti.qualcomm.com/ [1]
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  5 +++++
 arch/arm64/boot/dts/qcom/monaco-evk-emmc.dtso | 27 +++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 64db6fd9f6e6..d02a0322ed8c 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -114,6 +114,11 @@ monaco-ac-evk-ifp-mezzanine-dtbs	:= monaco-ac-evk.dtb monaco-evk-ifp-mezzanine.d
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-ac-evk-ifp-mezzanine.dtb
 
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-el2.dtb
+
+monaco-evk-emmc-dtbs := monaco-evk.dtb monaco-evk-emmc.dtbo
+dtb-$(CONFIG_ARCH_QCOM) += monaco-evk-emmc.dtb
+dtb-$(CONFIG_ARCH_QCOM) += monaco-evk-emmc.dtbo
+
 monaco-evk-ifp-mezzanine-dtbs	:= monaco-evk.dtb monaco-evk-ifp-mezzanine.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-ifp-mezzanine.dtb
 
diff --git a/arch/arm64/boot/dts/qcom/monaco-evk-emmc.dtso b/arch/arm64/boot/dts/qcom/monaco-evk-emmc.dtso
new file mode 100644
index 000000000000..6454efc03ddb
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-evk-emmc.dtso
@@ -0,0 +1,27 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+&sdhc_1 {
+	vmmc-supply = <&vreg_l8a>;
+	vqmmc-supply = <&vreg_s2s>;
+
+	supports-cqe;
+
+	pinctrl-0 = <&sdc1_state_on>;
+	pinctrl-1 = <&sdc1_state_off>;
+
+	pinctrl-names = "default", "sleep";
+
+	non-removable;
+
+	bus-width = <8>;
+	no-sd;
+	no-sdio;
+
+	status = "okay";
+};

-- 
2.34.1

