Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009906;
	b=POrw/YXKJpcfh69UhKiwANPdtJo5VoYw4IxAu2ouRwnZJpcnBY6Oy7atPQChNo5jSy8n
	 rIq1l+W+DyHMsjH8Wymgq11Rok1GeWyEpy8TovXMXImF/ZVuSqbVtMH4+TyHfaPwTzwuE
	 LTxLLZjP+QMSrjGMJvZ/vmFYO1bphWVgUnNac5HpEfM6ABhnEb2SOiQT8zEfF5mV5vmaA
	 JYa/BbMXlLPJEO2X0OzhJUOrx6mew+b04CJY7bALRQiO8p01sKOC4x7gq+TcO2hrTPPp5
	 h9FXef6LSr/G2mkV/MtdGo7vRF3FP3xb5AYlsRUeWQwfj9n5ulRe5qtzJuN6QBI9YHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009906;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TOducyG0eKKBUDuAxJsnnAETmSWw7WU9dD8WHnUQjRc=;
	b=FJPJCl2yt4YSwjAe6z1mJe8aS82LHBx3E2rm2N6UHPHSpCQCCaF5XQwCidiwbWstsMZ+
	 xUjqZ1igRsEjlgaEVdDBOd6dSydlTmEhO+uj/81SfYZ8AD5iSUSFDWG8nLOSqoKZKstZW
	 5opFjAO1TQRRLxSNuu0NrE6xveSqCDWSvTrUnHO2BrN5LaeigqOMoYhLIvnh2luaFP4sH
	 v339yZq99sOAsdZxXoO9B5mvCVK6460f//IOqUmsymDH0OuMhdJi7ihVV/cVpiyt1SFZu
	 7+Blre4YItjFEM0mkr5tc9UALwiQy0+XEUMsuDwuxkYyuXYJxIV0evWy76zbemkpQKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=f07vQWgg;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321A3606A31D;
	Fri, 11 Dec 2026 17:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 321A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=f07vQWgg
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 20310234C2;
	Fri, 11 Dec 2026 18:25:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009904;
	bh=TOducyG0eKKBUDuAxJsnnAETmSWw7WU9dD8WHnUQjRc=; h=From:To:Subject;
	b=f07vQWggObsKGRaKEsv09oUpSriYXs9S4Aet9ZfMu5+34CcyK0W/0XjY5VTEcaG+6
	 QLqQuW5CYSoh/7ckwV0zk8WqYepgjbp3leQQNa0oz9SRdUoCtdHR1Z+pTllp8ypG5M
	 W5fh2IfMibMnNsOgeS3yq1Fy0wur+xgwO4birvDjchUWoTSIsG3VZ+t/SroD7a0iTX
	 i4YQJVVhETTROsafU+sSL65RJt/thRVWVtz84qSkMx22FNUyjTlR86FotN+SESZWe8
	 yDmNeh/1kPhORZ9yB+fuJd06dRoE/rwf+ji/5mywAx6MGrXmgJGV+OsTpI731Kike+
	 U5OVJ5Fzm+vnw==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 1/6] arm64: dts: imx95-verdin: Fix Zinnia UART_2 CTS GPIO pin group name
Date: Fri, 11 Dec 2026 18:24:49 +0100
Message-ID: <20261211172456.218207-2-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211172456.218207-1-francesco@dolcini.it>
References: <20261211172456.218207-1-francesco@dolcini.it>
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

The Zinnia SODIMM 143 GPIO pin group uses the node name uart8ctsgrp,
the same as the SoM UART_2 CTS group, so dtc merges the two and
pinctrl_uart8_cts muxes the pad as GPIO instead of LPUART8_CTS_B.

Fixes: 828a9ac30954 ("arm64: dts: freescale: imx95-verdin: Add Zinnia")
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx95-verdin-zinnia.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-verdin-zinnia.dtsi b/arch/arm64/boot/dts/freescale/imx95-verdin-zinnia.dtsi
index 6409a6ead713..5717e6a8db16 100644
--- a/arch/arm64/boot/dts/freescale/imx95-verdin-zinnia.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx95-verdin-zinnia.dtsi
@@ -412,7 +412,7 @@ &usdhc2 {
 };
 
 &scmi_iomuxc {
-	pinctrl_uart8_cts_gpio: uart8ctsgrp {
+	pinctrl_uart8_cts_gpio: uart8ctsgpiogrp {
 		fsl,pins = <IMX95_PAD_GPIO_IO14__GPIO2_IO_BIT14	0x51e>; /* SODIMM 143 */
 	};
 
-- 
2.47.3

