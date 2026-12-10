Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914729;
	b=LBnPHea6oNA6o9PMyYN1u8zUfiU3T1im1mBJ9BCJz5CSFKPwuiMqWNQMv6kEzslVpyRk
	 9k3m7Fr6zfxKTSodnCZhQFxekASV7kr80iVy1SZVQEPKEXNB7UCJcvNex7PiwIa8Kuxap
	 KGZJVMdgdhMIw/QS4dTS3QhP8c8obHICfvtFpbPVsU7xqoZi+V1COtEM6QKVlQydemG9z
	 Fzy3ZFU2w3M+jBaxWdrJc5Nu6GPcoLkIC3tb+dDLtuPXSoaH6reiM8RhdBIW/kJKgsRtZ
	 5twasSh96pp1RP4vvZloAoMnDLx3QEM9ojz3kIOL7B+3sNUZKsGRbO+7wdTedoBkTNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
	b=iT9IoEOppMOck8kjFd1Ev1o385IZgkoUEDgErsd7VhFtULu5wPKjsP2MVwXKeTEzmtMo
	 KFGuCrRn00fIW9+5IiI8rt0P2M+ALOPO2/9ELXqAY47p6vNEO/+FeWXWRX0siKfLLGl/S
	 9sGkLjdJX9o/8ELqOwyaQzFXr+dsJZTX3aHt3Ka7742KJxqzwZBCBDHoDK0fF8X8Pwdu5
	 C0x79UVAQIg5KTmlvneKF5Wqg90wqRD/zkF5Gplp+X8SvlmBfUmGt3fyOjnUSiaRudVK9
	 G03YsgBmmFFI5rqGrMcPh7aTEPMYBpYivsLiab12oj2D2ZALtEhReMa7EF/6hK3xlyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aNp+LUSf;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84801606A6AC
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84801606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aNp+LUSf
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso8492675e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914728; x=1797519528; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
        b=aNp+LUSfOzFms0gUkfXe3NQrkdCPTm2sAwRZr3wS3oZgnTelXmothHQdM3/jmnrmQ9
         7N4930O93kev9uDd8FxxhRrrFa8+D49Oc968MblbKYKinWAjiZSS/yltRNAfAgqcyV1q
         ZdNhWkdr79AwY6PcbC5pc9ADlOLQAoKK5tcYvJkt23oI9j0jmHx9YvU48zauz8fR016S
         GUp4yTa2pEqBc3vOvR63OMCbHC1/ZJZ6qOBlJvyxaB5UUhj5oqEbCg8z3xuLnmJg4rrp
         h5tsT/XaK/0RYYQkfI4X1wakNhwOW564CrqGNpPoLx7Orrm1HnYN7unB8PsNmST2H0BX
         fi5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914728; x=1797519528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
        b=VPLuKl1mc92sYkGxRFJsfn7T+glOFk3Nk5jL9Qdkj41eP4AKN8cKIhAk18KVOShsVb
         PaLMEyJ1hsY/qWZ/cGGYtduxbgtrbJCPi9gKra4P3HQt4xaLJVHjtvFoIadxvOJuiIQz
         LTKdJyZYHNeaAsMfImeVAOrzK9seOZFrcnDjuh041s3mTZBEwxKr8RtqfFMn5Igl/FrP
         ubzflGrYVSUAl5IwD5ngcXXI0oechiUJHWUwdB+g51bsXAzv2NkP6OyTaRyB4+sIuooD
         w4AgLU5vg4JN7uNUxo7vHC+CjjA5BcqRz1RFI2SdfK7EGaFq/uLeMa+2+EtumEZqWP05
         tT2Q==
X-Forwarded-Encrypted: i=1; AL+hErGirzwi7Tb/p4IGiVNBZuaKVr7t7vkUk5deHjtmU3iqcpHSiJk3J63UkTCaMFJdaw0ncO5ceqVx02ndTCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+e9U0rnwIi5EhICjg2edIXxNA+ciHVyH08hyaXK260cTvHXJCC
	gNlZAtoBbsy4sj82T/cM/LQaS647qwvVhTUSCOZJQZ1FR0JttolrITSjXrPgnipHYTs=
X-Gm-Gg: AZFdTZc4eJqhoK3bxh2kD3OPOFfcw7irN6X7V51u2tY2dcHjwtN91a00WFWoUsu5VUY
	IxBNVWWo+CHFqGgYpFrIcXEb8QyHh4795ouwQFZKQ5CvGwlDLfI7eD+fxZDVKHxLsFrdEw6G/VE
	b7jXF3VeCP4babdMJ6R3VJX41N4KTayQxyiupnLfv+lgHX5sgJuBp49s5fM/L2jBST4kSVxENPr
	wXUkZIMNqeWFm0bZiUTudq9jc9NTst5BFra2IYzcalaOZ3p/GaGf77JuTVkP4UdQ7DTNNcZ5I8W
	hYNRVQm3vxI7mcGH+aKH+encdbzgb8to5HxOUlmtgQsDGmxKuBdA92aSzojUAJfARKimzLwVPJF
	2qsZ9JdWc4yT0e0URYDsE+LxKnPC3K6WfCcPmFBcRZ0XQQoiQNtjlKe5zXMO9H7DTFb4CfluF1c
	XWsGiwucKsvAov6NEmA7maq9gdzLSqxtlgk/iRjSiI9GywWm/xpb4RhyrXaF5jsydy79BM7gDMU
	ylHYSVwAw7zQ5uiMyPZVuDym7d66VNYjpTmYcMhlC4XaWWdD0L2/rs1cQoFaBVqg0Z93a3gtDcd
	LxVy/RqpE+rSXlsmd1jca4xiwdgoIDT5+EltobGXpQ9e/zzw7C3pvlEYOfk7x/Gg53/F/6xZ9SE
	NZkBK/q4feO/l5YGhV3eD01BxUHM9Ari0f13baaO+tB0WMgmvzRDdSDXh5Q==
X-Received: by 2002:a05:600c:1d03:b0:4bc:1cf8:7e26 with SMTP id 5b1f17b1804b1-4bc1cf87f1cmr37777875e9.4.1796914727946;
        Thu, 10 Dec 2026 06:58:47 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:47 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 15:58:37 +0100
Subject: [PATCH v2 1/3] arm64: dts: amlogic: s7: add the SCMI firmware node
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstream-s7-clk-dt-v2-1-1b6840d5905d@baylibre.com>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
In-Reply-To: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

The firmware of the Amlogic S7 SoC family exposes the clocks it owns
over SCMI. Add the SCMI node, its shared memory and a header with the
SCMI clock IDs.

Acked-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 +++++++++++++++++++++
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 29 +++++++++++++++++++++++
 2 files changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h b/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h
new file mode 100644
index 000000000000..1e3c8e7c5530
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2026 BayLibre, SAS.
+ */
+
+#ifndef __DTS_AMLOGIC_S7_SCMI_CLK_H
+#define __DTS_AMLOGIC_S7_SCMI_CLK_H
+
+#define CLKID_SCMI_DDR_PHY_OSC			0
+#define CLKID_SCMI_USB1_PLL_OSC			1
+#define CLKID_SCMI_TOP_PLL_OSC			2
+#define CLKID_SCMI_HDMI_PLL_OSC			3
+#define CLKID_SCMI_USB0_PHY_PLL_OSC		4
+#define CLKID_SCMI_USB1_PHY_PLL_OSC		5
+#define CLKID_SCMI_USB0_PLL_OSC			6
+#define CLKID_SCMI_ETH_PLL_OSC			7
+#define CLKID_SCMI_ADC_PLL_OSC			8
+#define CLKID_SCMI_CPU_CLK			9
+#define CLKID_SCMI_DSU_CLK			10
+#define CLKID_SCMI_GP1_PLL			11
+#define CLKID_SCMI_ACLKM			12
+#define CLKID_SCMI_PWM_G			13
+#define CLKID_SCMI_PWM_H			14
+#define CLKID_SCMI_PWM_I			15
+#define CLKID_SCMI_PWM_J			16
+
+#endif /* __DTS_AMLOGIC_S7_SCMI_CLK_H */
diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 64440df4f542..69dec312e7d6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -8,6 +8,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
+#include "amlogic-s7-scmi-clk.h"
 
 / {
 	cpus {
@@ -109,6 +110,34 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
+	sram@50f6000 {
+		compatible = "mmio-sram";
+		reg = <0x0 0x050f6000 0x0 0x100>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges = <0 0x0 0x050f6000 0x100>;
+
+		scmi_shmem: sram@0 {
+			compatible = "arm,scmi-shmem";
+			reg = <0x0 0x100>;
+		};
+	};
+
+	firmware {
+		scmi: scmi {
+			compatible = "arm,scmi-smc";
+			arm,smc-id = <0x820000c1>;
+			shmem = <&scmi_shmem>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			scmi_clk: protocol@14 {
+				reg = <0x14>;
+				#clock-cells = <1>;
+			};
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;

-- 
2.56.1

