Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738015;
	b=iXXRZzoDoT6k1QXMy+cky85mA9DT9zafK9jxMkbS1qrAr2d0kXy+wL2ihug34okarInl
	 cnftzZLUQv+r1gU/lErofCzJHWjGj3focCRjWFwX+0QjcgsP0FaH3Snf8b1KU7KdsTRHk
	 LS7uL0dNa9XTpdU3BY5SkyXgpDkWj9N0RhW+dOOedmPUJ4PJseJ3q+is04cfWt9niuWfV
	 ZoczCVs9uxvlPE8hZYWlY8AF7iUe5S6SKA3G7zW2HTrpt9akhmjEiLhePRNKMxjiLJzVA
	 vG25jKur6qih8tNBOBTVg5srFO9zHvmZ2UxGNi2mTcXb2OclD2yhZq59NkYVy8TE1Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mi6IfmgR+Jy1Ds9PitqH11rbpZckqaR+o7P807DvZb4=;
	b=w22BcZn+v7dQ54FanAV/+a/ZoQvdYGuQ71mWOM4b4LG5qNnL+VBCJYIsRvxCG0HaVZse
	 R846vNabzV1Z5EvsbGvvs8j6BZqEnHSkVkDzpxFGI3xbGwRYJfMtdP4ppyqnm/NVBFkCE
	 cStgukodHU4C0dQrVNWM5+0cL+vReArBB9qSCrNedsOJ/4Y326x9bgivnavYPpzKN1EIT
	 sup0PDLgho5JdsV1tKZ2kHrG68ujR8SGuV+Cvn2j3RaLCHzHqAqH8FZKK9Lv+HwXvzvUB
	 5fDF09GtHU12WkPhWJtmoV/rwrwhYQYi23Dpxmj4aaYuboCvnwPYvODwQ/WWldANh0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="bV/aVAFb";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CDE606A339
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CDE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bV/aVAFb
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc0b0c5eefso4095755e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796738012; x=1797342812; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mi6IfmgR+Jy1Ds9PitqH11rbpZckqaR+o7P807DvZb4=;
        b=bV/aVAFbt13ByZ9Zlfww2ZAujZMtmPX9K09DyOgSHKHZFkD+VCHJ1+UXv1pl5YN+7o
         hS+T2dZHLsUka5JdIWUDiecB32kkGxu+baFkMTMqZO9ASc7ARgNOgkBpkkamjeWRuCPA
         2uQvoZVyI0xkSrrWx7+c/MinZmxbOLHiBHD8r/AaybR6v3URFfoxjRV/tB/uDqDf5a9c
         6hCzByZMaw0ccLj4PpZ78mqYTno5LGl8mFyXzJULJ2zuf8Aan7dUNAWuh2RaA5i324zf
         sHt56D0jxG9AH1/7rU2v4fZoePT9XE2MDOJ4E+t4lM+Xy0v03fX5uAGYAtx5L+YawL+A
         QfUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738012; x=1797342812;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mi6IfmgR+Jy1Ds9PitqH11rbpZckqaR+o7P807DvZb4=;
        b=k1yfAJGcNCrbIkkv6j5U92zQytdktB7KRAVG57HD7XxBDKFpqav71YLJ2Zt+l+sMs3
         mLZSX2i1unfllE0TxwOrHdG6e+woZytrLd65QlM5pxz9d6MLFaNi+XhyIeA5MFXfbjf2
         kPoU68SCXF1w7W9iwpLVr7M6Vbuyv39AfW7FsPwYCRc7WU+7VpXuat+gnEqwxPXJ1n5u
         rOf7HAToqMgltK2+qy7uJuEJF/zGZesym2dKMLKB2jgdM0ma590EbtkRZAMVwWn7MkRc
         Bj6SLiXtHLucBBzuk0+yANNlEayLtlviVhrx8/9SnC1Evz1ElVBNQqgj0ggcFz0Z3yGR
         Nnbg==
X-Forwarded-Encrypted: i=1; AL+hErHLfnuqQbnPdJiwzaqS106thnwIYdfXtO1RRjN9mxPYIZOjlje3Nu+lioZ0pYlnlDv3fPVAaktAQSu+eAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Wx3rfibjAIwB9YZRJZiBlhOnfXVXgxDA+gVl8ZUi/EY819jfc
	8xXCTrORu+rkkxqBnge/6vGvvfZ7yLqzK43+1M9cAlHcWWJFACzSUia5ShbAlk2nF3E=
X-Gm-Gg: AZFdTZcXikaFGD/D5wmG7L/hdEA1Sv+2OVA27d8G3ICgwsP39k79pnyXtTMCd5EzmZE
	IBNi7xYV9aoSuqRFp5ac+2KhMHf/5ma5xiYk+ZYmFD458P12ldhxaLq6JX5WT44ryStckMR5jSh
	HQceWpaoeNMNRqJ9aNei1f/deZXl70RfsmwPzKfbcOkKeibeL/n6iy8tEKe0ddiyTk5uiwYXSDQ
	AB1c87MTE9VAnwo686CRpSOMxfK7Tv8xDoV4yCrEa59ltLnqqCCHTVgUzzfkGyUDJ549P269OTv
	25R7YR+YbSsAYn2Eb/CRma8gsCn+IteJRSFuSevMDYT6AUXZAcuDeD2pIO5Iu8X6/nrrjb/1iNg
	/3Up0pHbOBsRHnDZ5joPYfnRb2znnkRRqYbOfu3vq4B9XZUjO3sPd01NGaeR2qTOITmX2+BTUph
	0+bQlCydte24P+vjJT+N+JAyRZxmApgFCVaG9JkLjS1I8sOoyRBMDS1fcSe2bojQCWqLvzY4Dk3
	fw/4VWr4mtc008JtAWb14Yk9Ua3xoPpxJy1j8uoeBVuWHlBuMVihcYKs0ydnEI0NMr1UmUFjfUs
	2I5ECYTIzWGMdD0h8lqu4FWEiDLg4L9Ufp2qwDRozMdsafKSQaZo+fUQ99X67G9g+7NaIpAYRSM
	eYkUEzxrDjA==
X-Received: by 2002:a05:600c:c8c:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bbeb8bda06mr292685155e9.6.1796738012574;
        Tue, 08 Dec 2026 05:53:32 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3b1easm82158535e9.10.2026.12.08.05.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:53:32 -0800 (PST)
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
Subject: [PATCH v3 0/2] arm64: dts: ti: Add support for bytesatwork byteENGINE AM625
Date: Tue,  8 Dec 2026 14:53:05 +0100
Message-ID: <20261208135307.595603-1-frank.obergfell@bytesatwork.ch>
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

