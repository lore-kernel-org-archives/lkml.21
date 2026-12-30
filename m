Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649585;
	b=SQ3U7FMNw77T+er1o1Mp52RprYkbKGHYfdhtuINoi5P7iSrcLtgLghL2N1GMqr4nbmwc
	 zgpjMr0JtxaCVc6RIiT1kr0DcHG8bYeU97xkqQcD9azqixxcETqTuX1aXCZNbmfaFZOXK
	 HUbvPquXCSKyZv0KI9l20Gi7UY36233HdJXH8kwrIyqNeim0U2DUKjIqIbtI0Cx5Izw98
	 MX3OJMJxLNd5k8aDVHdNeLWbGkO3QAyw9g4+cAKAZe/ObFN+Qv9niXsqdjnCM1Ba2aQZo
	 x60htR1jCYxVNOJtun5GTLECeboDrn1vImpJyiI9zyjMvKhCKMMl3Ew0sjNARdyJnBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ze4aQ4cI5zG0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=;
	b=Ev41pt2q0eEUpx7A+k0XOYcHMEXCmcYkgxmiIJX8E+bON2ZcyhV7kTpAdMzWTVS9GafB
	 K4Wx/6kWAbWPFP0dXozepxcPtXQ83uMMpWbMmfOz2Cp+2D9UX8lMNg4aDppAHWLGk4J96
	 6T4r5B0vPbVACDn86FhhK99BX1IS/vgrN/DxjOfk0OzgZxLEN3vjpRBojVzJqH2CcZ1ZP
	 +S0E/w8dC9it6JI56KYm9whzQnbPD+OfHYlwu2xK16ZIIvTF0WbzBbMKDcG7k5o9PHB6X
	 D4DrAV4yuoNSsACf5NQmYE7axyZD6Qj1NBc1RRVoKXFplYFkWKvtDE36crQ29vwzumQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hQ7H6XJR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNgk1r05;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B4F606A686
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B4F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hQ7H6XJR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNgk1r05
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqgff2832568
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ze4aQ4cI5zG
	0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=; b=hQ7H6XJRKpGPjSX8RyFmfFf9sbq
	gDFRTzov5gTMp6p9dGshIukGj1nDP+FlCrauLtjjUCB2VOnMwNPW5me+Eiu/X0Ey
	5F4eINgdEFVVu9bW7poELl01HCv5PHtHlM+F0UezX6tFD1QNXLNOh4/NLrc4fWso
	zrclDcAASoBPaoh/rqRKvb6U+fotuosx6/B7L/yqUSFrYagNeW9v+hH8U+MLa0I2
	KMCtHsXNSk8EU+M38rqkkNKiE72HNUBCfUgFdGq6pOIlO5OvEgBFahABzKhF+TiP
	XO/R00GdAoSv94LsfjwGZsuagbcsaZS+VN5B7q+FZ/Np+xdKqjnj4W+Vovw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa42ahg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:04 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2ea96a96bso677345b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649583; x=1799254383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ze4aQ4cI5zG0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=;
        b=GNgk1r05xzxO4egqHImAAj1NNuFfLFgg7UdTUcjm/hlZ6C0YrXu5aVa1gnZjGfUa+d
         s3KkNr1qUHXspVkeegISx9fJ9Mg1k7vUoFWJ5VLxK+f3KiYXv21xWJjlBVTv64gxzQFk
         HwNfvuQXWHPKeVUP/c1swwFk9AVqAb4OxYVzp+PYGZZqRnlA9ohUBNoIfnuMeHrBB/Mm
         V1lg1tM3brkHgH1A5P3wumpUrgRA4c/cItGwX4hJu6Z5mu+HVcPuHXmFusM1XkSL2Xhx
         IWRb+4R+6PrZGB7rOc6b4ozBYXXzNxw68zBtvXqrHlVfzNPxjHfAv8O1Ez6nTYpeFOww
         M66A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649583; x=1799254383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ze4aQ4cI5zG0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=;
        b=bDyU2SwNKsH2efedDxuECLFA5H+aASZ2JKCoU44v7onrtChzETGv4zbR9V3+jy2/gD
         H0SMsgAp9avdlRRZ2gR5YYtlQYptrqz52eQ+uJT2JkQHDclHDb6ZaGArntUvipPaYiaS
         ALCY5NGlgbPywW00GvVuqu2RvQhCHUYzDVpHNqzvdVI0yVEVezwSg3z6ihs9xLfVXA+i
         UlRRiFIrVT7Zle6IBK/rrY4tqCPA7QgrjQoWofb2TFYLqjMNAeQER9lMwbhDP86WsUMG
         w8/pO81kzjjtdcG11pp4ueAZ8WfWbuKlnOry/eOuP76GOBBRAwTLTVmVRozJoAcSuiD6
         y0Cw==
X-Forwarded-Encrypted: i=1; AL+hErHf3p+EWrR3YNATDmW2CMTUMqO5nZBIl/zwZUh9OFsmEWDQo9RM3pb1CkMWurx1+LBACujrlQj66sbymaw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGDbKRpEJFCPI0z+lLVURHZqHQZPLB+LisT302AJ9XBus/343J
	mLwGgIfpNd8uqI4jvCab7qJQY3xxUUyYbTIBT4T+ZAiZ+3niCT1VVIxW01gflgf7MvzhFqt3ApF
	aK42UJN5Yqckyjpwl5yujsKvVBS2kErgChhXD0fw3QNOdLGYVUCRJyWO6lMFI9on9fGE=
X-Gm-Gg: AZFdTZf5RgpwfU8wgUcfNaXcBgddQmS+eGuCoqSM4vQ+CAUvhB7zSWgO18XauDJmOFX
	wm0ZlAt/Tqjnrenf7vO715TwuX6UZyT8TZwO4jjAWDrYklc4SdHJiD2AnuwMN0D3ltcQEe0ChOG
	IbYM7fdp3Rv/OibMD9cDuyIl6iFm8mYDWnNdPDw2Tn9d3nFbusoitPG/jQBMhm+lS5VIm9Y3Dc1
	1nZb5K8qFxCGQeBBt/kCA8+I7SDEcR/NnkbyfCnL7sN9unjUKAZIgAgB/Si12b0fII4wlQkMt9S
	1KQXb1Z0bKahoKt4ZZ9L82CP4xVGiyyJ7MQ0u4HtQOl29QFdjZcu2ArGp9fg3uuLfU90WBMHVYJ
	McVaWIfloojIK2CKW2DBMaErcMqHecXXKzonGe9SHNNpCSA8JN/i8qzAMjPvkYu26XsUNZBqIRl
	rP9cGqaq3d1qtdv4PIi8XhQ+36JuRKVeK6T9QXyaXm3dw1gKSOPwr5ONg38S/mPwqjhgxLylySf
	Vc=
X-Received: by 2002:a05:6a00:2d0e:b0:8e1:b5d8:26eb with SMTP id d2e1a72fcca58-8f26fc1f68bmr16141538b3a.20.1798649582848;
        Wed, 30 Dec 2026 08:53:02 -0800 (PST)
X-Received: by 2002:a05:6a00:2d0e:b0:8e1:b5d8:26eb with SMTP id d2e1a72fcca58-8f26fc1f68bmr16141530b3a.20.1798649582400;
        Wed, 30 Dec 2026 08:53:02 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:02 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 3/8] arm64: dts: qcom: lemans: Add ipcc1-ipcc4 mailbox instances
Date: Wed, 30 Dec 2026 22:22:34 +0530
Message-Id: <20261230165239.3626774-4-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX8y46WdOAIMk9
 0T7O2bzUBjEzqh8yxYSwUCQWHOHDGDXhXCDx7SAlmmNLeWJDpLActq4gdgsq6ML7aWTX64Q5X4n
 oasE8OxEKwfcfkS/pvBT+PrelXqxaqUp0hWKWeMQcrtkJ+GMnyAoy+A9o9c26HiP4y2gofWdGja
 Y+S3KrUVHbht9vPxWhFccXi2BSUHCLxkP7Ro6JdMQXirtdVG1qv8uzXP9R64JVbYtEyAzz9u2IR
 3JugTMvNY107VA13lMgk/sWb72XXMpoCUQjKYVhgmkTkcgQpq39PmdxbRqn9YEbZVOf0lPNiEVN
 Sp7T7wbYpoUcEshxSKJD9mosn1379HqzDjPLt+Gh6mT64WhrEBeJRtV3/dKmT0dJmACRwkUknFV
 47LUTx6dWOTOk6eaesPXyH2gAb5olRvBGFxN5TSicKT50lrLVFEQlJeJ7E/Y3OIAexNMKDchnHt
 f7ZR0tKoS8qBMZaZuBg==
X-Proofpoint-ORIG-GUID: bfElyQPbYLtfn8syu-PbhqY-gkKgroYR
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b3536f0 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=XHSuieiFdQju2A9pwCEA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX6xWkygtzygSH
 Q1e+aw9zpqqxigqCCaVUFJBXj3UCbe6CEStSYyQ5z5VOWVcMjqxvn7t5eED4cN3eRXQY7Xl5GaT
 NNHMb8SCTl7EoRR9ITBe2D+lo3haffQ=
X-Proofpoint-GUID: bfElyQPbYLtfn8syu-PbhqY-gkKgroYR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The lemans SoC provides subsystem-specific IPCC hardware
instances for inter-processor communication.

Describe the IPCC instances (ipcc1-ipcc4) associated
with the RTSS IPCC interface.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..88db1863e306 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -740,6 +740,42 @@ ipcc: mailbox@408000 {
 			#mbox-cells = <2>;
 		};
 
+		ipcc1: mailbox@488000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x00488000 0x0 0x1000>;
+			interrupts = <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc2: mailbox@4a1000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a1000 0x0 0x1000>;
+			interrupts = <GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc3: mailbox@4a2000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a2000 0x0 0x1000>;
+			interrupts = <GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc4: mailbox@4a3000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a3000 0x0 0x1000>;
+			interrupts = <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
 		qfprom: efuse@784000 {
 			compatible = "qcom,sa8775p-qfprom", "qcom,qfprom";
 			reg = <0x0 0x00784000 0x0 0x3000>;
-- 
2.34.1

