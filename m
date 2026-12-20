Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781279;
	b=h8Td5PoW04QADfpTTD5mDrsGjJTnAQzLAHFd76xnFpl0SmHUPDTETbMnLzWjWbcnwW6S
	 RiqRX/2/jJdraIJ+6tHJGfmNJ9cnW5sLrC7goFZlTMNg6/+TrvfT6L/LI65xuR3QOJkau
	 1LAJAbNlxRP4znD80putzCHl7Rvx72rgC+qguOpbGF1mTFG64xJ96NMGZvIqereDlIe4Q
	 DiuNUElrf4zNKkB3ykixhc1yCR4FaH8GSR3Bgtf2DpOkT4pBsiHQxeka9fhl9u3hs0N2h
	 BRBSUJ9DZqFwUr9Gbta/7OwFSgCZdMkPaVfz65XwI1ua6Kl/7gk9gts/WZvQQBof6ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LpAamxJ/L67ylQmFuaRUHLuEvj3OxLJP/od0QQLNGOc=;
	b=gyee0Ge2Xlm91SJVlMzvnq2824eFhPMql+x4JUSc+WYB6mKxF1rB0w91xkMGKokzfhBA
	 fQi+NuM171Hqk3kc/PVaiNwNdGj/G47RMXhT5KKBmAJprvMUY/dO97W7SMRHLhII9vLMP
	 XBkOWbWJpIhSUmNJATLggmQiwHrnjwoRz5ne7M2yp0KadHm4qLTm5AMG32yhNjVDueyPc
	 kxtvveRD65Aui0a4k/HkPsYSDjEZX9zacWqtOKYMRhoqIgKdg7QvOPufqEnzX3LvRv9as
	 M6EXgFmtF3/e4LWk+ACMSK5JbFx+LW+cqvFQLaCksgBZNMadItlc1InKNi8ItNwU5Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbdUqCij;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CA9606A6A1
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CA9606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbdUqCij
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso1250297eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781279; x=1798386079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpAamxJ/L67ylQmFuaRUHLuEvj3OxLJP/od0QQLNGOc=;
        b=MbdUqCij0CIBHOHcAURyXOJ/FSzIncCpzcMrl/0I7pM+pMjjxndbhHDMG7Zdi5wQRY
         KKjZBA8wqKAK6fs4ueJtg8KybS1fXLZ0OZ9dIvfXWr04wZnHh5rJz0ctikvcN7NFDzrL
         VDQ4ICtnN/2nTczQVbXUHX3UVkmr8B3gX3vJ90B1/IUUuJNuT0u+GQeRwMAT0PmBNcbc
         gHCzG2+eXbfO/YVLnWh+4CvHim/nMx52IXgAXfl6r800aTA/SvmzI6fCUlFGD32JwwxS
         +gZNmySyvQtS/0esNuuitlts9NBhKs+8hC+1qHxpGu/6GWeDzi2SadOltxNbAYmIyeTt
         RJrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781279; x=1798386079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpAamxJ/L67ylQmFuaRUHLuEvj3OxLJP/od0QQLNGOc=;
        b=lLbR7LWBdtLvNU1YsXgzOyENU6usHUltZ/c4aNl3Hoj8SLRR4RxFAo3HFF0ZTUvLV/
         0ya4mpNVJfalUkETlIcGBC/eiCP6Y4sNwJ90VIXzdzZ9Yz1yuw4xrjlKapF99HvLjjPO
         EUVk6JQ7jhEk71XruOiUmIuima0g5Q+BUIhjl4JoEitIlhLGlLaqgEomxh/BrxhDupdG
         F7BW1j+kMQBLpOPBmf+xrba8isSN0hWGGI4QiFuUy7qDOEiO/YDikYz2ju5gX4dAvg9N
         9NntCLz6fJRIMmy45KLI7ZWSPVws+PR4dOdbydL4eAVgKcsmAylplJerNc7lyTAOkfKY
         4diw==
X-Forwarded-Encrypted: i=1; AL+hErGF9MOA1jnyaoVFzdFNQZ90oU4Z3mFkePpq9C6Dh+Nu/rI+HTk9xr8Uz0qQWvZU92eRYO8L7u7ZJ7vQV94=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv3Nzh5vmWtGOQ68MO+a/ByV3/u8vkVLrV0aGNIrumf/BrrKxA
	BQxdQBJZ1s01F9ITYI4/KOE9YJYTVT0UGHOixD80XqJS37+dADkCcIfJ3/fGSsZt
X-Gm-Gg: AZFdTZelpqwczMCV0h6fpjbbmWQT1R+fdif8FhtqZ+NSh2MYobusemQXePf7/amGX5J
	wPVbmtxPbMEKtWYVuS6FHt46896X++iSSOU976Ybeh6uM++MVk8OufnKI+xNlfOHWdyeQ6k2Nei
	+Re0t817sofpB7YNqyixIk89tKv1lapfC782vF9yfnnCKkNylIIFdoy2zworKFIPSsW/CyDugDX
	juo6Svr3X+XcqE9nkrXJU1j1AgGr6N/Ihqc/oTqBxQq58nPN9xOOyREpTmXIlmQmJx99Wzvf4f+
	U3VHVDXHiid3murq3o50oB03w6WbvtIimk3+GxTQ4vH2EueSNj/1FuhmfvJZb1KPI+JkcUs+rp0
	vJr7honNufBtJeqzpKcuHXumuKGjYaNdhLWpbJ2mA8lzZPgO0qvsO7Cl0suFzQjFvQVur7ofr7j
	bTItlFthUwmzQ6Cct9qjetCj22j6LDs9VNw30kVeDGgdftLPcOP6uxtUuwV3HwmrNAlK2ZlZts4
	T+7ql0mG7QLF4vx6DB9xJqC4xOoOjaXKHXXOQyTbLXfpxCPygOBu0H95qZkcmTlANVtfTklU6cV
	tkwL+cyQx7T14k9xrP9cOmJC+hNuJAkppnPKfN0dPEXnT+QpZGYphADMmDR5AynzQrs1WguVrXM
	wqlOKiv6XedEU8mWgz05/
X-Received: by 2002:a05:7300:5415:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38a9a3c1a21mr6872199eec.14.1797781278613;
        Sun, 20 Dec 2026 07:41:18 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:17 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Sun, 20 Dec 2026 15:40:55 +0000
Message-ID: <20261220154055.2545623-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220154055.2545623-1-weihong.guan@gmail.com>
References: <20261220154055.2545623-1-weihong.guan@gmail.com>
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

From: Simon Glass <sjg@chromium.org>

Add the devicetree for the Luckfox Pico Mini B, a small board using
the Rockchip RV1103 with 64MB of in-package DDR2, a 128MB Winbond SPI
NAND and a microSD slot. The console is on UART2.

The ubi partition ends 1 MiB before the end of the NAND: Rockchip's USB
loader, which every flashing tool goes through, reaches only the first
261120 sectors (0x7f80000 bytes), so blocks past that would keep UBI
headers from an earlier image across a reflash, and UBI would refuse
to attach.

Signed-off-by: Simon Glass <sjg@chromium.org>
Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v5:
- End the ubi partition at 0x7f00000, 1 MiB before the end of the
  flash and 512 KiB below what Rockchip's USB loader reaches (261120
  sectors, 0x7f80000): a reflash through the loader never rewrote the
  last blocks, and UBI then refused the stale headers left there.
  Angelo's layout; the reason is in the commit message
- Add Angelo's Tested-by (given with this layout)

Changes in v4:
- Drop the SD card and SFC pinctrl, now the dtsi's defaults

 arch/arm/boot/dts/rockchip/Makefile           |  1 +
 .../rockchip/rv1103-luckfox-pico-mini-b.dts   | 89 +++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts

diff --git a/arch/arm/boot/dts/rockchip/Makefile b/arch/arm/boot/dts/rockchip/Makefile
index e9f9e0ac3..f1cd927e6 100644
--- a/arch/arm/boot/dts/rockchip/Makefile
+++ b/arch/arm/boot/dts/rockchip/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_ARCH_ROCKCHIP) += \
+	rv1103-luckfox-pico-mini-b.dtb \
 	rv1103b-omega4-evb.dtb \
 	rv1108-elgin-r1.dtb \
 	rv1108-evb.dtb \
diff --git a/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
new file mode 100644
index 000000000..324faa09d
--- /dev/null
+++ b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2023 Luckfox Electronics Co., Ltd
+ */
+
+/dts-v1/;
+
+#include "rv1103.dtsi"
+
+/ {
+	model = "Luckfox Pico Mini B";
+	compatible = "luckfox,pico-mini-b", "rockchip,rv1103";
+
+	aliases {
+		mmc0 = &sdmmc;
+		serial2 = &uart2;
+	};
+
+	chosen {
+		stdout-path = "serial2:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00000000 0x04000000>;
+	};
+};
+
+&sdmmc {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+	status = "okay";
+};
+
+&sfc {
+	status = "okay";
+
+	spi_nand: flash@0 {
+		compatible = "spi-nand";
+		reg = <0>;
+		spi-max-frequency = <75000000>;
+		spi-rx-bus-width = <4>;
+		spi-tx-bus-width = <1>;
+
+		partitions {
+			compatible = "fixed-partitions";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			partition@0 {
+				label = "env";
+				reg = <0x00000000 0x00040000>;
+			};
+
+			partition@40000 {
+				label = "idblock";
+				reg = <0x00040000 0x00100000>;
+				read-only;
+			};
+
+			partition@140000 {
+				label = "uboot";
+				reg = <0x00140000 0x00100000>;
+				read-only;
+			};
+
+			partition@240000 {
+				label = "boot";
+				reg = <0x00240000 0x00800000>;
+			};
+
+			partition@a40000 {
+				label = "ubi";
+				reg = <0x00a40000 0x074c0000>;
+			};
+		};
+	};
+};
+
+&uart2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart2m1_xfer>;
+	status = "okay";
+};
+
+&wdt {
+	status = "okay";
+};
-- 
2.56.1

