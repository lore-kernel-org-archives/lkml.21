Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603452;
	b=3KVz3bFqRTqCIawnGqB4Z3/ISjXPKGxT5oOQNXDf00+LIxpuWtqvfUsOlf3ODF3d2nMR
	 W+JypiGaCUa8fKwJsDEpxItE1M5wInvsbpckmAHmYRcjSbacIrt0WTjVApm2iSO7rxk+W
	 yUnln1KtpFgH2w9Ao2Ig58Y/TCFJlycEV1guGOXVqf7qj4zCHmiCKD5Z3FDKn2vHj0zpw
	 9O7pcm2/ltSmpk7XRPCFTXBSgNUkJY59tOtFGG/d7ETOL4xtiZnKkJzY2agQcFUSvZhfQ
	 XpPPS9USiqJzmJwlpX77lEFgFU46w/yH+z4W64Jq+r2i9l1tQ5/jWQFg7bpotaK7oRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zJ20h22hvR0Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=;
	b=ePUdUh5+cnyFAsg+07PZWN1GJyesYZZdPPyrusFO3mnSYnPpraWPRKsHX4c2ksgZIFUM
	 w79+Zq9gR/Cvr4ZohUKdx8lv1NVnl2FuOiEpxGx0nrunBmMJZ4FToCrmkiKACjNa664E2
	 ZxpkjUrBjmkERAnNLp4nUL62Jg6WmFSsdBHYllBPRn7VByWsXqN8Smw01tULth2nAn+sw
	 bCKiyNuJlAtTwnQ7nqi9G9kwBuIb/1ulW336DQctVcmcgpySpfFT+9TOGZreqFe3s2Jwm
	 1PYBSqlS56sQvHJx/MsLHddPZKYl25CH7LovU+Neuhu+1kVtE7s878IDUUbHUCeSCcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4Ngl9AO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gagbTQw7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2484160A2608
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2484160A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4Ngl9AO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gagbTQw7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmTU2454302
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=zJ20h22hvR0
	Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=; b=W4Ngl9AOsi+eMbo5SXu49ty9Rqk
	xtDLr4Vgljzv+bmH2hpYEc/PzFAAc0Jsk9GLE6G02g2sAdA3hDj9wS0pS+fkV0m+
	ytCpFYzoZGv5pvEIFK/0lYu0WmYDCfL+1Wvwu1Fyou1ANRQMkfLVYQk7hxCEnio7
	maurLJe8SK+9mPdROyf95cp4O6TIDETkenfcE6SHjXr0m6L17rkvUq6x8rTU9o9d
	mmsBJDHboWcK0odDsl/NchhH/SoMAJWHvB/727r8H1yaygHNezdyKHvuS82Zm4vV
	9dkolLUSETq1gUZi/wsR/n/wmJHAAaVmk8a0JWUg1i3+JLNcFNqxNlr7eVw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1x1d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:31 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd80a5917aso121993137.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603450; x=1798208250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJ20h22hvR0Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=;
        b=gagbTQw7CisMnapJH1srjZiHVWlqaOBPEtyFxtM5+m2HTZBrw5XIlFjuo5jAaP1qmk
         zkpG+7Gk+pBCeGq+tce96Bt4TTG21tuuMkUAYbQxbHkhpADU9bxY3cra52to+n24kao2
         gzRgHflSfdfeIBRLI6WZgvluvMreS0J260Yx36sXmZ2/hWB1TmNVa9Kc7ZHVl8BQN2Kx
         UrMOrIGo7KENjzK2D3SmI7Emh7rpuOvUCCJZgHT0spqiZZVP4RvaJ4NC+rmrp/UA4LlJ
         Kn4DaqZFqvfjeu2x6l1HWLarCBkcZ/1sLZUiPZx29axOp0k7PHqn9zcD6NdPdJ1Ht6ou
         /ecg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603450; x=1798208250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJ20h22hvR0Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=;
        b=w/sZ1M8v9ZkPDqGAzkGepxnU65+//e8stJ2nRcSlr/QOvfxjEF3Indbt19uFXj1sim
         YVpS6tccAGP0BBlhgLgYrgRugVM3P8r2Evr/jv8FPQGkP1Ig514tyMN4jLQ3YGnOvy2X
         shm/l4uWGzOMwKcJBlGCf+QQLhda77RbUAhE4ZecCoH39XO62XEaESD6mNEFTMrnwnUZ
         CK90sxro0Tgda0VASjDDkCulrTiE/FMwYHCPDejxigTlGZHYG7f+cy5dYCq0l4ZtUSpK
         crbSkMM0ls2mh3qFKuWMgmWIY90h0SFdcIzaKj6QVcpYYquHd9SHOy+8WaXo89ndGb4Y
         0g9A==
X-Forwarded-Encrypted: i=1; AL+hErHUO1DzU1xGSNxadVw5U9jD5WF8rrRHWe5wrz5XSD1ArbSZblGPhFn3Zp+P24Tq7IOEzbDDI97JjmLnOBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTW61+18PhOtXgxX6PnBf+10QlzOcSF+NjnSU0d2E64oeS3x5G
	FL35rPbTURrgLWg/ZM2kTYuMZozRt35s5jsr2KFxB9oDNaS+jz75d6KnFCO+szhygzHwT1lYDdd
	oHrUapU5LMBpqCpRK5nUc2Ape4uKkSpXr/B0sFktvCcPqdeANoDWQ4EkUJ8PQJl5P8Bw=
X-Gm-Gg: AZFdTZenDYY1OF7+LGyEyuKBDenbsVFPPPMZ0a+R00hdjTBKDOyHrpuejiaRA8plyjD
	ozSunR8jwQ05N/9Lc9iFo8J8tfX2AbI8jas4aYYiBrekn6rAuKQcBeFk70+fZn2o8gKAcZxKwuZ
	s8h6Qr/3yJRiRfnvkEP1qSpQP5fJmJtWCwu9e74U9Rtsk3CxUbjHhxjdWdbe+vaqjywYBohj1PN
	dh+upTi14iy+QJM7VbtPtPvfFtzPxS/qhh4wkuPoOMhL+srKdIUiiSth2NIT2cHsqoq8bUFVkdh
	Ythh6wBeIY18LQMZOSD8Vl3eL02hhpg4Sc2cWakxdUCitX7XcwA6bpARva/gzdJWrwQalz14oCX
	Rn8GNkyLk21LFWANhXIXPmQwfTAGzljqjhT70vdpHyg5UeLbFCJo8mIaD/taht2WfbVVzfOB6Cx
	N2zBOG08GW
X-Received: by 2002:a05:6102:5347:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dd6c1c1bcfmr2477125137.20.1797603450464;
        Fri, 18 Dec 2026 06:17:30 -0800 (PST)
X-Received: by 2002:a05:6102:5347:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dd6c1c1bcfmr2477097137.20.1797603450025;
        Fri, 18 Dec 2026 06:17:30 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:29 -0800 (PST)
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
Subject: [PATCH v3 10/10] arm64: dts: qcom: sa8775p: add the Titan camera NoC node
Date: Fri, 18 Dec 2026 16:17:04 +0200
Message-Id: <20261218141704.3506896-11-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-GUID: K43bhsjg3eD7ZykoEXBhX-dqknUT6u3j
X-Proofpoint-ORIG-GUID: K43bhsjg3eD7ZykoEXBhX-dqknUT6u3j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX+wCPBYuPuV7h
 A1uWDB4p6BTivvXqxRXnXqkO7ZDwZACbEdo/Kzvg7dJJYKjlkVffv5sDMvTawjvlTUbKycBLqix
 5dUnt9sUdJr3kJ4fmHbKP88xrcj6D28b+CQlQpmTZHUYMkurDgoeW3eturVIgMfYBGckdPihAP4
 DW4u2XHgDDWOwSA0NDIObQiViHrdLPMLf0J0WMbqtTfYJwmEIIBwSDQQoTEWMEDZeL0hQpqDgGb
 RcEDuv9dpicjbygqnSqo+0fBwri4NVEsVEpPb0Q1Bc/tpmKmZLmYQysRIQKAnmHkC5bJ7Qw6f5H
 CGKuqEKUZl2qza4l/k2AM2AUF0xEH/4qdmp0U+7ZDiciTf0krD86aP7kzrrv71b8NORngWgApJB
 5lqtchczHJu3oI/U8lQ9y1LyF/7tkkrF22+4Pag4Zd0m0hbVZgLI6NQ4ZdfRWmeZ8pGIQCxpCoA
 RQof1+w7GI6tYGpX15A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX+LpLGz+hW0Gj
 oms2nYZx37/gP1b8enuO5uj0PTyspplJTRWOht+30PA7+rSqwlix9nhEBlPFBluSMuWTfBCC0nd
 eXRyeCCQW+fZvvAWuzBQIrak4Dqvyp8=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25407b cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=_uaRI-vO2fFeZr6nDEYA:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

The node is disabled by default.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..83f0e9c84fa0 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -2001,6 +2001,45 @@ videocc: clock-controller@abf0000 {
 		#power-domain-cells = <1>;
 	};
 
+	cam_icc: interconnect@ac1a000 {
+		compatible = "qcom,sa8775p-camicc";
+		reg = <0x0 0x0ac1a000 0x0 0x9400>;
+
+		interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+		clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+			 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+		clock-names = "ahb",
+			      "axi";
+
+		power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+				<&rpmhpd SA8775P_MMCX>,
+				<&rpmhpd SA8775P_MXC>;
+		power-domain-names = "top", "mmcx", "mxc";
+
+		operating-points-v2 = <&cam_icc_opp_table>;
+
+		interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+				 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+				<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+				 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+		interconnect-names = "cfg", "hf";
+
+		#interconnect-cells = <2>;
+
+		status = "disabled";
+
+		cam_icc_opp_table: opp-table {
+			compatible = "operating-points-v2";
+
+			opp-400000000 {
+				opp-hz = /bits/ 64 <400000000>;
+				required-opps = <&rpmhpd_opp_svs_l1>,
+						<&rpmhpd_opp_svs_l1>;
+			};
+		};
+	};
+
 	camcc: clock-controller@ade0000 {
 		compatible = "qcom,sa8775p-camcc";
 		reg = <0x0 0x0ade0000 0x0 0x20000>;
-- 
2.34.1

