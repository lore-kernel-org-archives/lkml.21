Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735307;
	b=0+IO5JDIqsUQvEYuT0EP+0TnwBuMhBaTWW3Dbs8RgzaHqinZjAqGvs835Lxsk3lFH6Cw
	 3fWmebNQjtdiWH0H+wqhaZuz0NkNvOc8wxM2EncoPhdbR+KgnCT3rBem70CQU/FRQbKDH
	 11D3Y95pD+PhDNfgUBnHxQ9hxrO2HO33yFua5XXoZkKXBWVg9J4blv/dhYAfVm+lQi6+j
	 /Frn7JcPZ8G6w3SSJux8F2OxkG7xLfNqadvaca9J5k8FC2MiM70TvXYrYKZJxUA9pNekQ
	 IB/7nGKDPIAR1g1rIMMCZnNX86oFpl6c0ni4/CBKqC1qBZz1lLdyA5t6/bwyR6eFcLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zTdT0j68S7S5gzAW4BRzAnt5VNEgkak+pJhvbds0v48=;
	b=efdFhDwPafJPToTyvFE4+8qhYornmiTMQKP4LAq3GZ38tdN/SItHKQjz8cq19Zc74p9F
	 q5rlJKkkzAE4ViPHTFw5ErXvyjXSJ/6ZNqSMU4Uu/0SdkTwfBlsekiFB30x8CC4Da7ZXf
	 TmQUKhv80LVuC5t4Yj/baTgqV9lXltf+w6+ev1efaqyhxfc6JqdXfrW8YXgIzKHS8s7SF
	 ImTKYjJDe1THiVomgTaQXxnNHV2v9+DXS0kADdisq1bFJInJH/2bIHXghPNUZjT55DscD
	 +APiozmjNVyabO1iH0VBRUHJqvcJFgRnk9aVBql8CO6la/gEQRQ+/0uK7kvZ9zYI0OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uOqRkSw2;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08190606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08190606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uOqRkSw2
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so44198295e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796735304; x=1797340104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zTdT0j68S7S5gzAW4BRzAnt5VNEgkak+pJhvbds0v48=;
        b=uOqRkSw2AgbTbs4+0EA8eGTQ2wQ29Pc0oqJS+qNU3SFnicKf7I0fziKu7B199Hgd0u
         Rl6SQsmUheXYFv2Vh9h8OmXOtohu5VyiYnvKQM4kI6dqTM8DKl4NQ8G2Yk6XuWlu5+90
         JNazrGtYX0+49MYA6N+rvkBdvJDV4aKALqT6ZeJv7nEL3dkGqaJpH9TVxnJ4qnZdl9gp
         o4bF59RMf1nLptg/Qa/p2DhHUDujDQFWEpl2R88CgdywPFetpbsdVfou+ZPou39hyI88
         DABV6j//RE0lrE6PNdTGNVlnA4y1OLzyq4hfBMI2i8iVZlNBUtNY3br3DUhHst6jiuU2
         VlSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735304; x=1797340104;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zTdT0j68S7S5gzAW4BRzAnt5VNEgkak+pJhvbds0v48=;
        b=e4l1lu6PPkeXHQTpBLDaZQ0lZw34rnHG4AtAWhN3P7vzoXYLc8SoOWaqn6eO6V5Up8
         pFqTWpfGTG7nBL0gnVSWCfnmaIEkczyfhCYsGaYULFVvXnblUrrGWJvYWItXQAmeHofL
         UIFifDVuDITWe28m3xp41V4Lmzgtxkk4E5jzA3pcOnztnnukD4Lfwt4YezCkUreoEQ/4
         1nEhK4tKvLDaRj/Z/B7SP7KFD3JgCzmd79AiN2ZOKXaFBEBypbSj4Cfq3t/CgCOjXPtD
         4oyMxi6ead7+3mn4rQTZLB34+KWGxsSVaD1vnSRIayZIEy1PRUj2d5xG86/Poh34eKah
         LyDQ==
X-Forwarded-Encrypted: i=1; AL+hErEGHnlowMIB4ISzkXNVXldJyvVs1a7H4JMe0tcId+VZwblnYJMB0X8gEyHVcpyiFmVtbOK40sgl4LVVnps=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aKbGDSbs1gNl9BTyLc37jWnfoXS2xRDR9DxxcE1NRxAIkkOtT
	BrwfJrNVn00yI5nKD2L0/kQWPBGELSD1oYPI67Sgi2It+mi1YMvnvDOUO4hjVTBJ3TI=
X-Gm-Gg: AZFdTZfgeUz0UoZ/BpThaSEnLagftVgukZfL5PhwoBZxrWG/nB5zgFuAZFSLjScc2dT
	kBmmFYCbMQP9Rhto71wstwjiNid74LxjabyiZm215zPkZ721tcUUEtiUr9pHPu3yRNQdJSIK+Wq
	UNIb0r2+rJzSbPHvl9+bPBekRc1EwEPkWcEm1/WB04hhFAnY/1d3qXI13uOJ+zMbBgIZmRKDX8H
	fqIA28rxiIlFec5mzUUmr+WxLWF303qhSlxM7itrzN6IFeT36vrz07RBfiwcOoyt9Kx40Udlu1c
	OXO0CpRy7V+lsBCcieWFa9R+8fb34FCPogn1ULdlVUZbWev9oT6C9P1oUIgYIBaCkGFJP+m5/og
	IhQlx+ywgQTXuwDIfCxjNofmQZn+X2EdlPkq/tvEcoRRksYKEp1H7CmoNC9sfI8/zeWyjE+VNFn
	5wVJ4g72/rx1POHBRnxkgpb1oVXZBDQBATAATtiIAxSZev+UBe31vqcFHE8DeEQFc+fFyJh5rTQ
	OUHDsLZNknnBRfaYDLkFBSLTEwX4A2cfaflD4fI8Vu3LLKlgu3aFxERanRoExeIOyP27NItANfV
	z3cQIOyBfX5jiwHg5S1vRDbDQp1xu+dLtAHjxf+jVG4q8884vODEUhjiQ+RJDASQqB25OB/IQLi
	ioGIpXIdjKQ==
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr279540735e9.20.1796735304196;
        Tue, 08 Dec 2026 05:08:24 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a155csm45182975e9.0.2026.12.08.05.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:08:23 -0800 (PST)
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
Subject: [PATCH v2 0/2] arm64: dts: ti: Add support for bytesatwork byteENGINE AM625
Date: Tue,  8 Dec 2026 14:07:55 +0100
Message-ID: <20261208130757.559408-1-frank.obergfell@bytesatwork.ch>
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
  dt-bindings: arm: ti: Add byteENGINE K3 am625
  arm64: dts: ti: Add support for K3-am625 byteENGINE on byteDEVKIT

 .../devicetree/bindings/arm/ti/k3.yaml        |   7 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/ti/Makefile               |   1 +
 .../arm64/boot/dts/ti/k3-am625-bytedevkit.dts | 327 ++++++++++++++++++
 .../boot/dts/ti/k3-am625-byteengine.dtsi      | 289 ++++++++++++++++
 5 files changed, 626 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi

-- 
2.47.3

