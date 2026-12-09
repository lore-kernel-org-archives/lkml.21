Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825927;
	b=NYn80QyW4hTNMesiIVEQQnlR24+mpGavhgO/DTKtSDBddvuCaTeAaWyhd/f563SaO7g9
	 /5H7cwlLInDkJ2QzdGLyicRHsQecFMcc3VpU/3fBfqOrKs60S0zNPT0xdSWzvqKV0hWZy
	 cwF0q1nOw8I/tY0yme1IA0ijlTy+f4RGj+FF+W7RHJQupW5nZiyKSD5MVMsmqOn/msT1M
	 LTKPrDVzNWIrH0T286gSSXUrzndwfHhBoynmC0SwFTuEsEuFfpnLRaxm6w9w0uO7KlAbY
	 xSn00TvZwxAGD9l3JGpxOkH0tWkDVlaOAUJUv9kUa9DyjI+VGAUT2Ny5omDHKnpAOxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nqPTgvFHnJNgVOcz0rzFtkHg+eeXmw204dcJEIbKnhQ=;
	b=0FzDtkWniZt0Zhy44YYad0m9jHqIq6ePMhuCep7EkD4N1CvbkJdbpP+hxH19CBXerwhi
	 D+mj/mavK8IKe/ifwQwPoMk68CJAcVU3S+FvgkSI7lrlGbKicz/ztAUI/Wh+tIlB3uipp
	 G446q1FjeEK91rmDovo3NuMtEOE74gAhQawEXH9rDkt7Y9gn7MofiG7zTsuQxy+gIF6JC
	 rBBuAYJN74CgeHSwcgh7FpRk7ojl283QyJCdVX1wL83xN/fD4dMMAFSbEAxeB0jknt6Yh
	 +KULyqoQoFPrTThXwtZYUcUOaLhtghccwjjX5+eSStqLeyMv510OaiQU48sGt2KgAWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=T8HzAG6X;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8D0606A684
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8D0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=T8HzAG6X
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4911df1e196so588603fac.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796825925; x=1797430725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqPTgvFHnJNgVOcz0rzFtkHg+eeXmw204dcJEIbKnhQ=;
        b=T8HzAG6XGBfl5W2/Xvw9b/xet3ioVKKksNKu+mhAmwSNKASGxIxzvYxXCTbk6D9zrT
         e0mCA37RNyozn9mXZvpkoULnzw28T8uFheEXgmJBHBlrCcP2Wd/ZbNJntvQo2f8beTYQ
         znPU06l0A72ObOJnGjxIWGxUef17I5UfgFz+KC14KaUBlICqd0IyqO8uJ5sIfYAeIukG
         +i/NHDLfe//svERleueQvlFfP5+KbSMuud6H5GV7q4D+PhEyKI6AUgBHnIqIn7C8Lfwy
         coDmjbsMkbpQvy3DRHyUb0cwlr+jCAvTgtBnoBSb3ItoB2EGNdzuqP+dMKvCMi93toWh
         hkUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825925; x=1797430725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nqPTgvFHnJNgVOcz0rzFtkHg+eeXmw204dcJEIbKnhQ=;
        b=y9SezN8Fjzm8o91DtCL1isne+zFDWujxvbCMWilwASeuQ8+5zxyMh2BIPuP45l5OrC
         LjQUdUsIZdTRNsNv4v7UEVXSZpWGcOd1VpfKB3zY0RoVVBrmjmxZBZIHEjNNELC5XxOE
         Takq1Ic4KtcVW6HWz5WmHzCxGxJp100/9hL9Yd2OxuUKlyOE5tKWqrjUH+28aH/7a7iT
         rLAIu8RJgNVBBMckWhqNkNoGJ2qyM5VUIAVvJ9skOMPqfDPESCUQwfASDVh1bAci1fR3
         HrOWyJGTV7lqd6SHq1FvPXF8dt2jl8hSzWQBbvjTlBPhb2dEPL4IJMgj/NVh3N1L2MaC
         YtSg==
X-Forwarded-Encrypted: i=1; AL+hErGqyiSPAPZqt66NcNsFC56whoLTt30vkzEmmIWTtkMFmJEP/VuCYmA3VM3nzYFScUIkszqFXh21byoNyfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFh7lFQu6cHjEtMmBCRoz2hEQZF17k8c6ioSevAprScPtY+46AZ
	eZyplhB0BMf1nReFHNW/2I42afg6GYdSWu313SwTAeatqihak7hiyUnYukYzi0T9kCo=
X-Gm-Gg: AZFdTZd7ahDp4UxJzJlroCkbSkALB1BvYhJvt1q85IEvt4fPwg4O4P48rBPHnGbA/Ks
	uZsPxO0YLNUC9c2xxQper0YSE5jRfQ7YLMSU2u6jKUrwbP1SsDdsEARuOz4xzRfgRPvJpOliHF+
	xbeyegfOK1Q8zIIMsZAjJSBzyHzBtm/6iomrjojOh1hPU/ppKuF4zfTR3pA860L1fq0NWmSm6bA
	3kE42k3a2+ken81dUiJUHXygd5/J3J0m1LJUldFnEMl4j5SVNwSBuwH1/RZ0lLSUAn7e88k90ex
	FYjU4oSlcmoyuZvamB1YV6+3oBuOKA+zhMIoKEYtkLVNLpsIcDe+2mmOwqYq4SDeKzj0lvsCddQ
	cBVn42Nr/GpdylXP/039YTcccn3cLdNZQRCZqy48PvdxHEcv+dEYNjDBy0UWBXxynlSlcckOv/O
	G7IWgsrJaOA2d0H+lojW5JAIufB/OwRnBBmwWi+oGWQMbyWqGrTIIke0aEitKhUwuSr6MtxH6l0
	yT2UD9RGDI4rePFmsJCBwo+vxyvIoTqKeDr6T60T3Whd/pzoQ7U7so/x1yDlo9QfSniC/9SKYQa
	Q44bhm8wqOvfu722wN/0yAFerr0TVy5lXicl3i3P+jblxfMF43Ba50602w==
X-Received: by 2002:a05:6870:3113:b0:4ad:94cb:27de with SMTP id 586e51a60fabf-4f512bdf3f8mr1898745fac.18.1796825924971;
        Wed, 09 Dec 2026 06:18:44 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm2039032fac.12.2026.12.09.06.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:18:44 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/4] dt-bindings: toshiba: introduce toshiba,tc9564-clock.yaml
Date: Wed,  9 Dec 2026 08:18:34 -0600
Message-ID: <20261209141839.1235590-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209141839.1235590-1-elder@riscstar.com>
References: <20261209141839.1235590-1-elder@riscstar.com>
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

Define the binding for the clock and reset controller present in the
Toshiba TC9564 SoC.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
 .../bindings/clock/toshiba,tc9564-clock.yaml  | 72 +++++++++++++++++++
 MAINTAINERS                                   | 15 ++++
 include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
 include/dt-bindings/reset/toshiba,tc9564.h    | 22 ++++++
 4 files changed, 135 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
 create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
 create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h

diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
new file mode 100644
index 0000000000000..4bb3eadd7ffc2
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Toshiba TC9564 Clock and Reset Controllers
+
+maintainers:
+  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+  - Alex Elder <elder@kernel.org>
+  - Daniel Thompson <danielt@kernel.org>
+
+description: >
+  The Toshiba TC9564 is an SoC accessed by a host system through the
+  upstream PCIe port on the PCIe switch it implements.  The chip includes
+  an embedded PCIe endpoint that provides access to various peripherals
+  within the SoC via its BARs.  These peripherals include a simple
+  controller to gate internal clocks, and a reset controller.
+
+  The TC9564 chip has a single input clock.  Internally a PLL multiplies
+  that clock, and the PLL signal is divided internally into a set of
+  fixed rate, always-on clocks.
+
+  The clock controller exposes a set of simple gated clocks, which are
+  controlled by two registers.  Each is derived from one of the internal
+  fixed-rate clocks.  A total of 21 gated clocks are implemented within
+  the chip, but support for enabling and disabling only a subset of them
+  is provided at this time.
+
+  The reset controller uses two other registers to control a set of 13
+  resets that can be asserted or deasserted.  Here too, only a subset
+  of the resets can currently be managed.
+
+  Clock IDs are defined <dt-bindings/clock/toshiba,tc9564.h>, and reset
+  IDs are defined <dt-bindings/reset/toshiba,tc9564.h>.
+
+properties:
+  compatible:
+    items:
+      - const: toshiba,tc9564-clock
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  "#clock-cells":
+    const: 1
+
+  "#reset-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - "#clock-cells"
+  - "#reset-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    clock-controller@1004 {
+        compatible = "toshiba,tc9564-clock";
+        reg = <0x1004 0x10>;
+        clocks = <&tc9564_xo_board>;
+        #clock-cells = <1>;
+        #reset-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 4ce4a9725d01b..7fbe970eb8bff 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28877,6 +28877,14 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
 F:	drivers/media/i2c/tc358743*
 F:	include/media/i2c/tc358743.h
 
+TOSHIBA TC9564 CLOCK CONTROLLER DRIVER
+M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+M:	Alex Elder <elder@kernel.org>
+M:	Daniel Thompson <danielt@kernel.org>
+S:	Maintained
+F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
+F:	include/dt-bindings/clock/toshiba,tc9564.h
+
 TOSHIBA TC9564 PCI DRIVER
 M:	Alex Elder <elder@kernel.org>
 M:	Daniel Thompson <danielt@kernel.org>
@@ -28884,6 +28892,13 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/misc/pci1179,0220.yaml
 F:	drivers/misc/tc9564-pci.c
 
+TOSHIBA TC9564 RESET CONTROLLER DRIVER
+M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+M:	Alex Elder <elder@kernel.org>
+M:	Daniel Thompson <danielt@kernel.org>
+S:	Maintained
+F:	include/dt-bindings/reset/toshiba,tc9564.h
+
 TOSHIBA WMI HOTKEYS DRIVER
 M:	Azael Avalos <coproscefalo@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
diff --git a/include/dt-bindings/clock/toshiba,tc9564.h b/include/dt-bindings/clock/toshiba,tc9564.h
new file mode 100644
index 0000000000000..39353a8832fde
--- /dev/null
+++ b/include/dt-bindings/clock/toshiba,tc9564.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+/*
+ * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
+ */
+
+#ifndef __CLOCK_TOSHIBA_TC9564_H__
+#define __CLOCK_TOSHIBA_TC9564_H__
+
+/* Clock IDs */
+
+#define TC9564_CLK_I2C		0
+#define TC9564_CLK_PCIE		1
+#define TC9564_CLK_MSIGEN	2
+
+#define TC9564_CLK_MAC0_TX	3
+#define TC9564_CLK_MAC0_RX	4
+#define TC9564_CLK_MAC0_125M	5
+#define TC9564_CLK_MAC0_ALL	6
+
+#define TC9564_CLK_MAC1_TX	7
+#define TC9564_CLK_MAC1_RX	8
+#define TC9564_CLK_MAC1_125M	9
+#define TC9564_CLK_MAC1_ALL	10
+
+#endif /* __CLOCK_TOSHIBA_TC9564_H__ */
diff --git a/include/dt-bindings/reset/toshiba,tc9564.h b/include/dt-bindings/reset/toshiba,tc9564.h
new file mode 100644
index 0000000000000..73af49a0a3bc8
--- /dev/null
+++ b/include/dt-bindings/reset/toshiba,tc9564.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+/*
+ * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
+ */
+
+#ifndef __RESET_TOSHIBA_TC9564_H__
+#define __RESET_TOSHIBA_TC9564_H__
+
+/* Reset IDs */
+
+#define TC9564_RST_MSIGEN	0
+
+#define TC9564_RST_MAC0_MAC	1
+#define TC9564_RST_MAC0_PMA	2
+#define TC9564_RST_MAC0_XPCS	3
+
+#define TC9564_RST_MAC1_MAC	4
+#define TC9564_RST_MAC1_PMA	5
+#define TC9564_RST_MAC1_XPCS	6
+
+#endif /* __RESET_TOSHIBA_TC9564_H__ */
-- 
2.53.0

