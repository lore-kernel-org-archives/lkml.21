Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981940;
	b=mElHYo6jOZZIma/BIvaYShG68fvy5Gk1OcJhmWkFabs8x4nKgwrSakxMDCHHItIacM00
	 T3WV20dsK1XPlwAZkY7Ds5zyLuEqjjtN/OQuTXxPORWX+Y/K0OB8xzmL8l+1IY5oJco6Y
	 E90iUcZYity5lloFiHVIlENYZ9mlDwbR5LRE70/2v1LEthEexhEU7BEASazaPLYRaN1JK
	 StGYV6r9B2INiM/bZEpMeKP3nxo8uJ6wrbEA03ie93g6fknkXzsptenMqmVTYraCyEghv
	 hJ3JJEf0WT8/soeKkjkIudxcEf4XwFwGBbCx/BLU/gogr6HwTFZDECMqo5+8PMhRh0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981940;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=T+lM4tNsLJeM2FvoXJztTtHVlML1FsHF1dw/NnNTpFo=;
	b=bREiU3sm6xzDIneQc8M9lTFjAUdBYaZniqxKhl0ZPDjuIrgQLPfehtp1T/UvlykcNsiR
	 PYHc/qC+oUsAlMOF40NacIpZ6CAm6BO81D5RTLpmmfL4NofG+nlOQ23Bd+ytAXao0RRDK
	 qjJmLOcSxP0MQk2+gCanoq+rpnI6oCXE2yfuYvrdUbuuwSkIy8D0A+Z5pX+jd9qEtWrIT
	 y1TkSrGqw9c1Dx+NAXKSMewfwm3ZTfUjYOmH+93FCQfEzqD3bq7tjNnIdy2j0CyftzTiV
	 SjSrEshXGYYI6mlPT7msoH42WPDpr2wwnjFFMOy7zIlucUKcMEyFYJvnNbENXOwmOpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nJHZYBLi;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D2C606A331;
	Fri, 11 Dec 2026 09:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D2C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nJHZYBLi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id F198FC0A240;
	Fri, 11 Dec 2026 09:39:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 13D3660223;
	Fri, 11 Dec 2026 09:38:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A2DDA11ED0D62;
	Fri, 11 Dec 2026 10:38:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796981936; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=T+lM4tNsLJeM2FvoXJztTtHVlML1FsHF1dw/NnNTpFo=;
	b=nJHZYBLiRktJ8trF5pDNbMnXNERFCyO6C+047Q3va6kBZoyDc6JD03ViofbG59IjZ+8tCJ
	wsFB+YtxeBiuYiqZ2yoL1teoU9duSQ8ad7cpzCmvjt0g4/MGBFBSneTqTWMvN0MroV3vFB
	26tENz7qW40xaIL8XLbeeq9E+kEUyS5CakpZMNqkBlPqop+fqspXnUvQhr9PM9XgLWlXjm
	1eJqibqtnwObqT1IdtK0TZIt7wTwmOr+yYMz399FHGQbHP43Awv74Nyn9bUOeBrHyUWf9B
	g1Xp+/E6rsYrM2Aw1h7QvYtgf+YXzQiEQt76LHBET0hfRibn4+7+yo+/1NRgHA==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Fri, 11 Dec 2026 10:38:38 +0100
Subject: [PATCH v10 1/3] dt-bindings: edac: cdns,ddr-edac: add Cadence DDR
 EDAC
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
Message-Id: <20261211-paul-v7-3-rc1-edac-v10-1-675d2252772a@bootlin.com>
References: <20261211-paul-v7-3-rc1-edac-v10-0-675d2252772a@bootlin.com>
In-Reply-To: <20261211-paul-v7-3-rc1-edac-v10-0-675d2252772a@bootlin.com>
To: Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-edac@vger.kernel.org, devicetree@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Herve Codina <herve.codina@bootlin.com>, 
 "Paul Louvel (Schneider Electric)" <paul.louvel@bootlin.com>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796981931; l=2885;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=TF4I7LtyYqhS9yFMz+leQYO6XIQFAZucDbe9OYToeKo=;
 b=1pkjOVZClRvBk+3W/LvdwxvCLt1bLUnhGegqolQFeSOEkRMdnOiAm5OW1uvTqEe8pFjdCrw98
 dWtM6tFHbicALd8AKdTIA1wPUlEFsdEMmQ2kQw4dh5x4LRYu3rnkXvW
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

Add the Cadence EDAC dt binding.
The memory controller optionally supports ECC SECDED with DDR2/DDR3
memory.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>
---
 .../devicetree/bindings/edac/cdns,ddr-edac.yaml    | 61 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 +++
 2 files changed, 67 insertions(+)

diff --git a/Documentation/devicetree/bindings/edac/cdns,ddr-edac.yaml b/Documentation/devicetree/bindings/edac/cdns,ddr-edac.yaml
new file mode 100644
index 000000000000..9414cb9c59b9
--- /dev/null
+++ b/Documentation/devicetree/bindings/edac/cdns,ddr-edac.yaml
@@ -0,0 +1,61 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/edac/cdns,ddr-edac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cadence DDR EDAC
+
+maintainers:
+  - Paul Louvel <paul.louvel@bootlin.com>
+
+description:
+  The Cadence DDR supports DDR2 and DDR3 memory with or without ECC.
+  The bootloader must configure ECC mode in the memory controller.
+
+  The memory controller supports SECDED (single bit error correction, double bit
+  error detection). ECC scrubbing has to be done via software.
+
+properties:
+  compatible:
+    items:
+      - const: renesas,r9a06g032-ddr-edac # RZ/N1D
+      - const: cdns,ddr-edac
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: DDR controller clock
+      - description: APB internal bus clock
+
+  clock-names:
+    items:
+      - const: ddrc
+      - const: pclk
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/r9a06g032-sysctrl.h>
+
+    memory-controller@4000d000 {
+      compatible = "renesas,r9a06g032-ddr-edac", "cdns,ddr-edac";
+      reg = <0x4000d000 0x1000>;
+      interrupts = <GIC_SPI 76 IRQ_TYPE_LEVEL_HIGH>;
+      clocks = <&sysctrl R9A06G032_CLK_DDRC>, <&sysctrl R9A06G032_HCLK_DDRC>;
+      clock-names = "ddrc", "pclk";
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a13f523431ce..5070e3e02bf2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5998,6 +5998,12 @@ L:	linux-mm@kvack.org
 S:	Maintained
 F:	tools/testing/selftests/cachestat/test_cachestat.c
 
+CADENCE DDR EDAC DRIVER
+M:	Paul Louvel <paul.louvel@bootlin.com>
+L:	linux-edac@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/edac/cdns,ddr-edac.yaml
+
 CADENCE MIPI-CSI2 BRIDGES
 M:	Maxime Ripard <mripard@kernel.org>
 L:	linux-media@vger.kernel.org

-- 
2.56.1

