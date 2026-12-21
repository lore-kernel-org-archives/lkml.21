Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833719;
	b=wOXbTNJXT6hLBbWRjVNVFCDgBEeCUK2hiZZKrZZ1zolRgfES/8oGdEOYcDJJGujlJYLF
	 pWUem/ReBEOPYA95SjG/wCatBdJYYt7BG8x8Pc1YjzrYG8UgQvQYhegKDtuderjyht44v
	 MGEcus75LaHSzyH8O9kkbpAgeS1CeDgiQW9ySVYoIattlaUqdPQ2bT5u+OLSq1JS02v6B
	 x29YREHcl9U4CcBNIuCZan13KdfLZ07gusOEO7Emjw4JsH9mNgZqCr3+zNea/uVFpG68s
	 QXS/NUH0N4l8YPIMGkLkeGuuLYFgDSDJTzmWqiQscrw2s0rL5l60OO8ZmUqRBV01Xug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=;
	b=mequZbRPndlWgOAkBYiH1Z1BgYZuOVSvGPWx+AcEJyIyKDN2MYPQzuKq2dhqqFnNB05e
	 DZfte5pbGI2IxiASU7I0kS586DdH725G7gOQQLOniPQzZ0XsZPPT/zshUKiqU6J8EAxbi
	 G+hS4OSHIfOj5r0GTS44Ttqo1qnbpz/eOllrnaob1vKtS9VwVh0JSwBRltx3EOg778vut
	 N/1xcTD8CeMs7EoPl8UpsmsqzqgUMauc2l8q20PJMqV74g3Ay5voA4+W8Vk6735tysbvN
	 sbE9l0d8oApU5YX96Z7F+sN+lGAQIs4/3ULMr83BVW1xeX8m/o0APzsE9XZPrHyMtlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0a9c1Hs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewalbqKR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AF7606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1AF7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0a9c1Hs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewalbqKR
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL626Mv3319064
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:15:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=; b=F0a9c1Hslh0IEkg2
	m1RLr6mR/UoC+aKY7Chuz4lWUVq5fPHQinrRcGPdO+llvNkbil2lil6ZRsHj8DXx
	+cQWb72gimOTNx2lJ8ZgJs4D5OrqhozK0OgBXFm1jHCC4vnEaIS/LINcBEWLGBfi
	VLwt7/ZCO/FQhIJVksD9bZakSGFRtaa8WY+vB/+Re87906gSNKPkCtfGRgMRfBmF
	IQdMkWvOqhVCBzr/Vlaiv7b5nbQo+mRUaZkI28/healvLAQAzIhM/1H2fO3sZP5b
	Pho+YHfkRSFRxymY8QivjN4PbhuuvLaaVxTlwon8tjx05feZFpSUmdL4OmfGz5Kv
	ZuZr0Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6r1cr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:15:16 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f56acfa90eso29251305ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833715; x=1798438515; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=;
        b=ewalbqKRow/s2frpXCWrczOUOBvbaUxqzE4TPOjjM2A6Qhy1AgxlxQeaMPJHIJnQRl
         nIcOhQjTdo7zAyk9mue5N3HMfby9FFSyi0OaVTlW82gv5txlOLLmWTPCiw+FzwGLg1G5
         F2OUb2eB3JinHeKbnXiDJrPOAhQqxyMo0nhtqD/i9G3WkK2WW9Qg6HOtpSWTTjgsYOd/
         z794xbWESwwzLulQvaQ7IXkx2hQIIJYxRdaxbDGO90neaAoa6oN1ZBDB7Kg+6nvwyKUa
         4qJ+nrSeDgxSbGnxLbjCRj7aEb2dOaqWapyUBaenZQoWBKaqlGMoErKfBt+OnRvmCwAt
         wZgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833715; x=1798438515;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dcAcVadSHkHfT65frK8HgEpdJ7cnuRekT+3yK/lOBdI=;
        b=UPFe8AmYOGm/E3NzXiPzLMyMOdeiuw8xWYmpZc5RBzNg3DkUM40RfwSa6brxmjiiBD
         iZsBywU4ri9pN7nRjhoYMVvDCaWwHxKnvky3pZKLgMsfAFAJCQyvltVQ9SnmUWCPg5IC
         1CtHUxV7S+iWWgiAYU2Rbq3LQvSmo0B+MqLxN1W0nK0YbcDv0N50ljy1cYUdWMpQu+KK
         IcBdIfYr1j8Hyld6jGMWDOEV/kQOTsmQVZXv8zwClA1VsGK6Jv9RRgYhuEX1IsvokHFP
         wQ/+LnIFbzDPDePSVltB7rbvoHr/NE2PVzwsBHDV2boBh/1CQSfDibx0KH45ElQSmjZa
         z6Lw==
X-Forwarded-Encrypted: i=1; AL+hErFiROCu01L4if4twqHKT0SzMW3xxrXT7+ujHv18MBCrhtL0tHXStSqrcnckW5kzwcEREX5T9QstmtUDyDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/ftQcIE71MbvPmzWWnmzYdNrlB3V32nWc+WSwyyG+aI9bAh9j
	XBzvcpdwkmFhZwoR5lfOvmZN6tL9phb96EfKRIN/+ACg8muYrOGCy6N0TpDm9AAOIdK9uWS912p
	YRLvpp3+i393trOjYwlHITmi3TV02TLmZPmfoh3RNfMnFqxcIy11mpGioPgOdKEV/ppc=
X-Gm-Gg: AZFdTZff+BTng1J9T7/+vHMvxB82BV3aHZ1yYZJnPDSvwmsBpt305fvHT6JrzkQmm9q
	QQBwiR3+bJpetcN1j4FZ6XsnvfubEG1IhYSst/q05WFXLEGneKNZUD9amStfOk60AkK4ktD1hyG
	WRS0MaNQZX/HkqkSVjyddHAE+h2xtwK71tj08Rf4gWKT488acXtUsAudTC5RkkvDR8Lsc9LEfsa
	qSn1gzZimEg5daz8cdCVsH/EeGwLRjmSUm0Zp4WrA1r4uBqSIQYZoX4AFOgPW5VWrVHvLgVcRb0
	tnM0qMrqFLFNVMknXIXQ62tQTwPOC49Ml3GFVKKICPC0FoZRoB89P6hT/11tRw8VN6VjYKDn/jD
	eQxhgi5aSNEBcs4QqUsie76mCAYNggciYMRbtYuXZKV9BL9q2ZVrh07bf+sUGbpB3aVhk1OweKB
	jxtHr5wZWc
X-Received: by 2002:a17:902:dac5:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f71d687cf7mr24092715ad.36.1797833715328;
        Sun, 20 Dec 2026 22:15:15 -0800 (PST)
X-Received: by 2002:a17:902:dac5:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f71d687cf7mr24092475ad.36.1797833714841;
        Sun, 20 Dec 2026 22:15:14 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:14 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:44:59 +0530
Subject: [PATCH v4 01/14] dt-bindings: clock: qcom: Add PDM GP_MN clock
 divider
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-1-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXxbGlvMH+cpj6
 tRBk2m6VYxEoeVGfyieeNUPqXOPoszsBAkXXvS4VCSQRWCruiiw48pmWot7b+l/nBbLOb0RcYHd
 NADmKesmf6D3Kb1GJhfRTKkZH0qciHI=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28c3f4 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=nhq6iwPr6d6TsRTX7tUA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: 0hsQ7G3OcYc5kXLdwxj90CBL12wcn5Ru
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX8Vkmip94wYzt
 t7FH871oB7PivJlvVm6y2+gU1nXgU7Dihez54MDhxWMMmGTYaSCU6Tmg6exk9cAWZaVSSWRwq5B
 kRqmQAw3V2QxYgXZlXEN9KQF3sJEibUNwZomYqZia0akt1byWXkR3aVZA7sEi/WtKwuHM0JGTiW
 AmntrAr3M5eSu0snyFyGnjL1TrVnyckt/e0LGilWINKowhCa4KAGUl6swK/e/ERk7v1zCnG3M33
 E/DYLJ3QSdCVxbeypqNoj2KMCU5Q/y1zrR6tUkRoAzCSoYHdiSoIAzkpPnKz8rPIbvIovJF3p0a
 vs5KIbneGqRO5qhoDfP9q1t9xG1bcn0l7On8Jm4iRsr+YTnOIgZoGsreyddG6/xlH21VT5kI5kp
 nNJa4NC5RbNSZ7k0ULyKCgnPSr2zrPDL5sOhCRovsxKLM5GEs8X2S6uYK0Z8mCcaq1jDmPEPQZi
 /pfWD8eVSGqz6zKFPrA==
X-Proofpoint-GUID: 0hsQ7G3OcYc5kXLdwxj90CBL12wcn5Ru
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add device tree bindings for the Qualcomm Peripheral Web's PDM GP_MN
clock divider. The hardware generates a fractional output frequency
from a fixed input clock (typically TCXO4) using the relation
Fout = Fin * (M / N), with duty cycle controlled by a separate D
register. The clock output is routed over a gpio controlled pin.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 .../bindings/clock/qcom,sc7280-gp-mnd.yaml         | 96 ++++++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.yaml b/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..500be1f6609b529ed79c94cdc8c576bedb37dd24
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.yaml
@@ -0,0 +1,96 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,sc7280-gp-mnd.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Peripheral Web's PDM GP_MN Clock Divider
+
+maintainers:
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+description: |
+  The Peripheral Web's PDM GP_MN clock divider receives an input clock
+  (TCXO4) with frequency Fin and generates an output clock with
+  frequency Fout = Fin * (M / N) and a duty cycle controlled by D
+  and routed over a gpio pin.
+
+  The divider is configured using three registers:
+
+  - GP_MN_CLK_MDIV: holds the M value.
+  - GP_MN_CLK_NDIV: holds the ones complement of (N - M).
+  - GP_MN_CLK_DUTY: holds the D value.
+
+  For every N input clock cycles the GP_MN produces M output clock
+  cycles. D is the number of native clock cycles in which the GP_MN
+  output is low, counted over 2^13 native clock cycles.
+
+  Hardware constraints:
+
+    M <= 511
+    N <= 8191
+    N > 2 * M
+    M < D < (N - M)
+    M and N must be coprime (no common divisor)
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,sc7280-gp-mnd
+      - items:
+          - enum:
+              - qcom,glymur-gp-mnd
+              - qcom,hawi-gp-mnd
+              - qcom,kaanapali-gp-mnd
+              - qcom,qcs615-gp-mnd
+              - qcom,qcs8300-gp-mnd
+              - qcom,sa8775p-gp-mnd
+              - qcom,shikra-gp-mnd
+              - qcom,sm8750-gp-mnd
+              - qcom,x1e80100-gp-mnd
+          - const: qcom,sc7280-gp-mnd
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: |
+          PDM XO4 source clock. It is derived from the 19.2 MHz TCXO by an
+          integer divider of 1 to 16 programmed on the parent clock (for
+          example via assigned-clock-rates), giving supported input rates
+          from 19200000 Hz (divide by 1) down to 1200000 Hz (divide by 16).
+      - description: PDM AHB bus clock for register access
+
+  clock-names:
+    items:
+      - const: pdm
+      - const: ahb
+
+  '#clock-cells':
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - '#clock-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-sc7280.h>
+    clock-controller@88d3000 {
+        compatible = "qcom,sc7280-gp-mnd";
+        reg = <0x88d3000 0x1000>;
+        clocks = <&gcc GCC_PDM_XO4_CLK>,
+                 <&gcc GCC_PDM_AHB_CLK>;
+        clock-names = "pdm", "ahb";
+        pinctrl-0 = <&gp_mn_pin_active>;
+        pinctrl-names = "default";
+        assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+        assigned-clock-rates = <4800000>;
+        #clock-cells = <0>;
+    };

-- 
2.34.1

