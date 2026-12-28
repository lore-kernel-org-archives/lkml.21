Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450353;
	b=buF0Acch/yVf9FIl4Tv/f3JIXa0lshKvEuurJR+47VabAQjFUIj/cQKYUhjDWDvc2zxu
	 nhaCLxACu4LjMHuaF4eyU5sKciLaN0BcrAH83uhVGjm4H1dJQAfrqZsQ6+s3UACvA6gBY
	 q7QDMW6lo0lcC8KuDSTsY7Fsua/mSB1oqJ0kIsYYx2xKzAfVaKahdwA668pj3Qr29tXt2
	 mINMTEc0TjnYdxrUPBo5eDV6TbHToWx98UrnnmIv76O8ctNThtlEkTDWPOg2MxPwCtBpO
	 krAZyEFuXzTLV7JlJvSMVsb7ENcr1Ch79ESyGE3SnuGAb+HqmKGLXMqG8tdTOntziLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450353;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yBOkJFoOv72p5WJNq7HReUFOfjKcsJXVj8QBLmEHGgk=;
	b=TgD0ddTH7/YYHsDK+ackGnzFeU21Q+2pTzQyTnsxEaLBrkRucaSG4/nLkTWqTQA8oI95
	 GISPKiNLF8F1i1ybZxyjLlOE0ivjOuAp7XkzYxNFUkxu37Au4YEwPXRX/rDfDp59EIher
	 bX4XpG5ZEL7CVtXJr7rOOazxDbYSKQXCq+q/xBt0IrRF6Je728k+aOpOwpEGWG/u/KIzQ
	 HHt8+LQ5OEzdz1OEchiZm0Fg6bkFqeqeMfPm/tETD7tbVLFSAGT16wJ08qWCb/nf1r8gC
	 8tUflQ/GfZzXoYxVR4OQ0tRXJdmy3Z3qbvtRI3VELlkkisWUPR0rZMScW6f8UMtHtNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LK0pxDfP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ie7g6BAt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD55606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD55606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LK0pxDfP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ie7g6BAt
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pSXF2618652
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:32:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yBOkJFoOv72p5WJNq7HReUFOfjKcsJXVj8QBLmEHGgk=; b=LK0pxDfPITLs7D85
	I3zPIpbnxmwxX+ipyNr2hOkQFlbc+xLf+9wEU13W4+oHjfZ1QNreCgJs/nWXZ3Nn
	dWf4lIY1WpizTn2xOkvcgCY81Tc/HKIKLlihOqYCmI/LWYU9A1Sp9waByfo5LTtW
	jKaxCo++UZg/PIDDQOszGWhhyutFIUHAcWv3JcbzpfTA6Sdx9t5XPgz+F+G4Gti1
	ngdbfY/Kv+diP63W4ax8wBSH8Z4yZ46wFcCSnQgVO19WKsNFaWchtL0I5DQNmibS
	U0JZw0W5NAja729v6rvN2HYL1wtfhUgy+gaAq2s8txVoWugIRrE6BR/CSvlOUTg4
	OEvIvQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0vp4k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:32:32 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f4d184de76so47379185ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798450352; x=1799055152; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yBOkJFoOv72p5WJNq7HReUFOfjKcsJXVj8QBLmEHGgk=;
        b=Ie7g6BAt1PtcXGdQhlK87Wabv+BA57nBsaFY+bUKZeYJAOEz3N8qfhLDc4nKdUNA+m
         q4TwHdxT7XA2vYjk9s70koS8+eNt9saaf+XaOb1owfvbDzwkRCBkxNi74FmFz3ULHAsR
         7Y+B0HggpgNrSXMSvqtxhzUs3VdGvHTB08YddPLkf7hpvcMm7s0DEce5gVPhVQwGqGoR
         8QkGJGoTJig5Zmxb/ABC6qXi3RvpxzFWQti4GY2+qhjhwyWn+10WJImNlj/sDwzrW5Qv
         M85fmnK16u/s6iCxrLM27JzdsxZzfMw2az8NFUpXogKIDa3hqHtPo9Ym3gmAe0HIV2oM
         jlPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450352; x=1799055152;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBOkJFoOv72p5WJNq7HReUFOfjKcsJXVj8QBLmEHGgk=;
        b=WVWKxKNo7JfugaNdwSVNMYBES+mkO3I5+5PGqUrV355tK/L+2rEQ6FvkrlhTaXauDp
         HTcM9o/vkd0sGhAiH2Hw5zXcfN5nzOs9wl79F4TLmG7YlecTsAa5AmDbrCE+aKmOmqYH
         R/qMV0qyah/0pp4aqqVN8zY7Ibf57us+Cil6oHRGWjJDC2nM4dE7OVCRZH8y+7gMnHO7
         s2vhXvzm3MNT8Z87xdlcmoi/nvmkp4MZRBkYErZO5GO6YskH19swww2NcHWaAw9jL0NV
         0ESCOAOcC7Lfc8OBNugfE5tpWYk4on02ilZKslgIZHQJTJ9AU/5cgnmE6qWjwaw2ylc4
         /jYg==
X-Forwarded-Encrypted: i=1; AL+hErGNAP0AOwsDsc3LHMpni3tDeYJ2gM0wKikvDTqvkHC4Fk/gsGSMw5aZgBfUdrDP6sIQa6XmZXVP8ii/yCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3H6g3lVn8BC3eRVYMdXXW2DoqI0lOI6x0u1KGQtMaj/mp5KiD
	RvFkL3fZ2V7pVpMWcm34dmagKfrTTHLV8NolR6TLQBIcVTZgn0j0Qcnhhxb1G05uFGYJX/81j30
	MuBy57V2Sc2y48IP/Lt33+AxP/Vdfb/j+XyBaZkdWIYYBwD9Y9xmkHJZQefaWPM1YGeQ=
X-Gm-Gg: AZFdTZczFnayVMy+tm4qbBB/YizZcImjDs4B4jqNFkduPSJ5pLQTJqCrJKdwoBUA5Fn
	4CFBmTe+Q5/hRXLMjCd6MKzLPGIF63hoZvKxmKjDMbUgIP2i9u1QNcerqXWr1fK/bh9tuyk+ntS
	AMAMU/ulyR97lfEKVJtkKr47nto17zXcoyeo40CZy854UPdimoJWQ96yRLA3SZeWkKCYxDvOszj
	vqFQv7tGAcCicCYSpaHTVwiVL+ltBf/Kjp4UZBFP1uVcfYjr2V/zRD2eb921BxuRQjkVrIOb/eX
	z4KKKK/NXaQxiRrW2MiSb3jelL5z39fjXRDjZa1yXukuGKbfywZEXWFo0ohkGbPl0pYzZL7bBQo
	UStIyAiKw+j3UcDtdVpV+nKcsjCGCbyoU9JFwjGbV58/emPvkl/NlY9UkDo3Z7y/hi+mg5kBOEA
	cr20YAUOSR5GNxompAxhON
X-Received: by 2002:a17:903:98f:b0:2f7:2388:2d25 with SMTP id d9443c01a7336-2f7723a4f3amr159714525ad.48.1798450352072;
        Mon, 28 Dec 2026 01:32:32 -0800 (PST)
X-Received: by 2002:a17:903:98f:b0:2f7:2388:2d25 with SMTP id d9443c01a7336-2f7723a4f3amr159714335ad.48.1798450351600;
        Mon, 28 Dec 2026 01:32:31 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm107466695ad.32.2026.12.28.01.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:32:31 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:02:16 +0530
Subject: [PATCH v7 1/2] dt-bindings: i2c: Add Qualcomm I2C target
 controller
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
Message-Id: <20261228-i2c-qcom-slave-v7-1-3a8e5b5a06f7@oss.qualcomm.com>
References: <20261228-i2c-qcom-slave-v7-0-3a8e5b5a06f7@oss.qualcomm.com>
In-Reply-To: <20261228-i2c-qcom-slave-v7-0-3a8e5b5a06f7@oss.qualcomm.com>
To: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798450343; l=2789;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=8JHc4W7QmxPFGZrlsDwUbNUCeJLmW/xlb5TsVdnkxAQ=;
 b=0OiYwyM83GIirUH6jSz8tFbA1L1pY9ufipRw4fkYzvPkRkYkFmnXUhpaTnTtIjxaYs78DyD0s
 SL7bkohZcWpCWJ4uevDplK7XLdEk4/Mc8k9VAbuaZBGToz9lMBl/Dmw
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b322cb0 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=64-jBHeFNbSwsrqMnDgA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfX+74YqJc5dwWq
 IHh0aU4ngPGf+YHq/R10c93AF1fa/DDe0WGbLjdvG7v/yFtLN0TBQxl1LeA2ZG1qPdlGJhXIK/6
 qN2eFbbvlu4M5sIMHl83Ex+sHUoQ6wcdKsYsMcsJwV00aiGq0cGNknYhQLnFxP7oBsUONQSqfoj
 PmU431azFQrljALXlQ/H0ooJOMtkFVO6gi4LFS6mRyPEltERV6h1I4U1dZxxs2LNuGM8h9ZRcGs
 xG2spJKylDzOHvo2fTyg2lSeAnmaYQLaoQ+I6URARN0W56gpMZszKh7wXRL3qC8eSy3dBENQ/HX
 qt3+WDNYiXo7mSSaNy5ueG1bB0sEvCenlmaJtuF3P3WkAh12xXRsQLKObj7oKCPb/Yq61MZvVQW
 xpZPZZCOwjwCLB3Qmm6A3hHiBzQswxCDkRexDg/dP4NmkfMl3ItgPwQ5fopPIT8JYzftj3uy2sE
 YABOqsglGJ8hNYUmE5g==
X-Proofpoint-GUID: WjZ449gxAoL8Vzl6jU0Hi2OAtI1fV8k1
X-Proofpoint-ORIG-GUID: WjZ449gxAoL8Vzl6jU0Hi2OAtI1fV8k1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfXwJWEjTi5lpPW
 A7+j+w4wNnODxfjm2ET12iiD1RGBShTqERFYN7JspVwZsHKlG5Bwhzqft4wzMdU7M7/W2cnFC1r
 rHflBg81EI1skr80Psrb8ABIjIe7c30=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280036

QDU1000 and related Qualcomm SoCs include a dedicated I2C target
controller that operates exclusively in target mode. It is a distinct
IP from the Qualcomm I2C master controllers (GENI, QUP) with a
different register interface, so it requires its own binding.

Document the MMIO region, interrupt, XO and AHB clocks, interconnect
path, and optional pinctrl states for the controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 .../bindings/i2c/qcom,qdu1000-i2c-target.yaml      | 75 ++++++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml b/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml
new file mode 100644
index 000000000000..42a360d90543
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/qcom,qdu1000-i2c-target.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm I2C Target Controller
+
+maintainers:
+  - Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
+  - Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
+
+description:
+  Dedicated hardware IP found on Qualcomm SoCs that operates exclusively
+  as an I2C target (slave) device on the bus. Supports FIFO (PIO) mode
+  for data transfer.
+
+properties:
+  compatible:
+    enum:
+      - qcom,qdu1000-i2c-target
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: XO reference clock
+      - description: AHB bus clock
+
+  clock-names:
+    items:
+      - const: xo
+      - const: ahb
+
+  interrupts:
+    maxItems: 1
+
+  interconnects:
+    maxItems: 1
+
+  pinctrl-0: true
+  pinctrl-1: true
+
+  pinctrl-names:
+    minItems: 1
+    items:
+      - const: default
+      - const: sleep
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - interconnects
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/qcom,qdu1000-gcc.h>
+    #include <dt-bindings/interconnect/qcom,qdu1000-rpmh.h>
+
+    i2c@88ca000 {
+        compatible = "qcom,qdu1000-i2c-target";
+        reg = <0x88ca000 0x64>;
+        clocks = <&gcc GCC_SM_BUS_XO_CLK>, <&gcc GCC_SM_BUS_AHB_CLK>;
+        clock-names = "xo", "ahb";
+        interrupts = <GIC_SPI 77 IRQ_TYPE_LEVEL_HIGH>;
+        interconnects = <&gem_noc MASTER_APPSS_PROC 0 &system_noc SLAVE_SMBUS_CFG 0>;
+    };
+...

-- 
2.34.1

