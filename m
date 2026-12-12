Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797058459;
	b=phiJh2hjCkDy4sJS+pgHQq32p3LHz4pyTZwgsoBE6BXsHyBvEVIR2eD6biUTwrGy7tU6
	 TArJ8Ns2xy2nJDona3ipYBfVn6H/qi9wETKCDlyE6S15urFzABsHShdRXpyIl6E/rv1aE
	 ANeqjhpiz0ngCd5HtJRYUpgVSfqpmeLqQqBiqrFxP/bm2CvxL63Ne2X0XsytRkXbkYUvr
	 c27yyVLxSPqhMO2S+yDE+5EF94/tP5/TWNIieXGWC6Aa7Q+jjgYaE1rIbj9BtyHxjSbT+
	 V7AAERAuekEHKtJGsj0BoVzP+OS4lxOZHYfFvqiWryYPqT9s/j+112CmaSBTaZwMWdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058459;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=tM23fHQgkd/4ejwCHBnyRvWSJghJMqNeRsW5oHGscNg=;
	b=hM1Ch6CJxs2OS8oQRX6CTxvrBibYzJV8PS/0mlXAszCNz7PfvGnCRa0DV7GRUZPBeOvn
	 WFAv/Ilk7Eod6fEOFEA7ase5a+74T8xvCdsncspboce5wNyGZ9fgcW/XijoeuKNiIbLor
	 mSkXiYSodt+kDXK2iyMe1xJmEn3KwjYCTap7GqahnMmsRziWbvfIndFjlUyxNW5ZcuN9x
	 yaUe4znHBb5ek1Jm2LDh/SF2LqxxoQdvDfPRm8r6Q4EVczUUyl0f1gwR1MitiaElgNgjb
	 uX1RwJmc79vCbMdZA2WXnSWgKBcL3bkZ/dwshj4SbDVm0QltUxC7lBCt8XHuEbJJs4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjSEuz0I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828F2606A31D;
	Sat, 12 Dec 2026 06:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjSEuz0I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797058459;
	b=ESmybOTSppv37sH7TEuj4Xr88zcnIdS1kzCPrJvsFq9wFudzx3aiOaO7J1zdw5UVJ8SS
	 8VWdqjNDJ8c0Oyi8geEtWioxcrxoFASyk8TOPw2fl4eeynUZKKuDUZJti4xTkns7oGfy+
	 gjBo/PN99vLtrd5rmoX5c/fR6NEESeN18Zwk28SUn1QLFeBqLjH7iyQBuVzyLdSnIba3+
	 XvqTXdY814tzZNc2mrkIDTWbMDONeMbmPYEMp4X4rHfqjEzDuH7UEHkn679B11EnY9OCM
	 etr9fCxDRoJ8SOvk36xAnKDpqCiG6BDHgemm2Jtt40KEaie7eBp28pEsantHDLTslfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058459;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=tM23fHQgkd/4ejwCHBnyRvWSJghJMqNeRsW5oHGscNg=;
	b=ei1ycZ5KI4DTN03L1qxs9EPpVgA5G0xHW0Inj73tinyN1z3eLANHHxr/Rjwwny1fPj9K
	 vU6ifkq7x11wG8xf37DabFMlMWl+uir6a94FaWwupxRiP5vxUTCSDVud4P5zU6RTW95Ti
	 k/xjzR0ochqeCxl/qyQX5dLK9Mg6RguEBc2e3MlXCqrgr7g3KiJ6bV3566PTaapl9D8OJ
	 wz1kQ+uNF8boe6NJHrjh2uqQgWOuDEDZlFjSSOoVZyrRDtHWYwvw06bmy+g9rxP7YzV1E
	 Qv1w73UZVgIArm04QQEiPdXDaX4agMCUeTYaBL+olLsUtu/96+vwVERdk7eIIXWb0xg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5DCAF1F00936;
	Sat, 12 Dec 2026 06:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058459;
	bh=tM23fHQgkd/4ejwCHBnyRvWSJghJMqNeRsW5oHGscNg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kjSEuz0I5IHGP3PFetAnpwcCYeaS+b34Hi65ejBzlAa82lpBNpgfS3hteG5OVgTf8
	 MtXuxLA8vj26tRLzi3jXl3RV9U/u1p/mNWr+Z+0EuodXmUPEljdwYwvQbh0rGTm9DB
	 FxmVDjrS6SWScf+6/T91I9lFvErlPCijGGB/FiLbNAFOAfBunWSWfvNQC5CiRTDGRy
	 /2CGrZAVUd5JKYLfp+X70T/3jDgzRL+s8+jmREa79v8MkA3eSuA2+jyjHTrrIMO3Au
	 B+IMm3oo7Oe2QpvpDH8tFgP6coxnpgNgeE2Fh90h4Qh1bbuils66KWEBoeLezs2Nr0
	 u5ASw6EQlcwTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B416B52CF4;
	Sat, 12 Dec 2026 06:54:17 +0000 (UTC)
From: Shashwath via B4 Relay <devnull+shashwath.manjunath.gmail.com@kernel.org>
Subject: [PATCH 0/5] EDITME: cover title for b4/n94ap-dts
Date: Fri, 11 Dec 2026 22:53:24 -0800
Message-Id: <20261211-b4-n94ap-dts-v1-0-01c7eb3459b1@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBBA0avIrB1wQgi0VykuYjJpp4tUMipC8
 O5Gu3yL/ysoF2GFZ1eh8CYqv9xAfQfh4/ObUWIzmME4MkQ4WcwP62eMi6JNQ3DkYrLGQ0vmwkn
 2e/ca/9Z1+nJYrgccxwmHIXYbcAAAAA==
X-Change-ID: 20261211-b4-n94ap-dts-4f0c616df42a
To: krzk+dt@kernel.org, conor+dt@kernel.org, robh@kernel.org
Cc: Shashwath <shashwath.manjunath@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797058453; l=9930;
 i=shashwath.manjunath@gmail.com; s=20261212; h=from:subject:message-id;
 bh=FGkQce2ljkyMvW278s6R01nQc9u8XYYoQMlKslOVewU=;
 b=a6CiLvwgmUSObmtYD+BOn0ZOYGFkrpBHgXrExd8xwS68eF647LkVvruSNVHEqMZ/rNzmm9SDV
 7af5cluCyQ8BEm1K/RrjUywgdg+tfg6+v0eGRjP2DEZDVdYjQDquLkd
X-Developer-Key: i=shashwath.manjunath@gmail.com; a=ed25519;
 pk=OqQm/YEIYLuONoRtwHHf3VSE6Jg4wn21ww0OWzg6Wgg=
X-Endpoint-Received: by B4 Relay for shashwath.manjunath@gmail.com/20261212
 with auth_id=1852
X-Original-From: Shashwath <shashwath.manjunath@gmail.com>
Reply-To: shashwath.manjunath@gmail.com

Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>
---
Shashwath (5):
      ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X) device tree
      dt-bindings: interrupt-controller: Add Apple AIC1 binding and Makefile
      dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S device bindings
      ARM: apple: Add S5L8940X (A5) SoC and driver support
      dt-bindings: interrupt-controller: Fix apple,aic1 schema and compatible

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
 arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts      |  801 +++++++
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
 146 files changed, 28566 insertions(+), 44 deletions(-)
---
base-commit: adc218676eef25575469234709c2d87185ca223a
change-id: 20261211-b4-n94ap-dts-4f0c616df42a

Best regards,
--  
Shashwath <shashwath.manjunath@gmail.com>


