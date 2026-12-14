Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262780;
	b=o3YZMN2x7mB6gzQntzYz1+iIPKw/iA0TIF5SxJYzORsx7fxIurcERdJZD0rrXo+/PfQK
	 fYOV5W1Hma212WwpSlUQ+xwZOUU6mjH3pdI02li0DVioD7lrSozIOq/HEX3AJFLWg7SnV
	 k2Z9EznHmOh2GDn4z6MdQIpvYpNsZe1EMsy7jstro1U7RTKJtpEVpZ2SAJHmekfx6oKra
	 Yk3H5qUtifQKM5OkNp3Vd8aAKct7i8K6cjEOLfpHpKpg3B+YGC/Fnx6IZ0JcwyUk5L2uy
	 DEPY6+LqCMU/7IWnxUPX4eNwxVuYMfcQ4YUeiQ7xsXR2XqVwpIh5jw3PIPg8H4+CJNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l5ucGxs+kiLdoXXtVGprdF6e+dPEE3RXJ9n6E4J2sqQ=;
	b=YBNxiXD5PHFzUxQPIG8K2tk8LTlMFtIsTDBRSkXSik7oJ/kptS7LsPEy4bI4mtq86Kpt
	 /sF2ZZ99q4lsfxa4RZ2sY3o7UzOfLhMts3nlQ2o8PLK7PMcRy2vCeOptHPwv8l6TQMoNU
	 fgInXr5vFtuq1BoHtIlj1yywIDMVieLtwGaFm6wuQ05GDLiMohQphZkBokpbrruPP/6Ld
	 UFJb4FKZm8DyshiWs1Zezy+Zqz1WBQIxwmM1m9CHIvl7+xIQP9NhZItHMZK93hwUyDMFW
	 BOKQLzIfk9dBN0nFBIvDI3Y0okvZrHny5ig1ozpLz1+TKY2t2wCjXStZSsxoxkoLiFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMqT4QyO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8BF606A336;
	Mon, 14 Dec 2026 15:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMqT4QyO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85C661F00936;
	Mon, 14 Dec 2026 15:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262779;
	bh=l5ucGxs+kiLdoXXtVGprdF6e+dPEE3RXJ9n6E4J2sqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BMqT4QyOg6aepmwzgcxXRfsZuWZ5EcX2D3Na1PGPQLqKcPUsdBSNaJ/ORzxSJuJGS
	 Uk2czBq4yMnAuppKNpdrB0bM4P3wgOqG63QLP3Qteteq8LL/Myns7RXs/ndRPj9nNJ
	 QUBBN1I6/592dCdpA3hu2toU864cAaoh9y/xaUpEyD17eoEZ6iAo6qcIxixewP4TgC
	 aLtCpPNpzwjJd96bTxRjyIMh55kSO/fMMx2diZMG9tAYbAhjkMY+aAnHkGzTxuKUab
	 1/BOCL2a3E6K1CWtxvYjP1covMm3ggM0jQ+ldX1arM5hEEDT+xeXvqxNH0Ztokby5V
	 oyTKKVtQgWGMA==
From: Jisheng Zhang <jszhang@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v3 1/2] dt-bindings: reset: Add Synaptics SL2610 reset IDs
Date: Mon, 14 Dec 2026 23:19:09 +0800
Message-ID: <20261214151910.16693-2-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214151910.16693-1-jszhang@kernel.org>
References: <20261214151910.16693-1-jszhang@kernel.org>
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

Add reset identifiers for the SoC and MCU system control blocks on
Synaptics SL2610 SoCs.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 include/dt-bindings/reset/syna,sl2610-reset.h | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 include/dt-bindings/reset/syna,sl2610-reset.h

diff --git a/include/dt-bindings/reset/syna,sl2610-reset.h b/include/dt-bindings/reset/syna,sl2610-reset.h
new file mode 100644
index 000000000000..909d63147692
--- /dev/null
+++ b/include/dt-bindings/reset/syna,sl2610-reset.h
@@ -0,0 +1,80 @@
+/* SPDX-License-Identifier: (GPL-2.0 OR MIT) */
+/*
+ * Copyright (C) 2026 Synaptics Incorporated
+ *
+ * Author: Jisheng Zhang <jszhang@kernel.org>
+ */
+
+#ifndef _DT_BINDINGS_SL2610_RESET_H
+#define _DT_BINDINGS_SL2610_RESET_H
+
+/* ACPU subsystem */
+#define RST_SOC_SDIO0		0
+#define RST_SOC_USB0		1
+#define RST_SOC_EMMC		2
+#define RST_SOC_GETH0		3
+#define RST_SOC_SDIO1		4
+#define RST_SOC_USB1		5
+#define RST_SOC_GETH1		6
+#define RST_SOC_USB0PHY		7
+#define RST_SOC_USB0CORE	8
+#define RST_SOC_USB0MAHB	9
+#define RST_SOC_USB1PHY		10
+#define RST_SOC_USB1CORE	11
+#define RST_SOC_USB1MAHB	12
+#define RST_SOC_UART0		13
+#define RST_SOC_UART1		14
+#define RST_SOC_UART2		15
+#define RST_SOC_UART3		16
+#define RST_SOC_I2C0		17
+#define RST_SOC_I2C1		18
+#define RST_SOC_SPI0		19
+#define RST_SOC_SPI1		20
+#define RST_SOC_SPI2		21
+#define RST_SOC_SPI3		22
+#define RST_SOC_APBTIMERS	23
+#define RST_SOC_APBSYSCNT	24
+#define RST_SOC_APBWDT		25
+#define RST_SOC_APBGPIO		26
+#define RST_SOC_APBDMA		27
+#define RST_SOC_GPUCORE		28
+#define RST_SOC_NPUCORE		29
+#define RST_SOC_AVIOAIOG	30
+#define RST_SOC_AVIOVPPG	31
+#define RST_SOC_AVIOVIPG	32
+
+/* system subsystem */
+#define RST_SM_ADCCORE		0
+#define RST_SM_ADCPRST		1
+#define RST_SM_CAN0PRST		2
+#define RST_SM_CAN0SRST		3
+#define RST_SM_CAN1PRST		4
+#define RST_SM_CAN1SRST		5
+#define RST_SM_GPIOPRST		6
+#define RST_SM_GPIOSRST		7
+#define RST_SM_I2CM0PRST	8
+#define RST_SM_I2CM0SRST	9
+#define RST_SM_I2CM1PRST	10
+#define RST_SM_I2CM1SRST	11
+#define RST_SM_I3CPRST		12
+#define RST_SM_I3CSRST		13
+#define RST_SM_PDMPRST		14
+#define RST_SM_PDMSRST		15
+#define RST_SM_PVTHSRST		16
+#define RST_SM_PVTPRST		17
+#define RST_SM_PWMPERIRST	18
+#define RST_SM_PWMPRST		19
+#define RST_SM_SPIMPRST		20
+#define RST_SM_SPIMSRST		21
+#define RST_SM_SPISPRST		22
+#define RST_SM_SPISSRST		23
+#define RST_SM_UART0PRST	24
+#define RST_SM_UART0SRST	25
+#define RST_SM_UART1PRST	26
+#define RST_SM_UART1SRST	27
+#define RST_SM_UART2PRST	28
+#define RST_SM_UART2SRST	29
+#define RST_SM_UART3PRST	30
+#define RST_SM_UART3SRST	31
+
+#endif /* _DT_BINDINGS_SL2610_RESET_H */
-- 
2.55.0

