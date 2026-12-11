Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009907;
	b=WO0HjW0EB+svx0zxrGdHl8d0nA2VTEb27z3tZrIW+Ga3z+AIv9QF3yS9tM03ih7kQD0u
	 jEvKAgJudDlGLi5KpgJ95ARyPdveG082Os36DJCoIcuQcMu7Y1zQQ9zNspwyF9G7Ih20I
	 HKw+uq4aCwr5RDimAYQgJ8LR7ZjP6pcZqGoUJRTxZHoFwClP4zh3IpSgZsWGW7VfvtqKJ
	 zVEbdV9x2/NzzvA6sc5O7DZAEdZRp15F1oWiken+5ye8LQt2Fsx4gX40UXPaRPFlUUfhp
	 aOs0i/zWunN4Kb/2x/K8y6a6uOv9jwXSqngjCEc0+DYCx4Ne3HMDLFbXuukx7QWgX3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009907;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rKGvCIOkQUWKx+LCIJXNcC0l4XnHuB+Ervz60JOCXR8=;
	b=mPuWzU26Fkg+sJU+yGy3/zGZwX9wo/9s/EFShC5M92CjxaxHuxrT0CrJOmKstfaFkuB/
	 nrElKtz84WGks0MO1ya8mukKGarVJ29dCShWxZaIit2Pthc6lIxrqNaxc3YRJgK1O9MvO
	 +/uWnEIFeJvUUMaSStpei+ud6u9xqv8rWv81xugYwZqbefVwOLSwlNF8F9H8SC/itUjvY
	 PCxV4BDf2Jv8BWdbPUhzwlauEO9ajNqQ+11m+s1lJhqBvRbh4IXThxFxQ+l6ofniJNyg5
	 XfzyYYq5MMeZCjZronVn1yRKyXxMh+QT+9lQ9us9RwZLRGnqHEZt+ec1tCwlLKi3IDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=kROO8i1f;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42C7606A31A;
	Fri, 11 Dec 2026 17:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=kROO8i1f
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id CF604234C4;
	Fri, 11 Dec 2026 18:25:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009905;
	bh=rKGvCIOkQUWKx+LCIJXNcC0l4XnHuB+Ervz60JOCXR8=; h=From:To:Subject;
	b=kROO8i1fjXOAwETcjf0SO9Xzv7eaCgDD9e0ANbgq8qX5C4pQkRo12A1snUlnIQXvq
	 BQ7Y2Zo3lsMIfq9pGt5soVdKAQe7rCQntty58e02/oL7mDp482exrrr9E8LF2hM/Zo
	 P2jDnEyFjY0Cbja4euOWc+8Zt54kRSsaobX/VzbktljVii0FBe8mz0wvEEsSN1U+Th
	 WprEwF1SUK4q8C44/NU+nG+BvepcxomAgJuTsaR6O4sT3YTiyBjfNDuut+gyGftvMW
	 M4l0cyhwiqKWlgr9zzMTdYmUu2tVbnmX/yJDAAxvhS6x9a6zShKC7GsNFtGzOnPBCy
	 5juejmXsp8CAA==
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
Subject: [PATCH v1 2/6] arm64: dts: imx95-verdin: Fix usdhc3 200 MHz data pin comments
Date: Fri, 11 Dec 2026 18:24:50 +0100
Message-ID: <20261211172456.218207-3-francesco@dolcini.it>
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

The comments on the usdhc3 200 MHz data pins are off by one:
SD3_DATA0 is labelled SD3_DATA1, and so on up to a non-existent
SD3_DATA4.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx95-verdin.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi b/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi
index d239fecd53c5..26ffb372dbcf 100644
--- a/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi
@@ -1159,10 +1159,10 @@ pinctrl_usdhc3: usdhc3grp {
 	pinctrl_usdhc3_200mhz: usdhc3-200mhzgrp {
 		fsl,pins = <IMX95_PAD_SD3_CLK__USDHC3_CLK	0x15fe>, /* SD3_CLK   */
 			   <IMX95_PAD_SD3_CMD__USDHC3_CMD	0x13fe>, /* SD3_CMD   */
-			   <IMX95_PAD_SD3_DATA0__USDHC3_DATA0	0x13fe>, /* SD3_DATA1 */
-			   <IMX95_PAD_SD3_DATA1__USDHC3_DATA1	0x13fe>, /* SD3_DATA2 */
-			   <IMX95_PAD_SD3_DATA2__USDHC3_DATA2	0x13fe>, /* SD3_DATA3 */
-			   <IMX95_PAD_SD3_DATA3__USDHC3_DATA3	0x13fe>; /* SD3_DATA4 */
+			   <IMX95_PAD_SD3_DATA0__USDHC3_DATA0	0x13fe>, /* SD3_DATA0 */
+			   <IMX95_PAD_SD3_DATA1__USDHC3_DATA1	0x13fe>, /* SD3_DATA1 */
+			   <IMX95_PAD_SD3_DATA2__USDHC3_DATA2	0x13fe>, /* SD3_DATA2 */
+			   <IMX95_PAD_SD3_DATA3__USDHC3_DATA3	0x13fe>; /* SD3_DATA3 */
 	};
 
 	pinctrl_wifi_pwr_en: wifipwrengrp {
-- 
2.47.3

