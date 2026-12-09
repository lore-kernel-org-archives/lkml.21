Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826131;
	b=BucHdIvQUACM2Bj8dne/iF/xG4KB629mblwaw1nA77Kr0kFRROOf8nY9ewuNba42YsxL
	 I0GlZZpuBKwr2qrVqkmsRneKke5r+XdyPU+QTO4UDj6DQk94zZsO95BOhuJFu14UfPQc6
	 g4J4QAV812IW2wejo9jcjWpc5Q8oTQVShMheFmYzRvkw5tD14kk700Jq96bkHzWToMlAO
	 C8hj53/9F+jGCWrozWr8dgBLRFLNrwIAuFlo6qR+Qog++KnIxodQA2dAirZx3JKTzpQF5
	 N8qp2MpdO7dWhmBevaYv+yo7AwjZ3SsYSYdVgBRFF0OtdM+7/SvvKzdjsNfduira0tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1hiszdcfzdCGUJyecppq+zRwkuNF1B1hD+vsd51JBCU=;
	b=291ub4xKWoRg5pjqWMaRzk6SXQ6Saf32NN1HbTqSsxZ1A5yfyDQNojkPqvM7KBsqAbxF
	 xNY6SeOCAN+yuUW6e/Q8qa1FRPOl2knyhyZN16uAZ8inDlTxcN0qkYZs9Ch1+KbCWDtV7
	 SCJcPmMojtlnmtHpEJ5NI+8rsO244l2kzTRWT2o7d47QpA5xozrssQB7jNl7QajYnqBuR
	 TxLEYuTBgDuV2zHviigeoU2HBp4Mi7WZNarPI6QBosNdBeJNGV7tM0DcPbGm+CqHV5cvK
	 0GWq2rIgJZWpLzycQd0LiQJp7Nnfnkob6evUmodbQV8RxvQavHIH+8jo9Fz6f3rLM8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jFMu0SiD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ekQkhZ8X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07293606A339
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07293606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jFMu0SiD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ekQkhZ8X
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASlgF3088596
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:22:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1hiszdcfzdC
	GUJyecppq+zRwkuNF1B1hD+vsd51JBCU=; b=jFMu0SiDOfqQeiL0u72K6gWaRO1
	fQ8Nh9awiDEbHWWyhu91GMyK/WroFit97zsYUn89PVYO3pBmz/lVdEy3IqhzRK5s
	LYe1AL33xMsiizriFsstQkqeeVrsZvEzCswluTyLtdBW1hNUITNy8fIdkyhYGm/e
	DqXA94K1vyO57bIxFYpokEY9Mx/luEGK/zMUfZ6dcFP77DktOQmRu+Rf/cDmqJtQ
	g2Qom4Y7Z/4wwt6tH3zqw+6XS8rd+DcWUPgBNgeUz9Ah5C2F2La5eKVUSxE7Vuc5
	28KnLdSerRQJFpAtkPVHDKckqiXQYsLWSTyn+wdhp26dcy8VJiPizhryL1g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173sysg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:22:09 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so11101645ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826129; x=1797430929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1hiszdcfzdCGUJyecppq+zRwkuNF1B1hD+vsd51JBCU=;
        b=ekQkhZ8XOUS2uCSd7xIWXrpdeBvPP466muK0jZB/399EjvDoGwUga61ubGryxTb507
         n9fo3X/QJYxvcVIUAq+s9MKE+R7R6EevgQ67/apB6x55hPMyK/+nqQo2bVFyjE52XRoc
         66lOXLC42/ipNQU8lBHeBA3JsNWNGrjQ9Uv3BoeCLmuPv0oqf7/vXN9Trzfa7IBx9mgy
         nlm6WFQAsf1vygt8X4eJNjwUPfg5m/WpPN+FoKzR0q4RdIKOoJhnk4ctTA76mcULHl6o
         qOxUNBdmxAwe0+gm+Uieb5IXWwqUM7NOI08shuUq0qBZ0nSVrOxQliP6dalgP5rFozMo
         TLzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826129; x=1797430929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1hiszdcfzdCGUJyecppq+zRwkuNF1B1hD+vsd51JBCU=;
        b=kx/xNA/0d/DRIAb4+LiTM9d0qiAvpbXeGp8+dNeR7A+5LfBM9m/8mCozk1jY2C6Szh
         sROu3JukjQwkCC/lyRoGyXWkpsWBmmCmcBFZ3t1Fb+PBYRXQZgDGamWsBfyuEbimTnTg
         b/sbl/FTe7s/NGy1YDZPi/KASQRCJLX6aKVyiETEhyA2zFrSOOP0uo/xIq/OBlFKjBa+
         SDrgR4da7/tjOXZDR22Lnp8wq5dhFHLQL3KrQgoZxJuYgAUitoE/jpTiPkD4h0xgV9xz
         U42J1UHkKpgGQmtKwtU4iVkB/NlmHX5cn7hMfphsZkBTm3KwP0N6tdgj3C4jOkpmO+oi
         fixg==
X-Forwarded-Encrypted: i=1; AL+hErG0uFipRkAh/rR1nl8ZuPDPuPTGR+DuAKu2kA0VJhPey9bSuCfIlbr9/IGMxfG2hSs1EBptW6ypJ7i0I00=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX1grNCB9XVJtH4FEi3Hbvti+C8iqt9zd9+Tj65BqyOOLZ11HY
	GXWKdnpkwD9JCzhMxTgfNe9A5mcX81akGb/3bPWFB3jAs8/xaN9OB/1JGals3LFFS0k0mJvAHHI
	E1DEwd0JO/5+tGloZTTk82j5XrdUinhSV8vfC9rfhiuzv2b/Ggf5tjSBE/qQz/k6uG0w=
X-Gm-Gg: AZFdTZdy6M7ZNe4Xax/iY33crqmsM1BOo9+7cQSu0dZmiSpEB+SeEsj8yHywT1pFkmr
	RDKtg8O4kyj4n3qmOoYdpvabdIRTie30MICHALviu9YgIfZWILUq9mXATBe0gS2an/6c+xMEcex
	cVeyCZx/78V4YQtiWprIM6ZjTemsqDYHvo+MWiV0QW7iRnhxm4+OEiPKL5UYIX9iRjvh93NvIm8
	ujY3FcUiftGfnkubDJLQh4aMb++8XZ1AuiRQOOyL2XZOBNStV2dG05zW6eizcTRtAy42xCs+d8r
	dQv2kyzVU2AO3rVMmwdL4w5mqwRQOUv98b5MbUN74I1SvQnbAQMfGYiq7UcMR0T9B23kI3XLMpB
	V/XDJ7+ldgYVOOw1KoNDbafUBi24T7vDD/mzsG0SRNk1G7gfgC+6517aYbcEzBW0EyXhBQ4caOn
	nH+tyxQA==
X-Received: by 2002:a17:902:da87:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f42c42b6ddmr32823085ad.45.1796826129002;
        Wed, 09 Dec 2026 06:22:09 -0800 (PST)
X-Received: by 2002:a17:902:da87:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f42c42b6ddmr32822765ad.45.1796826128559;
        Wed, 09 Dec 2026 06:22:08 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:08 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 2/7] dt-bindings: usb: Add qcom,sa8255p-dwc3 for firmware-managed resources
Date: Wed,  9 Dec 2026 19:51:47 +0530
Message-Id: <20261209142152.3389756-3-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-GUID: eYO0atqPNnuFTuJyGEUuMYsncNz-lzPr
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196412 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=HmkRj0nT5UQon3SBszkA:9 a=1OuFwYUASf3TG4hYMiVC:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX+E97ddLQFVWQ
 aDdPpwCrxQRadYOlH5PbV8E4d5B+IrJOKfz0lv1rvTxL903QjPhoqbUcivZcDBdmmCvGncn59WD
 AnMt7w/LqPyLN5v2QMVWyKPTavXYyF0=
X-Proofpoint-ORIG-GUID: eYO0atqPNnuFTuJyGEUuMYsncNz-lzPr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX2uXJ+O0O+v0K
 abv8/pBBFmDh0Zn0y4jy4WPYxDkTi1wXsVghJjvXZoSP2TOW/rsitBaCNfLVAPOK3E9/Hqhjj3f
 oQ/jjnkc9mm6Pz0nwnpQ0oWyKI3lYePxR/ue4hP5LMxWb4AnyAkT3lMFXXkhdKIDTCr8yu5V7h7
 s286L2+NH3kpWDG2NgVEPxvy4jNkgak3afCK4SFcwHWmUWor0WzNgK5yNwn2+bqck92ehBxDoQd
 6TIhvXTBVyQyu71pqzA8iJi1hbK4F+8WyDIZ6iA7rWoyy3wxvD8nRARKY80+E+6HPKu0cYuVylW
 EBg/miSwqdfq6k0KQaOvMD33zjGWNqyS3p+L/L/Mq3AnvWO7N8FQmSGxnnKSfK9SpYYpOZjUM2l
 DnpXgCyLmH5U7YXFtHRwvJRfyhIHYCWL6NPiOnKMkEswcKGKkHa9u/UEjzYnzOXLZQF/KeOBAua
 gGK8Z0aDIIb1q7GM0sw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090054

On Qualcomm automotive SoC sa8255p, platform resources like clocks,
interconnects, resets, regulators and GDSC are abstracted and managed
collectively by firmware.

Add a new binding file for firmware-managed USB controllers where
access to these resources is exposed as two power domains:
- Power domain: Controls power supply (GDSC) to the USB controller
- Bus domain: Controls clocks and interconnects for data transfer

The binding makes power-domains and power-domain-names properties mandatory
for firmware-managed platforms. Clocks and interconnects are managed by
firmware through these power domains and are therefore not described.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/usb/qcom,sa8255p-dwc3.yaml       | 114 ++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml

diff --git a/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
new file mode 100644
index 000000000000..50361fe97c7a
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
@@ -0,0 +1,114 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/qcom,sa8255p-dwc3.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SA8255P USB3 Controller with Firmware-Managed Resources
+
+maintainers:
+  - Wesley Cheng <wesley.cheng@oss.qualcomm.com>
+  - Faisal Hassan <faisal.hassan@oss.qualcomm.com>
+
+description:
+  USB controller on Qualcomm SA8255P automotive SoC where platform resources
+  such as clocks, interconnects, resets, regulators and the GDSC are
+  abstracted and managed collectively by firmware through SCMI (System
+  Control and Management Interface).
+
+  Access to these firmware-managed resources is exposed as two power
+  domains, one gating the power supply (GDSC) to the controller, and one
+  gating the clocks and interconnects used for data transfer.
+  Both are SCMI power domains that are only switched on and off, and
+  neither carries performance levels.
+
+properties:
+  compatible:
+    const: qcom,sa8255p-dwc3
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 6
+
+  interrupt-names:
+    items:
+      - const: dwc_usb3
+      - const: pwr_event
+      - const: hs_phy_irq
+      - const: dp_hs_phy_irq
+      - const: dm_hs_phy_irq
+      - const: ss_phy_irq
+
+  power-domains:
+    maxItems: 2
+
+  power-domain-names:
+    items:
+      - const: power
+      - const: bus
+
+  resets:
+    maxItems: 1
+
+  iommus:
+    maxItems: 1
+
+  phys:
+    maxItems: 2
+
+  phy-names:
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+  dma-coherent: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - power-domains
+  - power-domain-names
+  - resets
+  - phys
+  - phy-names
+
+allOf:
+  - $ref: snps,dwc3-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    usb@a800000 {
+        compatible = "qcom,sa8255p-dwc3";
+        reg = <0x0a800000 0x10000>;
+
+        interrupts-extended = <&intc GIC_SPI 349 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 352 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 351 IRQ_TYPE_LEVEL_HIGH>,
+                              <&pdc 8 IRQ_TYPE_EDGE_BOTH>,
+                              <&pdc 7 IRQ_TYPE_EDGE_BOTH>,
+                              <&pdc 13 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "dwc_usb3",
+                          "pwr_event",
+                          "hs_phy_irq",
+                          "dp_hs_phy_irq",
+                          "dm_hs_phy_irq",
+                          "ss_phy_irq";
+
+        power-domains = <&scmi_pd 1>, <&scmi_pd 2>;
+        power-domain-names = "power", "bus";
+        resets = <&scmi_rst 0>;
+
+        iommus = <&apps_smmu 0x0a0 0x0>;
+        phys = <&usb_1_hsphy>, <&usb_1_qmpphy>;
+        phy-names = "usb2-phy", "usb3-phy";
+    };
+...
-- 
2.34.1

