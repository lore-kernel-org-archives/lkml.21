Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062580;
	b=nhju6Ii4cfvTAy8ynvWrl7SyEPZbq8nsnA5gqJY4I4H+bQmszUso6Z6AQE9yhbfNMC4X
	 1TokIpgNN1YsziwJkQ285lFQKAltJAv6NV3M5Ftl11VJZiWkeWxV+SoL9HLhqJkMPqzNR
	 dT67rYuXjZnfnriR0f8OIt+lwZl8onv9Rg+iueXqgDF3j46x+8DgKJl/vbrmC8AEaZtqG
	 gQ+PaLrlVG+w9oPklgcWW+fDNtZGJ8YPNuobujTNrgBCkSzcvBzRj1Bx3+aKS8ifvCBgl
	 hRiTClUc9YGJm5XRteXQ+K5+5ZhPdA3b0A1/6zT3lMcahcCZtPLUuH5uZn6GETkQwUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062580;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=DZeCigP3e7InYzuAzoa/v3fyXrEn+95j+sO1s/stIw4=;
	b=Yeo2cXz0Bbni5R9pa3kzMAKpbqwyywbCoWPq5PRDNbF1ZQFPD57PmQCubgPdPF7VHBxW
	 yjpDXtKUg+C4hxwxLnAkwKzvEAzpl/HLjh1e4agX75sJX+msUU81GeSS3W+q6R/m1oyls
	 +zpCNH0pVqIspDWWyRTDrmbHQtZDjYbBQPKtP9hBl3t7GVj85VC70qiRsJieDsGEaNpE3
	 Is6dv50S7YZSbRnV9K8NWvSxNZxZyMv5w9jaIb87bh63g98jVvZb6vjQmh2YFPun+mWPu
	 kFfdXruV8PvMLU+K3e8vTYtO5FDXe7ZbLDw9KkNaJwOBc+Q6JiQz97dow/TSQtHehWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1zXqk4H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688DB606A31C;
	Mon, 30 Nov 2026 18:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1zXqk4H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8E51F0089F;
	Mon, 30 Nov 2026 18:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796062579;
	bh=DZeCigP3e7InYzuAzoa/v3fyXrEn+95j+sO1s/stIw4=;
	h=Date:From:To:Cc:Subject;
	b=P1zXqk4Hh8rigaKZOnuGB36OEawOjZ4aPEaXjxY8eO6apTlQpLav1akGfb4uS7hnc
	 vlgIqnhUJS/1HV00VB2chlOfh/rt7kOfAmUB1CLWYgc9GmooLNbmqWl4hvNYvqe/kT
	 3Se0cwZ2HWJkQeijv7M4qDN9D5KRsuhlAY7GvUfoT9/VbtG1j8p2erX76xUdvxOGxG
	 22ULRQCsAJCNfipaZYaBu2uHY6eYlAM3OmMkSVTdzA+DZxlfDxlnekNk5xZVoWyDID
	 1GtkFwf5/b78EXRtYUqseHUmU84qRuaGm7bW/ZbI2UPP+hNvGniSRs4iw+97YQ+mn5
	 bscotkX489sZg==
Date: Mon, 30 Nov 2026 18:16:14 +0000
From: Mark Brown <broonie@kernel.org>
To: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	"Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
Subject: linux-next: manual merge of the liveupdate tree with the kexec tree
Message-ID: <aw29bp0QNi0Tt6x7@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="9brsUvm6cvKu0Q89"
Content-Disposition: inline


--9brsUvm6cvKu0Q89
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the liveupdate tree got a conflict in:

  MAINTAINERS

between commit:

  ee5e175816e01 ("MAINTAINERS: Add missing files to KEXEC and KHO subsystem=
s")

=66rom the kexec tree and commits:

  50ae3858fa14e ("kho: use acronym for KHO .c files")
  419644f1b6e4c ("kho: move kho_{block,radix_tree}.h into include/linux/kho=
/")

=66rom the liveupdate tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined MAINTAINERS
index 3334c737e3ef0,356469c9bd6c3..0000000000000
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@@ -134,7 -134,6 +134,7 @@@ M:	Heiner Kallweit <hkallweit1@gmail.co
  M:	nic_swsd@realtek.com
  L:	netdev@vger.kernel.org
  S:	Maintained
 +F:	Documentation/devicetree/bindings/net/realtek,rtl8125.yaml
  F:	drivers/net/ethernet/realtek/r8169*
 =20
  8250/16?50 (AND CLONE UARTS) SERIAL DRIVER
@@@ -263,14 -262,6 +263,14 @@@ L:	linux-gpio@vger.kernel.or
  S:	Maintained
  F:	drivers/gpio/gpio-pcie-idio-24.c
 =20
 +ACER ASPIRE 14 AI (A14-52M, A14-52MT) EC FAN DRIVER
 +M:	Ethan Jimmy <duhxu0@gmail.com>
 +L:	linux-hwmon@vger.kernel.org
 +L:	linux-input@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/hwmon/acer-aspire14-ec.rst
 +F:	drivers/hwmon/acer-aspire14-ec.c
 +
  ACER ASPIRE ONE TEMPERATURE AND FAN DRIVER
  M:	Peter Kaestle <peter@piie.net>
  L:	platform-driver-x86@vger.kernel.org
@@@ -292,16 -283,12 +292,16 @@@ S:	Supporte
  Q:	https://patchwork.kernel.org/project/linux-acpi/list/
  B:	https://bugzilla.kernel.org
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm
 +F:	Documentation/ABI/obsolete/sysfs-platform_profile
  F:	Documentation/ABI/testing/configfs-acpi
  F:	Documentation/ABI/testing/sysfs-bus-acpi
 +F:	Documentation/ABI/testing/sysfs-class-platform-profile
  F:	Documentation/firmware-guide/acpi/
 +F:	Documentation/userspace-api/sysfs-platform_profile.rst
  F:	arch/x86/kernel/acpi/
  F:	arch/x86/pci/acpi.c
  F:	drivers/acpi/
 +F:	drivers/platform/profile/
  F:	drivers/pci/*/*acpi*
  F:	drivers/pci/*acpi*
  F:	drivers/pnp/pnpacpi/
@@@ -309,7 -296,6 +309,7 @@@ F:	include/acpi
  F:	include/linux/acpi.h
  F:	include/linux/fwnode.h
  F:	include/linux/fw_table.h
 +F:	include/linux/platform_profile.h
  F:	lib/fw_table.c
  F:	rust/kernel/acpi.rs
  F:	tools/power/acpi/
@@@ -810,13 -796,6 +810,13 @@@ F:	Documentation/devicetree/bindings/so
  F:	Documentation/devicetree/bindings/sound/airoha,an7581-wm8960.yaml
  F:	sound/soc/mediatek/an7581/*
 =20
 +AIROHA PCM CONTROLLER DRIVER
 +M:	Christian Marangi <ansuelsmth@gmail.com>
 +L:	linux-sound@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/sound/airoha,an7581-pcm.yaml
 +F:	sound/soc/airoha/*
 +
  AIROHA SPI SNFI DRIVER
  M:	Lorenzo Bianconi <lorenzo@kernel.org>
  M:	Ray Liu <ray.liu@airoha.com>
@@@ -1305,14 -1284,6 +1305,14 @@@ F:	Documentation/networking/device_driv
  F:	drivers/net/ethernet/amd/pds_core/
  F:	include/linux/pds/
 =20
 +AMD PENSANDO IONIC HARDWARE MONITORING DRIVER
 +M:	Brett Creeley <brett.creeley@amd.com>
 +L:	linux-hwmon@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/hwmon/ionic-hwmon.rst
 +F:	drivers/hwmon/ionic-hwmon.c
 +F:	include/linux/ionic/ionic_hwmon.h
 +
  AMD PENSANDO RDMA DRIVER
  M:	Abhijit Gangurde <abhijit.gangurde@amd.com>
  M:	Allen Hubbe <allen.hubbe@amd.com>
@@@ -1404,8 -1375,8 +1404,8 @@@ F:	include/trace/events/amdxdna.
  F:	include/uapi/drm/amdxdna_accel.h
 =20
  AMD XGBE DRIVER
 -M:	Raju Rangoju <Raju.Rangoju@amd.com>
  M:	Prashanth Kumar K R <PrashanthKumar.K.R@amd.com>
 +M:	Sarath Babu Naidu Gaddam <SarathBabuNaidu.Gaddam@amd.com>
  L:	netdev@vger.kernel.org
  S:	Maintained
  F:	arch/arm64/boot/dts/amd/amd-seattle-xgbe*.dtsi
@@@ -1518,22 -1489,6 +1518,22 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/iio/light/ams,as73211.yaml
  F:	drivers/iio/light/as73211.c
 =20
 +AMS MIRA016 DRIVER
 +M:	Jacopo Mondi <jacopo.mondi@ideasonboard.com>
 +M:	Philippe Baetens <philippebaetens@gmail.com>
 +L:	linux-media@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/media/i2c/ams,mira016.yaml
 +F:	drivers/media/i2c/mira016.c
 +
 +AMS MIRA220 DRIVER
 +M:	Jacopo Mondi <jacopo.mondi@ideasonboard.com>
 +M:	Philippe Baetens <philippebaetens@gmail.com>
 +L:	linux-media@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/media/i2c/ams,mira220.yaml
 +F:	drivers/media/i2c/mira220.c
 +
  AMT (Automatic Multicast Tunneling)
  M:	Taehee Yoo <ap420073@gmail.com>
  L:	netdev@vger.kernel.org
@@@ -2441,10 -2396,6 +2441,10 @@@ ARM MALI PANTHOR DRM DRIVE
  M:	Boris Brezillon <boris.brezillon@collabora.com>
  M:	Steven Price <steven.price@arm.com>
  M:	Liviu Dudau <liviu.dudau@arm.com>
 +R:	Akash Goel <akash.goel@arm.com>
 +R:	Karunika Choo <karunika.choo@arm.com>
 +R:	Lukas Zapolskas <lukas.zapolskas@arm.com>
 +R:	Chris Diamand <chris.diamand@arm.com>
  L:	dri-devel@lists.freedesktop.org
  S:	Supported
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
@@@ -2592,12 -2543,6 +2592,12 @@@ T:	git git://git.kernel.org/pub/scm/lin
  F:	arch/arm/mach-*/
  F:	arch/arm/plat-*/
 =20
 +ARM TWD WATCHDOG DRIVER
 +M:	Fil Dunsky <filipp.dunsky@gmail.com>
 +L:	linux-watchdog@vger.kernel.org
 +S:	Maintained
 +F:	drivers/watchdog/arm_twd_wdt.c
 +
  ARM/ACTIONS SEMI ARCHITECTURE
  M:	Andreas F=E4rber <afaerber@suse.de>
  M:	Manivannan Sadhasivam <mani@kernel.org>
@@@ -2672,20 -2617,6 +2672,20 @@@ F:	drivers/clocksource/asm9260_timer.
  F:	drivers/rtc/rtc-asm9260.c
  F:	drivers/watchdog/asm9260_wdt.c
 =20
 +ARM/AMBARELLA SOC SUPPORT
 +M:	Long Zhao <longzhao@ambarella.com>
 +L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 +L:	devicetree@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/arm/ambarella.yaml
 +F:	Documentation/devicetree/bindings/clock/ambarella,cv75-rct.yaml
 +F:	Documentation/devicetree/bindings/pinctrl/ambarella,cv75-pinctrl.yaml
 +F:	arch/arm64/boot/dts/ambarella/
 +F:	drivers/clk/ambarella/
 +F:	drivers/pinctrl/pinctrl-ambarella*
 +F:	include/dt-bindings/clock/ambarella,cv75-rct.h
 +N:	ambarella
 +
  ARM/AMD PENSANDO ARM64 ARCHITECTURE
  M:	Brad Larson <blarson@amd.com>
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
@@@ -2700,9 -2631,7 +2700,9 @@@ L:	linux-amlogic@lists.infradead.or
  S:	Maintained
  F:	Documentation/devicetree/bindings/clock/amlogic*
  F:	drivers/clk/meson/
 -F:	include/dt-bindings/clock/amlogic,a1*
 +F:	include/dt-bindings/clock/amlogic,*
 +F:	include/dt-bindings/clock/axg*
 +F:	include/dt-bindings/clock/g12a*
  F:	include/dt-bindings/clock/gxbb*
  F:	include/dt-bindings/clock/meson*
 =20
@@@ -2801,7 -2730,6 +2801,7 @@@ F:	Documentation/devicetree/bindings/pi
  F:	Documentation/devicetree/bindings/power/apple*
  F:	Documentation/devicetree/bindings/power/reset/apple,smc-reboot.yaml
  F:	Documentation/devicetree/bindings/pwm/apple,s5l-fpwm.yaml
 +F:	Documentation/devicetree/bindings/reset/apple,t8103-cio-reset.yaml
  F:	Documentation/devicetree/bindings/rtc/apple,smc-rtc.yaml
  F:	Documentation/devicetree/bindings/soc/apple/apple,t6000-pmgr-misc.yaml
  F:	Documentation/devicetree/bindings/spi/apple,spi.yaml
@@@ -2832,7 -2760,6 +2832,7 @@@ F:	drivers/pinctrl/pinctrl-apple-gpio.
  F:	drivers/power/reset/macsmc-reboot.c
  F:	drivers/power/supply/macsmc-power.c
  F:	drivers/pwm/pwm-apple.c
 +F:	drivers/reset/reset-apple-cio.c
  F:	drivers/rtc/rtc-macsmc.c
  F:	drivers/soc/apple/*
  F:	drivers/spi/spi-apple.c
@@@ -2856,6 -2783,7 +2856,6 @@@ F:	arch/arm/boot/dts/axis
  F:	arch/arm/mach-artpec
  F:	drivers/clk/axis
  F:	drivers/crypto/axis
 -F:	drivers/mmc/host/usdhi6rol0.c
  F:	drivers/pinctrl/pinctrl-artpec*
 =20
  ARM/ASPEED I2C DRIVER
@@@ -2875,7 -2803,6 +2875,7 @@@ M:	Joel Stanley <joel@jms.id.au
  M:	Andrew Jeffery <andrew@codeconstruct.com.au>
  R:	Ryan Chen <ryan_chen@aspeedtech.com>
  R:	Billy Tsai <billy_tsai@aspeedtech.com>
 +R:	Tan Siewert <tan.siewert@9elements.com>
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  L:	linux-aspeed@lists.ozlabs.org (moderated for non-subscribers)
  S:	Supported
@@@ -3073,6 -3000,14 +3073,6 @@@ S:	Maintaine
  T:	git git://git.berlios.de/gemini-board
  F:	arch/arm/mm/*-fa*
 =20
 -ARM/FOOTBRIDGE ARCHITECTURE
 -M:	Russell King <linux@armlinux.org.uk>
 -L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 -S:	Maintained
 -W:	http://www.armlinux.org.uk/
 -F:	arch/arm/include/asm/hardware/dec21285.h
 -F:	arch/arm/mach-footbridge/
 -
  ARM/FREESCALE IMX / MXC / LAYERSCAPE ARM ARCHITECTURE
  M:	Frank Li <Frank.Li@nxp.com>
  M:	Sascha Hauer <s.hauer@pengutronix.de>
@@@ -3118,6 -3053,14 +3118,6 @@@ F:	arch/arm/boot/dts/hisilicon
  F:	arch/arm/mach-hisi/
  F:	arch/arm64/boot/dts/hisilicon/
 =20
 -ARM/HP JORNADA 7XX MACHINE SUPPORT
 -M:	Kristoffer Ericson <kristoffer.ericson@gmail.com>
 -S:	Maintained
 -W:	www.jlime.com
 -T:	git git://git.kernel.org/pub/scm/linux/kernel/git/kristoffer/linux-hpc=
=2Egit
 -F:	arch/arm/mach-sa1100/include/mach/jornada720.h
 -F:	arch/arm/mach-sa1100/jornada720.c
 -
  ARM/HPE GXP ARCHITECTURE
  M:	Jean-Marie Verdun <verdun@hpe.com>
  M:	Nick Hawkins <nick.hawkins@hpe.com>
@@@ -3187,6 -3130,18 +3187,6 @@@ L:	linux-arm-kernel@lists.infradead.or
  S:	Maintained
  F:	arch/arm64/boot/dts/lg/
 =20
 -ARM/LPC18XX ARCHITECTURE
 -M:	Vladimir Zapolskiy <vz@mleia.com>
 -L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 -S:	Maintained
 -F:	Documentation/devicetree/bindings/i2c/nxp,lpc1788-i2c.yaml
 -F:	arch/arm/boot/dts/nxp/lpc/lpc43*
 -F:	drivers/i2c/busses/i2c-lpc2k.c
 -F:	drivers/memory/pl172.c
 -F:	drivers/mtd/spi-nor/controllers/nxp-spifi.c
 -F:	drivers/rtc/rtc-lpc24xx.c
 -N:	lpc18xx
 -
  ARM/LPC32XX SOC SUPPORT
  M:	Vladimir Zapolskiy <vz@mleia.com>
  M:	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>
@@@ -3223,7 -3178,10 +3223,7 @@@ F:	Documentation/devicetree/bindings/ar
  F:	Documentation/devicetree/bindings/soc/dove/
  F:	arch/arm/boot/dts/marvell/dove*
  F:	arch/arm/boot/dts/marvell/orion5x*
 -F:	arch/arm/mach-dove/
 -F:	arch/arm/mach-mv78xx0/
  F:	arch/arm/mach-orion5x/
 -F:	arch/arm/plat-orion/
  F:	drivers/bus/mvebu-mbus.c
  F:	drivers/soc/dove/
 =20
@@@ -3498,6 -3456,13 +3498,6 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/net/nxp,s32-dwmac.yaml
  F:	drivers/net/ethernet/stmicro/stmmac/dwmac-s32.c
 =20
 -ARM/Orion SoC/Technologic Systems TS-78xx platform support
 -M:	Alexander Clouter <alex@digriz.org.uk>
 -L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 -S:	Maintained
 -W:	http://www.digriz.org.uk/ts78xx/kernel
 -F:	arch/arm/mach-orion5x/ts78xx-*
 -
  ARM/QUALCOMM CHROMEBOOK SUPPORT
  R:	cros-qcom-dts-watchers@chromium.org
  F:	arch/arm64/boot/dts/qcom/sc7180*
@@@ -4021,7 -3986,6 +4021,7 @@@ F:	Documentation/devicetree/bindings/cl
  F:	arch/arm/boot/dts/zte/
  F:	arch/arm/mach-zte/
  F:	drivers/clk/zte/
 +F:	drivers/mfd/zte-zx297520v3-crm.c
  F:	include/dt-bindings/clock/zte,zx297520v3-clk.h
  F:	include/dt-bindings/phy/zte,zx297520v3-topcrm.h
  F:	include/dt-bindings/reset/zte,zx297520v3-reset.h
@@@ -4075,7 -4039,7 +4075,7 @@@ T:	git git://git.kernel.org/pub/scm/lin
  F:	Documentation/ABI/testing/sysfs-firmware-cca
  F:	Documentation/arch/arm64/
  F:	arch/arm64/
 -F:	drivers/firmware/arm_rmm/
 +F:	drivers/firmware/arm/rmm/
  F:	drivers/virt/coco/arm-cca-guest/
  F:	drivers/virt/coco/pkvm-guest/
  F:	include/linux/arm-rmi-cmds.h
@@@ -4149,12 -4113,6 +4149,12 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/net/asix,ax88796c.yaml
  F:	drivers/net/ethernet/asix/ax88796c_*
 =20
 +ASIX AX88179 USB ETHERNET DRIVER
 +M:	Birger Koblitz <mail@birger-koblitz.de>
 +L:	netdev@vger.kernel.org
 +S:	Maintained
 +F:	drivers/net/usb/ax88179*
 +
  ASIX PHY DRIVER [RUST]
  M:	FUJITA Tomonori <fujita.tomonori@gmail.com>
  R:	Trevor Gross <tmgross@umich.edu>
@@@ -4916,7 -4874,6 +4916,7 @@@ F:	include/uapi/linux/blk
  F:	include/uapi/linux/ioprio.h
  F:	kernel/trace/blktrace.c
  F:	lib/sbitmap.c
 +F:	lib/tests/sbitmap_kunit.c
 =20
  BLOCK LAYER DEVICE DRIVER API [RUST]
  M:	Andreas Hindborg <a.hindborg@kernel.org>
@@@ -5350,7 -5307,6 +5350,7 @@@ F:	Documentation/devicetree/bindings/pc
  F:	drivers/pci/controller/pcie-brcmstb.c
  F:	drivers/platform/raspberrypi/vchiq-*
  F:	drivers/staging/vc04_services
 +F:	include/linux/raspberrypi/mmal*
  F:	include/linux/raspberrypi/vchiq*
  N:	bcm2711
  N:	bcm2712
@@@ -5371,8 -5327,8 +5371,8 @@@ F:	drivers/iommu/generic_pt/fmt/*bcm271
 =20
  BROADCOM BCM281XX/BCM11XXX/BCM216XX ARM ARCHITECTURE
  M:	Florian Fainelli <florian.fainelli@broadcom.com>
 -M:	Ray Jui <rjui@broadcom.com>
 -M:	Scott Branden <sbranden@broadcom.com>
 +M:	Ray Jui <ray.jui@broadcom.com>
 +M:	Scott Branden <scott.branden@broadcom.com>
  R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadco=
m.com>
  S:	Maintained
  T:	git https://github.com/broadcom/mach-bcm
@@@ -5437,12 -5393,6 +5437,12 @@@ S:	Maintaine
  F:	arch/arm/boot/dts/broadcom/bcm47189*
  F:	arch/arm/boot/dts/broadcom/bcm53573*
 =20
 +BROADCOM BCM57765/BCM57785 MEMORYSTICK DRIVER
 +M:	Ho Jie Feng <hjf3108@gmail.com>
 +L:	linux-mmc@vger.kernel.org
 +S:	Maintained
 +F:	drivers/memstick/host/bcm577x5_ms.*
 +
  BROADCOM BCM63XX/BCM33XX UDC DRIVER
  M:	Kevin Cernekee <cernekee@gmail.com>
  L:	linux-usb@vger.kernel.org
@@@ -5675,8 -5625,8 +5675,8 @@@ F:	drivers/net/mdio/mdio-bcm-unimac.
  F:	include/linux/platform_data/mdio-bcm-unimac.h
 =20
  BROADCOM IPROC ARM ARCHITECTURE
 -M:	Ray Jui <rjui@broadcom.com>
 -M:	Scott Branden <sbranden@broadcom.com>
 +M:	Ray Jui <ray.jui@broadcom.com>
 +M:	Scott Branden <scott.branden@broadcom.com>
  R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadco=
m.com>
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  S:	Maintained
@@@ -5713,7 -5663,7 +5713,7 @@@ F:	drivers/net/ethernet/broadcom/bgmac
  F:	drivers/net/ethernet/broadcom/unimac.h
 =20
  BROADCOM KONA GPIO DRIVER
 -M:	Ray Jui <rjui@broadcom.com>
 +M:	Ray Jui <ray.jui@broadcom.com>
  R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadco=
m.com>
  S:	Supported
  F:	Documentation/devicetree/bindings/gpio/brcm,kona-gpio.yaml
@@@ -5836,13 -5786,6 +5836,13 @@@ L:	netdev@vger.kernel.or
  S:	Maintained
  F:	drivers/net/ethernet/broadcom/tg3.*
 =20
 +BROADCOM VIDEOCORE SHARED MEMORY DRIVER
 +M:	Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>
 +L:	linux-kernel@vger.kernel.org
 +S:	Maintained
 +F:	drivers/platform/raspberrypi/vc-sm-cma/*
 +F:	include/linux/raspberrypi/vc_sm_cma*
 +
  BROADCOM VK DRIVER
  M:	Scott Branden <scott.branden@broadcom.com>
  R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadco=
m.com>
@@@ -7186,7 -7129,6 +7186,7 @@@ S:	Supporte
  T:	git https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git
  F:	include/linux/cred.h
  F:	kernel/cred.c
 +F:	kernel/cred_kunit.c
  F:	rust/kernel/cred.rs
  F:	Documentation/security/credentials.rst
 =20
@@@ -7424,6 -7366,25 +7424,6 @@@ S:	Maintaine
  W:	https://docs.dasharo.com/
  F:	drivers/platform/x86/dasharo-acpi.c
 =20
 -DAMON
 -M:	SJ Park <sj@kernel.org>
 -L:	damon@lists.linux.dev
 -L:	linux-mm@kvack.org
 -S:	Maintained
 -W:	https://damonitor.github.io
 -P:	Documentation/mm/damon/maintainer-profile.rst
 -T:	git git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
 -T:	quilt git://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new
 -T:	git git://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon/n=
ext
 -F:	Documentation/ABI/testing/sysfs-kernel-mm-damon
 -F:	Documentation/admin-guide/mm/damon/
 -F:	Documentation/mm/damon/
 -F:	include/linux/damon.h
 -F:	include/trace/events/damon.h
 -F:	mm/damon/
 -F:	samples/damon/
 -F:	tools/testing/selftests/damon/
 -
  DAVICOM FAST ETHERNET (DMFE) NETWORK DRIVER
  L:	netdev@vger.kernel.org
  S:	Orphan
@@@ -8232,7 -8193,6 +8232,7 @@@ F:	include/linux/power/smartreflex.
  DRM ACCEL DRIVERS FOR INTEL VPU
  M:	Karol Wachowski <karol.wachowski@linux.intel.com>
  M:	Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>
 +M:	Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
  L:	dri-devel@lists.freedesktop.org
  S:	Supported
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
@@@ -8245,7 -8205,6 +8245,7 @@@ DRM ACCEL DRIVER FOR ROCKCHIP NP
  M:	Tomeu Vizoso <tomeu@tomeuvizoso.net>
  R:	Heiko Stuebner <heiko@sntech.de>
  L:	dri-devel@lists.freedesktop.org
 +L:	linux-rockchip@lists.infradead.org
  S:	Supported
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
  F:	Documentation/accel/rocket/
@@@ -8380,12 -8339,6 +8380,12 @@@ T:	git https://gitlab.freedesktop.org/d
  F:	drivers/gpu/drm/gud/
  F:	include/drm/gud.h
 =20
 +DRM DRIVER FOR GLANDAGPU
 +M:	Leander Kieweg <kieweg.leander@gmail.com>
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/display/kieweg,gpu.yaml
 +F:	drivers/gpu/drm/tiny/glandagpu.c
 +
  DRM DRIVER FOR GRAIN MEDIA GM12U320 PROJECTORS
  M:	Hans de Goede <hansg@kernel.org>
  S:	Maintained
@@@ -8589,7 -8542,6 +8589,7 @@@ F:	drivers/gpu/drm/panel/panel-novatek-
 =20
  DRM DRIVER FOR NOVATEK NT36672A PANELS
  M:	Sumit Semwal <sumit.semwal@linaro.org>
 +M:	Alexey Minnekhanov <alexeymin@minlexx.ru>
  S:	Maintained
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
  F:	Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
@@@ -8703,12 -8655,6 +8703,12 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/display/panel/raydium,rm69220.yaml
  F:	drivers/gpu/drm/panel/panel-raydium-rm69220.c
 =20
 +DRM DRIVER FOR SAMSUNG AMS644VK04 PANEL
 +M:	Ishu Brar <patches@brar.si>
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/display/panel/samsung,ams644vk04.yaml
 +F:	drivers/gpu/drm/panel/panel-samsung-ams644vk04.c
 +
  DRM DRIVER FOR SAMSUNG DB7430 PANELS
  M:	Linus Walleij <linusw@kernel.org>
  S:	Maintained
@@@ -8879,7 -8825,6 +8879,7 @@@ M:	Louis Chauvet <louis.chauvet@bootlin
  R:	Haneen Mohammed <hamohammed.sa@gmail.com>
  R:	Simona Vetter <simona@ffwll.ch>
  R:	Melissa Wen <melissa.srw@gmail.com>
 +R:	Oarora Etimis <oaroraetimis@gmail.com>
  L:	dri-devel@lists.freedesktop.org
  S:	Maintained
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
@@@ -9002,10 -8947,10 +9002,10 @@@ F:	drivers/gpu/drm/atmel-hlcdc
  DRM DRIVERS FOR BRIDGE CHIPS
  M:	Neil Armstrong <neil.armstrong@linaro.org>
  M:	Dmitry Baryshkov <lumag@kernel.org>
 +M:	Luca Ceresoli <luca.ceresoli@bootlin.com>
  M:	Robert Foss <rfoss@kernel.org>
  R:	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>
  R:	Jernej Skrabec <jernej.skrabec@gmail.com>
 -R:	Luca Ceresoli <luca.ceresoli@bootlin.com>
  S:	Maintained
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
  F:	Documentation/devicetree/bindings/display/bridge/
@@@ -9231,7 -9176,6 +9231,7 @@@ L:	dri-devel@lists.freedesktop.or
  S:	Maintained
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
  F:	Documentation/devicetree/bindings/display/ti/ti,am625-oldi.yaml
 +F:	Documentation/devicetree/bindings/display/ti/ti,am62l-dss.yaml
  F:	Documentation/devicetree/bindings/display/ti/ti,am65x-dss.yaml
  F:	Documentation/devicetree/bindings/display/ti/ti,j721e-dss.yaml
  F:	Documentation/devicetree/bindings/display/ti/ti,k2g-dss.yaml
@@@ -9902,6 -9846,7 +9902,6 @@@ F:	drivers/media/usb/em28xx
 =20
  EMMC CMDQ HOST CONTROLLER INTERFACE (CQHCI) DRIVER
  M:	Adrian Hunter <adrian.hunter@intel.com>
 -M:	Asutosh Das <quic_asutoshd@quicinc.com>
  R:	Ritesh Harjani <ritesh.list@gmail.com>
  L:	linux-mmc@vger.kernel.org
  S:	Supported
@@@ -10436,16 -10381,13 +10436,16 @@@ M:	Paulo Alcantara <pc@manguebit.org
  L:	netfs@lists.linux.dev
  L:	linux-fsdevel@vger.kernel.org
  S:	Supported
 +F:	Documentation/core-api/bvecq.rst
  F:	Documentation/filesystems/caching/
  F:	Documentation/filesystems/netfs_library.rst
  F:	fs/netfs/
 +F:	include/linux/bvecq.h
  F:	include/linux/fscache*.h
  F:	include/linux/netfs.h
  F:	include/trace/events/fscache.h
  F:	include/trace/events/netfs.h
 +F:	lib/tests/kunit_bvecq.c
 =20
  FILESYSTEMS [STACKABLE]
  M:	Miklos Szeredi <miklos@szeredi.hu>
@@@ -10456,6 -10398,13 +10456,6 @@@ S:	Maintaine
  F:	fs/backing-file.c
  F:	include/linux/backing-file.h
 =20
 -FINTEK F75375S HARDWARE MONITOR AND FAN CONTROLLER DRIVER
 -M:	Riku Voipio <riku.voipio@iki.fi>
 -L:	linux-hwmon@vger.kernel.org
 -S:	Maintained
 -F:	drivers/hwmon/f75375s.c
 -F:	include/linux/f75375s.h
 -
  FINTEK F81604 USB to 2xCANBUS DEVICE DRIVER
  M:	Ji-Ze Hong (Peter Hong) <peter_hong@fintek.com.tw>
  L:	linux-can@vger.kernel.org
@@@ -10512,7 -10461,7 +10512,7 @@@ FIRMWARE FRAMEWORK FOR ARMV8-
  M:	Sudeep Holla <sudeep.holla@kernel.org>
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  S:	Maintained
 -F:	drivers/firmware/arm_ffa/
 +F:	drivers/firmware/arm/ffa/
  F:	include/linux/arm_ffa.h
 =20
  FIRMWARE LOADER (request_firmware)
@@@ -11208,6 -11157,7 +11208,6 @@@ F:	Documentation/hwmon/gsc-hwmon.rs
  F:	drivers/hwmon/gsc-hwmon.c
  F:	drivers/mfd/gateworks-gsc.c
  F:	include/linux/mfd/gsc.h
 -F:	include/linux/platform_data/gsc_hwmon.h
 =20
  GCC PLUGINS
  M:	Kees Cook <kees@kernel.org>
@@@ -11283,9 -11233,7 +11283,9 @@@ F:	kernel/entry
  GENERIC GPIO I2C DRIVER
  M:	Wolfram Sang <wsa+renesas@sang-engineering.com>
  S:	Supported
 +F:	drivers/i2c/algos/i2c-algo-bit.c
  F:	drivers/i2c/busses/i2c-gpio.c
 +F:	include/linux/i2c-algo-bit.h
  F:	include/linux/platform_data/i2c-gpio.h
 =20
  GENERIC GPIO I2C MULTIPLEXER DRIVER
@@@ -11432,13 -11380,6 +11432,13 @@@ L:	platform-driver-x86@vger.kernel.or
  S:	Maintained
  F:	drivers/platform/x86/gigabyte-wmi.c
 =20
 +GL.INET GL-E750 MCU BATTERY DRIVER
 +M:	Serv Pol <servpol@tuta.io>
 +L:	linux-pm@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/power/supply/glinet,gl-e750-mcu.yaml
 +F:	drivers/power/supply/gl-e750-mcu.c
 +
  GNSS SUBSYSTEM
  M:	Johan Hovold <johan@kernel.org>
  S:	Maintained
@@@ -11806,8 -11747,7 +11806,8 @@@ M:	Guenter Roeck <linux@roeck-us.net
  L:	linux-hwmon@vger.kernel.org
  S:	Maintained
  W:	http://hwmon.wiki.kernel.org/
 -T:	git git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging=
=2Egit
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging=
=2Egit hwmon
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging=
=2Egit hwmon-next
  F:	Documentation/ABI/testing/sysfs-class-hwmon
  F:	Documentation/devicetree/bindings/hwmon/
  F:	Documentation/hwmon/
@@@ -12474,8 -12414,6 +12474,8 @@@ F:	include/linux/memory-failure.
  F:	include/trace/events/memory-failure.h
  F:	mm/hwpoison-inject.c
  F:	mm/memory-failure.c
 +F:	mm/memory-failure.h
 +F:	tools/mm/memory-failure/
  F:	tools/testing/selftests/mm/memory-failure.c
 =20
  HYCON HY46XX TOUCHSCREEN SUPPORT
@@@ -13210,9 -13148,8 +13210,9 @@@ L:	linux-mips@vger.kernel.or
  S:	Maintained
  F:	arch/mips/boot/dts/ingenic/
  F:	arch/mips/generic/board-ingenic.c
 +F:	arch/mips/include/asm/ingenic-smp.h
  F:	arch/mips/include/asm/mach-ingenic/
 -F:	arch/mips/ingenic/Kconfig
 +F:	arch/mips/ingenic/
  F:	drivers/clk/ingenic/
  F:	drivers/dma/dma-jz4780.c
  F:	drivers/gpu/drm/ingenic/
@@@ -13393,7 -13330,6 +13393,7 @@@ M:	Sakari Ailus <sakari.ailus@linux.int
  R:	Antti Laakso <antti.laakso@linux.intel.com>
  L:	linux-media@vger.kernel.org
  S:	Maintained
 +F:	Documentation/ABI/testing/sysfs-bus-i2c-devices-cvs
  F:	drivers/media/i2c/cvs/
 =20
  INTEL CPU family model numbers
@@@ -13610,7 -13546,7 +13610,7 @@@ F:	drivers/staging/media/ipu3
 =20
  INTEL IPU6 INPUT SYSTEM DRIVER
  M:	Sakari Ailus <sakari.ailus@linux.intel.com>
 -R:	Antti Laakso <antti.laakso@linux.intel.com>
 +M:	Antti Laakso <antti.laakso@linux.intel.com>
  R:	"Sapre, Sarang" <sarang.sapre@intel.com>
  R:	Divyamani Tripathi <divyamani.tripathi@intel.com>
  R:	Manik Bajpai <manik.bajpai@intel.com>
@@@ -13812,7 -13748,7 +13812,7 @@@ S:	Supporte
  F:	drivers/counter/intel-qep.c
 =20
  INTEL SCU DRIVERS
 -M:	Mika Westerberg <mika.westerberg@linux.intel.com>
 +M:	Ilpo J=E4rvinen <ilpo.jarvinen@linux.intel.com>
  S:	Maintained
  F:	drivers/platform/x86/intel_scu_*
  F:	include/linux/platform_data/x86/intel_scu_ipc.h
@@@ -13907,9 -13843,9 +13907,9 @@@ F:	Documentation/admin-guide/pm/intel_u
  F:	drivers/platform/x86/intel/uncore-frequency/
 =20
  INTEL USBIO USB I/O EXPANDER DRIVERS
 -M:	Israel Cepeda <israel.a.cepeda.lopez@intel.com>
  M:	Hans de Goede <hansg@kernel.org>
 -R:	Sakari Ailus <sakari.ailus@linux.intel.com>
 +M:	Sakari Ailus <sakari.ailus@linux.intel.com>
 +R:	Antti Laakso <antti.laakso@linux.intel.com>
  S:	Maintained
  F:	drivers/gpio/gpio-usbio.c
  F:	drivers/i2c/busses/i2c-usbio.c
@@@ -14449,8 -14385,8 +14449,8 @@@ S:	Odd Fixe
  Q:	https://patchwork.kernel.org/project/linux-kbuild/list/
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git
  F:	Documentation/kbuild/kconfig*
 +F:	scripts/config
  F:	scripts/Kconfig.include
 -F:	scripts/Kconfig.toolchain
  F:	scripts/kconfig/
 =20
  KCORE
@@@ -14493,18 -14429,12 +14493,18 @@@ M:	Pratyush Yadav <pratyush@kernel.org
  L:	kexec@lists.infradead.org
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 +F:	Documentation/ABI/obsolete/sysfs-kernel-kexec-kdump
 +F:	Documentation/ABI/testing/sysfs-kernel-kexec-kdump
 +F:	Documentation/ABI/testing/sysfs-kernel-vmcoreinfo
  F:	Documentation/admin-guide/kdump/
  F:	fs/proc/vmcore.c
  F:	include/linux/crash_core.h
  F:	include/linux/crash_dump.h
 +F:	include/linux/crash_reserve.h
 +F:	include/linux/vmcore_info.h
  F:	include/uapi/linux/vmcore.h
  F:	kernel/crash_*.c
 +F:	kernel/vmcore_info.c
 =20
  KEENE FM RADIO TRANSMITTER DRIVER
  M:	Hans Verkuil <hverkuil@kernel.org>
@@@ -14531,7 -14461,6 +14531,7 @@@ F:	Documentation/kbuild
  F:	Makefile
  F:	scripts/*vmlinux*
  F:	scripts/Kbuild*
 +F:	scripts/Kconfig.toolchain
  F:	scripts/Makefile*
  F:	scripts/bash-completion/
  F:	scripts/basic/
@@@ -14704,9 -14633,7 +14704,9 @@@ R:	Zenghui Yu <yuzenghui@huawei.com
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  L:	kvmarm@lists.linux.dev
  S:	Maintained
 +P:	Documentation/process/maintainer-kvm-arm64.rst
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/kvmarm/kvmarm.git
 +F:	Documentation/process/maintainer-kvm-arm64.rst
  F:	Documentation/virt/kvm/arm/
  F:	Documentation/virt/kvm/devices/arm*
  F:	arch/arm64/include/asm/kvm*
@@@ -14848,14 -14775,10 +14848,14 @@@ M:	Pratyush Yadav <pratyush@kernel.org
  L:	kexec@lists.infradead.org
  W:	http://kernel.org/pub/linux/utils/kernel/kexec/
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 +F:	drivers/of/kexec.c
  F:	include/linux/kexec.h
 +F:	include/linux/purgatory.h
  F:	include/uapi/linux/kexec.h
  F:	kernel/Kconfig.kexec
 +F:	kernel/irq/kexec.c
  F:	kernel/kexec*
 +F:	tools/testing/selftests/kexec/
 =20
  KEXEC HANDOVER (KHO)
  M:	Mike Rapoport <rppt@kernel.org>
@@@ -14868,14 -14791,10 +14868,11 @@@ S:	Maintaine
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
  F:	Documentation/admin-guide/mm/kho.rst
  F:	Documentation/core-api/kho/*
 +F:	drivers/of/kexec.c
  F:	include/asm-generic/kexec_handover.h
  F:	include/linux/kexec_handover.h
  F:	include/linux/kho/
- F:	include/linux/kho_block.h
- F:	include/linux/kho_radix_tree.h
- F:	kernel/liveupdate/kexec_handover*
- F:	kernel/liveupdate/kho_block.c
+ F:	kernel/liveupdate/kho_*
  F:	lib/test_kho.c
  F:	tools/testing/selftests/kho/
 =20
@@@ -16191,14 -16110,6 +16188,14 @@@ L:	linux-mips@vger.kernel.or
  S:	Maintained
  F:	arch/mips/boot/dts/img/pistachio*
 =20
 +MARVEL ALPHASERVER ENVIRONMENTAL SENSOR DRIVER
 +M:	Matt Turner <mattst88@gmail.com>
 +L:	linux-hwmon@vger.kernel.org
 +L:	linux-alpha@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/hwmon/marvel-env.rst
 +F:	drivers/hwmon/marvel-env.c
 +
  MARVELL 88E6XXX ETHERNET SWITCH FABRIC DRIVER
  M:	Andrew Lunn <andrew@lunn.ch>
  L:	netdev@vger.kernel.org
@@@ -16367,7 -16278,7 +16364,7 @@@ S:	Supporte
  F:	drivers/perf/marvell_pem_pmu.c
 =20
  MARVELL PRESTERA ETHERNET SWITCH DRIVER
 -M:	Elad Nachman <enachman@marvell.com>
 +M:	Elad Nachman <eladv6@gmail.com>
  S:	Supported
  W:	https://github.com/Marvell-switching/switchdev-prestera
  F:	drivers/net/ethernet/marvell/prestera/
@@@ -17569,7 -17480,6 +17566,7 @@@ S:	Maintaine
  F:	Documentation/mm/allocation-profiling.rst
  F:	include/linux/alloc_tag.h
  F:	include/linux/pgalloc_tag.h
 +F:	include/trace/events/alloc_tag.h
  F:	include/uapi/linux/alloc_tag.h
  F:	mm/alloc_tag.c
  F:	tools/testing/selftests/alloc_tag/
@@@ -17585,9 -17495,11 +17582,9 @@@ F:	mm/balloon.
 =20
  MEMORY MANAGEMENT - CORE
  M:	David Hildenbrand <david@kernel.org>
 -R:	Lorenzo Stoakes <ljs@kernel.org>
  R:	Liam R. Howlett <liam@infradead.org>
  R:	Vlastimil Babka <vbabka@kernel.org>
  R:	Mike Rapoport <rppt@kernel.org>
 -R:	Suren Baghdasaryan <surenb@google.com>
  R:	Michal Hocko <mhocko@suse.com>
  L:	linux-mm@kvack.org
  S:	Maintained
@@@ -17634,30 -17546,12 +17631,30 @@@ F:	mm/mmzone.
  F:	mm/pagewalk.c
  F:	mm/pgtable-generic.c
  F:	mm/ptdump.c
 +F:	mm/tests/vmstat_kunit.c
  F:	mm/util.c
  F:	mm/vmpressure.c
  F:	mm/vmstat.c
  F:	scripts/gdb/linux/mm.py
  N:	include\/linux\/page[-_][a-zA-Z]*
 =20
 +MEMORY MANAGEMENT - DAMON
 +M:	SJ Park <sj@kernel.org>
 +L:	damon@lists.linux.dev
 +L:	linux-mm@kvack.org
 +S:	Maintained
 +W:	https://damonitor.github.io
 +P:	Documentation/mm/damon/maintainer-profile.rst
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/damon.git for-next
 +F:	Documentation/ABI/testing/sysfs-kernel-mm-damon
 +F:	Documentation/admin-guide/mm/damon/
 +F:	Documentation/mm/damon/
 +F:	include/linux/damon.h
 +F:	include/trace/events/damon.h
 +F:	mm/damon/
 +F:	samples/damon/
 +F:	tools/testing/selftests/damon/
 +
  MEMORY MANAGEMENT - EXECMEM
  M:	Andrew Morton <akpm@linux-foundation.org>
  M:	Mike Rapoport <rppt@kernel.org>
@@@ -17731,10 -17625,10 +17728,10 @@@ K:	(?i:vmemmap
 =20
  MEMORY MANAGEMENT - MGLRU (MULTI-GEN LRU)
  M:	Andrew Morton <akpm@linux-foundation.org>
 -R:	Kairui Song <kasong@tencent.com>
 +M:	Kairui Song <kasong@tencent.com>
 +R:	Barry Song <baohua@kernel.org>
  R:	Qi Zheng <qi.zheng@linux.dev>
  R:	Shakeel Butt <shakeel.butt@linux.dev>
 -R:	Barry Song <baohua@kernel.org>
  R:	Axel Rasmussen <axelrasmussen@google.com>
  R:	Yuanchu Xie <yuanchu@google.com>
  R:	Wei Xu <weixugc@google.com>
@@@ -17748,9 -17642,7 +17745,9 @@@ F:	Documentation/admin-guide/mm/multige
  F:	Documentation/mm/multigen_lru.rst
  F:	include/linux/mm_inline.h
  F:	include/linux/mmzone.h
 +F:	mm/trace_vmscan.h
  F:	mm/vmscan.c
 +F:	mm/vmscan.h
  F:	mm/workingset.c
 =20
  MEMORY MANAGEMENT - MIGRATION
@@@ -17774,9 -17666,11 +17771,9 @@@ F:	mm/migrate_device.
  MEMORY MANAGEMENT - MISC
  M:	Andrew Morton <akpm@linux-foundation.org>
  M:	David Hildenbrand <david@kernel.org>
 -R:	Lorenzo Stoakes <ljs@kernel.org>
  R:	Liam R. Howlett <liam@infradead.org>
  R:	Vlastimil Babka <vbabka@kernel.org>
  R:	Mike Rapoport <rppt@kernel.org>
 -R:	Suren Baghdasaryan <surenb@google.com>
  R:	Michal Hocko <mhocko@suse.com>
  L:	linux-mm@kvack.org
  S:	Maintained
@@@ -17878,7 -17772,6 +17875,7 @@@ F:	include/linux/compaction.
  F:	include/linux/gfp.h
  F:	include/linux/page-isolation.h
  F:	include/linux/pageblock-flags.h
 +F:	include/linux/page_ext.h
  F:	include/trace/events/compaction.h
  F:	include/trace/events/page_isolation.h
  F:	include/trace/events/page_ref.h
@@@ -17905,14 -17798,15 +17902,14 @@@ F:	tools/mm/page_owner_sort.
  MEMORY MANAGEMENT - RECLAIM
  M:	Andrew Morton <akpm@linux-foundation.org>
  M:	Johannes Weiner <hannes@cmpxchg.org>
 -R:	David Hildenbrand <david@kernel.org>
  R:	Michal Hocko <mhocko@kernel.org>
  R:	Qi Zheng <qi.zheng@linux.dev>
  R:	Shakeel Butt <shakeel.butt@linux.dev>
 -R:	Lorenzo Stoakes <ljs@kernel.org>
  L:	linux-mm@kvack.org
  S:	Maintained
 -F:	include/trace/events/vmscan.h
 +F:	mm/trace_vmscan.h
  F:	mm/vmscan.c
 +F:	mm/vmscan.h
  F:	mm/workingset.c
 =20
  MEMORY MANAGEMENT - RMAP (REVERSE MAPPING)
@@@ -18057,6 -17951,7 +18054,6 @@@ F:	tools/testing/selftests/mm/uffd-*.[c
 =20
  MEMORY MANAGEMENT - RUST
  M:	Alice Ryhl <aliceryhl@google.com>
 -R:	Lorenzo Stoakes <ljs@kernel.org>
  R:	Liam R. Howlett <liam@infradead.org>
  L:	linux-mm@kvack.org
  L:	rust-for-linux@vger.kernel.org
@@@ -18069,37 -17964,30 +18066,37 @@@ F:	rust/kernel/mm.r
  F:	rust/kernel/mm/
  F:	rust/kernel/page.rs
 =20
 -MEMORY MAPPING
 -M:	Andrew Morton <akpm@linux-foundation.org>
 -M:	Liam R. Howlett <liam@infradead.org>
 +MEMORY MANAGEMENT - VMA
  M:	Lorenzo Stoakes <ljs@kernel.org>
 +M:	Liam R. Howlett <liam@infradead.org>
 +M:	Suren Baghdasaryan <surenb@google.com>
  R:	Vlastimil Babka <vbabka@kernel.org>
 -R:	Jann Horn <jannh@google.com>
 +R:	Shakeel Butt <shakeel.butt@linux.dev>
  R:	Pedro Falcato <pfalcato@suse.de>
 +R:	David Hildenbrand <david@kernel.org>
 +R:	Jann Horn <jannh@google.com>
  L:	linux-mm@kvack.org
  S:	Maintained
 -W:	http://www.linux-mm.org
 -T:	git git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/vma.git for-next
  F:	Documentation/core-api/protection-keys.rst
  F:	Documentation/filesystems/mmap_prepare.rst
 +F:	Documentation/mm/process_addrs.rst
  F:	Documentation/userspace-api/mseal.rst
  F:	fs/proc/task_mmu.c
  F:	fs/proc/task_nommu.c
  F:	include/linux/mman.h
 +F:	include/linux/mmap_lock.h
  F:	include/linux/pkeys.h
  F:	include/trace/events/mmap.h
 +F:	include/trace/events/mmap_lock.h
 +F:	include/uapi/asm-generic/mman-common.h
  F:	include/uapi/linux/mman.h
  F:	mm/char-mem.c
 +F:	mm/madvise.c
  F:	mm/mincore.c
  F:	mm/mlock.c
  F:	mm/mmap.c
 +F:	mm/mmap_lock.c
  F:	mm/mprotect.c
  F:	mm/mremap.c
  F:	mm/mseal.c
@@@ -18113,6 -18001,36 +18110,6 @@@ F:	mm/vma_internal.
  F:	tools/testing/selftests/mm/merge.c
  F:	tools/testing/vma/
 =20
 -MEMORY MAPPING - LOCKING
 -M:	Andrew Morton <akpm@linux-foundation.org>
 -M:	Suren Baghdasaryan <surenb@google.com>
 -M:	Liam R. Howlett <liam@infradead.org>
 -M:	Lorenzo Stoakes <ljs@kernel.org>
 -R:	Vlastimil Babka <vbabka@kernel.org>
 -R:	Shakeel Butt <shakeel.butt@linux.dev>
 -L:	linux-mm@kvack.org
 -S:	Maintained
 -W:	http://www.linux-mm.org
 -T:	git git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
 -F:	Documentation/mm/process_addrs.rst
 -F:	include/linux/mmap_lock.h
 -F:	include/trace/events/mmap_lock.h
 -F:	mm/mmap_lock.c
 -
 -MEMORY MAPPING - MADVISE (MEMORY ADVICE)
 -M:	Andrew Morton <akpm@linux-foundation.org>
 -M:	Liam R. Howlett <liam@infradead.org>
 -M:	Lorenzo Stoakes <ljs@kernel.org>
 -M:	David Hildenbrand <david@kernel.org>
 -R:	Vlastimil Babka <vbabka@kernel.org>
 -R:	Jann Horn <jannh@google.com>
 -L:	linux-mm@kvack.org
 -S:	Maintained
 -W:	http://www.linux-mm.org
 -T:	git git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
 -F:	include/uapi/asm-generic/mman-common.h
 -F:	mm/madvise.c
 -
  MEMORY TECHNOLOGY DEVICES (MTD)
  M:	Miquel Raynal <miquel.raynal@bootlin.com>
  M:	Richard Weinberger <richard@nod.at>
@@@ -18149,6 -18067,15 +18146,6 @@@ F:	Documentation/driver-api/men-chamele
  F:	drivers/mcb/
  F:	include/linux/mcb.h
 =20
 -MEN F21BMC (Board Management Controller)
 -M:	Andreas Werner <andreas.werner@men.de>
 -S:	Supported
 -F:	Documentation/hwmon/menf21bmc.rst
 -F:	drivers/hwmon/menf21bmc_hwmon.c
 -F:	drivers/leds/leds-menf21bmc.c
 -F:	drivers/mfd/menf21bmc.c
 -F:	drivers/watchdog/menf21bmc_wdt.c
 -
  MEN Z069 WATCHDOG DRIVER
  M:	Johannes Thumshirn <jth@kernel.org>
  L:	linux-watchdog@vger.kernel.org
@@@ -18374,16 -18301,6 +18371,16 @@@ L:	netdev@vger.kernel.or
  S:	Maintained
  F:	drivers/net/phy/microchip_t1.c
 =20
 +MICROCHIP LAN9645X ETHERNET SWITCH DRIVER
 +M:	Jens Emil Schulz =D8stergaard <jensemil.schulzostergaard@microchip.com>
 +M:	UNGLinuxDriver@microchip.com
 +L:	netdev@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/net/dsa/microchip,lan96455s-switch.y=
aml
 +F:	drivers/net/dsa/microchip/lan9645x/*
 +F:	include/linux/dsa/lan9645x.h
 +F:	net/dsa/tag_lan9645x.c
 +
  MICROCHIP LAN966X ETHERNET DRIVER
  M:	Horatiu Vultur <horatiu.vultur@microchip.com>
  M:	Daniel Machon <daniel.machon@microchip.com>
@@@ -18411,14 -18328,6 +18408,14 @@@ L:	netdev@vger.kernel.or
  S:	Maintained
  F:	drivers/net/ethernet/microchip/sparx5/lan969x/*
 =20
 +MICROCHIP LAN969X FAN CONTROLLER DRIVER
 +M:	Robert Marko <robert.marko@sartura.hr>
 +L:	linux-hwmon@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/hwmon/microchip,lan9691-fan.yaml
 +F:	Documentation/hwmon/lan969x-fan.rst
 +F:	drivers/hwmon/lan969x-fan.c
 +
  MICROCHIP LCDFB DRIVER
  M:	Nicolas Ferre <nicolas.ferre@microchip.com>
  L:	linux-fbdev@vger.kernel.org
@@@ -19000,7 -18909,6 +18997,7 @@@ M:	Dan Callaghan <dan.callaghan@morsemi
  R:	Arien Judge <arien.judge@morsemicro.com>
  L:	linux-wireless@vger.kernel.org
  S:	Supported
 +T:	git https://github.com/MorseMicro/linux-wireless.git
  F:	drivers/net/wireless/morsemicro/
 =20
  MOST(R) TECHNOLOGY DRIVER
@@@ -19031,7 -18939,6 +19028,7 @@@ M:	David Yang <mmyangfl@gmail.com
  L:	netdev@vger.kernel.org
  S:	Maintained
  F:	Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml
 +F:	Documentation/networking/devlink/yt921x.rst
  F:	drivers/net/dsa/motorcomm/
  F:	net/dsa/tag_yt921x.c
 =20
@@@ -19170,13 -19077,6 +19167,13 @@@ L:	platform-driver-x86@vger.kernel.or
  S:	Maintained
  F:	drivers/platform/x86/msi-laptop.c
 =20
 +MSI MYSTIC LIGHT HARDWARE MONITORING DRIVER
 +M:	Tomasz Bojanowski <tomasz@bojanowski.me>
 +L:	linux-hwmon@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/hwmon/msi_mystic_light.rst
 +F:	drivers/hwmon/msi_mystic_light.c
 +
  MSI WMI SUPPORT
  L:	platform-driver-x86@vger.kernel.org
  S:	Orphan
@@@ -19637,7 -19537,6 +19634,7 @@@ M:	"David S. Miller" <davem@davemloft.n
  M:	Eric Dumazet <edumazet@kernel.org>
  M:	Jakub Kicinski <kuba@kernel.org>
  M:	Paolo Abeni <pabeni@redhat.com>
 +M:	Willem de Bruijn <willemb@google.com>
  R:	Simon Horman <horms@kernel.org>
  L:	netdev@vger.kernel.org
  S:	Maintained
@@@ -20136,8 -20035,6 +20133,8 @@@ F:	drivers/ntb/hw/intel
  NTFS FILESYSTEM
  M:	Namjae Jeon <linkinjeon@kernel.org>
  M:	Hyunchul Lee <hyc.lee@gmail.com>
 +R:	Baolin Liu <liubaolin12138@163.com>
 +R:	Baolin Liu <liubaolin@kylinos.cn>
  L:	ntfs@lists.linux.dev
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git
@@@ -20173,14 -20070,6 +20170,14 @@@ F:	drivers/nubus
  F:	include/linux/nubus.h
  F:	include/uapi/linux/nubus.h
 =20
 +NUVOTON MA35D1 CLOCK CONTROLLER DRIVER
 +M:	Miquel Raynal <miquel.raynal@bootlin.com>
 +L:	linux-clk@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/clock/nuvoton,ma35d1-clk.yaml
 +F:	drivers/clk/nuvoton/clk-ma35d1*
 +F:	include/dt-bindings/clock/nuvoton,ma35d1-clk.h
 +
  NUVOTON NCT6694 MFD DRIVER
  M:	Ming Yu <tmyu0@nuvoton.com>
  S:	Supported
@@@ -20495,13 -20384,6 +20492,13 @@@ F:	drivers/gpu/drm/bridge/tda998x_drv.
  F:	include/dt-bindings/display/tda998x.h
  K:	"nxp,tda998x"
 =20
 +NXP TFA9865 AMPLIFIER DRIVER
 +M:	Venkat Yadlapati <venkat.yadlapati@yahoo.com>
 +L:	linux-sound@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/sound/nxp,tfa9865.yaml
 +F:	sound/soc/codecs/tfa9865.c
 +
  NXP TFA9879 DRIVER
  M:	Peter Rosin <peda@lysator.liu.se>
  L:	linux-sound@vger.kernel.org
@@@ -20605,6 -20487,7 +20602,6 @@@ M:	Jarkko Nikula <jarkko.nikula@bitmer.
  L:	linux-sound@vger.kernel.org
  L:	linux-omap@vger.kernel.org
  S:	Maintained
 -F:	sound/soc/ti/n810.c
  F:	sound/soc/ti/omap*
  F:	sound/soc/ti/rx51.c
  F:	sound/soc/ti/sdma-pcm.*
@@@ -20644,6 -20527,7 +20641,6 @@@ M:	Roger Quadros <rogerq@kernel.org
  M:	Tony Lindgren <tony@atomide.com>
  L:	linux-omap@vger.kernel.org
  S:	Maintained
 -F:	arch/arm/mach-omap2/*gpmc*
  F:	drivers/memory/omap-gpmc.c
 =20
  OMAP GPIO DRIVER
@@@ -20777,6 -20661,13 +20774,6 @@@ F:	drivers/regulator/twl6030-regulator.
  F:	include/linux/platform_data/i2c-omap.h
  F:	include/linux/platform_data/ti-sysc.h
 =20
 -OMFS FILESYSTEM
 -M:	Bob Copeland <me@bobcopeland.com>
 -L:	linux-karma-devel@lists.sourceforge.net
 -S:	Maintained
 -F:	Documentation/filesystems/omfs.rst
 -F:	fs/omfs/
 -
  OMNIVISION OG01A1B SENSOR DRIVER
  M:	Sakari Ailus <sakari.ailus@linux.intel.com>
  L:	linux-media@vger.kernel.org
@@@ -21278,7 -21169,7 +21275,7 @@@ S:	Maintaine
  W:	https://linuxtv.org
  Q:	http://patchwork.linuxtv.org/project/linux-media/list/
  T:	git git://linuxtv.org/mhadli/v4l-dvb-davinci_devices.git
 -F:	Documentation/devicetree/bindings/media/i2c/ovti,ov2659.txt
 +F:	Documentation/devicetree/bindings/media/i2c/ovti,ov2659.yaml
  F:	drivers/media/i2c/ov2659.c
  F:	include/media/i2c/ov2659.h
 =20
@@@ -21742,6 -21633,21 +21739,21 @@@ L:	linux-pci@vger.kernel.or
  S:	Supported
  F:	Documentation/PCI/pci-error-recovery.rst
 =20
+ PCI LIVE UPDATE
+ M:	David Matlack <dmatlack@google.com>
+ R:	Pasha Tatashin <pasha.tatashin@soleen.com>
+ R:	Mike Rapoport <rppt@kernel.org>
+ R:	Pratyush Yadav <pratyush@kernel.org>
+ L:	kexec@lists.infradead.org
+ L:	linux-pci@vger.kernel.org
+ S:	Maintained
+ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+ F:	Documentation/PCI/liveupdate.rst
+ F:	drivers/pci/liveupdate.c
+ F:	drivers/pci/liveupdate.h
+ F:	include/linux/kho/abi/pci.h
+ F:	include/linux/pci_liveupdate.h
+=20
  PCI MSI DRIVER FOR ALTERA MSI IP
  L:	linux-pci@vger.kernel.org
  S:	Orphan
@@@ -21806,7 -21712,6 +21818,7 @@@ Q:	https://patchwork.kernel.org/project
  B:	https://bugzilla.kernel.org
  C:	irc://irc.oftc.net/linux-pci
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git
 +F:	Documentation/ABI/testing/sysfs-bus-pci-devices-aer
  F:	Documentation/ABI/testing/sysfs-devices-pci-host-bridge
  F:	Documentation/PCI/
  F:	Documentation/devicetree/bindings/pci/
@@@ -21832,7 -21737,6 +21844,7 @@@ F:	rust/helpers/pci.
  F:	rust/kernel/pci.rs
  F:	rust/kernel/pci/
  F:	samples/rust/rust_driver_pci.rs
 +F:	samples/rust/rust_driver_sriov/
 =20
  PCIE BANDWIDTH CONTROLLER
  M:	Ilpo J=E4rvinen <ilpo.jarvinen@linux.intel.com>
@@@ -22018,18 -21922,6 +22030,18 @@@ PDS DSC VIRTIO DATA PATH ACCELERATO
  R:	Brett Creeley <brett.creeley@amd.com>
  F:	drivers/vdpa/pds/
 =20
 +PEAK-SYSTEM CAN DRIVERS
 +M:	St=E9phane Grosjean <s.grosjean@peak-system.fr>
 +R:	PEAK-System Linux support <socketcan@peak-system.fr>
 +L:	linux-can@vger.kernel.org
 +S:	Supported
 +F:	Documentation/ABI/testing/sysfs-class-net-peak_usb
 +F:	drivers/net/can/peak_canfd/
 +F:	drivers/net/can/sja1000/peak_pci.c
 +F:	drivers/net/can/sja1000/peak_pcmcia.c
 +F:	drivers/net/can/usb/peak_usb/
 +F:	include/linux/can/dev/peak_canfd.h
 +
  PECI HARDWARE MONITORING DRIVERS
  M:	Iwona Winiarska <iwona.winiarska@intel.com>
  L:	linux-hwmon@vger.kernel.org
@@@ -22054,7 -21946,6 +22066,7 @@@ L:	netdev@vger.kernel.or
  S:	Maintained
  F:	Documentation/networking/device_drivers/ethernet/pensando/ionic.rst
  F:	drivers/net/ethernet/pensando/
 +F:	include/linux/ionic/
 =20
  PER-CPU MEMORY ALLOCATOR
  M:	Dennis Zhou <dennis@kernel.org>
@@@ -22478,7 -22369,7 +22490,7 @@@ M:	Lorenzo Pieralisi <lpieralisi@kernel
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  S:	Maintained
  F:	Documentation/devicetree/bindings/arm/psci.yaml
 -F:	drivers/firmware/psci/
 +F:	drivers/firmware/arm/psci/
  F:	include/linux/psci.h
  F:	include/uapi/linux/psci.h
 =20
@@@ -22729,8 -22620,9 +22741,8 @@@ T:	git git://linuxtv.org/media.gi
  F:	drivers/media/cec/usb/pulse8/
 =20
  PURELIFI PLFXLC DRIVER
 -M:	Srinivasan Raju <srini.raju@purelifi.com>
  L:	linux-wireless@vger.kernel.org
 -S:	Supported
 +S:	Orphan
  F:	drivers/net/wireless/purelifi/
 =20
  PVRUSB2 VIDEO4LINUX DRIVER
@@@ -23026,7 -22918,6 +23038,7 @@@ N:	ath12
 =20
  QUALCOMM ATHEROS ATH10K WIRELESS DRIVER
  M:	Jeff Johnson <jjohnson@kernel.org>
 +M:	Loic Poulain <loic.poulain@oss.qualcomm.com>
  L:	linux-wireless@vger.kernel.org
  L:	ath10k@lists.infradead.org
  S:	Supported
@@@ -23439,15 -23330,6 +23451,15 @@@ L:	linux-wireless@vger.kernel.or
  S:	Maintained
  F:	drivers/net/wireless/quantenna/
 =20
 +QUIC PROTOCOL
 +M:	Xin Long <lucien.xin@gmail.com>
 +L:	quic@lists.linux.dev
 +S:	Maintained
 +W:	https://github.com/lxin/quic
 +F:	include/linux/quic.h
 +F:	include/uapi/linux/quic.h
 +F:	net/quic/
 +
  RADEON and AMDGPU DRM DRIVERS
  M:	Alex Deucher <alexander.deucher@amd.com>
  M:	Christian K=F6nig <christian.koenig@amd.com>
@@@ -23778,13 -23660,6 +23790,13 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/net/pse-pd/realtek,pse-mcu-gen1.yaml
  F:	drivers/net/pse-pd/realtek-pse-mcu*
 =20
 +REALTEK RESET DRIVERS
 +M:	Cheng-Yu Lee <cylee12@realtek.com>
 +M:	Yu-Chun Lin <eleanor.lin@realtek.com>
 +S:	Supported
 +F:	drivers/reset/realtek/*
 +F:	include/dt-bindings/reset/realtek,rtd1625.h
 +
  REALTEK RTL83xx SMI DSA ROUTER CHIPS
  M:	Linus Walleij <linusw@kernel.org>
  M:	Luiz Angelo Daros de Luca <luizluca@gmail.com>
@@@ -23966,13 -23841,6 +23978,13 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/mtd/renesas-nandc.yaml
  F:	drivers/mtd/nand/raw/renesas-nand-controller.c
 =20
 +RENESAS R-CAR GEN4 GPTP DRIVER
 +M:	Niklas S=F6derlund <niklas.soderlund@ragnatech.se>
 +L:	linux-renesas-soc@vger.kernel.org
 +S:	Supported
 +F:	Documentation/devicetree/bindings/ptp/renesas,rcar-gen4-gptp.yaml
 +F:	drivers/ptp/ptp_rcar_gen4.c
 +
  RENESAS R-CAR GYROADC DRIVER
  M:	Marek Vasut <marek.vasut+renesas@mailbox.org>
  L:	linux-iio@vger.kernel.org
@@@ -24281,6 -24149,14 +24293,6 @@@ F:	Documentation/devicetree/bindings/ri
  F:	Documentation/devicetree/bindings/timer/andestech,plmt0.yaml
  F:	arch/riscv/boot/dts/andes/
 =20
 -RISC-V ANLOGIC SoC SUPPORT
 -M:	Conor Dooley <conor@kernel.org>
 -T:	git https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git/
 -L:	linux-riscv@lists.infradead.org
 -S:	Odd Fixes
 -F:	Documentation/devicetree/bindings/riscv/anlogic.yaml
 -F:	arch/riscv/boot/dts/anlogic/
 -
  RISC-V ARCHITECTURE
  M:	Paul Walmsley <pjw@kernel.org>
  M:	Palmer Dabbelt <palmer@dabbelt.com>
@@@ -24353,19 -24229,8 +24365,19 @@@ M:	Conor Dooley <conor@kernel.org
  L:	linux-riscv@lists.infradead.org
  S:	Odd Fixes
  T:	git https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git/
 +F:	Documentation/devicetree/bindings/riscv/anlogic.yaml
 +F:	Documentation/devicetree/bindings/riscv/openhwgroup.yaml
 +F:	arch/riscv/boot/dts/anlogic/
  F:	arch/riscv/boot/dts/canaan/
  F:	arch/riscv/boot/dts/sifive/
 +F:	arch/riscv/boot/dts/openhwgroup/
 +
 +RISC-V OPENHW GROUP SoC SUPPORT
 +M:	Marouene Boubakri <marouene.boubakri@oss.nxp.com>
 +L:	linux-riscv@lists.infradead.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/riscv/openhwgroup.yaml
 +F:	arch/riscv/boot/dts/openhwgroup/
 =20
  RISC-V PMU DRIVERS
  M:	Atish Patra <atish.patra@linux.dev>
@@@ -24442,20 -24307,29 +24454,20 @@@ L:	linux-riscv@lists.infradead.or
  S:	Maintained
  Q:	https://patchwork.kernel.org/project/riscv-thead/list/
  T:	git https://git.kernel.org/pub/scm/linux/kernel/git/fustini/linux.git
 -F:	Documentation/devicetree/bindings/clock/thead,th1520-clk-ap.yaml
 -F:	Documentation/devicetree/bindings/firmware/thead,th1520-aon.yaml
 -F:	Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
 -F:	Documentation/devicetree/bindings/net/thead,th1520-gmac.yaml
 -F:	Documentation/devicetree/bindings/pinctrl/thead,th1520-pinctrl.yaml
 -F:	Documentation/devicetree/bindings/pwm/thead,th1520-pwm.yaml
 -F:	Documentation/devicetree/bindings/reset/thead,th1520-reset.yaml
  F:	arch/riscv/boot/dts/thead/
 -F:	drivers/clk/thead/clk-th1520-ap.c
 -F:	drivers/firmware/thead,th1520-aon.c
 -F:	drivers/gpu/drm/bridge/th1520-dw-hdmi.c
 -F:	drivers/mailbox/mailbox-th1520.c
 +F:	drivers/clk/thead/
  F:	drivers/net/ethernet/stmicro/stmmac/dwmac-thead.c
 -F:	drivers/pinctrl/pinctrl-th1520.c
  F:	drivers/pmdomain/thead/
 -F:	drivers/power/reset/th1520-aon-reboot.c
  F:	drivers/power/sequencing/pwrseq-thead-gpu.c
 -F:	drivers/pwm/pwm_th1520.rs
 -F:	drivers/reset/reset-th1520.c
 -F:	include/dt-bindings/clock/thead,th1520-clk-ap.h
 -F:	include/dt-bindings/power/thead,th1520-power.h
 -F:	include/dt-bindings/reset/thead,th1520-reset.h
 -F:	include/linux/firmware/thead/thead,th1520-aon.h
 +N:	th1520
 +
 +RISC-V ULTRARISC SoC SUPPORT
 +M:	Xincheng Ji <jixincheng@ultrarisc.com>
 +L:	linux-riscv@lists.infradead.org
 +S:	Supported
 +T:	git https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git/
 +F:	Documentation/devicetree/bindings/riscv/ultrarisc.yaml
 +F:	arch/riscv/boot/dts/ultrarisc/
 =20
  RNBD BLOCK DRIVERS
  M:	Md. Haris Iqbal <haris.iqbal@ionos.com>
@@@ -24798,6 -24672,7 +24810,6 @@@ K:	\b(?i:rust)\
  RUST [ALLOC]
  M:	Danilo Krummrich <dakr@kernel.org>
  M:	Alice Ryhl <aliceryhl@google.com>
 -R:	Lorenzo Stoakes <ljs@kernel.org>
  R:	Vlastimil Babka <vbabka@kernel.org>
  R:	Liam R. Howlett <liam@infradead.org>
  R:	Uladzislau Rezki <urezki@gmail.com>
@@@ -25133,7 -25008,7 +25145,7 @@@ F:	include/linux/firmware/samsung/exyno
 =20
  SAMSUNG EXYNOS ACPM THERMAL DRIVER
  M:	Tudor Ambarus <tudor.ambarus@linaro.org>
 -L:	linux-kernel@vger.kernel.org
 +L:	linux-pm@vger.kernel.org
  L:	linux-samsung-soc@vger.kernel.org
  S:	Supported
  F:	Documentation/devicetree/bindings/thermal/google,gs101-tmu-top.yaml
@@@ -25606,9 -25481,9 +25618,9 @@@ M:	Lorenzo Pieralisi <lpieralisi@kernel
  M:	Sudeep Holla <sudeep.holla@kernel.org>
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  S:	Maintained
 -F:	drivers/firmware/smccc/
 -F:	include/linux/arm-smccc-bus.h
 +F:	drivers/firmware/arm/smccc/
  F:	include/linux/arm-smccc.h
 +F:	include/linux/arm-smccc-bus.h
  F:	include/linux/device-id/arm_smccc.h
 =20
  SECURITY CONTACT
@@@ -25896,13 -25771,6 +25908,13 @@@ F:	drivers/media/mmc/siano
  F:	drivers/media/usb/siano/
  F:	drivers/media/usb/siano/
 =20
 +SIEMENS IPC EC SENSORS DRIVER
 +M:	Benedikt Niedermayr <benedikt.niedermayr@siemens.com>
 +L:	linux-hwmon@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/hwmon/simatic-ipc-ec-sensors.rst
 +F:	drivers/hwmon/simatic-ipc-ec-sensors.c
 +
  SIEMENS IPC LED DRIVERS
  M:	Bao Cheng Su <baocheng.su@siemens.com>
  M:	Benedikt Niedermayr <benedikt.niedermayr@siemens.com>
@@@ -25954,13 -25822,6 +25966,13 @@@ S:	Supporte
  F:	Documentation/devicetree/bindings/net/wireless/silabs,wfx.yaml
  F:	drivers/net/wireless/silabs/
 =20
 +SILICON MITUS SM5714 FUEL GAUGE DRIVER
 +M:	Nizat Mikayilli <nacht@dxdmail.cc>
 +L:	linux-pm@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/power/supply/siliconmitus,sm5714-fue=
l-gauge.yaml
 +F:	drivers/power/supply/sm5714-battery.c
 +
  SILICON MOTION SM712 FRAME BUFFER DRIVER
  M:	Sudip Mukherjee <sudipm.mukherjee@gmail.com>
  M:	Teddy Wang <teddy.wang@siliconmotion.com>
@@@ -26220,7 -26081,7 +26232,7 @@@ M:	James Morse <james.morse@arm.com
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  S:	Maintained
  F:	Documentation/devicetree/bindings/arm/firmware/sdei.txt
 -F:	drivers/firmware/arm_sdei*
 +F:	drivers/firmware/arm/sdei*
  F:	include/linux/arm_sdei.h
  F:	include/uapi/linux/arm_sdei.h
 =20
@@@ -26406,11 -26267,12 +26418,11 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/media/i2c/sony,imx576.yaml
  F:	drivers/media/i2c/imx576.c
 =20
 -SONY IMX678 SENSOR DRIVER
 -M:	Jai Luthra <jai.luthra@ideasonboard.com>
 -L:	linux-media@vger.kernel.org
 +SONY IMX908 SENSOR DRIVER
 +M:	Lachlan Michael <lachlan.michael@sony.com>
  S:	Maintained
 -F:	Documentation/devicetree/bindings/media/i2c/sony,imx678.yaml
 -F:	drivers/media/i2c/imx678.c
 +F:	Documentation/devicetree/bindings/media/i2c/sony,imx908.yaml
 +F:	drivers/media/i2c/imx908.c
 =20
  SONY MEMORYSTICK SUBSYSTEM
  M:	Maxim Levitsky <maximlevitsky@gmail.com>
@@@ -26422,13 -26284,6 +26434,13 @@@ T:	git git://git.kernel.org/pub/scm/lin
  F:	drivers/memstick/
  F:	include/linux/memstick.h
 =20
 +SONY STARVIS 2 SENSOR DRIVER
 +M:	Jai Luthra <jai.luthra@ideasonboard.com>
 +L:	linux-media@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/media/i2c/sony,imx678.yaml
 +F:	drivers/media/i2c/sony-starvis2.c
 +
  SONY VAIO CONTROL DEVICE DRIVER
  M:	Mattia Dongili <malattia@linux.it>
  L:	platform-driver-x86@vger.kernel.org
@@@ -26599,6 -26454,7 +26611,6 @@@ F:	include/dt-bindings/reset/spacemit,k
 =20
  SPANISH DOCUMENTATION
  M:	Carlos Bilbao <carlos.bilbao@kernel.org>
 -R:	Avadhut Naik <avadhut.naik@amd.com>
  S:	Maintained
  F:	Documentation/translations/sp_SP/
 =20
@@@ -27041,7 -26897,7 +27053,7 @@@ F:	Documentation/devicetree/bindings/pe
  F:	drivers/perf/starfive_starlink_pmu.c
 =20
  STARFIVE TRNG DRIVER
 -M:	Jia Jie Ho <jiajie.ho@starfivetech.com>
 +M:	Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
  S:	Supported
  F:	Documentation/devicetree/bindings/rng/starfive*
  F:	drivers/char/hw_random/jh7110-trng.c
@@@ -27061,13 -26917,6 +27073,13 @@@ F:	Documentation/devicetree/bindings/ph
  F:	drivers/phy/starfive/phy-jh7110-pcie.c
  F:	drivers/phy/starfive/phy-jh7110-usb.c
 =20
 +STARFIVE JHB100 CLOCK DRIVERS
 +M:	Changhuang Liang <changhuang.liang@starfivetech.com>
 +S:	Supported
 +F:	Documentation/devicetree/bindings/clock/starfive,jhb1*.yaml
 +F:	drivers/clk/starfive/clk-starfive-jhb1*
 +F:	include/dt-bindings/clock/starfive,jhb1*.h
 +
  STARFIVE JHB100 EXTERNAL INTERRUPT CONTROLLER DRIVER
  M:	Changhuang Liang <changhuang.liang@starfivetech.com>
  S:	Supported
@@@ -27082,20 -26931,6 +27094,20 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/pinctrl/starfive,jhb1*.yaml
  F:	drivers/pinctrl/starfive/pinctrl-starfive-jhb1*
 =20
 +STARFIVE JHB100 PWM FAN DRIVER
 +M:	Changhuang Liang <changhuang.liang@starfivetech.com>
 +L:	linux-hwmon@vger.kernel.org
 +S:	Supported
 +F:	Documentation/devicetree/bindings/hwmon/starfive,jhb100-pwm-fan.yaml
 +F:	Documentation/hwmon/starfive-pwm-fan.rst
 +F:	drivers/hwmon/starfive-pwm-fan.c
 +
 +STARFIVE JHB100 RESET CONTROLLER DRIVERS
 +M:	Changhuang Liang <changhuang.liang@starfivetech.com>
 +S:	Supported
 +F:	drivers/reset/starfive/reset-starfive-jhb1*
 +F:	include/dt-bindings/reset/starfive,jhb1*.h
 +
  STATIC BRANCH/CALL
  M:	Peter Zijlstra <peterz@infradead.org>
  M:	Josh Poimboeuf <jpoimboe@kernel.org>
@@@ -27440,7 -27275,7 +27452,7 @@@ F:	Documentation/devicetree/bindings/me
  F:	drivers/media/platform/synopsys/hdmirx/*
 =20
  SYNOPSYS DESIGNWARE I2C DRIVER
 -M:	Mika Westerberg <mika.westerberg@linux.intel.com>
 +M:	Heikki Krogerus <heikki.krogerus@linux.intel.com>
  R:	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
  L:	linux-i2c@vger.kernel.org
  S:	Supported
@@@ -27507,8 -27342,8 +27519,8 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/firmware/arm,sc[mp]i.yaml
  F:	drivers/clk/clk-sc[mp]i.c
  F:	drivers/cpufreq/sc[mp]i-cpufreq.c
 -F:	drivers/firmware/arm_scmi/
 -F:	drivers/firmware/arm_scpi.c
 +F:	drivers/firmware/arm/scmi/
 +F:	drivers/firmware/arm/scpi.c
  F:	drivers/hwmon/scmi-hwmon.c
  F:	drivers/pinctrl/pinctrl-scmi.c
  F:	drivers/pmdomain/arm/
@@@ -27527,7 -27362,7 +27539,7 @@@ L:	imx@lists.linux.de
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  S:	Maintained
  F:	Documentation/devicetree/bindings/firmware/nxp,*scmi.yaml
 -F:	drivers/firmware/arm_scmi/vendors/imx/
 +F:	drivers/firmware/arm/scmi/vendors/imx/
 =20
  SYSTEM RESET/SHUTDOWN DRIVERS
  M:	Sebastian Reichel <sre@kernel.org>
@@@ -27667,21 -27502,6 +27679,21 @@@ W:	https://linuxtv.or
  T:	git git://linuxtv.org/media.git
  F:	drivers/media/i2c/tda9840*
 =20
 +TDK FS1412 AND FS1525 MICRO POL DRIVER
 +M:	Abdurrahman Hussain <abdurrahman@nexthop.ai>
 +L:	linux-hwmon@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/hwmon/fs1412.rst
 +F:	drivers/hwmon/pmbus/fs1412.c
 +
 +TDK FS1603 HARDWARE MONITOR DRIVER
 +M:	Kevin Jia <kjia@nexthop.ai>
 +L:	linux-hwmon@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/hwmon/tdk,fs1603.yaml
 +F:	Documentation/hwmon/fs1603.rst
 +F:	drivers/hwmon/fs1603.c
 +
  TEA5761 TUNER DRIVER
  M:	Mauro Carvalho Chehab <mchehab@kernel.org>
  L:	linux-media@vger.kernel.org
@@@ -28213,14 -28033,6 +28225,14 @@@ L:	linux-omap@vger.kernel.or
  S:	Maintained
  F:	drivers/thermal/ti-soc-thermal/
 =20
 +TI BQ25630 BATTERY CHARGER DRIVER
 +M:	Waqar Hameed <waqar.hameed@axis.com>
 +L:	linux-pm@vger.kernel.org
 +L:	kernel@axis.com
 +S:	Supported
 +F:	Documentation/devicetree/bindings/power/supply/ti,bq25630.yaml
 +F:	drivers/power/supply/bq25630_charger.c
 +
  TI BQ27XXX POWER SUPPLY DRIVER
  F:	drivers/power/supply/bq27xxx_battery.c
  F:	drivers/power/supply/bq27xxx_battery_i2c.c
@@@ -28390,12 -28202,6 +28402,12 @@@ S:	Maintaine
  F:	sound/soc/codecs/isabelle*
  F:	sound/soc/codecs/lm49453*
 =20
 +TI LM51772 BUCK-BOOST REGULATOR DRIVER
 +M:	Paul Louvel <paul.louvel@bootlin.com>
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/regulator/ti,lm51772.yaml
 +F:	drivers/regulator/lm51772-regulator.c
 +
  TI LMP92064 ADC DRIVER
  M:	Leonard G=F6hrs <l.goehrs@pengutronix.de>
  R:	kernel@pengutronix.de
@@@ -28534,21 -28340,6 +28546,21 @@@ L:	platform-driver-x86@vger.kernel.or
  S:	Maintained
  F:	drivers/platform/x86/topstar-laptop.c
 =20
 +TORADEX BOARD SUPPORT
 +M:	Francesco Dolcini <francesco.dolcini@toradex.com>
 +L:	linux-bsp@toradex.com
 +S:	Supported
 +F:	arch/arm/boot/dts/nxp/imx/imx*-apalis*
 +F:	arch/arm/boot/dts/nxp/imx/imx*-colibri*
 +F:	arch/arm64/boot/dts/freescale/imx*-apalis*
 +F:	arch/arm64/boot/dts/freescale/imx*-aquila*
 +F:	arch/arm64/boot/dts/freescale/imx*-colibri*
 +F:	arch/arm64/boot/dts/freescale/imx*-lino*
 +F:	arch/arm64/boot/dts/freescale/imx*-toradex-*
 +F:	arch/arm64/boot/dts/freescale/imx*-verdin*
 +F:	arch/arm64/boot/dts/ti/k3-*-aquila*
 +F:	arch/arm64/boot/dts/ti/k3-*-verdin*
 +
  TORADEX EMBEDDED CONTROLLER DRIVER
  M:	Emanuele Ghidoli <ghidoliemanuele@gmail.com>
  M:	Francesco Dolcini <francesco@dolcini.it>
@@@ -29595,7 -29386,6 +29607,7 @@@ F:	drivers/media/i2c/mt
  F:	drivers/media/i2c/og*
  F:	drivers/media/i2c/ov*
  F:	drivers/media/i2c/s5*
 +F:	drivers/media/i2c/sony-starvis*
  F:	drivers/media/i2c/vd55g1.c
  F:	drivers/media/i2c/vd56g3.c
  F:	drivers/media/i2c/vgxy61.c
@@@ -29791,6 -29581,7 +29803,6 @@@ S:	Maintaine
  F:	drivers/media/platform/video-mux.c
 =20
  VIDEOBUF2 FRAMEWORK
 -M:	Tomasz Figa <tfiga@chromium.org>
  M:	Marek Szyprowski <m.szyprowski@samsung.com>
  L:	linux-media@vger.kernel.org
  S:	Maintained
@@@ -30054,10 -29845,9 +30066,10 @@@ F:	include/uapi/linux/virtio_snd.
  F:	sound/virtio/*
 =20
  VIRTIO SPI DRIVER
 -M:	Haixu Cui <quic_haixcui@quicinc.com>
 +M:	Francesco Valla <francesco@valla.it>
  L:	virtualization@lists.linux.dev
  S:	Maintained
 +F:	Documentation/devicetree/bindings/spi/spi-virtio.yaml
  F:	drivers/spi/spi-virtio.c
  F:	include/uapi/linux/virtio_spi.h
 =20
@@@ -30169,6 -29959,13 +30181,6 @@@ F:	mm/vmalloc.
  F:	mm/vmalloc.h
  F:	scripts/gdb/linux/vmalloc.py
 =20
 -VME SUBSYSTEM
 -L:	linux-kernel@vger.kernel.org
 -S:	Orphan
 -T:	git git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc.git
 -F:	Documentation/driver-api/vme.rst
 -F:	drivers/staging/vme_user/
 -
  VMWARE BALLOON DRIVER
  M:	Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
  R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadco=
m.com>
@@@ -30368,8 -30165,7 +30380,8 @@@ M:	Guenter Roeck <linux@roeck-us.net
  L:	linux-watchdog@vger.kernel.org
  S:	Maintained
  W:	http://www.linux-watchdog.org/
 -T:	git git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging=
=2Egit
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging=
=2Egit watchdog
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging=
=2Egit watchdog-next
  F:	Documentation/devicetree/bindings/watchdog/
  F:	Documentation/watchdog/
  F:	drivers/watchdog/
@@@ -30403,13 -30199,6 +30415,13 @@@ L:	linux-input@vger.kernel.or
  S:	Maintained
  F:	drivers/hid/hid-wiimote*
 =20
 +WILLSEMI WL2868C CAMERA PMIC
 +M:	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
 +L:	linux-kernel@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/regulator/willsemi,wl2868c.yaml
 +F:	drivers/regulator/wl2868c-regulator.c
 +
  WILOCITY WIL6210 WIRELESS DRIVER
  L:	linux-wireless@vger.kernel.org
  S:	Orphan
@@@ -30637,7 -30426,6 +30649,7 @@@ X86 M
  M:	Dave Hansen <dave.hansen@linux.intel.com>
  M:	Andy Lutomirski <luto@kernel.org>
  M:	Peter Zijlstra <peterz@infradead.org>
 +R:	Rik van Riel <riel@surriel.com>
  L:	linux-kernel@vger.kernel.org
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86/mm
@@@ -30690,11 -30478,8 +30702,11 @@@ L:	linux-coco@lists.linux.de
  L:	kvm@vger.kernel.org
  S:	Supported
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86/tdx
 -N:	tdx
 -K:	\b(tdx)
 +F:	arch/x86/**/*tdx*
 +F:	Documentation/**/*tdx*
 +F:	drivers/virt/coco/tdx*/
 +F:	include/uapi/linux/tdx*
 +F:	tools/testing/selftests/tdx/
 =20
  X86 VDSO
  M:	Andy Lutomirski <luto@kernel.org>
@@@ -30729,18 -30514,6 +30741,18 @@@ C:	https://rust-for-linux.zulipchat.co
  T:	git https://github.com/Rust-for-Linux/linux.git xarray-next
  F:	rust/kernel/xarray.rs
 =20
 +XARRAY [RUST]
 +M:	Daniel Gomez <da.gomez@kernel.org>
 +M:	Matthew Wilcox <willy@infradead.org>
 +R:	Andreas Hindborg <a.hindborg@kernel.org>
 +L:	rust-for-linux@vger.kernel.org
 +S:	Supported
 +W:	https://rust-for-linux.com
 +B:	https://github.com/Rust-for-Linux/linux/issues
 +C:	https://rust-for-linux.zulipchat.com
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/da.gomez/linux.git r=
xarray-next
 +F:	rust/kernel/rxarray.rs
 +
  XBOX DVD IR REMOTE
  M:	Benjamin Valentin <benpicco@googlemail.com>
  S:	Maintained
@@@ -30777,7 -30550,6 +30789,7 @@@ F:	net/core/xdp.
  F:	samples/bpf/xdp*
  F:	tools/testing/selftests/bpf/*/*xdp*
  F:	tools/testing/selftests/bpf/*xdp*
 +F:	tools/testing/selftests/net/*xdp*
  K:	(?:\b|_)xdp(?:\b|_)
 =20
  XDP SOCKETS (AF_XDP)
@@@ -30794,8 -30566,7 +30806,8 @@@ F:	include/net/xsk_buff_pool.
  F:	include/uapi/linux/if_xdp.h
  F:	include/uapi/linux/xdp_diag.h
  F:	net/xdp/
 -F:	tools/testing/selftests/bpf/*xsk*
 +F:	tools/testing/selftests/net/*xsk*
 +F:	tools/testing/selftests/net/lib/xsk/
 =20
  XEN BLOCK SUBSYSTEM
  M:	Roger Pau Monn=E9 <roger@xenproject.org>
@@@ -31136,6 -30907,12 +31148,6 @@@ F:	Documentation/userspace-api/netlink/
  F:	Documentation/userspace-api/netlink/specs.rst
  F:	tools/net/ynl/
 =20
 -YEALINK PHONE DRIVER
 -M:	Henk Vergonet <Henk.Vergonet@gmail.com>
 -S:	Maintained
 -F:	Documentation/input/devices/yealink.rst
 -F:	drivers/input/misc/yealink.*
 -
  ZD1211RW WIRELESS DRIVER
  L:	linux-wireless@vger.kernel.org
  S:	Orphan
@@@ -31196,11 -30973,10 +31208,11 @@@ Q:	https://patchwork.linuxtv.org/proj=
ec
  F:	Documentation/driver-api/media/drivers/zoran.rst
  F:	drivers/media/pci/zoran/
 =20
 -ZRAM COMPRESSED RAM BLOCK DEVICE DRVIER
 +ZRAM COMPRESSED RAM BLOCK DEVICE DRIVER
  M:	Minchan Kim <minchan@kernel.org>
  M:	Sergey Senozhatsky <senozhatsky@chromium.org>
 -L:	linux-kernel@vger.kernel.org
 +L:	linux-mm@kvack.org
 +L:	linux-block@vger.kernel.org
  S:	Maintained
  F:	Documentation/ABI/testing/sysfs-block-zram
  F:	Documentation/ABI/testing/sysfs-class-zram

--9brsUvm6cvKu0Q89
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNvW0ACgkQJNaLcl1U
h9CiNwf8DiE61D5xu2YyYll06PgeH1xDMtOOu7jTfkKAqi0FApQBiP3cfy5oGmT3
mSvHwqzvt6Uo9V72xcWhVTEvGvRh8gvBs2fULer/C3f5ddtrD5KvbbCtAFQ3lvGm
qSsfBzlkAaz8Cj6XFOz/owxa+ULgLE6qOlZY+rObxr3ljHsr0lJQQAopi4/Efymj
nEkbJ6X29u5YVZ1dDRqsHhLfD2xl4V/I2MLC0SuZrM6ZYrN45AiKQCfHMqAyDjYE
L8ieAC+wP5lEeSm0t/YFPgRcO5mxbb4uz3ee1mjrOhBts1wRmjdDR4vp2/W8xLb7
5USxE1QiYx8ZXvC+YYiRjQM7w+vgGA==
=7TcO
-----END PGP SIGNATURE-----

--9brsUvm6cvKu0Q89--
