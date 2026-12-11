Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009909;
	b=vgrJctAJtEkkecL48OUi6AmJeRlOaOHvHPXK9Pr6InTwu8odjUoiqN3vGQe+j7VBq+Ud
	 dSyJVa5utKza3haobAzInaaVFJNx5GLJ1Gwfu11JHF7q0Si+X+KAwtewYTVhAVOF4JX3q
	 SYVC9JKTQEP2j95YPkFKvjPa7Jg1eIeKhhfZxzJ3GCRdRpnuWr5I8D1lmRotppburkvLW
	 3m/YtrniZ+jtZxhQgx4uJ51CvBRDOJoW57DN1h88S8u7nN2Ou9RLmoP+/A8in3htknm7K
	 3y1WMqHINsyZTCU0LxteI/RaMtgPXh7w19JP+rLFOEaoPO1YDxFfrm31dRbrErtSXmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009909;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3BaHiikGK9zSen1HcPpVWUvfdSYxkM2vt4FHnwQv/qg=;
	b=a1IV7uDysB6RU3BXdJlwY8YME4WHfU6QgJLTEzpCDob8H264ik+OcZqRzQzOWv6DImCv
	 1RudDllQYrSk+pj9LzprRz6nbGw+1c5caevRU9GvEZi9YOgNcxclIAQ4Ek3cr8uvpM4Kt
	 8vRMkiAmqI8BqzGeiLgZB0ANd6T5V154nCRxTE7wGmzhXu8IV3yjCyxDvFtXAQi5IIUPQ
	 ifrUM9D5hux0ReLsjCIFygBNeply6Q465yQHl/fM2BwOg2oUHnV09w2LtG94cCA6ncD7B
	 DiRpdI3um4GNcv26PIyXyEaqGk5VLRFAc/uJop+s8vow+yskCYxATVrUFxQZarW43bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b="uNki/5X8";
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2EC606A695;
	Fri, 11 Dec 2026 17:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D2EC606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=uNki/5X8
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 44A84234CB;
	Fri, 11 Dec 2026 18:25:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009906;
	bh=3BaHiikGK9zSen1HcPpVWUvfdSYxkM2vt4FHnwQv/qg=; h=From:To:Subject;
	b=uNki/5X8kjFpQlS8SNLUYmXTTpIL4K3VfrZwyNOm3lJkjesZelrZFT3+zp97f9w/F
	 lCOx/gtlt/C5qGNlBzL3hLBJza9CkLPmoTsdobSY7di49pxSHZjts/JFXZqeF5E2cX
	 KJmU3LtnpvFv2Wv+C3gXOYG7IT2srDB4MA/UV5fuVnfvjGPTT954efOVjxtvs5OhbR
	 XnRPLKpvaTl1YI9L7prpkCFtXo3Yqu4ZxVB3egjQHS28Xa4DAyrBtDGXvWtvttWpiY
	 3LsCtefJszt6rMbA67PQXyUbc7uxV1parERMIaE1XFktF2Aaxe18q0acmAfAlRaM8r
	 O3F4+nABZholQ==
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
Subject: [PATCH v1 4/6] arm64: dts: imx8mm-verdin: Fix CPU core name in UART_4 comment
Date: Fri, 11 Dec 2026 18:24:52 +0100
Message-ID: <20261211172456.218207-5-francesco@dolcini.it>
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

The i.MX 8M Mini has Cortex-A53 cores, not Cortex-A35.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi
index b4812dbab9f6..0609e3e7f5f5 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi
@@ -776,7 +776,7 @@ &uart3 {
 
 /*
  * Verdin UART_4
- * Resource allocated to M4 by default, must not be accessed from Cortex-A35 or you get an OOPS
+ * Resource allocated to M4 by default, must not be accessed from Cortex-A53 or you get an OOPS
  */
 uart_mcu: &uart4 {
 	pinctrl-names = "default";
-- 
2.47.3

