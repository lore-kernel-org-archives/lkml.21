Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922907;
	b=K7Nhjfqr8oJb9qazqoiw1eiWa3uNPvnSDLsUUXf/QMihihiZdPcRpGkPUdY0Mi2EBB4a
	 PsjrHDbdE7nPsLCk4jGUYNirMTZUXGjLQh5ONbPm/mV3rxez6YI+pCFTlk4tLYEbngf5J
	 E/NlI/7HPcoXBHzGgNHenSRJpqmIRX3ncF0y8/pZGgrskSP6fJwHvjBbbADwWi+C1TbVy
	 aIU7+Ju12HgtUl3lFwPqmC8mYuRjkvvNF2IQcaeIJooW0Hm+i4pmqCc1LeTDDqcgLbw8I
	 FrNjdEjpYic1buEzlZS7donVsBYCv4GarvTG1/D4+TRPZSm9hVbyUfAusZQXvmCP8gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922907;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l5ucGxs+kiLdoXXtVGprdF6e+dPEE3RXJ9n6E4J2sqQ=;
	b=rOPBTti4Tp5QL8+GyXfa0FViWy8Zp88ReYilXkeqJ6Tjdti/iWTAsghS25eNhw/GE8J4
	 O5AOjPWoSZesr7sgp5/CQKZTA4TTbUbfdXN48Pir6l0S9Pq0nmZjUWh719+9z1UbqUhOz
	 ZhweDfKDZvctfWUjNPh+k22m0EFrGM2u9b/s4yyG9bPYINF6hX2byZPrfVmpV9ODtOy69
	 oevVy0kB+vfxF0NtjyKxEcojq2y/h0OqGuxS6Q6OBYnddl+kTJO489Cv937mm5PwfvHNE
	 IkYIE8hD01LKJaAWI0yLj6TviFCpBzchyW38xh+9tAr9Xz9VShBlAclI3581kdSUNPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lgyk3n32;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834DE606A339;
	Thu, 10 Dec 2026 17:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lgyk3n32
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC3791F00A04;
	Thu, 10 Dec 2026 17:15:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922907;
	bh=l5ucGxs+kiLdoXXtVGprdF6e+dPEE3RXJ9n6E4J2sqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lgyk3n32oC/5tsd+oKrrM2J+vP98ZL8U/VRWuBz8rR9Csc3sX9k1ZniP2FAyWnTkQ
	 uHJB+bAs/LdrIGjuSAPWOh5wYOJ0CQiW5tOxlqR9p4dmXs5aERmR1AH67xnQcZvVTb
	 voeWCZVwaNWCfBmg2sDDq7UP+KctBAPbcVr4Ia87HfhOPxwsuCNiZfzMNJMageAUFU
	 HXwZCjjJ0rOHBfJKZzqpqn486La2+BVwYbpxDQMYtb/04xp4j2buwjX2+Ht7gr4EjL
	 2mmFbLYidEtVOanKmW4N13R4l7uodXIZjHvR7D4ciNC5YHE8oO9atenbLDZtebuvt/
	 WjoBVl7qNO9ZA==
From: Jisheng Zhang <jszhang@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: reset: Add Synaptics SL2610 reset ID
Date: Fri, 11 Dec 2026 00:54:38 +0800
Message-ID: <20261210165440.7773-2-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210165440.7773-1-jszhang@kernel.org>
References: <20261210165440.7773-1-jszhang@kernel.org>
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

