Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655138;
	b=QxiMGq0hUroWctRuNG7dphjqJIiXaluPLZtjqe3q3zMRY2QrqL+nncnX188en4Sj0Mol
	 i/dxjokwcqnPgmvsE7sF7v3ueRoB6B8Q8jgfpk9W93T5dIdRYZd2+xq1AVF1YCq0YLqrl
	 N7k6x2VPGWEI7tLtWlgp0pIW1cQD8mzETLNQewnxon8opaw9zgOVIG7UUfLOknuSn2uHS
	 ziB0OSfY4NRfigsFWKcHxt/dspcidGA15czY2ja/2DA0Np+Ulw5Mcl+kYFEeSkQIQRo6h
	 mkFO5O5v7d81pthfUx7W1nebFgQaZsp7KEGYEcG1C6mDn0uPasIMMVEnSIJYlYuPAdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EwxwFqiE87B/f/qmXCwIx2TmUGLQp4bnA1Tc0V6/FUY=;
	b=kCPscEezWa2pUz6TPp0mBDiaeCSyNjoSr4LQGu5fF0JFOpkotQiY7QHL9lXav5r0Giuy
	 UDsU14eIjro/DCAJtgjJkLV/NwLDsViI3YPaw/A1nfhNcn+BmRB115ybNNgQ/JH8flVnH
	 MTvLWJludl+VLW0RbPJKcN/oXy1Kx7jz3y6OFcM2HZ3tvdf6m0oldJQwk8RBLdSEO6aWP
	 5IE0u999k13nrDTn4Iv1CwVw6pkNkOOw0HMSjPVcnjz7dwGA13AkxSPTSalQVpFBE5HXH
	 OSrwAffcRsWrMIAHsvQLHnh/iAHUqClVHvbxFMub287brcW+KuDY9GTf7NvIqUcrQXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kuOaPFX0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hZo4XgRS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00701606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00701606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kuOaPFX0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hZo4XgRS
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2ltPo2497930
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EwxwFqiE87B/f/qmXCwIx2TmUGLQp4bnA1Tc0V6/FUY=; b=kuOaPFX0ednHNeP/
	iJInM4Aisb0WcgUZtmrONaF5jV5rF/STFN5q7cMPxJa878nRK3UuSl4CGwY8raYN
	7KQPuMnpJzLWwhq0JXTze01sNQVMFyTuWcCBNkbzcqc0nWaxVVt1NP/fLk1xl174
	cPnAV9bnwa3O4g2gLd/FVNyoRRrHrWxg9MvYDfZ09kGEZXhgt6XHz0PwrtbnlBxt
	GJJnERL8qS6P9EHJyL41ZlCoG6vVlK6RUKDlrLd5ps52hfCUv/mRrqHDnXeWABt+
	voS0QOArr9BTtX/qvq9sS0hCMBH/wUgi3l/8b/TO4yiIpDbS/niDECl+S6P0FeQ1
	e04+dA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r1b9k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:56 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so2980218eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655136; x=1798259936; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EwxwFqiE87B/f/qmXCwIx2TmUGLQp4bnA1Tc0V6/FUY=;
        b=hZo4XgRSICe1+FJ/MJTJ+XkKMAgsnQJu1PKQIz/sjRn82hVHYeamz/3G/M6bU99hpr
         H2EPgTjBCfHDXr7WgiPxnSkOm/B0vTnptDw3uY4Fi/Dp1qIZechogkXmWX6zzNazRTa2
         EnoNSX81KonJbiKsxN0DVB94q0xlHDcAjRXVi372lqLlV8s4QGVcHcJtw7D4MR6OAueB
         W4PuJlOeSrv3ZyG8wPH/Wlkly3eLWdySBN5zVx4v1SXBprW1owqUKjuTEsDYF+RkM0/Z
         Mp1J2IzWLmnYvZqVIGIQNVhQJH8iw5jWRJjZ4hIand/mx0qGhMy+EbL3rsP+wa1hNTNi
         SKPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655136; x=1798259936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EwxwFqiE87B/f/qmXCwIx2TmUGLQp4bnA1Tc0V6/FUY=;
        b=ByzbBvsi1MThAMaz8QGThOBUy0OMyaQ3yXN0SdAq/dotE5xBzi0S/ChZherVs3LhTb
         7PQy/GZ8LpiuF0svBXBN3INz6VK9lQc2M/ymdRiqS+k2TbKsE+GGTSwhst5/9GfvzpGN
         8rMA0WKxKNTLZUnF1YjdjKNXKm8iA4oFRB4//Ny5Dw9Ck9DCHIUQfvp/tKIJjAK50kTs
         QfAVP9cz44v1vt+Ganud6+bhYRiLGt9RBlkuWoHg3lHYOOvAmVTi7LdYQrmTAsteUQpW
         Lj/J5pJ2kYPfGBgJBbsv2KpRHX1fM+Gx3Yrv+54iNhLQLF1NCj94W0skuQ2LWs4HDQxm
         uf2w==
X-Forwarded-Encrypted: i=1; AL+hErG4vE00mVZybYD5WuUruoXZpl2ZmOOsTJcL+9xUOBfhEJK87WDIf5FBqU5H4TkLY9PsgBToWnz459NFUJY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUh6Bgpcpbn4/hX5vlP1uegMzLda3lGo8vTBlcQxzEP9WEuXoZ
	h8YBNMufSA3mtER1J0FgyR/0D1vnmFKFGJAYUs4h9MkB0/0uJ43lTnaHKtRwEjyw3klSkmY92Ta
	/uh9XVz8hFsMDco5GaQEOxXU4CuxdvmB8OXOvo/hWOOiozdHTkeG5cFWr32Lb+4tX8lA=
X-Gm-Gg: AZFdTZfYtVGzT4rSFnPU/pS+5TElOmfQonfpfQh+mFm7TIuTzSqC9quSXKv/GDD/G3p
	NFXfzZ4/VM/bPhCcAvuiHhDfd/FoHTLXVVYMFLNybLl6Lng1TmtIG9ZMdQsZjyGD/6qrlthjs4r
	3d3mkxT1FIfe7yQfBfP/MiBjb4zi1VRGsGSeJeT4q+MacJUaDYer57qXPmzfKaXdsU9fA4C+idP
	oK0/IHXxJQgYZTjWfCl+zcFK7++67cxltmb1xbeWXWTsuSONdpCwtuU+rUGkptzlLxIMP3s9OkJ
	zmr6GyRuF3fz3nBkh9i2irFX5v6RJFICmQzjWkLLk17Kh+rInBz/okuAljM3C4Zs4nPR1iZaEGW
	JB3PbUnsE2a1scIb/p/I4ch/OIgzqF01n6t7lOeja85zseR/lpuzoVVt0Vv+XJadUWNxZtmlWeo
	XzRZxvlLWr3X8KV0vgM6yTiCPfEPu3Z0uk4+610WLT2ECInkImiEM99WIZQvsJNezfTi4k3nCrX
	qiPi30YGosVd/d4
X-Received: by 2002:a05:7300:214b:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a9a382ecfmr935954eec.16.1797655135575;
        Fri, 18 Dec 2026 20:38:55 -0800 (PST)
X-Received: by 2002:a05:7300:214b:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a9a382ecfmr935925eec.16.1797655135007;
        Fri, 18 Dec 2026 20:38:55 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:54 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:16 +0530
Subject: [PATCH v10 06/12] arm64: dts: qcom: ipq5210: Add C3 CPU idle state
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
Message-Id: <20261219-08-dts-v10-6-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX7BSn4zPqxsMO
 B3SMkNGuXgGUjAf9ERjE2ejN3ciJINszRt9NXA5aL1wyf3DgvcPVlChMcetCUggv8MplIjfcuyK
 v6ckOGQEWEr/26KIRzWIM9835aOc8gE=
X-Proofpoint-GUID: OzPKIhka_z4jSQR1oijwCOjwaOpT88vx
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b260a60 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=htJOEU_H5k7FWxx7BZ4A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX2MXG4iIb7VZY
 3sFsHiYTKbPENBeoSuUmpc6yTYS3dZyS3umCRjLHBZLbiGlDxqFM/0gwypad5DYxQjze9Xb/Oj+
 EG63zJeYg2z4Rw7DWsFoG+Bfljcz9i1mC/7s/Z2QthSILBV8xmlCh+k1Nv2R7kBJDwsNKCK1hg3
 BbJW0XdwGxuPX0Y5KxjSrVhDhQtReALeMXcs34GR9GNJdeAxfyrf7/E0AOY6gC0N2pvuq5yKnTg
 V4gRn3LTb3+UkfImov+OzvXglDbIsPFpR5qUTATIq9W4kkKgu8mmZVupReNq7CuZQ78uzPFgWGA
 8yaYj2JTepaTa9jnEwXobowlgdRYpoewOgM67ivBrZ7aZvyTA6fCtrej2MdE10SEm8HCNdzXEU7
 Dp1HCym70pCeLiyjEL/bIV8dWoJNtCmXy4ZAJUEWNymYIEH7usjzEBTVvPvaemxKQYzz1Qd94mJ
 4C7YpXbjUcBQom6r1jg==
X-Proofpoint-ORIG-GUID: OzPKIhka_z4jSQR1oijwCOjwaOpT88vx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Add the PSCI-backed C3 idle state for the Cortex-A53 CPUs and wire it to
all CPU nodes.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 4b4546872021..133a683144fd 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -49,6 +49,7 @@ cpu0: cpu@0 {
 			compatible = "arm,cortex-a53";
 			reg = <0x0>;
 			enable-method = "psci";
+			cpu-idle-states = <&cpu_sleep_0>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
@@ -60,6 +61,7 @@ cpu1: cpu@1 {
 			compatible = "arm,cortex-a53";
 			reg = <0x1>;
 			enable-method = "psci";
+			cpu-idle-states = <&cpu_sleep_0>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
@@ -71,6 +73,7 @@ cpu2: cpu@2 {
 			compatible = "arm,cortex-a53";
 			reg = <0x2>;
 			enable-method = "psci";
+			cpu-idle-states = <&cpu_sleep_0>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
@@ -82,6 +85,7 @@ cpu3: cpu@3 {
 			compatible = "arm,cortex-a53";
 			reg = <0x3>;
 			enable-method = "psci";
+			cpu-idle-states = <&cpu_sleep_0>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
@@ -93,6 +97,20 @@ l2_0: l2-cache {
 			cache-level = <2>;
 			cache-unified;
 		};
+
+		idle-states {
+			entry-method = "psci";
+
+			cpu_sleep_0: cpu-sleep-0 {
+				compatible = "arm,idle-state";
+				idle-state-name = "power-down";
+				arm,psci-suspend-param = <0x40000003>;
+				entry-latency-us = <181>;
+				exit-latency-us = <149>;
+				min-residency-us = <703>;
+				local-timer-stop;
+			};
+		};
 	};
 
 	firmware {

-- 
2.34.1

