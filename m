Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652840;
	b=HAYyNol4cXwVuNWPak+Wf7f0eXIhetGc0HZUH4FQYXFJ8t0D1rmU+Soa0u44zitIspd3
	 POncLFMZFp+KDZbhOfPTCYRp6KEdwwsL2Dyk0bJrv7dQCoWtZNDG6sddsSUwLHgSNbMI8
	 pNPdxKYAXKuJA69p6c5+clhkS/stFCFswxLn30/8c5VQJy1wehUw4mnXK+OeYZOmoh5la
	 p1I8Iwvf1A/mTmh3wOX5qUTZ0cNBx6jetcbNVOJd0kW7y1smMx1HajXLHBmMgYF/0UmlM
	 TR0TiDUf7rd/NZfcYq9gQZAFUP4V4BRKuiM0suM+kaGd+NofDLeNJwcxtt/gB8a2Vow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652840;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OgaGfSYMnkLyxlC3+gdYCplN0x5ZPmUfkNCeBNTFf+s=;
	b=ltQRAN9WnqVg9OHm47TQ2uW9Ub9m1zuhmLMxkUR30EcpQ8sWVlZNC4vaUJDIz2PEgTMs
	 SGvKaB0UzhOxQBVp3bm4RBmMOGMdik/tbPB0+T2Plg46Id4CjVeZNbFYJ+5cIuazzA/Xn
	 nGcQdNm3vE6nz0hIhC7RPgpecsPeWnZjcyMnuqwbW54LxHFZc61TfYbcUUOIf+6jwN1Ek
	 juLqKLtB89yZUaCUztErXOgxsBShR9uVf6nJATa23B8zbfms9ze5jvfKl8zIpMy3grAp7
	 1exnZlnX8tAmKgugAIO6wkfCn3nBDy2YsAbxl46DedmJUFLovmYuwzNxWcSPxaQr5ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=j5wqv2JG;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AA9606A330;
	Mon,  7 Dec 2026 14:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67AA9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=j5wqv2JG
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id B2F751FC02;
	Mon,  7 Dec 2026 15:13:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796652837;
	bh=OgaGfSYMnkLyxlC3+gdYCplN0x5ZPmUfkNCeBNTFf+s=; h=From:To:Subject;
	b=j5wqv2JG6T5vfViokUu4oBlfKgYbotvUWM3N09iWNBRDDHsF2fWIx4NiFbfUqkxPv
	 gHli36O2NYb3kHcGYWDQVY276i0eJzIxfnhDo7NhRlPgWyms3xi0roAFXIWO9FbjRR
	 gqkN/RrpW5jI4Cfkd3lPNM7Y7gDSm9vh3hSfHmXaxyeL6FXvgV4HQd0SHfF542eJRh
	 zHWzCf8HrVOXuXQur6NDe6T+bas4oWA9+6qSeKaAjaYNSsSTw9FqkmXsWEHYmPscmy
	 w1XCMUUDADoGrZtBG1l7zD1+pvmnN45MdSVdQuM4jgv4xjr7NMbseekz18DXtzOqxi
	 7LVib5dMbwQQQ==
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
Subject: [PATCH] ARM: dts: imx7-colibri: fix UART_A CTS/RTS SODIMM pin comments
Date: Mon,  7 Dec 2026 15:13:38 +0100
Message-ID: <20261207141340.300206-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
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

The pinctrl_uart1 comments have SODIMM 25 and SODIMM 27 swapped.

UART_A RTS is on SODIMM 27, connected to ball D8 (SAI2_TXC, muxed as
UART1_DTE_CTS, which is the output in DTE mode). UART_A CTS is on SODIMM
25, connected to ball D9 (SAI2_TXFS, muxed as UART1_DTE_RTS). The gpio6
gpio-line-names already match this.

Fixes: 12c8aa9b8d41 ("ARM: dts: imx7-colibri: add clarifying comments")
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi b/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi
index bd66745312a0..ad192d6701aa 100644
--- a/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi
@@ -943,8 +943,8 @@ MX7D_PAD_GPIO1_IO11__PWM4_OUT		0x79 /* SODIMM 67 */
 
 	pinctrl_uart1: uart1grp {
 		fsl,pins = <
-			MX7D_PAD_SAI2_TX_BCLK__UART1_DTE_CTS	0x79 /* SODIMM 25 */
-			MX7D_PAD_SAI2_TX_SYNC__UART1_DTE_RTS	0x79 /* SODIMM 27 */
+			MX7D_PAD_SAI2_TX_BCLK__UART1_DTE_CTS	0x79 /* SODIMM 27 */
+			MX7D_PAD_SAI2_TX_SYNC__UART1_DTE_RTS	0x79 /* SODIMM 25 */
 			MX7D_PAD_UART1_RX_DATA__UART1_DTE_TX	0x79 /* SODIMM 35 */
 			MX7D_PAD_UART1_TX_DATA__UART1_DTE_RX	0x79 /* SODIMM 33 */
 		>;
-- 
2.47.3

