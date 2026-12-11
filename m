Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975659;
	b=1vrVb/Td79N/BnoT2sWy2hJ9I37V2gb04KN8RliiRkh/fxP0IBSs4pWAnf92szusfX8o
	 qBmIIveFUODRZ3kxYBz58HOrzySAz2iHOiq5Y6AAf6kFIlB24F6AeLk2VnVICApRcGzLK
	 k+lpYtHMfBY9CnaVWXpPHK5czF/FGPLta7i7o6Gyzx1hf9eNV+U9XxgZA7d+KNJhZPc3R
	 lO5ViYkEPc2hUemISQEbTn5M71tuTDL/OA41FWWkbW4UrjgOBLx8yV63zj65QA8emDAth
	 jft8ET/1invPY2pFZT83kkdgvI/DaZ7UA/HKh8zdzwFjTRSoL/BN3+ivpoXkO0JQZDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
	b=LNVJf/rPWSnkmU68sNxg8dCx4OvM1DRFG1HdunZOBFLpZ+AbVw205SfmdgVhonD1KFpX
	 BjAxjug4+YCtN5I99PxMf0HpXwwFudB9AX7NuGJHuCkMLO6adN80BfOza82hF9J69a4FT
	 /vhGJYyxgn1/uKMDgG1QJu5+eSlJg5yQdb1BVADa4G0G5Z1ceMV4mSi3Lv0JXTd3T1W0a
	 xu7uw1BEcznSFf9ctvcAyrprt+pya2OGLOrf4nIPq2UbWHmdMHGJw+dn7p1LNJV5fMyq+
	 W085E3RWKFtJHTgucMBbTphOloviPKf08FUu8qFJkIrYK2RMRClcC6Yusr9KjoPUaoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="cPQhp1/m";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858B7606A685
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858B7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cPQhp1/m
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso5143795e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975654; x=1797580454; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
        b=cPQhp1/mpX+1br11wqA8s+s7ZWi9ewhNo3sTfmHGxWKzJHs4RCdLK58aj6u8NKAmqI
         zX/HrQ6NRh5IowRcB5tEJaDvdoYrIZiEd6eJH/LXzXD/TvD5auCfaMa0uUqfHmQ09AFb
         q3wCijABh2d5bRZoBeoelZ1WGsRIp7I6wsuBuyZyMoikfBJU4yBQiURL1J+oznosELsi
         J5ELM0AntHWOFlYq/nSY8NYMpYQiPoB6RbxkTDJBFbZSC7e9pwRrkzjQ0VmEe5fEd8M7
         0rPNhCx8B2QxDttux18K3mRoRFGjrdV3Bka/bT8oy00ewPTX27zUjBX3pXjTh365ZlIy
         to/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975654; x=1797580454;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
        b=NWYVTlxtTOA8ZNqD2XUSfHMYlq/M0rBkUD0xTOvWDtCL/VLfYytxYk+nPWVuCgiLgC
         Drx9HmUSp4Xm2ego+ofQwBhFPIVBLFqyGep1rp3aNXY22tfFsWuJidD0/XTzsDKFYgk6
         VtAoSvmQzSmKmiA4USgHY87DrMBwcdi6zix521ZYyQ5aEThqJCRz3NyC/0zJvSZWnE2G
         Nr4RgSM8FlOijWdM8Ybj1pgbFYfZ8DQued7OSluP8AW5RsJiwgIhkmuOtF4NE3KQe3+b
         pxAMXN1wK4NGuAO53zaJWJOxgSBxqutsMvMRkfPleF6p67RNUdRPO32bihYdYAYoBH6/
         gHlQ==
X-Forwarded-Encrypted: i=1; AL+hErEnnV7PKTynwt78Z6WXY9kEbf1jKpn8KyFDM1uJ7hZ/3+vm5bjNC1TXX7ejJNsCERADKxvEC7mFv7FQc5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KyMUjbDkn1rjrtChTD514KjLqFY/IjCjDTao6W35QjfSD9PVd
	xACadXwGR4BsJsw4OfSKDtjXdx2oX6kUFOtmWym2fPFWmggSO068OIUWxhfRw0eO3sA=
X-Gm-Gg: AZFdTZfMz+czTT1tz+KrLK4F56+aWqq5PWukmPikACbc8ArLw5mdtqUG7xWin8uJ5S3
	8hdRz/M0o4tTaVoMKqaNAW78tGKttKOUtnOJ7pDBssEFyIRDd1xsCquMNvMpyS4azhMiGZoLfAm
	q3Y3yJgyOj6svW99wi0Fg1jqxE5h4AYnlbEIRjc7w57l5dX/BbH189jkhw235P5txOp4wwwWoI4
	MjVDm0e95X5tHlVnZFiWL6/G3o2dxFa0RwmB5PtK29H2vTzbW7SqV3JlMxroTMCLkmLuoSWKKg3
	dakrWoEMDMYq5OzcuT0P7820D1MyT6UUUY/aNte9ERfhj8ZTtRTvDwVwOkSKpBLF2ODqBVlAkw+
	AK6ZldoeC/olKJePoJdvIbg//rM/0MVcWLRQqI+xOZIf/B+cQcW87OSIXGGCFdepwMU36s7LGIq
	hLIxGzRg6y/uQlDStKq9hpfmLaSUTd3ibMfaa2JkNjDfzGrhUlc8ckzFVNGF/84c/k9Wjdxa1LM
	JD1+TpDEfVdfkqNtG8d1dvrS5aODnt5kotwtM16Kq4RPrR4qzayqlcg8a/iUEYcPjr1uvpH+qZi
	612STicantcbpAAT+1LxEGimB+JjNhFCSl2EvFkTw+HH50mE34mn98vTftaalU+FOTxbRMmmkKO
	RAyLITa/oW1K0DyMEctrvF9+jmXWpKLE=
X-Received: by 2002:a05:600c:c4a4:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bc27bdc454mr27643775e9.28.1796975653725;
        Thu, 10 Dec 2026 23:54:13 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:13 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:03 +0100
Subject: [PATCH v3 1/4] arm64: dts: amlogic: s7: add the SCMI firmware node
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
Message-Id: <20261211-upstream-s7-clk-dt-v3-1-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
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

