Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923498;
	b=BMqGlh10xYg5VCNNxOs3UpF0WeAhsQ6bswyemH/ZSpfM7R9s9Dbl8CSVYeduUS6Fbpgr
	 62df/2W2Ph+xw3JoT/fV3+j2ubOxxCzbzKTw/Yw6louhFY/Ezf/1vt/NBG1+/ZJVu59Jq
	 JWD/7dFdxF09EtCjnMyfmYwpQlpzG1TMIc6jApkKU416JzhTLaSP6Fd0xhcrojt2OrzK9
	 irOaDsyHN8rer+2Uk4hQpA6BgF3bZ4ltwW/miP9iWr2/9zwZT+qq05NUdSHKSa5/cBZlk
	 tUN9WQltwiBzOXp7GgQG1QdHVVHnzSEs2i+HLqZRIrRUFubos/mNWUkJnAchcbyIC+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923498;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fDprSXr9+8pELZCmG1KAo8qJqTmxqjus+3/+HTZv+i8=;
	b=Yb1G0h8CPKS9uKJG3sKAVuwIVvS1NNwrB6ES7/b6Wze9TSHdNDV5G+/vzTFcN/W3gd4R
	 aCssM9glE/nbmZXYA5P+DBpOkAJJ6ZCpntQJMbvwLD+n5QM921CCn6FFZrQJATxP3Zw8c
	 M3Qu57+NdNdIhza2k6PsEf7DT8uBbrc1FlugmjVh6gWUJvD54Eouxj0uLuGE+FFMz7kYO
	 ze2ERWM8OrtpuqODfBWLehaKbhTAijyCACjgcT6R3sD20y32wdFdTbja3SQA8oSGKoLEQ
	 ALhHEFfPb2ivA2VjALgTCN1AE3Ji94YWmzHyTumG6YCmCgN/DRTOTW4M1C+18tn2bVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGiefj5t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0262606A33B;
	Thu, 10 Dec 2026 17:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGiefj5t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B59EA1F00936;
	Thu, 10 Dec 2026 17:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923498;
	bh=fDprSXr9+8pELZCmG1KAo8qJqTmxqjus+3/+HTZv+i8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eGiefj5tXxpRCICIR0SJbKnotnF1FkNBpjhqrGd768Y43x4EBW0Jc4kwuUikwwKaa
	 j36xfQ8I5JxI1CySYDTUSmzYrP0hxBbqsymNrVnsnMvGl74fE+x9kGEJu6gNMnN+i6
	 PaLGaB4CeTcY3pRriozWROzJmgMQhYfUqL5XJpcTh4sHValvhYsW7fvFE/gblQi6Od
	 jVwwrlJacJuv8iWb1QwliV23ZPbZt/5I7ncsiGCijelKyBlXMEZu9vNuxm+bn1grgN
	 lTipfh0BP49rp3C9zdaFnyuLvTDPNMx/BgI4xLiU0pyWZcpJwEsP+YVCeszRSRNBNX
	 71EGpO+mBHkrQ==
From: Jisheng Zhang <jszhang@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: reset: Add Synaptics SL2610 reset IDs
Date: Fri, 11 Dec 2026 01:04:31 +0800
Message-ID: <20261210170432.7850-2-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210170432.7850-1-jszhang@kernel.org>
References: <20261210170432.7850-1-jszhang@kernel.org>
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

Add the reset IDs for Synaptics SL2610 reset.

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

