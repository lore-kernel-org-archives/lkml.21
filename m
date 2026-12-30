Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621834;
	b=Mql1h1B7Mvu3EdiWKOTYJsN2vAOvJJDV4YiSCbuQGvBnZfgyNrgcM+P7M1radXARhkhV
	 0zXqaRBbuzicN41DY/FYUpYQyUOn31F8xVK/ixtl67FaBUuS34K1TnpUgrsmGrlHJFO/O
	 aUEzOFuuWQJE1HO8GqG+WHiHdaEbI0FUEWV3SkeTUWyfnK+QcZ4avVT6vPnVMJ7YR2xha
	 f1Y79k3FY3nJHI+FIGHeqwBH8yxB2zEHjmShpaayNjf9joYYN7HoPgAHcKHlx2aW87BQO
	 OfcgFni2x8DFlrU7HJc4UMjezUJ8Z62TLQgetoF+AOXAikmPb3AMytRMqE9/dUjkzpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621834;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GvUp3rTSDezR1nkM4rN9yAPnz33fzUCvWQwJXQSbuSE=;
	b=PjaoXICb5OWzNAnUfIsDLUID79egsXlIMY+i4rIqmcNGh1B4V8UA6aIG8IPKmM8Gh5+O
	 mUo38bPKg3+1Fh8l3haFR5RjUli0Xx5eFv+UVYf16yyP9uvpU58d0TEu+9WMcU/D55pYa
	 ZdbTYxqcKgUvEwzLDGccGIf167Psb8GNLSIaCmA3CPTt/MqcxhsSiIewmtZcexsorWrWD
	 V8Tq0Oiok+6Unx1Mx0fE7rTYWRFrvYzMEixYMCEuqN4vgfQ97ibe+jUE4uWqj+2EJJplY
	 6FnTSKGvrPN1ryBLpgbnOL6fkcdZmNMjmnoterwQXPCIV3nnpPVegnLM4HvD2ALgdTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzpNTPoS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O8ap4VGq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA1F606A688
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FA1F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzpNTPoS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O8ap4VGq
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aOZa2294971
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GvUp3rTSDezR1nkM4rN9yAPnz33fzUCvWQwJXQSbuSE=; b=mzpNTPoSHOLR+q5M
	07XM1jiSPC0umaCtE1jBYB70zCbiHc39KVZPfggFGb5WnoFpw7SjP4FBAOU9Nmi3
	dVeK77AfTHPRw2BgkbQm/K05Dgcr8lDxmKDUoj+b0qUPBROzr1Oik/H1scPJBOwk
	XSXhTVONp4RppWmxfe4EQxmbbqpC7cd3a02N62vLkAj93YvWnYwN+C0eKa8aDA1a
	5puMoSFfo85zm4q3sbUlLszyqwxeMne84LT+Lshn7lzeLsJY4D5aTB7nUxd08cO0
	J77vsBTqTUe34oCLhiO08ppOz+XU0sAO479EagLOjdAGXMtl8wEozei0Ehqg0XqJ
	Vg3rxw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89jt9y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:32 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f77b3446ebso91262955ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621832; x=1799226632; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GvUp3rTSDezR1nkM4rN9yAPnz33fzUCvWQwJXQSbuSE=;
        b=O8ap4VGq2LQ9nxNRDBVY6/+1/nJtUl8qzQFAZyRZp2+2q6F6FkDd7nEry+cQqgjfXZ
         hshKf2t5sUavK5zbHrtyGOid76BuqyR2BXaAIgSWH/mLu10hjsh5iWSORrQmx7DrBnDZ
         K2yu6U34zTZixqe0KE59zqpQZJOhu9Q26CeNzdKXBsIRlqyujdkxUaZlyKzqTXW9cJWh
         QW204quXsdgJylaoSsfXuWshSlm1PDIB7+P1uwNrR9Xi6qyNUt0+z2nuxFSnLGfsNfRD
         gXOAnNVqV5pCE2+xy5WqNSfqEDSz3Iov5SK2FIuyqhkim1EPIIzpl5+7xMYp2N3siCBL
         R2eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621832; x=1799226632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GvUp3rTSDezR1nkM4rN9yAPnz33fzUCvWQwJXQSbuSE=;
        b=n8o9o5x3OrRV5Qegn/L9FsERS89ULdcNr4ETB/Q3IPohrblY7rC4rc7uWmGsOTrbUW
         v9HiCXh+9zuZwep9utOB/1CTnVm8IswH9MH/ZzAg+Z9toMjtho6flrYs4cXcY3ERwhGM
         rhtw4C1Hr+HPi+L7Z7lzgYgu8SEGJRve2wVHnu9dQ7Kx5/hUllDT6NevEktEM68ZEBZ8
         jgWNY3h2FOrffCDAznBbDlaQiwC80ijf22n4DWc0+Iww2b+9aHx1VnFv1zmDSa0g9YWo
         dEKo+wbWH0dOKwjn8cj0+ByvHZEhhUxAj9vTGDExixXQdWc6tU5d3nyzDuIP2cFynMfU
         dV7A==
X-Forwarded-Encrypted: i=1; AL+hErEoG6nWDH5TGd9XE1M2SsJYGNnxtg2Sork7GbrxmDrWZBuNR5lB21XLPBemVDG3myQIQRJGTxHdGypXEVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqMoDXrA+lHq0rnfjFdE6zX2QCwmYPKwW2ZilZawlRqyIc1DIw
	3ns2Feqmhs8M6Fdyel6P1OCqlLRNRtUI5BG5uS8273AGmCq5o0KkhkgOAYN9MEJo0Fuk7Qkpwr4
	2UKuzrEcp5M+jZc1mG9GHycKaBUi1Kfgl3NIFIXUp11FUUvVUC5UM3ewMELN3pzTa1O8=
X-Gm-Gg: AZFdTZe9C9MZr53WLNGIlEnkDQNB53yWEJRttGOjnVKBI0XEfEFPog81z56SnOwkbBL
	2OcXbz+3MAeQ0Fkl8NcVdRLmD1oFmcg3iy1uIaumpY2icvStSP9cVjgyoF564hf3K0Y/7Z/vvqa
	7BYmG/zoZqGNIYzUwbXEhEij96VQsVolK/PO8GqfvIXn0LAR+Q/aWcDM2n9BJBpm296XTls/BUQ
	9q3w4OVWmuNja88VPXYwJjYOs379nmDJZZveJjAJVlQoCX8IBb+dQ8CCueEe1MyNBC3xQ5yLFnn
	86J66+hTVwSvalpKls0ZWc1CjVp5HC3VmP3elxvPNbhhA5MwVfB1kre+7EDcRgxw5nC4IOFXke2
	qydzkCxI2FQ1XGbcOtdM5579bG2C83Bp8gRIoTNw9MJUpx1RNFjorwt3M0d9AFeRz2cP5yii2Dp
	hPv0kuooaUVXqRjg==
X-Received: by 2002:a17:903:948:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f772320604mr204260725ad.28.1798621831618;
        Wed, 30 Dec 2026 01:10:31 -0800 (PST)
X-Received: by 2002:a17:903:948:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f772320604mr204260415ad.28.1798621831000;
        Wed, 30 Dec 2026 01:10:31 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:30 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:48 +0530
Subject: [PATCH v11 6/8] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261230-pm8010_i2c_support-v11-6-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=2913;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=naORB7y5N81D9+FUYSOuQXXBrCiRddRCiwiJYH1wIi8=;
 b=aXPm26OGJn/AGORP7PNyCVHtNmurM+3JhJk34RBvFkgEnq4lCLNuHeBqhNiNC7j2BvFhQuf7Z
 ns+H/A+CZPACPTxwL8QcQk3WP3ng2H9IXO8L/gXRhO2/PVPWLjdrRmD
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX8MeC2NMBcuXA
 XYOb5RdCErUFvr7ErnwJcpY9me0M4BO9nWDQvDdhBs10YqZxGJ3vEGr+ZLB3Bb5VRl6ihu9mYc2
 /6Zp28XHA+No4Cd+rAPNqUavgzdL/PS4pj7iGJuuHStrJbawi0P0ud3Cfb+H27iwBMMlg8FvjRJ
 X7nNc2IRLEAGr7Jcrs8cClnzQELReovZjFvwSaQYWZvsgQA3fh6ekXuAog+X9reM1qiZMhep1bE
 lyB8S4sWueZosl6qAF9tjaj6vPuFMuGUnZf+HWLTuQhy8ivHLdLqLWUobBpoBvsjSUlhQ7DO2X/
 GY8QYD5VriWf+WqN6CTJGewHbuJGbGuChONbGBfwFno8/klcSF+YvJPnhjeATzXROWVdf3Xde8N
 IpgwR3bk0WCgN5K1OvG8HAekYyJOcX+yzHAlZKo+iME79XxzLZaXMCXpruUog1TE+dxfAPqQxCq
 /K5b8bzRxu4rGMbo/PA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXxAQspudymibs
 ajJnsHFnWHScLatpsYY0pZ8gG4fsElDnFHZ72L0QhvX4C+mjHj7D30vkWLaWHHGc7Iqtgp1ER/i
 3JGVDElPdqFm2G4gBbKftFlmzq/WQt8=
X-Proofpoint-GUID: YM56TA_g-WAuUQ4MlTJkGLtQp7uAE5T0
X-Proofpoint-ORIG-GUID: YM56TA_g-WAuUQ4MlTJkGLtQp7uAE5T0
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b34ca88 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=4cxIWt7mJY01c5oq_VAA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300034

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some designs integrate the PMIC with the interrupt pin left
unconnected, deliberately. That of course compromises some
functionality, but the core function of programming the voltage
regulators remains there.

On this PMIC, all internal fault and alarm sources (UVLO, OVLO,
over-temp, LDO OCP, temp alarm) are combined into one signal and
driven out on a GPIO pin. That signal only works once it lands on a
real interrupt input elsewhere, such as an MSM GPIO or a peer PMIC's
GPIO, which is what the node's 'interrupts' property describes.

The same sources are also what 'interrupt-controller' and
'#interrupt-cells' let this node report to its own children, such as
the qpnp-temp-alarm MFD cell. So 'interrupts' and
'interrupt-controller' only make sense together: a node needs both,
or neither. Use an allOf: if/then/else to require 'interrupts' when
'interrupt-controller' is present, and disallow both when it's not,
so a node without 'interrupt-controller' can't still declare
'#interrupt-cells' and pass dtbs_check.

The 'then' branch only needs to require 'interrupts': the common
interrupt-controller.yaml meta-schema already requires
'#interrupt-cells' whenever 'interrupt-controller' is present, and
dtschema already treats a required 'interrupts' as satisfied by
'interrupts-extended' too, matching the existing in-tree qcom,pm8008
users, which all use 'interrupts-extended'.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 19db1cec4621..4354cf8843ed 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - interrupts
   - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
@@ -122,8 +121,6 @@ required:
   - gpio-controller
   - "#gpio-cells"
   - gpio-ranges
-  - interrupt-controller
-  - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
 allOf:
@@ -141,6 +138,17 @@ allOf:
                 regulator-allowed-modes: false
                 regulator-initial-mode: false
 
+  - if:
+      required:
+        - interrupt-controller
+    then:
+      required:
+        - interrupts
+    else:
+      properties:
+        interrupts: false
+        "#interrupt-cells": false
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

