Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009910;
	b=pyZOFIsPKEV4XgujI5I8ERlSVPtLcAMxS5kubByQqYD0pi7tb0d+1E0sMqWvqMAnmMNp
	 TtbtH9RKqFFr8WzhPj8KErMltazNAvSCyGtlmIJby+5u1NaqwJvGbtnayrUswHmi8vdKm
	 F2RL644Ns4NbSaSDYuLE7PyAbivrCNsr+jFv3/DsWhBmqXTj96gw3QksoWiwlVgs99/ge
	 kmg52E7kHr/gFFetteUGNBC0QdXMTUowqwJdR3mHMamjMzGz1qMU6+jWTQZF+jH/tQgmv
	 ldrMeP16DZ22O+P/LmbGX+PSur31Qs9IOwaibKu8b2KFqalKFHHNGxyD/5PaLIVqcSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009910;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5Dq8Y+NtojVV/SeIJM/lDi9jE4YTvUNITYESeoxBzB8=;
	b=Z+KktODq3M1XpNkZvcGyrfz2kHjfG0T/mc1kbY16jZR26mutNHfshBYnEnd2YeDoKkMh
	 kM0P1FUsojAFGFVpyFKcSOjt0/7x4dGRNWmI8C3jbV7g04A0l0yiYU4V59iet/K0suoie
	 PWgGsLYDu+hW0UpZL7C0GCcs/t002HLxtQSU25ftCJ1gCC2iG5pvyLCOyTUh5BmbuScS4
	 xW4705cDFeFMr+FdzmNWQrO+fi0Lp0j8fnkEXMcnUNe+kXEn2gI2cc3wc7ZQkdUBq9kQt
	 Nw6yMFbM1VqyjaE4Rp2JOpZ8PkvOsKoHVT6MOEoWe/zEuTQNI/Cb+iIheSmpzWkVfig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=XyfmesQM;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AF8606A68D;
	Fri, 11 Dec 2026 17:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6AF8606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=XyfmesQM
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 94251234CE;
	Fri, 11 Dec 2026 18:25:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009908;
	bh=5Dq8Y+NtojVV/SeIJM/lDi9jE4YTvUNITYESeoxBzB8=; h=From:To:Subject;
	b=XyfmesQM0+vHKqOWzMadaTmVsUeU4stuQBK00wImnv9rpKN6wq9ZsMllp3x/p1Ng+
	 RrPFNOaAyhWGIrEKhZzNZ3pDdVPEHKvz0xSMBsutwzeXvC7qHn9kk83uY5W9fUkKjx
	 F/VTbndrcuOgb/WVmsMfk80NF5ihAENUC/IkkZqygAx0Q7UYi2pyaTegGAl0NuhSkC
	 lVMRoMewk7Qjc6PqDjy5x7nLYjhBbiWYcmW1EhjZTs2jwqKugvKCwQld23RLkOCAdM
	 S6oIgEMlGxjSNzwVB/WRLgPT0dpaX5M6FVkUtxTi8VbtudCbMhevZkuGt1SEMTFqzC
	 QNH5g069KvoSw==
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
Subject: [PATCH v1 6/6] arm64: dts: imx8mm/imx8mp/imx95-verdin-ivy: Drop unused mux.h include
Date: Fri, 11 Dec 2026 18:24:54 +0100
Message-ID: <20261211172456.218207-7-francesco@dolcini.it>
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

None of the Ivy carrier files uses the MUX_IDLE_* constants from
dt-bindings/mux/mux.h.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx8mm-verdin-ivy.dtsi | 1 -
 arch/arm64/boot/dts/freescale/imx8mp-verdin-ivy.dtsi | 1 -
 arch/arm64/boot/dts/freescale/imx95-verdin-ivy.dtsi  | 1 -
 3 files changed, 3 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-verdin-ivy.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-verdin-ivy.dtsi
index b64751aa31d5..aa637065ed3f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-verdin-ivy.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-verdin-ivy.dtsi
@@ -8,7 +8,6 @@
  * https://www.toradex.com/products/carrier-board/ivy-carrier-board
  */
 
-#include <dt-bindings/mux/mux.h>
 #include <dt-bindings/leds/common.h>
 
 / {
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-ivy.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-verdin-ivy.dtsi
index bf021e85cfc9..4fb3bdb76c08 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-verdin-ivy.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-ivy.dtsi
@@ -8,7 +8,6 @@
  * https://www.toradex.com/products/carrier-board/ivy-carrier-board
  */
 
-#include <dt-bindings/mux/mux.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/net/ti-dp83867.h>
 
diff --git a/arch/arm64/boot/dts/freescale/imx95-verdin-ivy.dtsi b/arch/arm64/boot/dts/freescale/imx95-verdin-ivy.dtsi
index ff31f7c48cfb..8793dae41eda 100644
--- a/arch/arm64/boot/dts/freescale/imx95-verdin-ivy.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx95-verdin-ivy.dtsi
@@ -8,7 +8,6 @@
  * https://www.toradex.com/products/carrier-board/ivy-carrier-board
  */
 
-#include <dt-bindings/mux/mux.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/net/ti-dp83867.h>
 
-- 
2.47.3

