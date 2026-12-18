Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624503;
	b=1kMQsMZyfndrQikaxfbzWGAQxuDXpBCFStUVbcG8EQ+PQ9XFTBmQ3UqmzN0jrFO+uCHV
	 LKrKQZaifzI9fi1z8eacbLNzXlH4eXS5WL3nLbjy5cAYdXTeC164+nuPsTrnffcppWdyY
	 4aU9jt6BUoQOMsmpitbpHa/wsiyKGDKorHo87MyuYBdWr/zywO6Jm2FhJmqV3h6bXrMb0
	 fFerZ6kf+rO8oibFPflbumATn0U3rJhg1V5J+fNF7xd0Yu2iNpp7G241jL7npMffQcrkm
	 FstwW8SHQb1Rgl/EEfAZB7zRrin9hKGw34Y0T5s/avmvfUM6La+OqKK7fGQzwyry4Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=S2biN1+fMnAA2YC30XD068df4tQrPELKwTh2kI6QXI4=;
	b=kC1HzSmhdBh0WKn1gI/UN8IY34dRrQiQyJcIRPS7hilJu4sSuy64qnwYqHOBJ3G04dx/
	 zrtjWBR4SYuku+bETa4arxJy8PgfJFoMbq1+ZZmDqulMJqxVZH3W9tR+5JTHKn5Fjc+Dm
	 D/w2RFQ1y2FTZ2MB/7/6Fzbx+J4Zoro5vtA7YjNJhc86aFbo7F53o/O9OvtYwDWheJp9n
	 Fjo79Gu0u2yRsDSRnaxJ06mchhCp0/xJO2B0hX3uPJrfXfmFyx9BiXZsPbkv89Xel8JgR
	 qcHW3dGFexKCScYMFdKUwNTVSpfNPY621dzmj5Q8L/vrG5lc38OhySzoRV4vM2ignhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bsjS6X/C";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D0F60A2611
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D0F60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsjS6X/C
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso1230445f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624501; x=1798229301; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2biN1+fMnAA2YC30XD068df4tQrPELKwTh2kI6QXI4=;
        b=bsjS6X/CB7qX/TX5SefzfB83Mu2KNCDigdhkHnUKXEKK+31wJFMY3dVLlqrDnS3OAv
         xyIw7M1EXhOLf6XU6lPe06eSpfhD8X2DpZ+w48Kp6Xr6HYoDX81HEFfFRBzOnG7bannB
         8nl/ofwwl8jyRtpVz6EP6uGenevK5RmJgjZdZLXz8rl2ku2MnruqZhXE/oaMJmr66Djh
         dOl1ZPo1oJISXs3XhBOqF6suyXAd7WXJSsggOidG9iY2WxLOngXAotZQ5aEGpjjFXj1u
         Fl9lOAigoYHNOnEeOOfx3pqXoNOvZzd/8QbkqRIGTQnvsAxCHbjaPt35JLTjJGZDc2pD
         O4aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624501; x=1798229301;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2biN1+fMnAA2YC30XD068df4tQrPELKwTh2kI6QXI4=;
        b=DlgzwQ/Kbur+1OtdGSMPmy5mFJzUITZkbl8B0VojsNXtA2NLlXo+ba5FNiCtwnjnXF
         KdNN8y29keKT0CUWgUtTA67hrtJNd0+Aefp3/7mXrTnhpLNy7WPnNuShGiv/ohkoTJgc
         PzzBQoSUlZA4HtrZk9GlykdQaCWX/wcxH/rtCpB2GPL6akaFgA8jMFhqIYqIgDCdz3QX
         zKoWVXN39dWiszYkuebYON9Z876vrh7h8ZK+JAqiGRdHaa/Jh+1FN77GE/uqEs8WKqF8
         B3V70SpqwXs95K1QfMLGigXHrUscxTARPj77OnR1/H+cnfaTsDID/uM7bzFfB6MuDvDS
         ULmg==
X-Forwarded-Encrypted: i=1; AL+hErHB4Zetvo46y5OWU887Pu+AcS5vvbvuqwaVSKkp37q+GnjVfNRrAKSOiAF9w2eSYiiMNt/HxBuj255blWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1xx4nxIsCWtqy5oRs9FBjvcOkagYoDNUoHU9JYzgEGcBDt6/s
	EEwjFT9qURWuj2Il5zwELq9N6LSPW9zOIRJkMOYHwSlELugxpgxBnFyI
X-Gm-Gg: AZFdTZe5ZdGYEAWUzL047IxQKRKnD4Ny3J8uBJBoisVLu/+jV1Zw7TiW+VHaB2F0u4I
	XWxtFnGU12FCIA18E48WcpDMSc0HmqsbAeqoFNq3e/XQ2JjLjLwZVdFd2h2CPl5nPFIb7HTPtbi
	84TYtHMnNj/+D8vd+dH2P75giA3Mh2KkvpJk1FZvWKlQoQrF7nDx64rRWEGY59F0U23msDz5hf2
	LWudcUF6BLvvhztlD/V8HeFxeVSt/bgascymuXNefQnTe3+WWczLhuayWVRb4baqRkFw5vR9kOX
	tDLFlltLAn2QbXsAG6jFjZG2bhrx58H6dNCPpIuCfB4EvVx3/yQGt0fy77tQRB6ZKQsY0DFdBvd
	HhqqUpH9WXqtfofWetRarcFg6LkWr3i+hyIhP2+ts4aIjUxz6/bIY38F3/eVzIdJ7QU4qWsEsPl
	7l60C/rIS6atSd+vDtTW6T5az2HiX2MnQzBpyDKCO6blgamuYJKLADeTGcRKKW+AXQ5qfG2g02x
	kYq3imigXn0I21vpFq1kVwCCCIbpbjpE1pl7ahjiOy4zHJhyilSdS+czZ4EDiEH+jASSrFNbONO
	h8yRcfj4dO7V8Wt6dN0MDTKeXzml7nQki6kgdxcGCY643Dh/Bq4e1hMZsx48gSvtxFkOAVnsFB3
	VsziG6BEGI8M=
X-Received: by 2002:a05:6000:29d3:b0:4e8:cea6:2451 with SMTP id ffacd0b85a97d-4ec1c92bd6fmr8913000f8f.18.1797624500890;
        Fri, 18 Dec 2026 12:08:20 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:20 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:17 +0000
Subject: [PATCH v2 8/9] arm64: dts: renesas: Add initial SoC DTSI for the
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
Message-Id: <20261218-t2n_bringup-v2-8-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=4124;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=rKd9Mhv8jV7Xijt/FVH9NZyqJuMSbSe70GBhJBkz1Ww=;
 b=HJFS5e0RngoN7qPEkzmR+MtWBP5pUqHvU/1S5QAfgkYryMv4VIHQEUNldVewiXozNk+14Nkdj
 52hwz+KA/QgATHSY5CZJTXipbe/lHFMgXsHPpo7VK1a+qnxlmVBG3g+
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
- Added tck clk in cpg device node
- Added *_clk suffix for external clk labels.
- Updated serial device node with fallback compatible.
---
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi | 124 +++++++++++++++++++++++++++++
 1 file changed, 124 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
new file mode 100644
index 000000000000..5d09526e1ac4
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
+	sciext_clk: sciextclk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/* This value must be overridden by the board */
+		clock-frequency = <0>;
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

