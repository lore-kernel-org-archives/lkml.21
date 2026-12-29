Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575836;
	b=GuzslHhfe65kM6xUYjtPgp7CZqepEwhawri1PVMenAov00e5156PWOvsiyecrU7DEaYA
	 7CU2y2fVm+uDtWR243/GbISweBSjFjPk5Ndk0SerxQHdhoqAm/UZo6qA6Yr590WbzB+Sl
	 L1kix5aNVDD5+riVdF+S5vcwKaa/8EugmDUK+LDsb0U2cz4kKePkcsQdvt66OHCRcgvdO
	 AGqn830yzRQcRUZwoUvohIHrPTNeAGPQgAwfIqjLrLKTh/RcDRnS6prH9SExOFw9BfH9J
	 t/J7TN5pN+IT7FUjogDMwPjni3ZJ5zpw4f2HMvp1k/oBMsA+nirlk8uK+ix+kPGhUog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=;
	b=I6EzTtr1hXxDUuSyLRcsLDuzGzqGv0hW5X4HGDNBT8mblxMxxDG1SoRO3xUkEetZ3eEd
	 unXkMg8ZVmTlka+G8aRJD1tZcbj2DUJs8PGcC5A9BkyPwojEmUe7JwamazEkhxwgpUyy+
	 ncX43lGlY+1aIpe9UpwKr29FsK/i/F0OHLNnUb5GL15YpNLWBXshklOyw096TDPPa3m7Q
	 ba8wX6vBqcmCwzOrs3dSu2MzApUu+MhxOh4qqEUwYYLABZa15oLaFw55lSkhpzQcgQfYG
	 btc4hPqTfG1XPGqKoilF8NogA3UumLXaMmtc+8iZ0C5QWhurFdRHupXlJ9bUB4gIRbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cw6F0bX+;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB7960A3832
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB7960A3832
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cw6F0bX+
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5624511ebc5so22129501cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575835; x=1799180635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=;
        b=cw6F0bX+AiYe1JuqLZO/wKVnnCgdth2/b1StS/mhc93vp/SaGxMMwvLYzRcPy2gLJp
         X2CD4sN5w7kJzaubrS8mzEcUz35xrDtgfHj074UuUCNQBVOVizcrstg9cZ8fsvN9Fxa/
         7Ota79Apqsh4r5PFGj1JnYDl3dBx4GG4AifnM8d5nzfH14hfP6Q6vgiGFFS9DGMe9LKB
         vxnkGKby/NAmr1hpSDF8v/XG9kMnjgGlgVqR7eaUuH/3I0itjeskMo7TYt6m1YUTyGtR
         6me2ioNt4pS1tKTlrQv5hhDgQ1yrfXCa/F6a4JUa/XcbMS6+FE2+fFxagP8MhRAY8g5v
         TE6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575835; x=1799180635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=;
        b=b1guzpnXOKSz/Wplfg3VHH3HOsqQB8oBMmsh3huJtaox7XDUXOroIDoVIv4SgQBGJD
         V3COwZzyDv3cHTtnLYoNKpuwWWekktzykHOFqV/nIdrULW6m5r6+BI4T0E/nbUJZaV2U
         FdTjWiezDxABzdMFVBuFtbGS4YoupZ6Zmi11oSeYchl8BQLPA0CCY3b4gmyiwmt9c8bK
         ycTY65q7jFNJVkeDsPAuhGSByG5aI2Y8fNPqDTdK1FGBGr4ubSo2dozDnN6cSdcwCXcy
         KyzmrhDLmwOLJ2En19IGzDPVLGkpRF/BWUqZSHoith36fLDgslJtj7BDLkYVQSVoo3bn
         zZOQ==
X-Forwarded-Encrypted: i=1; AL+hErFJ5gr0t53Hby5zvulPQL8DHdkVhi10HgWuR/cl/c/Mu8yNDIYAMScvghEyms8JXntvtei2YYWzoh/3cx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEvSyMg/xO7GPALtMepWxUV6lqc3hksdCzCr1GIoktIJWiVuQz
	IS5L6XxzdyHAT13ViSzWyOsOK1SfWykFFNg8szc3nCpOrAyGGwuamIm/
X-Gm-Gg: AZFdTZf0MS33CrVvQPo+lY1G5APC5QqCCHka4HT9BsmZFDpN8+FwyKZBehvMszoLbnd
	EELBbTdjNRzXztHEE27cQXItvsoor1KApU5RJafP78/xc8ZwOFSpj7OrFllPYyzVRq0bSG85/Q2
	Fwp6k8jhwQYsgrQVGOoUOfubclranKuKJ35Ya+SVx5g69KQ962mti+hxEc7oKispsbvCwXNuyCH
	7UsaageEKoGt76AWFR6/GfGuEpWolR6WEpjtNJVOtAYjUh0XX5jhbqf0aDKMM0vZUZSEKxRJWFs
	3REPptawbzDmHCu6mw4y30D32ykPJ0iEqhpPeTEHYpSBM5+rF+fNwlrnj2lMFfN/5+y0BMwgXMJ
	CzWpecXKU+79zLL4+Z2zdcVCoHEFz1ryIcMkyMA2QLuWyopRpKGdkGVb0nyHrlwU4V+re37PlFV
	WPyre+EqFLdO4pAKLE3oXN8gEomn5o+AenUy1DyPPNFqUcEP7FNt7aS28e3BfpMmKcjAOY3Ss/4
	U9nd8nyXZ09AqWqSD9okwBGAqm8qbUEOvaS5pxCCZJJx8/+tPSGWvirnnxOEve7bUKyzP3wStMO
	4KqlNmRxs6i46rbCu4cJeO+p/iNGSDDJdOvVhpLEa863zeETnKhTSkVwHYUN+XFCnkv+rm4TDSF
	tAzYGmYMzOVoM3EAXNPqRKgoRpFit2+wgvppNUlmasfPS9TCQuNLzFJtrgbZ7
X-Received: by 2002:ac8:598b:0:b0:560:83da:8177 with SMTP id d75a77b69052e-5608f42edf8mr416868431cf.9.1798575834900;
        Tue, 29 Dec 2026 12:23:54 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:54 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 12/12] arm64: dts: exynos: google: Add initial Pixel 9 family board support
Date: Tue, 29 Dec 2026 15:19:55 -0500
Message-ID: <20261229201955.731569-13-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

Describe the memory, the boot framebuffer and the power and volume keys of
the five Pixel 9 boards, and enable both watchdogs with a timeout of 30
seconds. The first 8 GiB of memory are common to all boards, and all but
the Pixel 9a add further banks. The bootloader requires the empty bootargs
property.

The framebuffer depends on the bootloader leaving automatic refresh enabled
on the display controller.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 arch/arm64/boot/dts/exynos/google/Makefile    |   7 +-
 .../boot/dts/exynos/google/gs401-caiman.dts   |  50 +++++++
 .../boot/dts/exynos/google/gs401-comet.dts    |  50 +++++++
 .../boot/dts/exynos/google/gs401-komodo.dts   |  50 +++++++
 .../dts/exynos/google/gs401-pixel-common.dtsi | 126 ++++++++++++++++++
 .../boot/dts/exynos/google/gs401-tegu.dts     |  30 +++++
 .../boot/dts/exynos/google/gs401-tokay.dts    |  40 ++++++
 7 files changed, 352 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-comet.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tokay.dts

diff --git a/arch/arm64/boot/dts/exynos/google/Makefile b/arch/arm64/boot/dts/exynos/google/Makefile
index 7385f82b03c9..0ba5d7262183 100644
--- a/arch/arm64/boot/dts/exynos/google/Makefile
+++ b/arch/arm64/boot/dts/exynos/google/Makefile
@@ -2,4 +2,9 @@
 
 dtb-$(CONFIG_ARCH_EXYNOS) += \
 	gs101-oriole.dtb \
-	gs101-raven.dtb
+	gs101-raven.dtb \
+	gs401-caiman.dtb \
+	gs401-comet.dtb \
+	gs401-komodo.dtb \
+	gs401-tegu.dtb \
+	gs401-tokay.dtb
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts b/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
new file mode 100644
index 000000000000..d42dd8623ad6
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Caiman Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Caiman";
+	compatible = "google,gs401-caiman", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1280 * 2856 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1280>;
+	height = <2856>;
+	stride = <(1280 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-comet.dts b/arch/arm64/boot/dts/exynos/google/gs401-comet.dts
new file mode 100644
index 000000000000..fcac61d5caa9
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-comet.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Comet Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Comet";
+	compatible = "google,gs401-comet", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (2076 * 2152 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <2076>;
+	height = <2152>;
+	stride = <(2076 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts b/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
new file mode 100644
index 000000000000..badda2c933f1
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Komodo Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Komodo";
+	compatible = "google,gs401-komodo", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1344 * 2992 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1344>;
+	height = <2992>;
+	stride = <(1344 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
new file mode 100644
index 000000000000..0ae0f4a72e16
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
@@ -0,0 +1,126 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Device Tree nodes common for all GS401-based Pixel phones
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include "gs401-pinctrl.h"
+#include "gs401.dtsi"
+
+/ {
+	chosen {
+		/* Required by the bootloader. */
+		bootargs = "";
+
+		framebuffer0: framebuffer-0 {
+			compatible = "simple-framebuffer";
+			memory-region = <&cont_splash_mem>;
+			format = "a8r8g8b8";
+
+			status = "disabled";
+		};
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+		pinctrl-0 = <&key_power>, <&key_voldown>, <&key_volup>;
+		pinctrl-names = "default";
+
+		button-power {
+			label = "KEY_POWER";
+			gpios = <&gpa4 0 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_POWER>;
+		};
+
+		button-vol-down {
+			label = "KEY_VOLUMEDOWN";
+			gpios = <&gpa4 1 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_VOLUMEDOWN>;
+		};
+
+		button-vol-up {
+			label = "KEY_VOLUMEUP";
+			gpios = <&gpa6 2 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_VOLUMEUP>;
+		};
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x80000000>;
+	};
+
+	memory@880000000 {
+		device_type = "memory";
+		reg = <0x8 0x80000000 0x80000000>;
+	};
+
+	memory@900000000 {
+		device_type = "memory";
+		reg = <0x9 0x00000000 0x80000000>;
+	};
+
+	memory@980000000 {
+		device_type = "memory";
+		reg = <0x9 0x80000000 0x80000000>;
+	};
+
+	reserved-memory {
+		cont_splash_mem: splash@fac00000 {
+			reg = <0x0 0xfac00000 0x0>;
+			no-map;
+
+			status = "disabled";
+		};
+	};
+};
+
+&ext_24_5m {
+	clock-frequency = <24576000>;
+};
+
+&ext_200m {
+	clock-frequency = <200000000>;
+};
+
+&pinctrl_gpio_alive {
+	key_power: key-power-pins {
+		samsung,pins = "gpa4-0";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_UP>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+
+	key_voldown: key-voldown-pins {
+		samsung,pins = "gpa4-1";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_NONE>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+
+	key_volup: key-volup-pins {
+		samsung,pins = "gpa6-2";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_NONE>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+};
+
+&watchdog_cl0 {
+	timeout-sec = <30>;
+
+	status = "okay";
+};
+
+&watchdog_cl1 {
+	timeout-sec = <30>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts b/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
new file mode 100644
index 000000000000..2868a9f9ea4e
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Tegu Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Tegu";
+	compatible = "google,gs401-tegu", "google,gs401";
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1080 * 2424 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1080>;
+	height = <2424>;
+	stride = <(1080 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts b/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts
new file mode 100644
index 000000000000..81c0ecd42e32
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Tokay Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Tokay";
+	compatible = "google,gs401-tokay", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1080 * 2424 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1080>;
+	height = <2424>;
+	stride = <(1080 * 4)>;
+
+	status = "okay";
+};
-- 
2.98.0

