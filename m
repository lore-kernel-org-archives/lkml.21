Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950176;
	b=DbYcW8JHAV3Pn4G92HIW+w+yCEJ7kTx5xqWWpTYxy0CuSaVw4cTtKBkqidke7jgCnjTB
	 8XaOkrsoE7cB9k8T8dyJvTmkp1JWw/aEOLhI9Wg/1sIPZNjnUb+jqtCC4dLzyReYDU+Ja
	 /LmWSVTx/3CVdUI02ss8epBASJV6bZbJP1K7N6HOVbxCW7Vb7NdspUvb2CY7XWyf68zyx
	 kFYsTQK0vp6emKXVYConJbe1SVjTXDn4m0JEp1xYDprZ4uTbGLog2dui1sSaqYZfV4bh+
	 tfZcVmcgSOhlE7DZoC8IrL1q+LGxgUtHXo7NON+e4Xv/wbgBuBisDDrXzC0c+fJxlFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=G2dnP1mtTrM6j3xYZUXg4q5Zd80tikxljPhuxN9bQEg=;
	b=Ycl15nNgOZzW620UJ+HF0CIJd8eRT49ULFJx1tvhcOMV+PHzn81dXSK/o20W5H0JaIMZ
	 dqKQePP+lKeLGuPuaKm7EEZAbBP1ORydwgcBNeIE1tVBgvq98jbgOu9/mbjte9H1U39I3
	 buZyDWcJgwvO2wS7JBZjnIzIfYHtuBzxd6GeI5/shswF3id4t3vEBwOTrpWLvO+y7PjED
	 9whmFNZzLDF5dXKmljN4v5X4XMYtqd5L6AqGf8VKq+JqNaRrwDitJK7SLrTHSRHBl/KtZ
	 z9cTFhz0OQzcGE7g39UIQP9PLJwEwGMJ9A33yoe++fQAmfDN81V7sUAuqpREIOwPmhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQGJ+IKf;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D21606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D21606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQGJ+IKf
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490d59c3edaso6418084f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950174; x=1796554974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G2dnP1mtTrM6j3xYZUXg4q5Zd80tikxljPhuxN9bQEg=;
        b=TQGJ+IKfBLdG5det6f61PEKgYsXtx8FvAWGSHltwa9dkeY7/E2oL35dJCH4yLr7F/N
         nNeK2bQjdRV4o41Dw3PF+J1zuASvCrZxZfiZ41Hd5fv+K78ywGBjiU8h9DTIpMljinMZ
         V3+gUnRge+Unfmzh/G2r9mt4/aPzQydKhrCQisikVJ9C8OsKQsPdtIP5XjHvXfzddNyJ
         Dlt6r6T5q+EpdbsigJOdYHbTmLXsd74BAO7R7t0c466GTDxyvmtaH/Ehm0rxdfSWk+0a
         mkmaUeZDFV9MJP24EbrwGMog9U5VkPWgOoli4N7e4fIhStJIdcrNRToRUiiGjb8ZAZKF
         UJwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950174; x=1796554974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G2dnP1mtTrM6j3xYZUXg4q5Zd80tikxljPhuxN9bQEg=;
        b=oG0lm7HWrHAkJNr07L7sasP3lJZdXnf+USjPI/pcUMrI2ecKUcGuta1QmzZLH0JheY
         YHZeOsoLn+WYP/o1Lfax5eNLSgH/AKeYqWgsKX1RxbC6xHx7k0zhVRgrU2PfKRn7JDBs
         41bb8LFpLd5rGTVkMWWxnCWd+S8877W65BqEy8eOAl2hGgX4eRoTrSWgI+mkACaEYL00
         KAqoTgGF5aNboRowMK91wc+3U1WTOrtZF1bM1U7fKiQddAuThnqgppRUD8OLKsrt1cjq
         xR47RNGP8rF75ZZAOF6LU4Y2S4m1QrzU5Cp2rnJrkR0KCj4j0UCUSamQyzV4OO8CfqJG
         2Y9w==
X-Forwarded-Encrypted: i=1; AL+hErFUBm8jlWgtVGmMUsqxv49NkGpSvxv7xULtXZHZ5F+cHg09GErgDDy/hcdZF/XAn55qEjAfJGQ18quvymo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/j+gcMKYbDgDeytpxS9m7cZxOD1FFGL/bywioA428kTO4j63CW
	iH3dev6uIgRqD63fy1ZdBU2gYpbBB8IMKTHBCOJpnZnxjR6C6PIbZqEc
X-Gm-Gg: AZFdTZcKRpt2nDdmf7UOLw6Ht+C9iaq+E1soFKc/HrAcpCo8A7JoIyS54FiJsSY1sHy
	WVriowfEeYJ43arnKtZ1o08RsuSLM9vOKlXikhjq1SZX9y3z0jw4751czkTZUU8cAQdnX90j3Pq
	Yswt5NacI+ng5epbKXSxV+XhD4mnPhLM7xDZ0TtLmY1vcEBS3MPn+31HxAOQokF9zLrzS6iq6z7
	GHmtm8ew51+GUPsDtsOSO0zQDvoqkvxTt+8HdSuaLqGzupc+sYLC30vjPwfo8rkBbYiS8XSAHLr
	ftAuk5g9NoQYm6B8iCaYLJdPUqXh1ZULdaIpZ+yRjhUUl6O/y7hN5bMGOKtgotDQiwJueHqnSuC
	tzwyr0Cu/GmkPyMjxwUbXBrYgyUX2MbF0V73T83sYQTykHUqfrylNcwoW+tpSFuBSEck2D1H5H5
	/PS/LSSqcw/zqaZ2rIaaUV4gP6Z76ugJZ7ZMZCGV+K8E1oztSARsmz5bXO9v8HDMDdOqbPFD6ml
	j6x/ys3adHYi5V2lCmmqVLo4P/mCF8CpD4mySyhdZuh4vhL/SonfGBj9rMUbNo6L4YcAqvKwK/j
	CDlqGNbNOitwJALahiwIHyGD6zIIR9sHXc+uBQW/6VzoQUU8flFVO6kbTgzmBjcrzOR4nI+Ka9W
	v6+HT7dZY9Q==
X-Received: by 2002:a05:6000:2383:b0:492:aff5:da4d with SMTP id ffacd0b85a97d-4aa545e244fmr81352504f8f.7.1795950174060;
        Sun, 29 Nov 2026 03:02:54 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:47c2:6136:55cf:a49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm55888433f8f.56.2026.11.29.03.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:02:53 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 29 Nov 2026 11:02:51 +0000
Subject: [PATCH v10 1/4] arm64: dts: renesas: r9a08g046: Enable TSU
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
Message-Id: <20261129-usb_rzg3l-v10-1-35311c80e9b2@bp.renesas.com>
References: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
In-Reply-To: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795950172; l=3889;
 i=biju.das.jz@bp.renesas.com; s=20261020; h=from:subject:message-id;
 bh=9cKpsZxTPu0mhKtlsxs89EaB/H5jXamA8+oYAdMYvuo=;
 b=kBFawQ9AiHPy4HxX4ELmQhMFlsM5wDBJ8/kSWbbWS8sNb2GRlyjT+9slDv/sO86HKvOPSVWF1
 2K++p9ooI+aAb9o/VUGDW/w7CVnOlXms85X3HZ7sCdGpcyVUusvLHPB
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=yzD2T1OLS3lEYflbk64xhLlxhk75lZ+NoOtkTOqrlVw=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add #cooling-cells to the CPU nodes, and describe the ADC1 (used
exclusively by the TSU) and TSU nodes along with a CPU thermal zone
using passive and critical trip points, with CPU frequency cooling
maps for thermal mitigation.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v9->10:
- This patch has dependency on [2].
- Updated the IIO channel to map to the hardware channel
  specified in the TSU node.
[2] https://lore.kernel.org/all/20261126134826.46044-1-biju.das.au@gmail.com/
v8->v9:
 * No change.
v8:
moved from [1]
[1] https://lore.kernel.org/all/20260925061617.127349-8-biju.das.jz@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 66 ++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index b710f47d3f03..953f9d0b0637 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -186,6 +186,7 @@ cpu0: cpu@0 {
 			next-level-cache = <&L3_CA55>;
 			enable-method = "psci";
 			clocks = <&cpg CPG_CORE R9A08G046_CLK_IC0>;
+			#cooling-cells = <2>;
 			operating-points-v2 = <&cluster0_opp>;
 		};
 
@@ -196,6 +197,7 @@ cpu1: cpu@100 {
 			next-level-cache = <&L3_CA55>;
 			enable-method = "psci";
 			clocks = <&cpg CPG_CORE R9A08G046_CLK_IC1>;
+			#cooling-cells = <2>;
 			operating-points-v2 = <&cluster0_opp>;
 		};
 
@@ -206,6 +208,7 @@ cpu2: cpu@200 {
 			next-level-cache = <&L3_CA55>;
 			enable-method = "psci";
 			clocks = <&cpg CPG_CORE R9A08G046_CLK_IC2>;
+			#cooling-cells = <2>;
 			operating-points-v2 = <&cluster0_opp>;
 		};
 
@@ -216,6 +219,7 @@ cpu3: cpu@300 {
 			next-level-cache = <&L3_CA55>;
 			enable-method = "psci";
 			clocks = <&cpg CPG_CORE R9A08G046_CLK_IC3>;
+			#cooling-cells = <2>;
 			operating-points-v2 = <&cluster0_opp>;
 		};
 
@@ -381,6 +385,37 @@ scif5: serial@1004e000 {
 			status = "disabled";
 		};
 
+		adc1: adc@108c0000 {
+			compatible = "renesas,r9a08g046-adc1";
+			reg = <0 0x108c0000 0 0x10000>;
+			interrupts = <GIC_SPI 378 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&cpg CPG_MOD R9A08G046_ADC1_ADCLK>,
+				 <&cpg CPG_MOD R9A08G046_ADC1_PCLK>;
+			clock-names = "adclk", "pclk";
+			resets = <&cpg R9A08G046_ADC1_PRESETN>,
+				 <&cpg R9A08G046_ADC1_ADRST_N>;
+			reset-names = "presetn", "adrst-n";
+			power-domains = <&cpg>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <1>;
+
+			channel@8 {
+				reg = <8>;
+			};
+		};
+
+		tsu: thermal@108d0000 {
+			compatible = "renesas,r9a08g046-tsu";
+			reg = <0 0x108d0000 0 0x10000>;
+			clocks = <&cpg CPG_MOD R9A08G046_TSU_PCLK>;
+			resets = <&cpg R9A08G046_TSU_PRESETN>;
+			power-domains = <&cpg>;
+			#thermal-sensor-cells = <0>;
+			io-channels = <&adc1 8>;
+			io-channel-names = "tsu";
+		};
+
 		i2c0: i2c@100ae000 {
 			compatible = "renesas,riic-r9a08g046", "renesas,riic-r9a09g057";
 			reg = <0 0x100ae000 0 0x400>;
@@ -1494,6 +1529,37 @@ stmmac_axi_setup: stmmac-axi-config {
 		snps,blen = <16 8 4 0 0 0 0>;
 	};
 
+	thermal-zones {
+		cpu-thermal {
+			polling-delay = <1000>;
+			polling-delay-passive = <250>;
+			thermal-sensors = <&tsu>;
+
+			cooling-maps {
+				map0 {
+					trip = <&target>;
+					cooling-device = <&cpu0 0 3>, <&cpu1 0 3>,
+							 <&cpu2 0 3>, <&cpu3 0 3>;
+					contribution = <1024>;
+				};
+			};
+
+			trips {
+				sensor_crit: sensor-crit {
+					temperature = <120000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+
+				target: trip-point {
+					temperature = <95000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+	};
+
 	timer {
 		compatible = "arm,armv8-timer";
 		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_LOW>,

-- 
2.43.0

