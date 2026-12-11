Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009908;
	b=oeLmdStyYskwp4RrjYHkt3XvjbqBIJ5C/vxRWgr26zBKVe/nEOPwMejVjDikAEUB7bz3
	 NJyihPNc/W12Ca29CU+Sg+d72ceNeWjv1BLdEgr5z/fRcs9IwLjNiV/1igC3w5r4w0pta
	 FqW+87CjTQAKmO0tjgkgTB/MyFNN+fpyneGOAHnz1yAmnwp22cgIQgkZ0yRIbtEpdgLOt
	 m25Yj0LdhV4/QBcwWvDYobHr4zN30SK3ZERb0wLxAeisYrzMTprNfcEATSQ2p9p1qGsQy
	 BSbt6y9m6MCmdKpx3bJdbtqV+kFZu9GF+iMyWpBz7LJnUa+FX6KYQqbwSmrPKnYR9xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009908;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=piQNNXC5ZbSTH1D+XmsrI3EoYZ3Z/PqPgT3QJxRf3l0=;
	b=Qf18THAk3gG56DbZwX3NaM7B00soXOK9UYrZ7+JLa4M4q4rMLlE1T61JCG9UxhSMbnsa
	 M93saXtDhMAR6quvzch5rEiVuMjhAM7PFxKOh5FV1R8K2PTB4aQ/Naj9DKVSC92t9FSXT
	 nyccNk66/dZM20+xu9caXWc24TU8fXbQ80yKlo2oNkx/PBBvOH2jtYb9Tqd8W3R6Th1y0
	 I+6vyWUi/aX4kJO1BxTXfBt5zYIbPHaeSDHeqqgnSqMfmnuf+mJE7v7jIL8VzaIPidWl1
	 EXq1SaPM6gWZm6RBWrqTSFJq00zx5oVJVRbFEbJNsyrFwBp5jI6DqGbQD3oAly7xv6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=bfACoOCR;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE7F606A68A;
	Fri, 11 Dec 2026 17:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDE7F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=bfACoOCR
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 8D495234C9;
	Fri, 11 Dec 2026 18:25:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009906;
	bh=piQNNXC5ZbSTH1D+XmsrI3EoYZ3Z/PqPgT3QJxRf3l0=; h=From:To:Subject;
	b=bfACoOCR7CDxhPdT+iETnofZAvWJT0J8E4PH+3xWwTPH252sgtTlkPIJKJ69MzN5+
	 nqMQpHjFma8nHZbI29s4UTP7+w2+9QTtxB7xq1VICXZSHrAiuv7Y8LNPY9erznU4eN
	 aTinJaV0DxqLP4uyLsx1KmfeYgwkojCQ37Lkn3kLGLS3N/D7Xm8RXQ9vyccegSGzeV
	 46UcHooQwa6kMcA41NloxU2KNMnjP8XkuS1FnjbrcezIbYNOZGnhhcVzzBtRr3v5Ty
	 BrZTNQ0prL1PPl2Eept7TBh/cuAXNc03K62eQjR5cd0ucU3ITDmr5H2S7HAY1bemY4
	 YaV+LPA9j5bAw==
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
Subject: [PATCH v1 3/6] arm64: dts: imx95-verdin: Use lowercase hex in CMA alloc-ranges
Date: Fri, 11 Dec 2026 18:24:51 +0100
Message-ID: <20261211172456.218207-4-francesco@dolcini.it>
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

The devicetree coding style requires lowercase hex values.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx95-verdin.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi b/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi
index 26ffb372dbcf..dfa0fbc6f0bd 100644
--- a/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi
@@ -156,7 +156,7 @@ linux_cma: linux,cma {
 			compatible = "shared-dma-pool";
 			reusable;
 			size = <0 0x3c000000>;
-			alloc-ranges = <0 0x80000000 0 0x7F000000>;
+			alloc-ranges = <0 0x80000000 0 0x7f000000>;
 			linux,cma-default;
 		};
 
-- 
2.47.3

