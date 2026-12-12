Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797098495;
	b=iX+zM0f22OeEzd/17vNHfEK1Mm4N0rEv2jvFH9UUkbSEBBV8Js7VLllkPGQoY2b6+6VV
	 ZlH49NpBCjc+plvE/7kp36C8JyUbmB+iwWzsPo8MOd4A6E/cDa2vkibYp1OQtCb/xGPBh
	 QY13k90fpC23LQlCl3lZuiqx6Iqsd+rguIAYkY4IR8cLaMh3KRijQ8g0vq7RyVQpA0VDh
	 aFe8Iz+sBiFBV8zm2UUDjTvRHRt7IXJy0JzuEnMIvDVKZR/Ggcm1O26uc9kYrgF88hpsA
	 tcozJ30+KsDhyY9hMAWh34hYWS5QYLRgB4rWUQo5h9pKUkI5HsE7lthjoNJLux3jHWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098495;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FEfs0HkB5i2pMwgT4fDv8hJC21HuzwW69d9yE7v0DS4=;
	b=z8Mc6lxt4N3WR6Kl5leetxll4YwmlDPjUHht6z/tg2dn4nrpjZZimki0qBvDKYs2+zlj
	 RjWo15toBwWnoAaJVC7IKsS30iXKV9+/aNAs5zgIS2z8ABbAsXQdVT8p7chSgL4F34HmP
	 MJXuTNAndj1jbvi9naVkJEt3+5CgefaltEwLpCovetT/eI7jO+X5EwKdAWeiYguhcLz3Q
	 RbznvWGG00qWB888OoyL4ihjBIjPzAb8CAEaAAO+9IIIQEuwtHRMKuJTsCWxzKGs3OI7a
	 8HMJCNo4ej+OH1KnMlzbWAc71SR7mXDq5nM19hVaJFqleMJYbTlhso6d48TNAFxCVVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvX50yBB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA965606A31A;
	Sat, 12 Dec 2026 18:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvX50yBB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797098495;
	b=vf+PuAyP16qeEU+giSapy3L1y52wcWTCQ6tPH93acWoxdcKjQLeVkRzpFvqSIF5+zv1J
	 YZKjWHzF0ZmDb7qKsNCamg7nX5XIFDAFt+cjv8L97pCNcpuwPUASaL4OAyNh+r/Qdb2JW
	 gh0DqDoBkSxHafrsYMxr0hsgomiKhU+snRvSUQRAdFsOpkjBCaHLLlKwy0IeUgHCinQva
	 Wgrw9+wHpzjzZS3gl2wty8FTfTr1D/IBGqaoG13gzh+sHRM8CTEGqn8MLMA8oYVaRC3w4
	 R01elH3ri+C7vCZ6ei30tOjktKZFd6R9rWDKdN/OMrtYXjLtxZX/wQLvdROOXFHWvhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797098495;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FEfs0HkB5i2pMwgT4fDv8hJC21HuzwW69d9yE7v0DS4=;
	b=U/anxzzT5QnzjdrmXf0XtgiJBnB1XcWgvAVk5A5nKjmnlPOPJBqgOjxjRr8334sR7DOR
	 5V/UWOqO0pjADa33CV6mvb5OactWU8IGqBu+THWsLBm7YCgK9GQ4MFkM7F1rdaK8oM61A
	 +gTbPT0wA94MHJ9mCF7sStpOzMN94f1i1McBf7h1KlpiauSDkNt8gFePdgInmAen6C71l
	 yNkazXOsGD55C3AxYNQBpdXp7RCtMIb1V6kQ+Vjsk8JpdDOFUniSJbkLMGaM6koRVWAKD
	 xf2zq1K2aWkqg2A+zAEfgVAvoReRyJZpnPPxL8IdngXCu0YGuXqxTdwNXqcdqRIc+2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF5441F01562;
	Sat, 12 Dec 2026 18:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797098495;
	bh=FEfs0HkB5i2pMwgT4fDv8hJC21HuzwW69d9yE7v0DS4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=PvX50yBBYqu8VKh994UGDigWbjB9lIvFV/Hl30QexiMxkIaXtharbuyLEpEsesPrZ
	 iJnG39i9G0rCxEFb+tcd+1V6KVcoMvn2ccLcdP5znW8Aid8jY8aJeMvZRtnaBWMjVi
	 P+MPDq+8bA729FORd+jTrpO5qYOAgWw8DvII5bCPsjKAGQbE44wxheQ5BRzdKO7LRc
	 rXOmspDlQCARLiXT0ZrjLRKgm/fVgYG8aXBhugt1RZH1pfN8vehxHTBHgns6mGczj1
	 sKvxbYn5/I++aIUqWxXQKcu2gDp+bzez5k0DlBBCjHdiH5ezEwj+bfBr8+Oc03ZeWs
	 MryjXQfdO58BQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 313B552FDB;
	Sat, 12 Dec 2026 18:01:34 +0000 (UTC)
From: Shashwath via B4 Relay <devnull+shashwath.manjunath.gmail.com@kernel.org>
Subject: [PATCH 0/3] EDITME: cover title for b4/n94ap-dts
Date: Sat, 12 Dec 2026 10:01:19 -0800
Message-Id: <20261212-b4-n94ap-dts-v1-0-77da2825c743@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMMQ6DMAxA0asgz1hKDI0KV0EMEJzWHQKKASEh7
 t7Qjm/4/wTlJKzQFick3kVljhm2LMC/h/hilCkbyJCzZAnHGmNTDwtOq2LwTxceRDaYCnKyJA5
 y/HZd/7du44f9ej/gur6TbIARcAAAAA==
X-Change-ID: 20261212-b4-n94ap-dts-fc86f5221f03
To: krzk+dt@kernel.org, conor+dt@kernel.org, robh@kernel.org
Cc: Shashwath <shashwath.manjunath@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797098486; l=9773;
 i=shashwath.manjunath@gmail.com; s=20261212; h=from:subject:message-id;
 bh=kOJ8AcvJn+gCdDK+McmJpC6k9kyFmKhp/g8awUFoNfQ=;
 b=b4cR79O3MkLb99O/LkrOWyNO7vP+jbIvmJlqPhgmvlAqwVrJR+0bskTKHl+e6Ap/4NgJTvZtM
 T5VE1bY9E+WDsw2//gFREDFZN1iALHSgSXmSg/KTbsT4bpHgptEMo70
X-Developer-Key: i=shashwath.manjunath@gmail.com; a=ed25519;
 pk=OqQm/YEIYLuONoRtwHHf3VSE6Jg4wn21ww0OWzg6Wgg=
X-Endpoint-Received: by B4 Relay for shashwath.manjunath@gmail.com/20261212
 with auth_id=1852
X-Original-From: Shashwath <shashwath.manjunath@gmail.com>
Reply-To: shashwath.manjunath@gmail.com

Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>
---
Shashwath (3):
      dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S device bindings
      ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X) device tree
      ARM: apple: Add S5L8940X (A5) SoC and driver support

 .../devicetree/bindings/arm/apple,s5l8940x.yaml    |   23 +
 .../clock/apple,s5l8940x-pmgr-clk-gate.yaml        |   20 +
 .../bindings/display/apple,s5l8940x-clcd.yaml      |   20 +
 .../bindings/gpu/apple,s5l8940x-sgx.yaml           |   20 +
 .../bindings/i2c/apple,s5l8940x-i2c.yaml           |   20 +
 .../input/touchscreen/apple,z2-multitouch.yaml     |   20 +
 .../bindings/interrupt-controller/apple,aic1.yaml  |   57 +
 .../devicetree/bindings/mfd/apple,pmu-d1881.yaml   |   22 +
 .../bindings/mtd/apple,s5l8940x-fmi.yaml           |   20 +
 .../bindings/phy/apple,s5l8940x-otgphy.yaml        |   20 +
 .../bindings/pinctrl/apple,s5l8940x-gpio.yaml      |   20 +
 .../power/supply/apple,s5l8940x-hdq-battery.yaml   |   20 +
 .../devicetree/bindings/serial/apple,s5l-uart.yaml |   21 +
 .../bindings/soc/apple/apple,s5l8940x-pmgr.yaml    |   20 +
 .../bindings/spi/apple,s5l8940x-spi.yaml           |   20 +
 .../bindings/timer/apple,s5l8940x-wdt-timer.yaml   |   20 +
 .../bindings/usb/apple,s5l8940x-dwc2.yaml          |   20 +
 .../bindings/usb/apple,s5l8940x-ehci.yaml          |   20 +
 arch/arm/Kconfig                                   |    2 +
 arch/arm/Makefile                                  |    1 +
 arch/arm/boot/dts/Makefile                         |    1 +
 arch/arm/boot/dts/apple/Makefile                   |    1 +
 arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts      |  792 +++++++
 arch/arm/include/asm/apple_boot.h                  |   50 +
 arch/arm/kernel/entry-armv.S                       |   10 +
 arch/arm/kernel/smp.c                              |    3 +-
 arch/arm/mach-apple/Kconfig                        |   30 +
 arch/arm/mach-apple/Makefile                       |    4 +
 arch/arm/mach-apple/apple.c                        |  441 ++++
 arch/arm/mach-apple/apple_pmu_clkevt.c             |  271 +++
 arch/arm/mach-apple/apple_sof_clkevt.c             |  201 ++
 arch/arm/mach-apple/apple_wdt_clkevt.c             |  243 ++
 arch/arm/mach-apple/font8x8.h                      |  109 +
 arch/arm/mach-apple/j1_earlyfb.c                   |  171 ++
 arch/arm/mach-apple/p105_fb_dbg.c                  |  212 ++
 arch/arm/mach-apple/p105_fb_dbg.h                  |   22 +
 arch/arm/mach-apple/platsmp.c                      |  224 ++
 arch/arm/mach-apple/pmccntr.c                      |  117 +
 arch/arm/mm/alignment.c                            |    9 +-
 drivers/bluetooth/btbcm.c                          |   15 +-
 drivers/clk/Kconfig                                |    8 +
 drivers/clk/Makefile                               |    1 +
 drivers/clk/clk-s5l8940x-pmgr.c                    |  514 ++++
 drivers/gpu/drm/Kconfig                            |    2 +
 drivers/gpu/drm/Makefile                           |    1 +
 drivers/gpu/drm/apple-sgx/Kconfig                  |   23 +
 drivers/gpu/drm/apple-sgx/Makefile                 |    3 +
 drivers/gpu/drm/apple-sgx/apple_sgx.h              |  249 ++
 drivers/gpu/drm/apple-sgx/apple_sgx_drm.c          | 1378 +++++++++++
 drivers/gpu/drm/apple-sgx/apple_sgx_hw.c           | 2497 ++++++++++++++++++++
 drivers/gpu/drm/apple-sgx/apple_sgx_kms.c          |  756 ++++++
 drivers/i2c/busses/Kconfig                         |    4 +
 drivers/i2c/busses/Makefile                        |    1 +
 drivers/i2c/busses/i2c-s3c2410.c                   |   23 +-
 drivers/i2c/busses/i2c-s5l8940x.c                  |  557 +++++
 drivers/iio/accel/Kconfig                          |    2 +-
 drivers/iio/accel/st_accel.h                       |    1 +
 drivers/iio/accel/st_accel_core.c                  |   91 +
 drivers/iio/accel/st_accel_i2c.c                   |    5 +
 drivers/iio/accel/st_accel_spi.c                   |    5 +
 drivers/input/touchscreen/Kconfig                  |    5 +
 drivers/input/touchscreen/Makefile                 |    1 +
 drivers/input/touchscreen/apple-z2.c               |  808 +++++++
 drivers/irqchip/Kconfig                            |   13 +
 drivers/irqchip/Makefile                           |    1 +
 drivers/irqchip/irq-apple-aic1.c                   | 1078 +++++++++
 drivers/media/platform/Kconfig                     |    1 +
 drivers/media/platform/Makefile                    |    1 +
 drivers/media/platform/apple/Kconfig               |   18 +
 drivers/media/platform/apple/Makefile              |    2 +
 drivers/media/platform/apple/apple-h4isp.c         | 2315 ++++++++++++++++++
 drivers/mfd/Kconfig                                |   15 +
 drivers/mfd/Makefile                               |    1 +
 drivers/mfd/apple-pmu-i2c.c                        |  388 +++
 drivers/mmc/host/Kconfig                           |   11 +
 drivers/mmc/host/Makefile                          |    1 +
 drivers/mmc/host/sdhci-apple-s5l.c                 |  522 ++++
 drivers/mtd/devices/Kconfig                        |   18 +
 drivers/mtd/devices/Makefile                       |    1 +
 drivers/mtd/devices/mtd-apple-h2fmi.c              |  656 +++++
 drivers/mtd/nand/Kconfig                           |    1 +
 drivers/mtd/nand/Makefile                          |    1 +
 drivers/mtd/nand/apple/Kbuild                      |   25 +
 drivers/mtd/nand/apple/Kconfig                     |   34 +
 drivers/mtd/nand/apple/apple_ftl_main.c            |  553 +++++
 drivers/mtd/nand/apple/apple_ppn.c                 | 1417 +++++++++++
 drivers/mtd/nand/apple/apple_ppn.h                 |   45 +
 drivers/mtd/nand/apple/sftl.h                      |  515 ++++
 drivers/mtd/nand/apple/sftl_format.c               |  222 ++
 drivers/mtd/nand/apple/sftl_lwvm.c                 |  152 ++
 drivers/mtd/nand/apple/sftl_map.c                  |   63 +
 drivers/mtd/nand/apple/sftl_mount.c                | 1231 ++++++++++
 drivers/mtd/nand/apple/sftl_port.h                 |   34 +
 drivers/mtd/nand/apple/sftl_write.c                | 1206 ++++++++++
 .../broadcom/brcm80211/brcmfmac/cfg80211.c         |   58 +-
 .../wireless/broadcom/brcm80211/brcmfmac/common.c  |   24 +-
 .../wireless/broadcom/brcm80211/brcmfmac/fweh.c    |   20 +-
 .../wireless/broadcom/brcm80211/brcmfmac/fwil.c    |   40 +
 .../net/wireless/broadcom/brcm80211/brcmfmac/usb.c |  198 +-
 drivers/phy/Kconfig                                |    8 +
 drivers/phy/Makefile                               |    1 +
 drivers/phy/phy-apple-s5l-usb.c                    |  674 ++++++
 drivers/pinctrl/Kconfig                            |    7 +
 drivers/pinctrl/Makefile                           |    1 +
 .../pinctrl/pinctrl-new/pinctrl-s5l8940x-gpio.c    |  541 +++++
 drivers/pinctrl/pinctrl-s5l8940x-gpio.c            |  629 +++++
 drivers/power/supply/Kconfig                       |   16 +
 drivers/power/supply/Makefile                      |    2 +
 drivers/power/supply/apple-hdq-battery.c           |  287 +++
 drivers/power/supply/apple-pmu-charger.c           |  416 ++++
 drivers/regulator/Kconfig                          |    4 +
 drivers/regulator/Makefile                         |    1 +
 drivers/regulator/apple-pmu-pwrsw.c                |  168 ++
 drivers/spi/Kconfig                                |   12 +
 drivers/spi/Makefile                               |    1 +
 drivers/spi/spi-s5l8940x.c                         |  476 ++++
 drivers/tty/serial/Kconfig                         |    2 +-
 drivers/tty/serial/samsung_tty.c                   |   44 +-
 drivers/usb/dwc2/core.c                            |   15 +-
 drivers/usb/dwc2/core_intr.c                       |   14 +
 drivers/usb/dwc2/gadget.c                          |   75 +
 drivers/usb/dwc2/params.c                          |   18 +
 drivers/usb/host/ehci-hub.c                        |   11 +-
 drivers/usb/host/ehci-platform.c                   |    2 +
 drivers/usb/host/ehci.h                            |    3 +
 drivers/video/backlight/Kconfig                    |    7 +
 drivers/video/backlight/Makefile                   |    1 +
 drivers/video/backlight/apple-pmu-wled.c           |  117 +
 fs/hfsplus/Kconfig                                 |    1 +
 fs/hfsplus/Makefile                                |    3 +-
 fs/hfsplus/decmpfs.c                               |  366 +++
 fs/hfsplus/hfsplus_fs.h                            |    7 +
 fs/hfsplus/super.c                                 |    8 +-
 include/linux/apple-pmu-i2c.h                      |   19 +
 include/uapi/drm/apple_sgx_drm.h                   |  263 +++
 init/main.c                                        |   93 +-
 kernel/fork.c                                      |   24 +
 net/bluetooth/hci_event.c                          |   10 +-
 sound/soc/apple/Kconfig                            |   14 +
 sound/soc/apple/Makefile                           |    3 +
 sound/soc/apple/s5l-audio.c                        | 1046 ++++++++
 sound/soc/codecs/Kconfig                           |   17 +
 sound/soc/codecs/Makefile                          |    4 +
 sound/soc/codecs/cs35l19.c                         |  408 ++++
 sound/soc/codecs/cs42l63-seq.h                     |  394 +++
 sound/soc/codecs/cs42l63.c                         | 1220 ++++++++++
 146 files changed, 28557 insertions(+), 44 deletions(-)
---
base-commit: adc218676eef25575469234709c2d87185ca223a
change-id: 20261212-b4-n94ap-dts-fc86f5221f03

Best regards,
--  
Shashwath <shashwath.manjunath@gmail.com>


