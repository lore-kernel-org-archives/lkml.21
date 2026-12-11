Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009560;
	b=vcpz/wbPRzCtFClUcFab6mnztLhq07AaTBtalE67l76WRdppiPQqMkZjwQ58BnPZ+xIH
	 B8p+spe4iEmJz2FXbSRyxWSHoMt/EvEWdWqV9sgyIaS6h03pUwj4ICdcINuPcj5nElw66
	 HXkgtuWzQummsxqaGE5lGJElgQGHVI86Bw6aJB/y44YVEH6f2nybAOdeGfq7Sq8Dy/+j6
	 yeUdKD9xuAxyGLvwP4pgsDko9y4exJMmkJlQZHBT8w+0iputzIPA5bLRYCydP7Cjgzel/
	 kxhRFCEXwyGYHvHW/4pBVWxvm7vLRf+bIcyvgwUcSmCpCDGg8AbjBdJ8neKihfQBKTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009560;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z4Hj0SrwCEbLztQoG8XTeP4Q5YNkEF4DByPrK+xJDFs=;
	b=cj3cwOemVY+OrpKujBhgHLSNPbwJgoH/5+1Dtv8rqQCHt000sNXqc/FOILvEM6W/TGm7
	 f5ZrmNrOJFZtD8IChqeep0rLhqQ+KWpHZ+fjn3bI8z13hnMOLmJF95KfY/QRvOnSd6XQN
	 FYukA8GDF/AkENiSADskr0RdeMkf+TrTSQMGGHs7hzXcizrq8WsDdnuiHRmLH8IesiKUw
	 8jFi+8cdEYTCqlbHGwXu+ESTSSi0UsREC3zTAPGcRGgvZ2QZhHzSJl+dymTdVa/3XrgU2
	 MZI2ildti1ov/w0zjC1qohA0FyYzTSKhJJRtpA4jNpmXh6bgBTcurISpZB8dcxDFePA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b="LLNSv/Hu";
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C648606A31D;
	Fri, 11 Dec 2026 17:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C648606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=LLNSv/Hu
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id F31DF234C4;
	Fri, 11 Dec 2026 18:19:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009557;
	bh=Z4Hj0SrwCEbLztQoG8XTeP4Q5YNkEF4DByPrK+xJDFs=; h=From:To:Subject;
	b=LLNSv/Huohh37CcRcNRpW4wAotGG8vOzKh2YjgmMkSzQk3FJkGBPmScheiFthrGY6
	 ecNioYYYdr2O2ZlqM4PFj19q5ldDN/rPp2CuCrWeQSTn9d/zFPIek/ur2c7ZvtY15z
	 37EHLDrVw7z01pf6hoeadjyZNnEM5gcf1LEqBNh27u8FrRTvm0NYMCBVhuRrTYPEZn
	 0hJ+vPa9p5a1p96X1+VM7Vbf3Q/tYWvNqbOHlB4+SoJpdznJaX801yui8YL0nRBXu5
	 +75/Mw78jD2JtWHxNmJ1iwFFkEd4KL57txFccUM58CGrC0+ByOTkcGTaKyYFwFyFtE
	 vuK8Fw5wpxQyQ==
From: Francesco Dolcini <francesco@dolcini.it>
To: Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 1/8] arm64: dts: ti: k3-am62-verdin-ivy: Use the TI pinmux format for the LED pins
Date: Fri, 11 Dec 2026 18:17:36 +0100
Message-ID: <20261211171745.213077-2-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211171745.213077-1-francesco@dolcini.it>
References: <20261211171745.213077-1-francesco@dolcini.it>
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

The Ivy LED pin group wraps each pad in its own <>, unlike every other
pin group in the Verdin AM62 devicetrees, which list the pads in a
single pinctrl-single,pins = < > block.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 .../arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi b/arch/arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi
index c99076109a9b..5f248da99545 100644
--- a/arch/arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi
@@ -229,15 +229,16 @@ ivy-1v8-voltage {
 
 &main_pmx0 {
 	pinctrl_ivy_leds: ivy-leds-default-pins {
-		pinctrl-single,pins =
-			<AM62X_IOPAD(0x019c, PIN_INPUT, 7)>, /* (B18) MCASP0_AXR1.GPIO1_9    */ /* SODIMM 36 */
-			<AM62X_IOPAD(0x01a0, PIN_INPUT, 7)>, /* (B20) MCASP0_AXR0.GPIO1_10   */ /* SODIMM 34 */
-			<AM62X_IOPAD(0x01a4, PIN_INPUT, 7)>, /* (A19) MCASP0_ACLKX.GPIO1_11  */ /* SODIMM 30 */
-			<AM62X_IOPAD(0x01a8, PIN_INPUT, 7)>, /* (A20) MCASP0_AFSX.GPIO1_12   */ /* SODIMM 32 */
-			<AM62X_IOPAD(0x0088, PIN_INPUT, 7)>, /* (L17) GPMC0_OEn_REn.GPIO0_33 */ /* SODIMM 48 */
-			<AM62X_IOPAD(0x0098, PIN_INPUT, 7)>, /* (R18) GPMC0_WAIT0.GPIO0_37   */ /* SODIMM 44 */
-			<AM62X_IOPAD(0x008c, PIN_INPUT, 7)>, /* (L25) GPMC0_WEn.GPIO0_34     */ /* SODIMM 46 */
-			<AM62X_IOPAD(0x002c, PIN_INPUT, 7)>; /* (F23) OSPI0_CSn0.GPIO0_11    */ /* SODIMM 54 */
+		pinctrl-single,pins = <
+			AM62X_IOPAD(0x019c, PIN_INPUT, 7) /* (B18) MCASP0_AXR1.GPIO1_9    */ /* SODIMM 36 */
+			AM62X_IOPAD(0x01a0, PIN_INPUT, 7) /* (B20) MCASP0_AXR0.GPIO1_10   */ /* SODIMM 34 */
+			AM62X_IOPAD(0x01a4, PIN_INPUT, 7) /* (A19) MCASP0_ACLKX.GPIO1_11  */ /* SODIMM 30 */
+			AM62X_IOPAD(0x01a8, PIN_INPUT, 7) /* (A20) MCASP0_AFSX.GPIO1_12   */ /* SODIMM 32 */
+			AM62X_IOPAD(0x0088, PIN_INPUT, 7) /* (L17) GPMC0_OEn_REn.GPIO0_33 */ /* SODIMM 48 */
+			AM62X_IOPAD(0x0098, PIN_INPUT, 7) /* (R18) GPMC0_WAIT0.GPIO0_37   */ /* SODIMM 44 */
+			AM62X_IOPAD(0x008c, PIN_INPUT, 7) /* (L25) GPMC0_WEn.GPIO0_34     */ /* SODIMM 46 */
+			AM62X_IOPAD(0x002c, PIN_INPUT, 7) /* (F23) OSPI0_CSn0.GPIO0_11    */ /* SODIMM 54 */
+		>;
 	};
 };
 
-- 
2.47.3

