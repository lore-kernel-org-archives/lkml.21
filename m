Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710752;
	b=wvY3BQL4utEf34Kle6dAjQZP6RVSTzdH9VoZ9ERc0dUYMI3iAch7ectNLTy9/utglPjM
	 9pjAd1S2FsbZYMGLuUjHcughBrlbpS7kY46s3yTqxiYLEzaz+oHUZaVYta0tp1you+RW9
	 cyYMhAhuO90hvbCBQ5FZeAja8kJrTgpx2tqswFiZyqYnWmCtx0X9i5SZUyARNAoM3T1j/
	 INcxBdW95YKGaalKNmgO5gZ7AMdJxiBQdNpZNn2j/fnLMa+yOdFKEKP6gXvxOge+rfZwQ
	 3u/ENH4q+TuFVGI0m3d34YLEamRYxmnFSain1ihH0Q7VUjzl46mgkU6sWLVnG962tyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lvLOXrvSnuVQOhzCPXOX0OVPJatePp2bf68LdaaKmUQ=;
	b=3IcCi+PMO2F6Ur3kclgqcePo2FpcgJchyoC5dyX1Kg155859+XTujKDyqtRj8xIywT5f
	 2NntBtqrhg1IUyRQNS6TtXUdvN9UsU4zhHnu02n8jNGazWWwu2fgt1cenIOwXfNAzeqUL
	 NB18B4t+szoE0Z6SYHtqSLqNdcA29+edNfXdc1wT0Jb9L6lqUYY82p59MpVRetZDkfaKK
	 wMGirJMaK5uockD+1y2xsEmvvCyKSHRZ8n/EOqnzYjCGGbzIM8HoLPQsCTrHDDAurSOYN
	 JE8RhAP3yvzfuo/qOGh5oRg7ekpZDtWvcukpsnOYzysJTKICcDBXZv9CPs0Bw4s08aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="O6/dNyP3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fI0vYYfR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C0D606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C0D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O6/dNyP3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fI0vYYfR
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9WE1I1764104
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:52:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lvLOXrvSnuVQOhzCPXOX0OVPJatePp2bf68LdaaKmUQ=; b=O6/dNyP3lH1lIsfH
	7Q8B48jLMq2Q1CXoyOjETkavdunoGujqLDEWL4IO3ChsiqSs47STn231RuuSsBw6
	G4E+TVgHYBRA2n7Ebd6ufoEQcC1Z0pU/ZYOIqDRcVifuorEQ3hgfPU+1a6fH2Eyt
	fC8qzwHEQNjHhIyqQWROhnQKOXw6NF8WGkb9UU4wobc031/BYPNxn+10iCVj94b7
	aYAXPfGPWh2KjdUpgx8E+UdNjTBeqhB60kEEBMI5xwP2lV6SEDXrt2aC+PjvPU2b
	iQqHIpz9XAbe6BbMFjVp9W/A80pXktAgEHKQE8Bu19pGMP2QXA1X9/knla+u+8NK
	u1Fxhg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfh5aj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:52:30 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f71af31576so70706375ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798710750; x=1799315550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lvLOXrvSnuVQOhzCPXOX0OVPJatePp2bf68LdaaKmUQ=;
        b=fI0vYYfRpfjHmcfxuqx5rV4Hx2gi78F7SBqAgsivJVhqc9nqFwpTXKtyVUkOMJR0vH
         Mudpu0EvA2J+qWFf66dXriFyEbDoJGgSSsGcFcqx1+pDc5N2c5GYE+1J5Sg4Vz9d22ev
         VTs91OVRpllum6bbgLqhooAVAFDIebbdjwkNZN6OYGeb0kXPUWLuEQFJw5q7RVWVdfOW
         2Rl7uAvWX2QeZHnGc1A3ZUotPJXt8dOHNvL5LZm4Nv1lkt7+aaJXpS5r4AwlUYHZJna1
         L84r6d/jDo2LPnJWVSJEbbK00CwBu67d5evEV5rwQxjLew/AUi08wShS16DZ61xZXktE
         vAbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710750; x=1799315550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lvLOXrvSnuVQOhzCPXOX0OVPJatePp2bf68LdaaKmUQ=;
        b=Xrg7ja6tLYFfb6K2rNLTfO8ALQa1Y91EBhYFT+lYf3qkndpkyY31YFL8PthDhzB6D1
         6rCol37NAL/zAp7qD8pCysCh1+KNpMTBD+zdey28IQ/1L82N9UXLoQmutFgPzPcHS2GM
         FXPgUzy0OcgnzItqjPdzGC1zLbA/Iini7YFpYSPtnDK02JsEas99pX4UUOppqkLoTdaV
         HGkX0mWEsUDr+7vqw9rVz92XsiSY59gx+KNU+hsaLC1u9u5v/9MY7UYPu66PWGevmqbh
         sI4POM3xJ/MtA8OkRZmPS8FTcxl+nKMdKgKKnzPpgkIBBXHYRkgbj9EiNmeFXe8nWWVT
         7uxg==
X-Forwarded-Encrypted: i=1; AL+hErFkORnYMnjK/EPRQLZwq9NnLh0t/vZYDrKADpZQoFNW3WhIiUnsbcMkrBg3oeoxJhBlOfeqK6jmrrXr2bs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAR0JJXM7OVB9/MpVK2jQcaBwo8tf0WQ+5SUJywZ2HjGAtML3n
	eZ4rM+/EPif4uICRMNGSb62u9vt4aBOlH7v+jLtH53BZc/GkkSxxgTswJPfGzLETiPRG+9zmjSy
	uBNzbync6hxi+sEYj8fXbMFhIIv1EPTwQ/g570rfyeVD8ID9xB4vtsbf8hXDcCCUbzLc=
X-Gm-Gg: AZFdTZcc9FeaJdX0tH1nyuU5i4IK/M75GQOXCO/Pq1abgjVzp3S+KSEMEcBhZAS5RJW
	YHWR3FiPHmFBFZYEDOButh0IaYQQ0chUIpffvmP5rBfb36tZJOopOOmEPaP/QxzbfT47QxAdPPq
	ddJ5iXIOON5M9RGKxsQAfGm8XHI0Mol1j4jEb3fB2SctBB5mEUy5ZN15r323556SXx2WGXrf9EF
	wcLu+fh5g7ESeVvRtMwLrrdkw64IgyjgdSQAM4E3qf2t2UQQBiJNQ/zgk9g0Ojwl/Sx0TzDZ2oP
	kkoQJ+RNOOIWfeqbdhjFBTsOCaNLFfNX7PBUDwaqiNPtSvzL3gk+Ot7w280lKfzQi/lFrKM8Alb
	/QIsXsNldlyts/CT3fuLhCXXWGhzbt/MgRMRTsc8DeEShiAvB/oWmA3P7xVrs93phtfOJpCB6Y7
	gU0Ko=
X-Received: by 2002:a17:902:cec8:b0:2f7:4663:be4b with SMTP id d9443c01a7336-2f77236e27bmr234448525ad.35.1798710749633;
        Thu, 31 Dec 2026 01:52:29 -0800 (PST)
X-Received: by 2002:a17:902:cec8:b0:2f7:4663:be4b with SMTP id d9443c01a7336-2f77236e27bmr234448255ad.35.1798710749001;
        Thu, 31 Dec 2026 01:52:29 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm239143735ad.72.2026.12.31.01.52.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:52:28 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:21:57 +0530
Subject: [PATCH 4/7] arm64: dts: qcom: glymur: Add ADC support for Glymur
 boards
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
Message-Id: <20261231-gen4_adc_dt-v1-4-0e0a9903e8cd@oss.qualcomm.com>
References: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
In-Reply-To: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710727; l=8782;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=MepiqS+47kHACLKipohBE6eAee/usxwXXDT1SZbGN3o=;
 b=6mU1oL+kRWs98vdsT8rV2FFP0rihzc64AwjfCecpkAbt7hJFOGjBxiZIb3wGWcPn93xLmK7Al
 sMxEALg2bmEArSZy5lFptcQ/5cLLsToWMKPsWEt8jTAE39ZDvZnDpOD
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: hFpyVv_jexlY1efsavPlPHkGYOmfKcwP
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3625de cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=5GrCnCWAaQCD6vnymB4A:9 a=3Twl01LU5zo1QbzG:21
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX1dHk0PhhBFH+
 lx1HaT39E6bkacxh3LGiL8R9InuM3BNJe/IgC7VcrwSuFSZbsQpiSVcsP24tmgofRgiFet8gB+7
 GOuCjRMExSwxsILEIBtEUZx97zLeBps=
X-Proofpoint-ORIG-GUID: hFpyVv_jexlY1efsavPlPHkGYOmfKcwP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfXxxuC8ilphQmF
 sgKnsnED/xzVS0yklwY1st7GHka7UWiNgPoPrJKJ4y3YFe6iQTSI39vxL9m13kGf/7q0BGEuisQ
 A3lZ1NJzuOq+TJUDUntTrDdoQ9JTiVMfmt/6gZ0H2LyuF1bu7rwxVBYFfQI3E5iPGnhw6WLAZVt
 i0wpUI/hBkQnTwAHHQhOiZMkuoojIKOKLN10MOmgY7svpCLjk9E9QODL+TwdKs7AVf8bVsu44jW
 hWk1+fPwSddoVyaDRz3VuD5deBmt8/xmDlsPbv0v07hiUwgJVxFzSim8osqF6zVmgT5KbYqdRTV
 7JD6r/dxrnxVgj8/TmfSkOuRi62i9aLVP3M5ydBmj3nd3XGk/ho7ZGx7VNPe1qvcgXIBrPL8Fj7
 jDqovJURmCIxj0hKOWW3v50HjdYmB4wRhRw8zJxcAe/zT/PaQSV740r8wMb38bzQDHFvi9SR6u2
 09GUhT6c2ASVom66Yfw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310039

Add the ADC channels under the PMK8850 ADC node for the
other PMICs on the board with ADC peripherals. This includes
voltage reference, die temperature and VPH power channels
per PMIC.

Add a thermal zone corresponding to the PMK8850 xo_therm
ADC thermistor channel to enable temperature monitoring.

Also add io-channels and io-channel-names properties to the
temp_alarm nodes so that they can get temperature reading
from the newly added ADC die_temp channels.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dts     |  32 +++++
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi    | 192 ++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/glymur-sip-crd.dts |  27 ++++
 arch/arm64/boot/dts/qcom/kalambo-crd.dts    |   5 +
 arch/arm64/boot/dts/qcom/mahua-crd.dts      |   5 +
 5 files changed, 261 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dts b/arch/arm64/boot/dts/qcom/glymur-crd.dts
index 439838e8a27e..78bff09ab734 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dts
@@ -12,3 +12,35 @@ / {
 	model = "Qualcomm Technologies, Inc. Glymur CRD";
 	compatible = "qcom,glymur-crd", "qcom,glymur";
 };
+
+&pmcx0102_d_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 3)>;
+	io-channel-names = "thermal";
+};
+
+&pmk8850_vadc {
+	channel@300 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 3)>;
+		label = "pmcx0102_d_e0_offset_ref";
+	};
+
+	channel@301 {
+		reg = <ADC5_GEN4_1P25VREF(0, 3)>;
+		label = "pmcx0102_d_e0_vref_1p25";
+	};
+
+	channel@303 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 3)>;
+		label = "pmcx0102_d_e0_die_temp";
+	};
+
+	channel@38e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 3)>;
+		label = "pmcx0102_d_e0_vph_pwr";
+	};
+};
+
+&pmh0110_h_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 7)>;
+	io-channel-names = "thermal";
+};
diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 5960980a67dc..bf9a35ed97d8 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -126,6 +126,26 @@ pmic_glink_ss_in1: endpoint {
 		};
 	};
 
+	thermal-zones {
+		xo-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX1_THM_100K_PU(0, 0)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+	};
+
 	vreg_edp_3p3: regulator-edp-3p3 {
 		compatible = "regulator-fixed";
 
@@ -688,6 +708,21 @@ &pcie6_port0 {
 	wake-gpios = <&tlmm 151 GPIO_ACTIVE_LOW>;
 };
 
+&pmcx0102_c_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 2)>;
+	io-channel-names = "thermal";
+};
+
+&pmcx0102_c_e1_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(1, 2)>;
+	io-channel-names = "thermal";
+};
+
+&pmcx0102_d_e1_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(1, 3)>;
+	io-channel-names = "thermal";
+};
+
 &pmh0110_f_e1_gpios {
 	nvme_sec_reg_en: nvme-reg-en-state {
 		pins = "gpio14";
@@ -711,6 +746,11 @@ nvme_reg_en: nvme-reg-en-state {
 	};
 };
 
+&pmh0101_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 1)>;
+	io-channel-names = "thermal";
+};
+
 &pmh0110_f_e0_gpios {
 	misc_3p3_reg_en: misc-3p3-reg-en-state {
 		pins = "gpio6";
@@ -724,10 +764,162 @@ misc_3p3_reg_en: misc-3p3-reg-en-state {
 	};
 };
 
+&pmh0110_f_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 5)>;
+	io-channel-names = "thermal";
+};
+
+&pmh0110_f_e1_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(1, 5)>;
+	io-channel-names = "thermal";
+};
+
 &pmk8850_rtc {
 	qcom,no-alarm;
 };
 
+&pmk8850_vadc {
+	channel@100 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 1)>;
+		label = "pmh0101_offset_ref";
+	};
+
+	channel@101 {
+		reg = <ADC5_GEN4_1P25VREF(0, 1)>;
+		label = "pmh0101_vref_1p25";
+	};
+
+	channel@103 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 1)>;
+		label = "pmh0101_die_temp";
+	};
+
+	channel@18e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 1)>;
+		label = "pmh0101_vph_pwr";
+	};
+
+	channel@200 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 2)>;
+		label = "pmcx0102_c_e0_offset_ref";
+	};
+
+	channel@201 {
+		reg = <ADC5_GEN4_1P25VREF(0, 2)>;
+		label = "pmcx0102_c_e0_vref_1p25";
+	};
+
+	channel@203 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 2)>;
+		label = "pmcx0102_c_e0_die_temp";
+	};
+
+	channel@28e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 2)>;
+		label = "pmcx0102_c_e0_vph_pwr";
+	};
+
+	channel@500 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 5)>;
+		label = "pmh0110_f_e0_offset_ref";
+	};
+
+	channel@501 {
+		reg = <ADC5_GEN4_1P25VREF(0, 5)>;
+		label = "pmh0110_f_e0_vref_1p25";
+	};
+
+	channel@503 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 5)>;
+		label = "pmh0110_f_e0_die_temp";
+	};
+
+	channel@58e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 5)>;
+		label = "pmh0110_f_e0_vph_pwr";
+	};
+
+	channel@700 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 7)>;
+		label = "pmh0110_h_e0_offset_ref";
+	};
+
+	channel@701 {
+		reg = <ADC5_GEN4_1P25VREF(0, 7)>;
+		label = "pmh0110_h_e0_vref_1p25";
+	};
+
+	channel@703 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 7)>;
+		label = "pmh0110_h_e0_die_temp";
+	};
+
+	channel@78e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 7)>;
+		label = "pmh0110_h_e0_vph_pwr";
+	};
+
+	channel@2200 {
+		reg = <ADC5_GEN4_OFFSET_REF(1, 2)>;
+		label = "pmcx0102_c_e1_offset_ref";
+	};
+
+	channel@2201 {
+		reg = <ADC5_GEN4_1P25VREF(1, 2)>;
+		label = "pmcx0102_c_e1_vref_1p25";
+	};
+
+	channel@2203 {
+		reg = <ADC5_GEN4_DIE_TEMP(1, 2)>;
+		label = "pmcx0102_c_e1_die_temp";
+	};
+
+	channel@228e {
+		reg = <ADC5_GEN4_VPH_PWR(1, 2)>;
+		label = "pmcx0102_c_e1_vph_pwr";
+	};
+
+	channel@2300 {
+		reg = <ADC5_GEN4_OFFSET_REF(1, 3)>;
+		label = "pmcx0102_d_e1_offset_ref";
+	};
+
+	channel@2301 {
+		reg = <ADC5_GEN4_1P25VREF(1, 3)>;
+		label = "pmcx0102_d_e1_vref_1p25";
+	};
+
+	channel@2303 {
+		reg = <ADC5_GEN4_DIE_TEMP(1, 3)>;
+		label = "pmcx0102_d_e1_die_temp";
+	};
+
+	channel@238e {
+		reg = <ADC5_GEN4_VPH_PWR(1, 3)>;
+		label = "pmcx0102_d_e1_vph_pwr";
+	};
+
+	channel@2500 {
+		reg = <ADC5_GEN4_OFFSET_REF(1, 5)>;
+		label = "pmh0110_f_e1_offset_ref";
+	};
+
+	channel@2501 {
+		reg = <ADC5_GEN4_1P25VREF(1, 5)>;
+		label = "pmh0110_f_e1_vref_1p25";
+	};
+
+	channel@2503 {
+		reg = <ADC5_GEN4_DIE_TEMP(1, 5)>;
+		label = "pmh0110_f_e1_die_temp";
+	};
+
+	channel@258e {
+		reg = <ADC5_GEN4_VPH_PWR(1, 5)>;
+		label = "pmh0110_f_e1_vph_pwr";
+	};
+};
+
 &pon_resin {
 	linux,code = <KEY_VOLUMEDOWN>;
 	status = "okay";
diff --git a/arch/arm64/boot/dts/qcom/glymur-sip-crd.dts b/arch/arm64/boot/dts/qcom/glymur-sip-crd.dts
index 5b4c6f80cfab..7820c50f4457 100644
--- a/arch/arm64/boot/dts/qcom/glymur-sip-crd.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-sip-crd.dts
@@ -12,3 +12,30 @@ / {
 	model = "Qualcomm Technologies, Inc. Glymur CRD (SiP)";
 	compatible = "qcom,glymur-sip-crd", "qcom,glymur";
 };
+
+&pmcx0102_d_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 3)>;
+	io-channel-names = "thermal";
+};
+
+&pmk8850_vadc {
+	channel@300 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 3)>;
+		label = "pmcx0102_d_e0_offset_ref";
+	};
+
+	channel@301 {
+		reg = <ADC5_GEN4_1P25VREF(0, 3)>;
+		label = "pmcx0102_d_e0_vref_1p25";
+	};
+
+	channel@303 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 3)>;
+		label = "pmcx0102_d_e0_die_temp";
+	};
+
+	channel@38e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 3)>;
+		label = "pmcx0102_d_e0_vph_pwr";
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/kalambo-crd.dts b/arch/arm64/boot/dts/qcom/kalambo-crd.dts
index a596d13b8881..cf4e10fd3614 100644
--- a/arch/arm64/boot/dts/qcom/kalambo-crd.dts
+++ b/arch/arm64/boot/dts/qcom/kalambo-crd.dts
@@ -12,3 +12,8 @@ / {
 	model = "Qualcomm Technologies, Inc. Kalambo CRD";
 	compatible = "qcom,kalambo-crd", "qcom,kalambo";
 };
+
+&pmh0110_h_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 7)>;
+	io-channel-names = "thermal";
+};
diff --git a/arch/arm64/boot/dts/qcom/mahua-crd.dts b/arch/arm64/boot/dts/qcom/mahua-crd.dts
index 4e4b253b3e94..8aebc6f0ad21 100644
--- a/arch/arm64/boot/dts/qcom/mahua-crd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-crd.dts
@@ -33,3 +33,8 @@ &pcie3b_phy {
 	vdda-phy-supply = <&vreg_l3c1>;
 	vdda-pll-supply = <&vreg_l2c1>;
 };
+
+&pmh0110_h_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 7)>;
+	io-channel-names = "thermal";
+};

-- 
2.43.0

