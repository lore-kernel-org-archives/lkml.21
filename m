Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790012;
	b=rNodRhUKWNO2oK8MNCR/J1eSa0x3x7KqdwFs0XuYXfBtP9RNe91Tdre/s1bjn+uN+R8V
	 syPylmvS4W1LhL4jjxFUK9nlZbrSYkHiMaP7enon05AYvgXd1vISAyIekZ/xusVzAe39z
	 TbVG7hbaRJpWivUhHN9n7W5/GCXJ3FOBnYlpAI2+z1TDiBEBQCzzyRj1lTkNKEPKpewq2
	 jfyHV/mfc5om8yhi1HerHrujnfQ8N4wUGX489M9SihYSpgZVwpX4PfmIQSS4IJ6uiSKeF
	 Y5p0M5JjGXcSWDhHBFcs8mnzA+3Sujq/KSCDGHP8a8IAx3B5gIr8wx3Kfyp6DnQstiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nQSS7CGKFxGMiWBfiUGud/EOE4xetUN7RoU1YX1+fhM=;
	b=vOJfwIXtYFjtMFh/MNKGPc9ErAFWJ07c0/ES27S0qxdf1PkswLknptNx3y72cirKUlOC
	 4Kl6x09rOJmIl3+w8LBYInoeddHfVS5LhGjfEmAnUEyem19WBtvkU5yTOCM/8quBFeH6w
	 8Ecm6xXtihUC0q6alXGrhU+OcLyLH4CVAZBNdN6Y1asQcg13/AJFXpyWcpsJEBnECEcZI
	 bCJjxa73Cb8oY7KFG4GLca9nyv1VR5OALiI9b5BTHU7swcCwZlCiQ04gK1oDWKfKgZ9M5
	 R3OfZU0N7ujclmSD4xUWX9nO4UEczZmnD77/gQeUeS8OuCWB8LUCGPWGWU7wOTsF50w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T75cAkK/";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7814E606A69B
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7814E606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T75cAkK/
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso34955675e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790011; x=1798394811; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nQSS7CGKFxGMiWBfiUGud/EOE4xetUN7RoU1YX1+fhM=;
        b=T75cAkK/bIV1Xq+KgMcekPbeeyu/GrvvXWp0pXZ2hlvuY1d84yCBcWk8Dsqa8qlFA3
         43GUMSwXqqms7Pr7vJB+AC224xZFRkozdNBEOZ8UrMr88vZsKM63YhkOonID9EWu7QPx
         IIu0ZzcRkrkCzo07unQCUUFTg5X3CcMBjQGANsEzqa664xnElU+ZlFLaUI7wOKoEfIJh
         igMlmYqvgRKvi+POrK0cnH3fvplFucs1L3yXIhnDBGb7v+MKFz0ZoeVQ6Nm3QR6R0QVY
         GSLJ5szfavu+YdnW41uZ/d4gQxJPGT2QieE3hrYlq6NtR5irXrT2XdAs/pVZob/PmC0S
         m+9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790011; x=1798394811;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nQSS7CGKFxGMiWBfiUGud/EOE4xetUN7RoU1YX1+fhM=;
        b=wB9vdHpYXiTruMJtmMW81rZyxl1qC7gL+y5eFtNyx4AtOAIj6Xb4JN6wVAlVTNZOZP
         Toa604bnfbPlRg5Ul4PXRYcssiWdQ5sJltEuWQ6/bV5qA0NzYNuSL1kq+gli0p2PBejH
         xfgXoB9/A3GxmuV2u4H1xiwnZ0Nj6a9i3EemFqQ19IXDQiJbcgHESeAn6hhTANlo2rBx
         FijRI7ljGY+3jfGf/xXMOed8sUksj1pzHSKpmzkbNZc0KUx1d2F4Lu1bvtnW6HRblRoQ
         WQPoSeMHXPDc0Kfv0oGfW+/cLDaLx+fXeDPWuw+tXgJuYeBL5kakGoafSMk/t2yLWCaB
         gkRw==
X-Forwarded-Encrypted: i=1; AL+hErHkJFFx4pOVL6MVh79m2/owjNFOXB86qUl3IgifcoBJaQ91QnmuDNHGqNzpV5cikSfCJMC/4ZkdmvEHqeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2YgWwfn48aawkubCCd+HJBNIKKGoHujzNBXKHw7W0OQY3yXKe
	vhZb9XQMtStFVnJzYSMDAExaHLsQR5tqZz8OtVV/CSyBRZJzrP3s33fG
X-Gm-Gg: AZFdTZehyJ6m4/t/3MzMgXJJfvWdpNmldGA7lC9PDaawnCnXtRGnxUDxCNGb0jPkXGv
	xZdl8xQzkeWs/xg8m3NsyLqbz9oiKjtrtJv7ihXTQnA5fkuemvfeP7gPYjBeFi22QzufiB/DRPw
	DTwkiIsrYiSkILWNe4YLXTx5UUR01P3JfRQWPYL2j9FDeVPmZY/KbM4jbUtGKt4jnPCVHgUAkjk
	GbNCZE4x2DNCctFQOwbnvujKF+npzrSznDPhjYguF+I4X5TuF7BzSIAaQcPuHfk6hVo6zTS+iJa
	wR437osBUm7TNQuiGGyFlKeU+Z9lmtWzp7XWI+pirYJYdnv7dL6TP/6tY938IeRBcnoQkYdZsXp
	5YGcH36SG1+5I+R0M0KcR9M/bzDxTZpkVyFPGhCdxgjKqZ0X5cesN0jQveYiPMqfVi9w43byrAo
	Mp0J0cST+WxEqGpbIYsjme/KjQe6uyrHe5fZxsvPiG7nNK+16jwgtQtweQkx/YhXzvqKIzJv8JZ
	kzBC/HOXcfXi30BytPigNkOcYC3Nzvm9BjVaGieGd7gaHFjBYJ4TlAD4mQ/POr1S0/38AJdJF23
	Qd266Ak1L+4KVQ/G++/Cr8YXEHacEytoElZO40533nIA48t/rx/Wcod5sTZvgpY6Ml6G1AEPPsd
	kQkhI00/76yw=
X-Received: by 2002:a05:600c:a48:b0:4bc:316f:8cac with SMTP id 5b1f17b1804b1-4bdb256b635mr87140885e9.5.1797790010777;
        Sun, 20 Dec 2026 10:06:50 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:49 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:42 +0000
Subject: [PATCH v3 8/9] arm64: dts: renesas: Add initial SoC DTSI for the
 RZ/T2N SoC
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
Message-Id: <20261220-t2n_bringup-v3-8-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=4154;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=smUQP283k8QdPhrifK3LJm5GriqfeUluud7UHR7EHEI=;
 b=kp22oeTfuSV4/yRj82U2V2Rh+0KRye2uu/QarHiutmlPVcSqXaMPZ0PB1R4oI70jJVy1LgJeQ
 o4fQRlzR18zAM4dpKUSenntvKzgAAP2P8DFniII2QwJpOsrLz/Qcj1O
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the initial SoC DTSI for the Renesas RZ/T2N ("R9A07G076") SoC, below
is the list of blocks added:
  - EXTAL clk
  - SCIEXT clk
  - TCK clk
  - 2x CA55
  - RSCI
  - CPG
  - GIC
  - ARMv8 Timer

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- Sorted sciext_clk.
v2
- Added tck clk in cpg device node
- Added *_clk suffix for external clk labels.
- Updated serial device node with fallback compatible.
---
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi | 124 +++++++++++++++++++++++++++++
 1 file changed, 124 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
new file mode 100644
index 000000000000..09044cd5f480
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Device Tree Source for the RZ/T2N SoC
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#include <dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h>
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	compatible = "renesas,r9a07g076";
+	#address-cells = <2>;
+	#size-cells = <2>;
+	interrupt-parent = <&gic>;
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu0: cpu@0 {
+			compatible = "arm,cortex-a55";
+			reg = <0>;
+			device_type = "cpu";
+			next-level-cache = <&L3_CA55>;
+			enable-method = "psci";
+			clocks = <&cpg CPG_CORE R9A07G076_CLK_CA55C0>;
+		};
+
+		cpu1: cpu@100 {
+			compatible = "arm,cortex-a55";
+			reg = <0x100>;
+			device_type = "cpu";
+			next-level-cache = <&L3_CA55>;
+			enable-method = "psci";
+			clocks = <&cpg CPG_CORE R9A07G076_CLK_CA55C1>;
+		};
+
+		L3_CA55: cache-controller-0 {
+			compatible = "cache";
+			cache-unified;
+			cache-size = <0x40000>;
+			cache-level = <3>;
+		};
+	};
+
+	extal_clk: extal {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/* This value must be overridden by the board */
+		clock-frequency = <0>;
+	};
+
+	psci {
+		compatible = "arm,psci-1.0", "arm,psci-0.2";
+		method = "smc";
+	};
+
+	sciext_clk: sciextclk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/* This value must be overridden by the board */
+		clock-frequency = <0>;
+	};
+
+	soc: soc {
+		compatible = "simple-bus";
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		sci1: serial@80005400 {
+			compatible = "renesas,r9a07g076-rsci", "renesas,r9a09g077-rsci";
+			reg = <0 0x80005400 0 0x400>;
+			interrupts = <GIC_SPI 469 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 470 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 471 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 472 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "eri", "rxi", "txi", "tei";
+			clocks = <&cpg CPG_MOD 9>, <&cpg CPG_CORE R9A07G076_CLK_PCLKM>;
+			clock-names = "operation", "bus";
+			power-domains = <&cpg>;
+			status = "disabled";
+		};
+
+		cpg: clock-controller@80280000 {
+			compatible = "renesas,r9a07g076-cpg-mssr";
+			reg = <0 0x80280000 0 0x20000>,
+			      <0 0x81280000 0 0x20000>;
+			clocks = <&extal_clk>, <&sciext_clk>, <&tck_clk>;
+			clock-names = "extal", "sciextclk", "tck";
+			#clock-cells = <2>;
+			#reset-cells = <1>;
+			#power-domain-cells = <0>;
+		};
+
+		gic: interrupt-controller@83000000 {
+			compatible = "arm,gic-v3";
+			reg = <0x0 0x83000000 0 0x40000>,
+			      <0x0 0x83040000 0 0x160000>;
+			#interrupt-cells = <3>;
+			#address-cells = <0>;
+			interrupt-controller;
+			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_LOW>;
+		};
+	};
+
+	tck_clk: tck {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/* This value must be overridden by the board */
+		clock-frequency = <0>;
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 14 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 12 IRQ_TYPE_LEVEL_LOW>;
+		interrupt-names = "sec-phys", "phys", "virt", "hyp-phys", "hyp-virt";
+	};
+};

-- 
2.43.0

