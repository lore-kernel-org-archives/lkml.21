Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465896;
	b=XBCY1LJGE+d9XlNXH9X/+Las36FrG/5zXE9CmYHs3W+4S4EJpSE2lhp3+rIEP3vkoq+T
	 ou+Y6F8fz5ZO2PGoHOsYI+T7PdSRIBc+j38Y4DaAXuomZrfIXJ9fKjoELx7ocuXZbxllg
	 LZ6Vigk1ys+jWAnBrayzAKh2ZNPON3oij+RPm5/ig5EsyK3rav0VYrK9AgZWBWLiFx5jH
	 8IukJ54rFbXo19v/1wKl0B8ZcPI+5S+qMHiEyTTSO50dGrw1UrqP2GOaa0o7ODDVuB5ji
	 /NSJzzY8tMSMCJOmuhPYuqJ3wMRQCYVhOSsqnLZHKOqgoE7uO71FMzCUxrfc3Yc75MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B3Q8bY6vFoC0N92uiPTF8E4HqyZq2Z3nBF+KxmjvUQg=;
	b=eHcIzgG6RRObU9idBuMF7Dg0fTClBHPwgN2RvV0jUK0muyHFPnHD8+ROUJRCHJB4089Q
	 LP7I8I2NaYAMbfngTuwUC6hbcsKRxb5/WX/P1rCoBV7lneIiUPY/OoJP+hnIui2ImwbSn
	 IcgInpEyI5gwc8lM9wJDVAjIyUlOP1kEqX8+Lx5F05dLDa9fJuwHD21UHbAyTxpPadVmW
	 I4MR4Hv6/s/4wvHu1v4JO9U+89sxxWqzCc64q/cbzoOWz2yKt5xzn4pm77RPU1Rkfvvvv
	 mDCd7u5QtYFd5SyzgET11pIISnn+hVhMG61SPWMKSwQr3nOFi7skA/gIbkobseHpxtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7IjwHuP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LILgAt2I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE8A606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FE8A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7IjwHuP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LILgAt2I
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBr3jq4027528
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:51:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=B3Q8bY6vFoC
	0N92uiPTF8E4HqyZq2Z3nBF+KxmjvUQg=; b=F7IjwHuP58eDv1E9q6lZUTyIii8
	RoTDu+ulQxd50RVctWzXTd048EQCjCgE+eB6V186jfEhzL+JZSuA3RPaZ6w89N0a
	u65WZmmMTufZuHD1ZslYLmzY0C6Npwx1o5HKWNviCS/2lFBpYrBiK0zcXu1JyJ+L
	Y+g4/6UzsmQOoMEUpZl4KkMF7iyfvF/UfRImsdjiYbiD2N1+oHiLgKIx0LJmPMy7
	FZV+pkjIOpjYxibbqxcFjtBlbO32g/MdFuYDie9Jr0H2NzE5MQjSbhfsvc7tN60D
	EmIaMYIfMN+cvJw1XblQhCHXmVqe+3obyKU8P5vhQy/S+gpappYDWyuL8cg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4junverhud-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:51:35 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb8581b2f8so4447051a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465895; x=1799070695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3Q8bY6vFoC0N92uiPTF8E4HqyZq2Z3nBF+KxmjvUQg=;
        b=LILgAt2ItARCQD2z3hwWq2B7nGK2EsOP0BKDaeEfGlnkPAt2IcKl2XxwxuUFbjw9nz
         h+YbDmgt/UokEPzEkurY/ycCziR45rqdoJHkjkGLxQCXyg/ojbwPCju83niGlrHn6suT
         UK0KVN0jSQuk3TnAUHno8uBIFDhWGDyH/oSdWFRtkhyD0urt7wpJcB1hof6iHUfNL7Mp
         PCAKlM0Zl8IgSAiWaUUPgljy6dpLbbNcTwh+Hs70OglT2XUNmoGtOai2Uy3QvjUFVm1A
         BC6GgNg5bF539T6AgTRDyfdTWFrsWyYxzoOMs18jVjBpGi8grfMzTUwr7Sz/Uy5LizvT
         +oiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465895; x=1799070695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3Q8bY6vFoC0N92uiPTF8E4HqyZq2Z3nBF+KxmjvUQg=;
        b=sfCKFAokm6BpoPTJpm2FQ1l2p5RiPd6UF9dp9xYkGq2GlLRskXR8Wf8uBmDR6Lol7A
         MiFhDUKK3AC6SdVH2WkLGlOmasve47fom6opTpcgus8ggNnZNmXa0nr/NWt8S2bjbDxT
         MgwKu837VRc94l/FylmWYJGD7b9YfSaTdR38nNjN/3olXshNBEXRZ6pj/C8rHEy6IH9Q
         QufWJO7Z8XBDbHx22EQl4XBX8hRf5tqR9JxMiNxR1TtUoGUMztACsz1228VztVbvn4BV
         XrjKYyvjdSaA18y4ZwsG4TUFPKDL1PmkkWaSIC0NmvrntgzTWCGuS0/SbP/ryhRZ7i4T
         e9Yw==
X-Forwarded-Encrypted: i=1; AL+hErGQwbChY4NvaCg11MAydoD4FubV8hVPj0LwVwH7F/yn8nrLWuSZ4Q0XxlpU8KYf78VFahl+ZxQn5DtIK4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uH25prFirlCwY6F+aPXimhcA/GMa0ycAYSiHmRUTdQpF0oG4nkZ
	NUjmB7oWJeTPcTmMZwewaV/AZqAYeSvDkRR5l7YNL05fFA9wmpuCvaBgqgxm8izyKJMBG75XIx7
	r8wltV3QqTRdmI7fJvTByITnjk6M5k0CG6jVX7hIUoeY3rn/dhctomojCITiIhNdu5Yw=
X-Gm-Gg: AZFdTZfi+mBb6bXiUzidxJ2ZgIUdj++zSHAeDu+StW/jVi9vVhXgCQcR/4RGnwNMQmV
	V2N2GO4OQpL0TCiLqPXysHBMiL1oSfQEh9OhWCpixXMEgllWa4sjV3J3FGPMdBv0Na4ksxa1C/r
	w/L9XwGZr3xD7v/6oL7XcZyTBV7hmhjHA6a1iExu8FiBFCJuSu+pIaXYoQslm427Gwbpf2biYjb
	Z7oxQgUy2BVilsO44phYr9ez/VN1fCUS2cwbYBknJEEYYwSzNITwOFyn85LK7gkiy+2FIYxB+dX
	8AurFOt8GzSL88TW2h3mlrDnpcEtf0uZr2W4kNm7D1kXMVxGQ+FS/3LN5FvU83vDXy/3et+NiuD
	QOOKVsKgXRj+4IPtdeyqxcCXsrhHw02f1ZR6lnssdPnheJ+SQHEGKAGC1+/DsQSwU/I+NOyxTDO
	M8hk33FEBCKra7DP0=
X-Received: by 2002:a17:90b:588d:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3bbbb441d0fmr10673561a91.14.1798465895049;
        Mon, 28 Dec 2026 05:51:35 -0800 (PST)
X-Received: by 2002:a17:90b:588d:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3bbbb441d0fmr10673546a91.14.1798465894507;
        Mon, 28 Dec 2026 05:51:34 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:34 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
Subject: [PATCH v7 2/6] dt-bindings: usb: Add qcom,sa8255p-dwc3 for firmware-managed resources
Date: Mon, 28 Dec 2026 19:21:11 +0530
Message-Id: <20261228135115.2721732-3-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=P42vFSAu c=1 sm=1 tr=0 ts=6b326967 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=pS_07ZxXQ9ucwXbB5CwA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: t1KbilmrQlQlw8nlogc8Q01RsSz9dvad
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX/Ewd0ZDn5++P
 POJU1qvcEiAVFLicMA34pXDXMBgmO/JLhh9rCz5y6ttemo9MLaqzftdPB1EwuHk2iv/4IwkV7tx
 b5+RmBhl9bIKnqHJ23mKjHWGC4hfuoi8pzGBQPRz7VNfyJsD6vxa1axFVB71LgPMs6VZl9aGPbC
 NRyw6nwI9OleARM9CHxmOQXrCHtoTTMuJitNPkteUSxv4MI4M6XuekCfWr45K0SStKYhrPIAPj7
 GfUAfzLKR+mMZzkW86knOV0ZL2An0/5yBvDFEeCq/FhSsNi8vKWvSq1nOweOdktHHMvxj+ka6HL
 q79m00Dxhtj0vuuPaK5v8111wHFIkgSpokv/vfRpOOor9UQ/IsifEWe7aDSV9Qb5eFs7AVxoIWV
 WT2XJeTboay/IQyTQ7yahQcIrOyqHLUKEFQvVKf1QpKqbrsKgVl3aEPqhl9ZKgKyXSLEyizR2al
 PTNhlWdS7CRIEZVtI3Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX7bQPqbXn8LvA
 aKra5dF69E27+tUBGoBNaQHyRecumxu52L4YngQJ7fiVJ1/stW0iHQTmcepID8TfClFnJ/JLUuP
 7QbV9GH5rLKsY6xDJh/jg2uw1rZlMwg=
X-Proofpoint-ORIG-GUID: t1KbilmrQlQlw8nlogc8Q01RsSz9dvad
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280054

On Qualcomm automotive SoC sa8255p, platform resources like clocks,
interconnects, resets, regulators and GDSC are abstracted and managed
collectively by firmware.

Add a new binding file for firmware-managed USB controllers where
access to these resources is exposed as two power domains:
- Power domain: Controls power supply (GDSC) to the USB controller
- Bus domain: Controls clocks and interconnects for data transfer

Controllers with a SuperSpeed PHY have a USB3 PHY and the ss_phy_irq
interrupt, and high-speed only controllers have neither, so both shapes
are described. High-speed only controllers also select the UTMI clock
as the PIPE clock. The resets are optional, as firmware resets the
controller when its power domain is cycled.

The binding makes power-domains and power-domain-names properties mandatory
for firmware-managed platforms. Clocks and interconnects are managed by
firmware through these power domains and are therefore not described.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 .../bindings/usb/qcom,sa8255p-dwc3.yaml       | 187 ++++++++++++++++++
 1 file changed, 187 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml

diff --git a/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
new file mode 100644
index 000000000000..7a622a97ae6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
@@ -0,0 +1,187 @@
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
+  Controllers with a SuperSpeed PHY have a USB3 PHY and the ss_phy_irq
+  interrupt. High-speed only controllers have neither.
+
+properties:
+  compatible:
+    const: qcom,sa8255p-dwc3
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    minItems: 5
+    maxItems: 6
+
+  interrupt-names:
+    minItems: 5
+    items:
+      - const: dwc_usb3
+      - const: pwr_event
+      - const: hs_phy_irq
+      - const: dp_hs_phy_irq
+      - const: dm_hs_phy_irq
+      - const: ss_phy_irq
+
+  power-domains:
+    items:
+      - description: Power supply (GDSC) of the controller
+      - description: Clocks and interconnects used for data transfer
+
+  power-domain-names:
+    items:
+      - const: power
+      - const: bus
+
+  resets:
+    description:
+      Controller reset. Optional, as firmware resets the controller when
+      its power domain is cycled and may not expose the reset to Linux.
+    maxItems: 1
+
+  iommus:
+    maxItems: 1
+
+  phys:
+    minItems: 1
+    maxItems: 2
+
+  phy-names:
+    minItems: 1
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+  dma-coherent: true
+
+  qcom,select-utmi-as-pipe-clk:
+    description:
+      If present, disable USB3 pipe_clk requirement.
+      Used when dwc3 operates without SSPHY and only
+      HS/FS/LS modes are supported.
+    type: boolean
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - power-domains
+  - power-domain-names
+  - phys
+  - phy-names
+
+allOf:
+  - $ref: snps,dwc3-common.yaml#
+  - if:
+      properties:
+        phy-names:
+          contains:
+            const: usb3-phy
+      required:
+        - phy-names
+    then:
+      properties:
+        interrupts:
+          minItems: 6
+        interrupt-names:
+          minItems: 6
+        phys:
+          minItems: 2
+        qcom,select-utmi-as-pipe-clk: false
+    else:
+      required:
+        - qcom,select-utmi-as-pipe-clk
+      properties:
+        interrupts:
+          maxItems: 5
+        interrupt-names:
+          maxItems: 5
+        phys:
+          maxItems: 1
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
+        reg = <0x0a800000 0xfc100>;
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
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    usb@a400000 {
+        compatible = "qcom,sa8255p-dwc3";
+        reg = <0x0a400000 0xfc100>;
+
+        interrupts-extended = <&intc GIC_SPI 442 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 444 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 443 IRQ_TYPE_LEVEL_HIGH>,
+                              <&pdc 10 IRQ_TYPE_EDGE_BOTH>,
+                              <&pdc 9 IRQ_TYPE_EDGE_BOTH>;
+        interrupt-names = "dwc_usb3",
+                          "pwr_event",
+                          "hs_phy_irq",
+                          "dp_hs_phy_irq",
+                          "dm_hs_phy_irq";
+
+        power-domains = <&scmi2_pd 1>, <&scmi2_pd 0>;
+        power-domain-names = "power", "bus";
+
+        iommus = <&apps_smmu 0x020 0x0>;
+        phys = <&usb_2_hsphy>;
+        phy-names = "usb2-phy";
+
+        qcom,select-utmi-as-pipe-clk;
+    };
+...
-- 
2.34.1

