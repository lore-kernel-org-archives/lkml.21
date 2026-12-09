Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807548;
	b=meUGSeD3FKMPEbYcmC4IyMvYwnP8rPgF37QkiEOyQ1WchNNGWFhON5mBGBlTLbVVYy8b
	 2gfRFV5n+HSq+vn31m4Yg3Qygayk0CnsJjb3PyrgzRg8L3DRWxvPQLWEnJFNoWsFdk6y8
	 GJ5fQUmv5Xb03BQ7YJ+cxS2JV2/p6q4cANU1DhUtNy9FWMBvNEcLXMxL9hDO78J2aWLCo
	 32xJrBdPX2iZTOSnr/t7OcfaDVPeSX8c9HbprBeIfMmgRyxN8QUzCzcWXD4Vu34kda81P
	 eHL4i0EgikfCzIwSR0UUaWhHiPRkVFckdnOjka4FWGgVMLm5xNOEivI//paDgPjNwjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=chM+lUCWTz/GUIQH4ncpzGwQ0NMhyq9TFOGPALyYdTg=;
	b=XlohliB4iyAsQqBMom7fjd09Fd38VB0ZpNYrpHLZAB7R6B0s9pRE5F7RhioYjx1vpMAB
	 zknakoWrBKe06Q4vSFfPiXiOOJNK8WR5n2LVuigCXbIbyuGE0t7+m52Aq5nL41yjb5FgP
	 mQwDHeb/Mh0LSt/iWW69Mzjbgf87NXD5fQh34e5MeYOzgYeFW15TPwcVQfD+wTaFY1QDD
	 oeiuDENmr6qvPMQXOfIijAppcxuUWwbheppC69J0hEGw2X8B5+nFK55ewLWdiA5F3rczr
	 GiVoyt82j0cfwzH4Iqnfw+aedkSxiikPCHk77hohfpI+0xfYETob/VvnnJDD21o32Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HF+9iG9+;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E88606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E88606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HF+9iG9+
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so4152845e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796807546; x=1797412346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=chM+lUCWTz/GUIQH4ncpzGwQ0NMhyq9TFOGPALyYdTg=;
        b=HF+9iG9+FxPNG7EtIDBNpvoeX36JvysyOHJyibh7WO09ZPIWpKpmzAnFdmlsDQBLfC
         1ITyowKMqQ83CCqAMz5u7Mvs3q3syCB/QrNRHbkjwxmJRN6X5IZtnbQ+e9zNC9ipAF59
         6LYJ9619dbZse9hcFzP7XSEIUA7TWQgYegzDfF5CndXMzSJ9S5t1MWtKHKGXigx7w10d
         YWg7C9Fb1W9eMwu5C4h151NDLwKNo+hZQzI7KJqgwfz83CJJK3bjZQ1BTUgZY33/mwPG
         ICq/skabah9b9SNJG6RJSKRGmMYUdVVp/xGgpTd3lz88Rd1fn7ZJtLgUk7OCBKWhxyDu
         0e+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807546; x=1797412346;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chM+lUCWTz/GUIQH4ncpzGwQ0NMhyq9TFOGPALyYdTg=;
        b=LD/qqn//Tg4NGRKRJKRK0BBHpFehO9Ejj5j5uut328UAr7TBC7fKscPGD3rcQR+1uk
         euPw1T9tih83braoyo/tDvufhzKu16mASlWWVyLD0B9FB8JT47pEkqES2CiqDl0QV3sH
         04r1mWFmcsZdA/w9PitOH8qUU116i22My7A9lURYUdekg9dqv2B9uJ9fFrtKKfEnFri2
         MvzUmcPLHyofqr2Sos6orIMDqz/MbUGx20v+FeIxIVmjoHc2VSHkEghcmAWzMMpFptAF
         kdw0LIX3w2OQeF1r7gmcfYkVBNzwAFSNlKgqqjksmD/3tYnXe3VsLtW7HfBczBhXvEd/
         xGMQ==
X-Forwarded-Encrypted: i=1; AL+hErEdZSAI4A00EhIj+qrj0ZzoPRex+zGFsobhm+y4O1Y4DxBnHyyTQt8Eb9CwRVxluPMv8/k0pX8ghoUdJqs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XaygJ2xydbAh3nXK3xOdemQmgsjCI5B63JnNtq/wSCuypa4iP
	Ss8nwYOMF+FcUCtwqnimqWEQUIuafKx7NcttKQz+5x1cYXA/R/2+0XJSuQqQ9lPwTo8=
X-Gm-Gg: AZFdTZdWtF4flgNSTWps9sZgLrufaVv7bZc7X7h2sIXQZaU5E1s94dNvDDSRViIO5Tn
	SKrL1gTRBB5SHE2hj/gNMuhyVL23HN1xCHshFkZ1ujentxVhFV0S4Fx+Tdg53YtxZQCjowxlxl/
	tSEV+cb6B1ai+t3srXJogIJ0j0DGWjsOPvZgoYmSD7Fn+aXSGaQycSXNyssq5s4ZwXD8+vuCU6w
	0kviBnROGbcgDqHqBjREMxRS8Gazs3TFzNc/ElF8kFLmtW79jjbR1lbcCykQkSG/jtu++2dTC8A
	jjCfkomi/hsMJxfJM7ZQ4boSHMnZdV1/eTvZZgLfdQrjMF1ARJTgJGkf1IjAU8/8NVgfGX4/4dP
	V+fA3fIknZzRtgqkgoA9lnODYARKG1be4Vve8faMR3clI7XXQ8yhOf9Z8BMRMDwuDXYvAu2tJGN
	7qaBy3V+AZZGHfDDqxtIkFAS/f03sU/6WpOozt7WcL0iI01zx/WZBtXwXtZvWNI+lW1byh7AD72
	JXnETjxlb/TyxttYel4i5AHFTUhhT+MtDROdOTVzHo3rgh5k1XZK4s26qZgUL7zp7PRC2zcZlQX
	gkdMRh2qulMSfKJUtBPrJ83QsLzvIZZsGkVoKHrh0KPbXFBuc1b04yDbN4us7NWuH3DSgG9TOgy
	Fodn0JiTc1KwzIj3akT0KovVJZI2ImQ0=
X-Received: by 2002:a05:600c:1989:b0:4bb:e751:e04d with SMTP id 5b1f17b1804b1-4bc0ed1bf00mr40021125e9.13.1796807546086;
        Wed, 09 Dec 2026 01:12:26 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11c83ca8sm20606485e9.1.2026.12.09.01.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:12:25 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v4 0/2] arm64: dts: ti: Add support for bytesatwork byteENGINE AM625
Date: Wed,  9 Dec 2026 10:12:12 +0100
Message-ID: <20261209091214.674690-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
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

This series adds Device Tree bindings and board support for the
bytesatwork byteENGINE AM625 System-on-Module (SoM) and the
byteDEVKIT carrier board.

The byteENGINE AM625 SoM is based on the TI AM6254 SoC and features
LPDDR4 RAM, eMMC, SPI NOR flash, and RGMII Ethernet PHYs. The
byteDEVKIT carrier board exposes interfaces such as Ethernet, USB,
CAN, UART, I2C, and an OLDI/LVDS display interface.

Note: The display node references the "youritech,et050wv05" panel
compatible, whose binding patch has already been acked by Conor Dooley
and is queued via drm-misc.

Changes in v4:
- Fixed touchscreen interrupt type (IRQ_TYPE_NONE) and reset polarity
  (GPIO_ACTIVE_HIGH) verified on hardware.
- Renamed lpm_ctx_ddr reserved-memory node to generic memory@9e700000.
- Collected Acked-by on patch 1.

Changes in v3:
- Addressed Sashiko AI review comments:
  - Added interrupt-parent and interrupts properties to goodix
    touchscreen@5d to avoid polling fallback.
  - Added no-map property to lpm_ctx_ddr reserved-memory region.
  - Renamed R5F reserved-memory nodes to generic memory@<addr> names.
  - Removed disable-wp property from non-removable eMMC sdhci0 node.

Changes in v2:
- Addressed Sashiko AI review comments:
  - Replaced conflicting extcon/usb-role-switch setup on usb0 with a
    gpio-usb-b-connector node.
  - Switched OLDI configuration to single-link (removed unused oldi1
    and secondary graph endpoints).
  - Kept PMIC ldo1_reg (VDDSHV_SD_IO_PMIC) enabled with
    regulator-always-on.
  - Switched CPSW ports to phy-mode = "rgmii-id", replaced deprecated
    ti,fifo-depth with tx-fifo-depth/rx-fifo-depth, and moved MDIO
    pinctrl to cpsw3g_mdio.
  - Set MMC0_CLK and MMC1_CLK pinmux to PIN_OUTPUT.
  - Added EXTINTn pinctrl for tps65219 PMIC, moved backlight pinctrl to
    lcd_bl, and moved touchscreen pinctrl to touchscreen@5d.
  - Switched remoteproc/mailbox setup to k3-am62-ti-ipc-firmware.dtsi.
  - Renamed main-supply to regulator-vsys, removed status property from
    dss_ports, and dropped custom/unused aliases.

Frank Obergfell (2):
  dt-bindings: arm: ti: Add byteENGINE K3-am625
  arm64: dts: ti: Add support for K3-am625 byteENGINE on byteDEVKIT

 .../devicetree/bindings/arm/ti/k3.yaml        |   7 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/ti/Makefile               |   1 +
 .../arm64/boot/dts/ti/k3-am625-bytedevkit.dts | 329 ++++++++++++++++++
 .../boot/dts/ti/k3-am625-byteengine.dtsi      | 290 +++++++++++++++
 5 files changed, 629 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi

-- 
2.47.3

