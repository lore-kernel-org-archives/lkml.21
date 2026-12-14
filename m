Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236102;
	b=YqcJ+3GCvNIchgSDY6jIRvgQ9uQuIilwGaeb0+KzSmsY5NRJZFz3TEAehen9EivHrEGE
	 LhcRg6onFqxo+aZBHy6nT6n6pFe5GVYsnaM1M1eJ+yHy4bPE9lXuvP9ygYoHuND3LsfMZ
	 xAC0v4VrE7975gEhPPt+lRFb5NC0+/7B1d+oxj9jX82Le3cZSZlJiHhSX9RKTtNkpMBWt
	 lXV4HFxNt3RgIOBseS4bv6XqG2VUAnPCjZE8GElV4sG8TLwojUrg3xJKn3Id+EihSfT8M
	 kk0GhFjO9b4mbRq3l4E8KHYvMLyLyTyYVQBGVSw35ZbvIvAcSND1RAFB7MlxFJQDsqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7hV/yPBWHHhzkibujyOqhozjvnZq4yUTObnndafWemA=;
	b=D9q8QbKhEtKqg9CP16Os+bj+oO3KdmcZCjZAEWplX3QTq/G89PmP7Q3RmiFFN7JVA6Wl
	 wm+L0quBUek9BGBI1VO+AO7B1uACmdm6rlFcrzpvJi9Njk8+kNL7im4iaOnz7YNX3T5Cs
	 8mJHPNe1YyWQVgCR2Ekko9wu6bNJ8/GpEmFhQ5quPJAL+s8aKBjeCbh8dNePlytyzt1i+
	 MAkdHRd5kSIaTpECfqcOKXushpLiCJ29VYmCReCxzrhHMY7A4sgrEe0xTCUFX4RO0FcMZ
	 7GOtIfXWEyq0KFjU1DlcjLh/sjOZeqYwPqBap3nxkrtFi6ke4++1ioOkaVZ+RYnKETg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RChpGkIf;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC109606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC109606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RChpGkIf
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1665746f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236100; x=1797840900; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7hV/yPBWHHhzkibujyOqhozjvnZq4yUTObnndafWemA=;
        b=RChpGkIfC/uPNwuX2a43Gl4C1i4k4JrV9yEnTxWz2ZqLNd+iaELnsi0/XBZHYTLhxb
         aFCu1wNAV+q562dum6hls33vZHm8XUBdUX6embwfCIYb6tpnMCL/O+bepMhcmppe6FbB
         3W5gO5eqKt8g0ist0zY7V8m+1+iQG32br0yknRWD3Bsmy1zve8YybSNZ9gsaVt5dtwwd
         +Dw40j/dzWVjVTHDUh/dKXVIN5WlkS36M2ZLLKODgtctkcOjgIwqZ7+G9rw/HMLSmyLR
         CCIMD6EKdflBu8aZbR5Fq7fQyWsHmN6k+yrGR1ILBmBraJM9YGZ9QDyJocqUQseXxsJo
         VI/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236100; x=1797840900;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hV/yPBWHHhzkibujyOqhozjvnZq4yUTObnndafWemA=;
        b=LYY+sb2UlVqSvJvI0JbH0JG84UmMQbZnuQmGNYPVSsvpnukesHy/1wlqrlQbN4axPl
         tffYDzuW8hB9NUZh2V5/k38oVJsuiigmedjj8rYJUp7gJStYeoViSP7NI63+cwJw4DFe
         aHYd2eXSZy2TkpmgldqtllYGXEgzSMJ4fWQpgDpRlfYSCSOnQ8rPhK2rrLJrOcya84ge
         eUzRqT9qv0Jvdznh5H4Nt486CiL1B6pa8gqi06dm80dkSvYpiralKJVLSeAmvbQ/tPGF
         5HKODVma+ooJv2G9UB2B8Lcjlx5/rFKnJDeW0inNCbPoLxmE5ZpS5LvyPI2ZDEVgfR/T
         H3zA==
X-Forwarded-Encrypted: i=1; AL+hErFG69ZtRkwwLa0vYmPIwT9u5n/Lk1dQXH0pea9wk42kO59dpOjw/XubiM/2HzhRP8/iCjZGOr+iWvDsqws=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2NnFrDL/RSDSmAO37NInbfjca+gZmSTdD4IRHeF37o8mwKNns
	u3/qsvtnGodHjTshDZlg7WOK+l371PghaDWF+kL1xzX7r1K8rn+STySyUW4+GI/G8G8=
X-Gm-Gg: AZFdTZdabMHo2pgjLEgAeaalKOVf5xEMtuFlbLEy/OszVjeUtU9KDrtgr7/C+kjuOfR
	f+ajttl2qRp1XpX55t226+YkAznWCHXu5q9kwpJTfkvDhJGLHzb9QKDWepVeHWUdzDW//9n/UsY
	+kYuqEBl8m6Y2F6I4WuO6dpaBlVOhO4WoJoPUeD8FPZreCcgIY2h1xsEfNzNSpqq89UCj1SWQoE
	/u+JY+GxtTHKlB7aNxhgnb7aLR87eHwUZV70WvO4lBwlvsGYT9JV2/m/spbnHerZiCfJ4LT4I5q
	1Yi56abv0fPwDHm5UwDaLL5yu/WD9FJP9Owx8NsOsfNGUk6/e/Ahm9UpSBFpm+5o5gqtu50BZuC
	u21vJSixeeJIVpMr7D0sWv0ImlMt5Vi7lcrBQ3B7fjmdyy9rlByNthPn5uDSAJzKlJHsPTeOVdr
	jn4xsKeHtHO4oQp5WQ+6bSUuIDNNyFDH/uyE188ouDzW4LYegyMQVe+8LB8glStotKKInusaHEn
	kuxI0UGaM0KeaGP6Njls+n7lAYTWpd/dZRfS3p0CPU8x3abUYmYJqwFx92YPj5/WteZ8FwPMsz4
	MJ3weMkLN8wm3KQvksh3+SPDrpkINdou8yuhMjC0THNIgi0yGPaIeV7ctfsB2zEi3Hh1iS8w1sl
	GFB6LbvQ/vYP2/8Du5mnQDM2i6MzjpcOGTl+EKQ==
X-Received: by 2002:a5d:5d07:0:b0:4a7:ed95:7c95 with SMTP id ffacd0b85a97d-4e4e87544aemr11107509f8f.51.1797236100010;
        Mon, 14 Dec 2026 00:15:00 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d64600dsm9676850f8f.56.2026.12.14.00.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:14:59 -0800 (PST)
Date: Mon, 14 Dec 2026 09:14:57 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: conor+dt@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 0/4] EDITME: cover title for b4/n94ap-dts
Message-ID: <ax-jCsUYnLgoK_Kq@monoceros>
References: <20261212-b4-n94ap-dts-v1-0-4b9006995990@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="enseafacv7xdkzzd"
Content-Disposition: inline
In-Reply-To: <20261212-b4-n94ap-dts-v1-0-4b9006995990@gmail.com>


--enseafacv7xdkzzd
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 0/4] EDITME: cover title for b4/n94ap-dts
MIME-Version: 1.0

Hello,

I'm not sure about arm, but most maintainers don't like it if you resend
your series faster than once per day. You sent four on a single day and
didn't even number them (e.g. using `git format-patch -vX` with X being
an integer that is increased by one for each submission). I didn't test,
but I expect you also confuse maintainer tools like b4 with that.

Also please fix your cover letter subject.

On Sat, Dec 12, 2026 at 10:39:04AM -0800, Shashwath wrote:
> Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>
> ---
> Shashwath (4):
>       dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S device bindings
>       ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X) device tree
>       ARM: apple: Add S5L8940X (A5) SoC and driver support
>       ARM: dts: apple: Fix cpu-reset, uart0, gyro@68, and Makefile SPDX
>=20
>  .../devicetree/bindings/arm/apple,s5l8940x.yaml    |   23 +
>  .../clock/apple,s5l8940x-pmgr-clk-gate.yaml        |   20 +
>  .../bindings/display/apple,s5l8940x-clcd.yaml      |   20 +
>  .../bindings/gpu/apple,s5l8940x-sgx.yaml           |   20 +
>  .../bindings/i2c/apple,s5l8940x-i2c.yaml           |   20 +
>  .../input/touchscreen/apple,z2-multitouch.yaml     |   20 +
>  .../bindings/interrupt-controller/apple,aic1.yaml  |   57 +
>  .../devicetree/bindings/mfd/apple,pmu-d1881.yaml   |   22 +
>  .../bindings/mtd/apple,s5l8940x-fmi.yaml           |   20 +
>  .../bindings/phy/apple,s5l8940x-otgphy.yaml        |   20 +
>  .../bindings/pinctrl/apple,s5l8940x-gpio.yaml      |   20 +
>  .../power/supply/apple,s5l8940x-hdq-battery.yaml   |   20 +
>  .../bindings/soc/apple/apple,s5l8940x-pmgr.yaml    |   20 +
>  .../bindings/spi/apple,s5l8940x-spi.yaml           |   20 +
>  .../bindings/timer/apple,s5l8940x-wdt-timer.yaml   |   20 +
>  .../bindings/usb/apple,s5l8940x-dwc2.yaml          |   20 +
>  .../bindings/usb/apple,s5l8940x-ehci.yaml          |   20 +
>  arch/arm/Kconfig                                   |    2 +
>  arch/arm/Makefile                                  |    1 +
>  arch/arm/boot/dts/Makefile                         |    1 +
>  arch/arm/boot/dts/apple/Makefile                   |    2 +
>  arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts      |  792 +++++++
>  arch/arm/include/asm/apple_boot.h                  |   50 +
>  arch/arm/kernel/entry-armv.S                       |   10 +
>  arch/arm/kernel/smp.c                              |    3 +-
>  arch/arm/mach-apple/Kconfig                        |   30 +
>  arch/arm/mach-apple/Makefile                       |    4 +
>  arch/arm/mach-apple/apple.c                        |  441 ++++
>  arch/arm/mach-apple/apple_pmu_clkevt.c             |  271 +++
>  arch/arm/mach-apple/apple_sof_clkevt.c             |  201 ++
>  arch/arm/mach-apple/apple_wdt_clkevt.c             |  243 ++
>  arch/arm/mach-apple/font8x8.h                      |  109 +
>  arch/arm/mach-apple/j1_earlyfb.c                   |  171 ++
>  arch/arm/mach-apple/p105_fb_dbg.c                  |  212 ++
>  arch/arm/mach-apple/p105_fb_dbg.h                  |   22 +
>  arch/arm/mach-apple/platsmp.c                      |  224 ++
>  arch/arm/mach-apple/pmccntr.c                      |  117 +
>  arch/arm/mm/alignment.c                            |    9 +-
>  drivers/bluetooth/btbcm.c                          |   15 +-
>  drivers/clk/Kconfig                                |    8 +
>  drivers/clk/Makefile                               |    1 +
>  drivers/clk/clk-s5l8940x-pmgr.c                    |  514 ++++
>  drivers/gpu/drm/Kconfig                            |    2 +
>  drivers/gpu/drm/Makefile                           |    1 +
>  drivers/gpu/drm/apple-sgx/Kconfig                  |   23 +
>  drivers/gpu/drm/apple-sgx/Makefile                 |    3 +
>  drivers/gpu/drm/apple-sgx/apple_sgx.h              |  249 ++
>  drivers/gpu/drm/apple-sgx/apple_sgx_drm.c          | 1378 +++++++++++
>  drivers/gpu/drm/apple-sgx/apple_sgx_hw.c           | 2497 ++++++++++++++=
++++++
>  drivers/gpu/drm/apple-sgx/apple_sgx_kms.c          |  756 ++++++
>  drivers/i2c/busses/Kconfig                         |    4 +
>  drivers/i2c/busses/Makefile                        |    1 +
>  drivers/i2c/busses/i2c-s3c2410.c                   |   23 +-
>  drivers/i2c/busses/i2c-s5l8940x.c                  |  557 +++++
>  drivers/iio/accel/Kconfig                          |    2 +-
>  drivers/iio/accel/st_accel.h                       |    1 +
>  drivers/iio/accel/st_accel_core.c                  |   91 +
>  drivers/iio/accel/st_accel_i2c.c                   |    5 +
>  drivers/iio/accel/st_accel_spi.c                   |    5 +
>  drivers/input/touchscreen/Kconfig                  |    5 +
>  drivers/input/touchscreen/Makefile                 |    1 +
>  drivers/input/touchscreen/apple-z2.c               |  808 +++++++
>  drivers/irqchip/Kconfig                            |   13 +
>  drivers/irqchip/Makefile                           |    1 +
>  drivers/irqchip/irq-apple-aic1.c                   | 1078 +++++++++
>  drivers/media/platform/Kconfig                     |    1 +
>  drivers/media/platform/Makefile                    |    1 +
>  drivers/media/platform/apple/Kconfig               |   18 +
>  drivers/media/platform/apple/Makefile              |    2 +
>  drivers/media/platform/apple/apple-h4isp.c         | 2315 ++++++++++++++=
++++
>  drivers/mfd/Kconfig                                |   15 +
>  drivers/mfd/Makefile                               |    1 +
>  drivers/mfd/apple-pmu-i2c.c                        |  388 +++
>  drivers/mmc/host/Kconfig                           |   11 +
>  drivers/mmc/host/Makefile                          |    1 +
>  drivers/mmc/host/sdhci-apple-s5l.c                 |  522 ++++
>  drivers/mtd/devices/Kconfig                        |   18 +
>  drivers/mtd/devices/Makefile                       |    1 +
>  drivers/mtd/devices/mtd-apple-h2fmi.c              |  656 +++++
>  drivers/mtd/nand/Kconfig                           |    1 +
>  drivers/mtd/nand/Makefile                          |    1 +
>  drivers/mtd/nand/apple/Kbuild                      |   25 +
>  drivers/mtd/nand/apple/Kconfig                     |   34 +
>  drivers/mtd/nand/apple/apple_ftl_main.c            |  553 +++++
>  drivers/mtd/nand/apple/apple_ppn.c                 | 1417 +++++++++++
>  drivers/mtd/nand/apple/apple_ppn.h                 |   45 +
>  drivers/mtd/nand/apple/sftl.h                      |  515 ++++
>  drivers/mtd/nand/apple/sftl_format.c               |  222 ++
>  drivers/mtd/nand/apple/sftl_lwvm.c                 |  152 ++
>  drivers/mtd/nand/apple/sftl_map.c                  |   63 +
>  drivers/mtd/nand/apple/sftl_mount.c                | 1231 ++++++++++
>  drivers/mtd/nand/apple/sftl_port.h                 |   34 +
>  drivers/mtd/nand/apple/sftl_write.c                | 1206 ++++++++++
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c         |   58 +-
>  .../wireless/broadcom/brcm80211/brcmfmac/common.c  |   24 +-
>  .../wireless/broadcom/brcm80211/brcmfmac/fweh.c    |   20 +-
>  .../wireless/broadcom/brcm80211/brcmfmac/fwil.c    |   40 +
>  .../net/wireless/broadcom/brcm80211/brcmfmac/usb.c |  198 +-
>  drivers/phy/Kconfig                                |    8 +
>  drivers/phy/Makefile                               |    1 +
>  drivers/phy/phy-apple-s5l-usb.c                    |  674 ++++++
>  drivers/pinctrl/Kconfig                            |    7 +
>  drivers/pinctrl/Makefile                           |    1 +
>  .../pinctrl/pinctrl-new/pinctrl-s5l8940x-gpio.c    |  541 +++++
>  drivers/pinctrl/pinctrl-s5l8940x-gpio.c            |  629 +++++
>  drivers/power/supply/Kconfig                       |   16 +
>  drivers/power/supply/Makefile                      |    2 +
>  drivers/power/supply/apple-hdq-battery.c           |  287 +++
>  drivers/power/supply/apple-pmu-charger.c           |  416 ++++
>  drivers/regulator/Kconfig                          |    4 +
>  drivers/regulator/Makefile                         |    1 +
>  drivers/regulator/apple-pmu-pwrsw.c                |  168 ++
>  drivers/spi/Kconfig                                |   12 +
>  drivers/spi/Makefile                               |    1 +
>  drivers/spi/spi-s5l8940x.c                         |  476 ++++
>  drivers/tty/serial/Kconfig                         |    2 +-
>  drivers/tty/serial/samsung_tty.c                   |   44 +-
>  drivers/usb/dwc2/core.c                            |   15 +-
>  drivers/usb/dwc2/core_intr.c                       |   14 +
>  drivers/usb/dwc2/gadget.c                          |   75 +
>  drivers/usb/dwc2/params.c                          |   18 +
>  drivers/usb/host/ehci-hub.c                        |   11 +-
>  drivers/usb/host/ehci-platform.c                   |    2 +
>  drivers/usb/host/ehci.h                            |    3 +
>  drivers/video/backlight/Kconfig                    |    7 +
>  drivers/video/backlight/Makefile                   |    1 +
>  drivers/video/backlight/apple-pmu-wled.c           |  117 +
>  fs/hfsplus/Kconfig                                 |    1 +
>  fs/hfsplus/Makefile                                |    3 +-
>  fs/hfsplus/decmpfs.c                               |  366 +++
>  fs/hfsplus/hfsplus_fs.h                            |    7 +
>  fs/hfsplus/super.c                                 |    8 +-
>  include/linux/apple-pmu-i2c.h                      |   19 +
>  include/uapi/drm/apple_sgx_drm.h                   |  263 +++
>  init/main.c                                        |   93 +-
>  kernel/fork.c                                      |   24 +
>  net/bluetooth/hci_event.c                          |   10 +-
>  sound/soc/apple/Kconfig                            |   14 +
>  sound/soc/apple/Makefile                           |    3 +
>  sound/soc/apple/s5l-audio.c                        | 1046 ++++++++
>  sound/soc/codecs/Kconfig                           |   17 +
>  sound/soc/codecs/Makefile                          |    4 +
>  sound/soc/codecs/cs35l19.c                         |  408 ++++
>  sound/soc/codecs/cs42l63-seq.h                     |  394 +++
>  sound/soc/codecs/cs42l63.c                         | 1220 ++++++++++
>  145 files changed, 28537 insertions(+), 44 deletions(-)

While it's not uncommon to create a series covering multiple subsystems,
for initial bringup, I really wonder about fs/hfsplus and kernel/fork.c
here. Without having looked into the details here I'm pretty sure at
least these shouldn't be part of this series. Also such an initial
bringup series usually only covers arch, clk, power, regulator, pinctrl,
etc, i.e. the things that are essential to make your machine boot. So I
think also sound, usb, video, probably spi, media, input, gpu also
shouldn't be part of the series.

Best regards
Uwe

--enseafacv7xdkzzd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfpX4ACgkQj4D7WH0S
/k5ZIQf9GFFk9EdLjDPS52LA91fqlJMgdBdLkKI9K955g8DnnvPBxA8CA4YiOB0j
9bPZkb38ux6yU/VZ01Fpgkpa2B/mkZJTGby/WuuuiEMnI16ay4XJZxTY/a9r9r+u
3uadaOjxMr8JwRnV5sAYYKmhSmBCftDPx0Z//vTi9cfgKVRAhZXUSV7L444FXpIf
XYFfL6nP1ALa8r67JnodvS5O8D/esV+cE4CFghDCZA559bx7Txsw2PKI1jGfQODk
p7zu0L0AziT9gHq+LZhzbs1LnsXrBndP9whXFkd2YDysijYWN5Y1B3LsakX8ri2N
aDc3Eu0c0tvJMhkMb/i5ZNwoiUP4uA==
=xCyG
-----END PGP SIGNATURE-----

--enseafacv7xdkzzd--
