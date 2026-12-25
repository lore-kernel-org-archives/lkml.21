Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216087;
	b=3n0dW5mfwsPM8FNbVu8YlseNqZlZo5H1YJOve/cNiNUSTsW1rKeCWM5DvHDfXNLd3syg
	 Xtz+PWu44xePHQ9JLzYLPnHnL9Q+l6Sq7X9i3RzpSNmtw+HvVX7Dr5ZA/+FsvtGh5kRva
	 8bI2zIjCuTOQySwFY4bqi2g1999aN0x74waL7FzBn8tFT0kvGdYu4ecXwadEs/FIuAqAY
	 +4rULccWA1X+cNz27pkdF1PkDeIXjkAYfHXtVs0Po67ZvzYItJYIzgZomSrNbXt/I8bh1
	 aqSi4PhDJhL4g1poy3yFd/MH+S3jQd+LennczCaMW6uZgFMGNe46ZOtc+mX3MqFUHhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NGRMC8W7HxFoNtwZtpY8K7SN3k+OsukLBiNbm7r65FA=;
	b=uBS3hzekP5EoQSJuXSG0QNpZUFDbgHRzdJEbPnqxV3boOB1fkplklxdHclePDD1t3khc
	 nuVS1+H/BQ9BQzkXg208y+veYqWNxISXLT4B4fpF8flX7s5yZWJhTy9xaWFvDfo6bB+f6
	 77xkf9jAHQebspDh/qZw59tP8OedR0/teawy6Nmc0XbbCCaSsZb/ZQbRvDHKqAx5a+F9k
	 8yI7oxHO/A9RWjf+q1sesUT82gXSu6XjzXSsfW9Xp4gL1MGlvMW2Tt6+EuxDbYDaPPtJH
	 /VYdcyHcB7nzYOxYgbzo4HkLJho0+AJoSx1IiNUIK0zznRmUPQPblSZQm9wdi+XL6Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVwrN5A8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xm0Fc1eb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC63606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC63606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVwrN5A8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xm0Fc1eb
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG13eO776545
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:28:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NGRMC8W7HxFoNtwZtpY8K7SN3k+OsukLBiNbm7r65FA=; b=cVwrN5A8KBdWfyY5
	9s+ZWytDdj66rs9ZAPNuUDACo6UekhPewmgZ23TDWcCCnJw5D5Qpg6t9y+zxNzUe
	JNIcBH9tovklQ6r7plrbcz0pmCq0NwtvksLS6IP5wNEBRomkbMVmRph/2LPT2uTj
	4Z05MX+ELlaLvSHYzq0O94XyR/qr8aJgZizXadADFX6XcntZdum/yaMiMGoLJ6Jp
	d3/KsG4dmT+VHf8d03DpMEKmGXQZylWHo8YberkP6A35vySMhfDzIErYCw17/Qlb
	VbwOi7OsgS1X6iaUwN7aNA78RS00HUpEZM2Ozfr6URSqVnrhDQSg7+640SSowyZS
	STsDXw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v94my-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:28:05 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a9cf1534eso3524358eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216085; x=1798820885; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGRMC8W7HxFoNtwZtpY8K7SN3k+OsukLBiNbm7r65FA=;
        b=Xm0Fc1ebTCURD1+oLdor6j3o72dJmy1nQrXa/taDVEFrNc6yWY1Ps8c27OUJUygqpl
         qGPduuNKOyTW4z2TlkxfCrgzz9GZ6WOh3b2CN6E62mfiNfjNnjj7hrMXul9Ot1u2iWax
         7apaSWbCbm1y7stjltU3v21sZWyCSvHsPrPg9NZX3lys0y1938TWM2as+xqDjXA9VpAx
         6p1WLAiatxfqAoYexw+lPl3SLYNH8PcBpsALbUfQTk7ppkTWOigOINndncvrlGFj+GMj
         F174U8geKUP6baCombJEjChBYVIn4mU+XlbkF0K91UJPE1yw4mgs4Ss5wqSOtUb6cuOd
         TJWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216085; x=1798820885;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NGRMC8W7HxFoNtwZtpY8K7SN3k+OsukLBiNbm7r65FA=;
        b=ia2HIQc+ChdM1czVTIi0CP+8lZGQCuX1viud79jTjW0Y5wmo2Rx3CJhydiauJTXIUY
         sgpPhevHZDjhAHlt5lGup5FAvmyPdDPyNAZS0zTSCSncrOeUDxfRItCewUzNwEFyKk1z
         YMtNM1eCpDsMYG0AOWmJ90DKZ6QYnFYaEA5QjrXQK4dvo0USQi7nDQuugr4r3xxLPYeb
         PDwyNqb0tVRyTNSGhJ12CShUaWC8Osw+SOo6rCSNYma46KKxCNrmqruWknGTlxKPB9+O
         j0gz7QJjkQSIPggBpV7hHd1aEdTQZIzo2rWOLrZVMFv/mo1Fr9rpt1Q8/Ga/QPnlm/oz
         +DyQ==
X-Forwarded-Encrypted: i=1; AL+hErHjiEuFM11FeEKXsXNTScdOCAELzBkuBfQIPbz0V3iKMqlQy1ceZevMKxy91q+IVp54trBrCMNKkeNnlQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdri6GsXOq/kLJUgNkJqHfXrT8plV9JyS8JC511xuN8JKnOvu4
	E7tEjEN7hNGCAs8mpybNGyQ/KUX7A44vTe7gxVOiQQBRGJWzr9fX2QWnoqgwzAqkMNL/6onuKDL
	Db+dcPdcv1KzmezOCso2NOX3YDiT3r01ikUgfonWnVxGJgRIc9FQAeqvNVBu0MDxF/LM=
X-Gm-Gg: AZFdTZc/N0La314Q/cYpT5oYCFXpbEyepTCpMHgj5oQlgJd6m3K+sbjDP7SJ59R6gLY
	QiheaeCsHHMuiTKT8ooMppVCwykIaSlaCJrK7V2s4vTgjkfEB/VhFsYLp5/Au3BntWWj+9OoI7S
	DuEUxgf5GITlY3jl7uYK3eOM3KoCs4E4i2m/8vmRbncRDbg2MUTRs6wNMkuaiQZb39vvDTJI6/z
	QKRRfncPolyo5BKfK9LDPcdkUagyIOrGDuwrp97tGnDVOx8P0/hHeGhPNcTnuBTT7S9889LBtiD
	MqYUOz73288hGNTGJL8jXQbuW1jUErgIfR+jzsfaE8T1A0NnXwg83ZW2frisqUDvHhx1Dy3vDmO
	8+D5HYtll041hkYvp88S3tkBlrYgnuZBY5N3p2gRK5TxMt9mblA3sXEopNniUF8aP7t3GCqlBLD
	Ka/r/0t7zyTcCS+mU=
X-Received: by 2002:a05:701b:4512:10b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1c9aff44dfdmr11150640c88.0.1798216084480;
        Fri, 25 Dec 2026 08:28:04 -0800 (PST)
X-Received: by 2002:a05:701b:4512:10b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1c9aff44dfdmr11150618c88.0.1798216083981;
        Fri, 25 Dec 2026 08:28:03 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:03 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:37 +0530
Subject: [PATCH v2 01/11] dt-bindings: soc: qcom: Add CESTA Resource
 Manager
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-1-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX/pSr/fJXEcUU
 Dx8DsOIjEGjJHXwBr17znfcykDJxffS2+9D9CCsK1r2ft2dIcyxiO734P+xCL18l0EcZC3WjEP8
 NvTM5b5iz63+Eqad8efk2XNDk/bWPcc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX+2b/p/Ej2CT8
 wgpIzku/ukIFuuA4OkcFUX3kCaodhMjknrG6utMoxDfnHiOB2t7tUgvsgTVuF1YM8tr6zEKL1q4
 zJdQT02gqeVv2bkGXztJmodNIpY3/cEz1Z9gFL4A/dWmKgkqKUrVXx55aDDx5liR95xWTaH1ivP
 Ebn4/F51qGJCWJz9jz9v8gIRxcpc6PrI/nBN5nktoJNyZ4niEXmKsWDxtv9fRC5lSe3UyuiBwEl
 2ujojbwR/HWjY2fQP+n6fFes9H+OOWWcCaD9IVt2Hh4+qoqXT5dV1XfUyDPW26AMT1zsoKCLJL6
 8QTjgGBpmUNC6qQJIm3AH0ipuxkcfDYXLYHiAy6pcVHwFyx162tmG2tuxUYkPx1rKYdNUFcd0kI
 V+QFxuQ8GaZxmacZn4Avav744KFCkM6S+hk4LlRWsWJFgl8kKi10EDfRSSpahn5VjTcFklJWXlB
 J6CGpGdt8DXOZcKwGKw==
X-Proofpoint-GUID: BYqJDn8kNo2fGlct640XYatCdDrDBZjR
X-Authority-Analysis: v=2.4 cv=AsV7T+9P c=1 sm=1 tr=0 ts=6b2e9995 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=OQe1dZl0u8M_dvOpcAwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: BYqJDn8kNo2fGlct640XYatCdDrDBZjR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

From: Maulik Shah <maulik.shah@oss.qualcomm.com>

Add support for the Qualcomm CESTA (Client State Aggregation) Resource
Manager, which accepts clock performance-level and interconnect bandwidth
requests for the display subsystem. Separate active, sleep and wake votes
allow hardware to apply resource settings as the subsystem changes power
state.

Describe the voter, CRMC lookup table and configuration register regions
in address order, along with six software voter completion interrupts.
Name the interrupts by hardware voter ID so the driver can look up
interrupts for its selected voters. Require a target-specific compatible
followed by qcom,crm.

Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 .../devicetree/bindings/soc/qcom/qcom,crm.yaml     | 97 ++++++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,crm.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,crm.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..cb4724a6f0c301031998d5859ca38d4149c239a0
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,crm.yaml
@@ -0,0 +1,97 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/qcom/qcom,crm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm CESTA Resource Manager
+
+maintainers:
+  - Maulik Shah <maulik.shah@oss.qualcomm.com>
+
+description: |
+  The display CESTA (Client State Aggregation) Resource Manager (CRM) accepts
+  clock performance-level and interconnect bandwidth requests for the display
+  subsystem. CESTA aggregates these requests and adjusts the
+  clocks, interconnect bandwidth and associated voltage requirements.
+
+  Software submits requests through memory-mapped Direct Resource Voters
+  (DRVs). Each voter stores separate requests for the active, sleep and wake
+  states, allowing hardware to apply the appropriate resource settings as
+  the subsystem changes power state. Each voter has a completion interrupt.
+
+  The CRM Clock (CRMC) register region contains lookup tables populated by
+  firmware. Each entry describes the root clock generator configuration,
+  PLL settings and voltage votes for a performance level in a Virtual Clock
+  Domain (VCD).
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - qcom,sm8750-disp-crm
+      - const: qcom,crm
+
+  reg:
+    items:
+      - description: Resource vote and interrupt registers
+      - description: CRMC clock frequency and voltage lookup tables
+      - description: Hardware version, configuration and enable registers
+
+  reg-names:
+    items:
+      - const: drv
+      - const: crmc
+      - const: cfg
+
+  interrupts:
+    items:
+      - description: Completion interrupt for software voter 0
+      - description: Completion interrupt for software voter 1
+      - description: Completion interrupt for software voter 2
+      - description: Completion interrupt for software voter 3
+      - description: Completion interrupt for software voter 4
+      - description: Completion interrupt for software voter 5
+
+  interrupt-names:
+    items:
+      - const: drv-0
+      - const: drv-1
+      - const: drv-2
+      - const: drv-3
+      - const: drv-4
+      - const: drv-5
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - interrupt-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    resource-manager@af21000 {
+        compatible = "qcom,sm8750-disp-crm", "qcom,crm";
+        reg = <0x0af21000 0x6000>,
+              <0x0af27800 0x2000>,
+              <0x0af29f00 0x100>;
+        reg-names = "drv", "crmc", "cfg";
+        interrupts = <GIC_SPI 703 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 708 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 714 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 68 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 96 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 249 IRQ_TYPE_EDGE_RISING>;
+        interrupt-names = "drv-0", "drv-1", "drv-2", "drv-3", "drv-4", "drv-5";
+        power-domains = <&rpmhpd RPMHPD_MMCX>;
+    };
+...

-- 
2.56.1

