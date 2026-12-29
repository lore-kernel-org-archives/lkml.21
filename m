Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550444;
	b=Wj+7Ks53hNKY64GQ935xWHZG+7M6R+FLE6OLganE/lrMdVgeY7a3RMbx6P2+xhyhmdmv
	 Br7pOm3P/LAgsAfrGsi6hCPcJOrNhPWY3HSkYRx9rMgwAsNdVk99hov5h9T9tqTAa5oGF
	 ZoordRJdoqfsGKRzXBLihmVgh471az5RygGxb/RxPD4ijXq4V7HBycq9kjgo6fRM2XiQF
	 7ave6kvzCcA5+x4dEQMbGshG+QBYYQnXmrLjs+/jN6adxcRoQ9U8ilfofQUlq7zTNlmqu
	 MTAR8NIWO5s7cQ24MJ9up9GnxhT9NV/RrlZIf3LbJ/Lv8FEBe5gc3K3McnJJ44/xhZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550444;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=8d0YZ8L9j+cyPK5rhpFLAUyUxfC66YTZqA16yLQsDEw=;
	b=QustyOzI5TH2KfJ+EF2KyGkVOoMl/5eXF1iFX7oCrILB92TEmZyrigvOY4ubs2JR5KlW
	 kc8mU8BTStR2ifp3Rw2qPClgmZcegWLHVElq4RWbRmzpkbuu0TpIx87777Mk8dS7wqlzD
	 +TYt/nq80DFz2dtex6yHQ8vnARmmpuOc7n4AuWBm2ol6Zp3n2NZImSuf0YZXirykp+y/F
	 +9Juj9kaUJ6uCV8byfsB60unpDrjG4GWLJXRcJhs08g+RI54236gkcCgZr/mK/b709sMN
	 MdGk+9UEG4tcSXc3IuUhdKcJFfeeiee4LunRgfDvm633DxYOYT1Box3CeL0D3huf4qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhGGrwh7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE477606A31F;
	Tue, 29 Dec 2026 13:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhGGrwh7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183641F000D9;
	Tue, 29 Dec 2026 13:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798550443;
	bh=8d0YZ8L9j+cyPK5rhpFLAUyUxfC66YTZqA16yLQsDEw=;
	h=Date:From:To:Cc:Subject;
	b=EhGGrwh7dRa0dvlgDxBanWbI43DfHDS50STaSHI4Phb6RZ4HRsUNfksQ+tyJ8X9C8
	 own9NfnFsDXrXHTzujEqTXVQBe+xdFOgAz1ifPuVjSNPmSHLvhRkB16eAD9yCbNFMh
	 HZG34eJJoG77VMvEI8HXrkcianitx22oik4jx4qsSTnf2XIH4tKO0N+9ZsEqwGXCsi
	 aTWT0BG6BaPqH60tWlOdOgRpkJoJXzloTtwC+hsWlksb5u/BNCaF9WgrjD4cXN0tgK
	 +oCRE7fm7gUkEKCLAtwa0nBB8IO+VgE47swl3tiN9PrWleZZPQUgslNRGOhtRcpZjy
	 TnsrtvPfWaZLA==
Date: Tue, 29 Dec 2026 13:20:39 +0000
From: Mark Brown <broonie@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Subject: linux-next: manual merge of the spi-fixes tree with the origin tree
Message-ID: <azOzp-hap2L8K82U@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="+La1eazidkmBhe1J"
Content-Disposition: inline


--+La1eazidkmBhe1J
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the spi-fixes tree got a conflict in:

  MAINTAINERS

between commit:

  350f54ff5b922 ("MAINTAINERS: Add myself as Nuvoton MA35D1 clock controlle=
r maintainer")

=66rom the origin tree and commit:

  ce7b5c08f2794 ("MAINTAINERS: Add myself as Nuvoton MA35D1 SPI controller =
driver maintainer")

=66rom the spi-fixes tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined MAINTAINERS
index bcd2cf1676a9a,0ba12461af0d1..0000000000000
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
@@@ -188,16 -187,6 +188,16 @@@ W:	http://www.adaptec.com
  F:	Documentation/scsi/aacraid.rst
  F:	drivers/scsi/aacraid/
 =20
 +AAEON SRG-IMX8P CONTROLLER MFD DRIVER
 +M:	Thomas Perrot <thomas.perrot@bootlin.com>
 +R:	J=C3=A9r=C3=A9mie Dautheribes <jeremie.dautheribes@bootlin.com>
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/mfd/aaeon,srg-imx8p-mcu.yaml
 +F:	drivers/gpio/gpio-aaeon-mcu.c
 +F:	drivers/mfd/aaeon-mcu.c
 +F:	drivers/watchdog/aaeon_mcu_wdt.c
 +F:	include/linux/mfd/aaeon-mcu.h
 +
  AAEON UPBOARD FPGA MFD DRIVER
  M:	Thomas Richard <thomas.richard@bootlin.com>
  S:	Maintained
@@@ -273,14 -262,6 +273,14 @@@ L:	linux-gpio@vger.kernel.or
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
@@@ -302,16 -283,12 +302,16 @@@ S:	Supporte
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
@@@ -319,7 -296,6 +319,7 @@@ F:	include/acpi
  F:	include/linux/acpi.h
  F:	include/linux/fwnode.h
  F:	include/linux/fw_table.h
 +F:	include/linux/platform_profile.h
  F:	lib/fw_table.c
  F:	rust/kernel/acpi.rs
  F:	tools/power/acpi/
@@@ -820,13 -796,6 +820,13 @@@ F:	Documentation/devicetree/bindings/so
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
@@@ -1004,17 -973,6 +1004,17 @@@ ALPS PS/2 TOUCHPAD DRIVE
  R:	Pali Roh=C3=A1r <pali@kernel.org>
  F:	drivers/input/mouse/alps.*
 =20
 +ALTERA FCS DRIVER
 +M:	Hang Suan Wang <hang.suan.wang@altera.com>
 +M:	Genevieve Chan <genevieve.chan@altera.com>
 +L:	linux-kernel@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/ABI/testing/sysfs-devices-platform-stratix10-fcs
 +F:	Documentation/misc-devices/socfpga-fcs.rst
 +F:	drivers/firmware/socfpga-fcs*
 +F:	include/linux/firmware/intel/socfpga-fcs*
 +F:	include/uapi/misc/socfpga-fcs*
 +
  ALTERA MAILBOX DRIVER
  M:	Tien Sung Ang <tiensung.ang@altera.com>
  S:	Maintained
@@@ -1078,7 -1036,7 +1078,7 @@@ F:	drivers/thermal/thermal_mmio.
 =20
  AMAZON ETHERNET DRIVERS
  M:	Arthur Kiyanovski <akiyano@amazon.com>
 -M:	David Arinzon <darinzon@amazon.com>
 +R:	ena-linux-upstream-maintainers@amazon.com
  L:	netdev@vger.kernel.org
  S:	Maintained
  F:	Documentation/networking/device_drivers/ethernet/amazon/ena.rst
@@@ -1218,6 -1176,7 +1218,6 @@@ S:	Orphane
  F:	arch/x86/platform/geode/
  F:	arch/x86/include/asm/geode.h
  F:	drivers/char/hw_random/geode-rng.c
 -F:	drivers/crypto/geode*
  F:	drivers/video/fbdev/geode/
 =20
  AMD HALO BOX RGB LED DRIVER
@@@ -1324,14 -1283,6 +1324,14 @@@ F:	Documentation/networking/device_driv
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
@@@ -1422,8 -1373,8 +1422,8 @@@ F:	include/trace/events/amdxdna.
  F:	include/uapi/drm/amdxdna_accel.h
 =20
  AMD XGBE DRIVER
 -M:	Raju Rangoju <Raju.Rangoju@amd.com>
  M:	Prashanth Kumar K R <PrashanthKumar.K.R@amd.com>
 +M:	Sarath Babu Naidu Gaddam <SarathBabuNaidu.Gaddam@amd.com>
  L:	netdev@vger.kernel.org
  S:	Maintained
  F:	arch/arm64/boot/dts/amd/amd-seattle-xgbe*.dtsi
@@@ -1534,29 -1485,6 +1534,29 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/iio/light/ams,as73211.yaml
  F:	drivers/iio/light/as73211.c
 =20
 +AMS AS7343 DRIVER
 +M:	Chang Yu <marcus.yu.56@gmail.com>
 +L:	linux-iio@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/iio/light/ams,as7343.yaml
 +F:	drivers/iio/light/as7343.c
 +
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
@@@ -1635,7 -1563,6 +1635,7 @@@ L:	linux-iio@vger.kernel.or
  S:	Supported
  W:	https://ez.analog.com/linux-software-drivers
  F:	Documentation/devicetree/bindings/iio/adc/adi,ad4134.yaml
 +F:	Documentation/iio/ad4134.rst
  F:	drivers/iio/adc/ad4134.c
 =20
  ANALOG DEVICES INC AD4170-4 DRIVER
@@@ -1834,12 -1761,9 +1834,12 @@@ S:	Supporte
  W:	https://ez.analog.com/linux-software-drivers
  F:	Documentation/ABI/testing/debugfs-iio-ad9910
  F:	Documentation/ABI/testing/sysfs-bus-iio-frequency-ad9910
 +F:	Documentation/devicetree/bindings/iio/frequency/adi,ad9910-axi-backend=
=2Eyaml
  F:	Documentation/devicetree/bindings/iio/frequency/adi,ad9910.yaml
  F:	Documentation/iio/ad9910.rst
 +F:	drivers/iio/frequency/ad9910-axi-backend.c
  F:	drivers/iio/frequency/ad9910.c
 +F:	drivers/iio/frequency/ad9910.h
 =20
  ANALOG DEVICES INC MAX22007 DRIVER
  M:	Janani Sunil <janani.sunil@analog.com>
@@@ -1849,14 -1773,6 +1849,14 @@@ W:	https://ez.analog.com/linux-software
  F:	Documentation/devicetree/bindings/iio/dac/adi,max22007.yaml
  F:	drivers/iio/dac/max22007.c
 =20
 +ANALOG DEVICES INC MAX30210 DRIVER
 +M:	John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
 +L:	linux-iio@vger.kernel.org
 +S:	Supported
 +W:	https://ez.analog.com/linux-software-drivers
 +F:	Documentation/devicetree/bindings/iio/temperature/adi,max30210.yaml
 +F:	drivers/iio/temperature/max30210.c
 +
  ANALOG DEVICES INC ADA4250 DRIVER
  M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
  L:	linux-iio@vger.kernel.org
@@@ -1939,14 -1855,6 +1939,14 @@@ S:	Supporte
  W:	https://ez.analog.com/linux-software-drivers
  F:	Documentation/devicetree/bindings/iio/imu/adi,adis16550.yaml
 =20
 +ANALOG DEVICES INC ADIS16607 DRIVER
 +M:	Radu Sabau <radu.sabau@analog.com>
 +L:	linux-iio@vger.kernel.org
 +S:	Supported
 +W:	https://ez.analog.com/linux-software-drivers
 +F:	Documentation/devicetree/bindings/iio/imu/adi,adis16607.yaml
 +F:	drivers/iio/imu/adis16607.c
 +
  ANALOG DEVICES INC ADL8113 DRIVER
  M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
  L:	linux-iio@vger.kernel.org
@@@ -2149,7 -2057,6 +2149,7 @@@ M:	Christian Brauner <christian@brauner
  M:	Carlos Llamas <cmllamas@google.com>
  M:	Alice Ryhl <aliceryhl@google.com>
  L:	linux-kernel@vger.kernel.org
 +L:	rust-for-linux@vger.kernel.org
  S:	Supported
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/staging.git
  F:	Documentation/netlink/specs/binder.yaml
@@@ -2240,6 -2147,11 +2240,6 @@@ M:	Khuong Dinh <khuong@os.amperecomputi
  S:	Supported
  F:	arch/arm64/boot/dts/apm/
 =20
 -APPLIED MICRO (APM) X-GENE SOC EDAC
 -S:	Orphan
 -F:	Documentation/devicetree/bindings/edac/apm,xgene-edac.yaml
 -F:	drivers/edac/xgene_edac.c
 -
  APPLIED MICRO (APM) X-GENE SOC ETHERNET (V2) DRIVER
  M:	Iyappan Subramanian <iyappan@os.amperecomputing.com>
  M:	Keyur Chudgar <keyur@os.amperecomputing.com>
@@@ -2480,14 -2392,9 +2480,14 @@@ ARM MALI PANTHOR DRM DRIVE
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
 +F:	Documentation/devicetree/bindings/gpu/arm,mali-gen5-am*.yaml
  F:	Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
  F:	drivers/gpu/drm/ci/xfails/panthor*
  F:	drivers/gpu/drm/panthor/
@@@ -2632,12 -2539,6 +2632,12 @@@ T:	git git://git.kernel.org/pub/scm/lin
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
  M:	Andreas F=C3=A4rber <afaerber@suse.de>
  M:	Manivannan Sadhasivam <mani@kernel.org>
@@@ -2712,20 -2613,6 +2712,20 @@@ F:	drivers/clocksource/asm9260_timer.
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
@@@ -2740,9 -2627,7 +2740,9 @@@ L:	linux-amlogic@lists.infradead.or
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
@@@ -2841,13 -2726,11 +2841,13 @@@ F:	Documentation/devicetree/bindings/pi
  F:	Documentation/devicetree/bindings/power/apple*
  F:	Documentation/devicetree/bindings/power/reset/apple,smc-reboot.yaml
  F:	Documentation/devicetree/bindings/pwm/apple,s5l-fpwm.yaml
 +F:	Documentation/devicetree/bindings/reset/apple,t8103-cio-reset.yaml
  F:	Documentation/devicetree/bindings/rtc/apple,smc-rtc.yaml
  F:	Documentation/devicetree/bindings/soc/apple/apple,t6000-pmgr-misc.yaml
  F:	Documentation/devicetree/bindings/spi/apple,spi.yaml
  F:	Documentation/devicetree/bindings/spmi/apple,spmi.yaml
  F:	Documentation/devicetree/bindings/usb/apple,dwc3.yaml
 +F:	Documentation/devicetree/bindings/usb/apple,sn201202x.yaml
  F:	Documentation/devicetree/bindings/watchdog/apple,wdt.yaml
  F:	Documentation/hwmon/macsmc-hwmon.rst
  F:	arch/arm64/boot/dts/apple/
@@@ -2873,7 -2756,6 +2873,7 @@@ F:	drivers/pinctrl/pinctrl-apple-gpio.
  F:	drivers/power/reset/macsmc-reboot.c
  F:	drivers/power/supply/macsmc-power.c
  F:	drivers/pwm/pwm-apple.c
 +F:	drivers/reset/reset-apple-cio.c
  F:	drivers/rtc/rtc-macsmc.c
  F:	drivers/soc/apple/*
  F:	drivers/spi/spi-apple.c
@@@ -2897,6 -2779,7 +2897,6 @@@ F:	arch/arm/boot/dts/axis
  F:	arch/arm/mach-artpec
  F:	drivers/clk/axis
  F:	drivers/crypto/axis
 -F:	drivers/mmc/host/usdhi6rol0.c
  F:	drivers/pinctrl/pinctrl-artpec*
 =20
  ARM/ASPEED I2C DRIVER
@@@ -2916,7 -2799,6 +2916,7 @@@ M:	Joel Stanley <joel@jms.id.au
  M:	Andrew Jeffery <andrew@codeconstruct.com.au>
  R:	Ryan Chen <ryan_chen@aspeedtech.com>
  R:	Billy Tsai <billy_tsai@aspeedtech.com>
 +R:	Tan Siewert <tan.siewert@9elements.com>
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  L:	linux-aspeed@lists.ozlabs.org (moderated for non-subscribers)
  S:	Supported
@@@ -3114,6 -2996,14 +3114,6 @@@ S:	Maintaine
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
@@@ -3159,6 -3049,14 +3159,6 @@@ F:	arch/arm/boot/dts/hisilicon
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
@@@ -3198,6 -3096,7 +3198,6 @@@ F:	Documentation/devicetree/bindings/ti
  F:	arch/arm/boot/dts/intel/ixp/
  F:	arch/arm/mach-ixp4xx/
  F:	drivers/bus/intel-ixp4xx-eb.c
 -F:	drivers/char/hw_random/ixp4xx-rng.c
  F:	drivers/clocksource/timer-ixp4xx.c
  F:	drivers/crypto/intel/ixp4xx/ixp4xx_crypto.c
  F:	drivers/gpio/gpio-ixp4xx.c
@@@ -3227,6 -3126,18 +3227,6 @@@ L:	linux-arm-kernel@lists.infradead.or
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
@@@ -3263,7 -3174,10 +3263,7 @@@ F:	Documentation/devicetree/bindings/ar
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
@@@ -3540,6 -3454,13 +3540,6 @@@ S:	Maintaine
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
@@@ -3961,8 -3882,9 +3961,8 @@@ F:	Documentation/devicetree/bindings/ar
  F:	arch/arm/boot/dts/nspire/
 =20
  ARM/TOSHIBA VISCONTI ARCHITECTURE
 -M:	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 -S:	Odd Fixes
 +S:	Orphan
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/iwamatsu/linux-visco=
nti.git
  F:	Documentation/devicetree/bindings/arm/toshiba.yaml
  F:	Documentation/devicetree/bindings/clock/toshiba,tmpv770x-pipllct.yaml
@@@ -4115,7 -4037,8 +4115,7 @@@ T:	git git://git.kernel.org/pub/scm/lin
  F:	Documentation/ABI/testing/sysfs-firmware-cca
  F:	Documentation/arch/arm64/
  F:	arch/arm64/
 -F:	drivers/firmware/arm_rmm/
 -F:	drivers/virt/coco/arm-cca-guest/
 +F:	drivers/firmware/arm/rmm/
  F:	drivers/virt/coco/pkvm-guest/
  F:	include/linux/arm-rmi-cmds.h
  F:	include/linux/arm-rsi-cmds.h
@@@ -4169,7 -4092,7 +4169,7 @@@ F:	Documentation/devicetree/bindings/ii
  F:	drivers/iio/chemical/ags02ma.c
 =20
  AOSONG ADP810 DIFFERENTIAL PRESSURE SENSOR DRIVER
 -M:	Akhilesh Patil <akhilesh@ee.iitb.ac.in>
 +M:	Akhilesh Patil <akhilesh.patil@linux.dev>
  L:	linux-iio@vger.kernel.org
  S:	Maintained
  F:	Documentation/devicetree/bindings/iio/pressure/aosong,adp810.yaml
@@@ -4188,12 -4111,6 +4188,12 @@@ S:	Maintaine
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
@@@ -4306,16 -4223,15 +4306,16 @@@ M:	Ahmed Yaseen <yaseen@ghoul.dev
  L:	platform-driver-x86@vger.kernel.org
  S:	Maintained
  W:	https://asus-linux.org/
 -F:	drivers/platform/x86/asus*.c
 -F:	drivers/platform/x86/eeepc*.c
 +F:	drivers/platform/asus/asus*.c
 +F:	drivers/platform/asus/asus*.h
 +F:	drivers/platform/asus/eeepc*.c
 =20
  ASUS TF103C DOCK DRIVER
  M:	Hans de Goede <hansg@kernel.org>
  L:	platform-driver-x86@vger.kernel.org
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/pdx86/platform-drive=
rs-x86.git
 -F:	drivers/platform/x86/asus-tf103c-dock.c
 +F:	drivers/platform/asus/asus-tf103c-dock.c
 =20
  ASUS ROG RYUJIN AIO HARDWARE MONITOR DRIVER
  M:	Aleksa Savic <savicaleksa83@gmail.com>
@@@ -4327,7 -4243,7 +4327,7 @@@ ASUS WIRELESS RADIO CONTROL DRIVE
  M:	Jo=C3=A3o Paulo Rechi Vita <jprvita@gmail.com>
  L:	platform-driver-x86@vger.kernel.org
  S:	Maintained
 -F:	drivers/platform/x86/asus-wireless.c
 +F:	drivers/platform/asus/asus-wireless.c
 =20
  ASUS WMI HARDWARE MONITOR DRIVER
  M:	Ed Brindley <kernel@maidavale.org>
@@@ -4375,7 -4291,7 +4375,7 @@@ S:	Maintaine
  F:	crypto/rsa*
 =20
  ASYNCHRONOUS TRANSFERS/TRANSFORMS (IOAT) API
 -R:	Dan Williams <djbw@kernel.org>
 +R:	Frank Li <Frank.li@oss.nxp.com>
  S:	Odd fixes
  W:	http://sourceforge.net/projects/xscaleiop
  F:	Documentation/crypto/async-tx-api.rst
@@@ -4522,8 -4438,9 +4522,8 @@@ W:	http://www.attotech.co
  F:	drivers/scsi/esas2r
 =20
  ATUSB IEEE 802.15.4 RADIO DRIVER
 -M:	Stefan Schmidt <stefan@datenfreihafen.org>
  L:	linux-wpan@vger.kernel.org
 -S:	Maintained
 +S:	Orphaned
  F:	drivers/net/ieee802154/at86rf230.h
  F:	drivers/net/ieee802154/atusb.c
  F:	drivers/net/ieee802154/atusb.h
@@@ -4852,13 -4769,6 +4852,13 @@@ T:	git git://git.kernel.org/pub/scm/lin
  F:	Documentation/filesystems/befs.rst
  F:	fs/befs/
 =20
 +BENEWAKE TF-LUNA LIDAR IIO DRIVER
 +M:	Vidhu Sarwal <vidhu.linux@gmail.com>
 +L:	linux-iio@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/iio/proximity/benewake,tf-luna.yaml
 +F:	drivers/iio/proximity/tf-luna.c
 +
  BFQ I/O SCHEDULER
  M:	Yu Kuai <yukuai@fygo.io>
  L:	linux-block@vger.kernel.org
@@@ -4960,7 -4870,6 +4960,7 @@@ F:	include/uapi/linux/blk
  F:	include/uapi/linux/ioprio.h
  F:	kernel/trace/blktrace.c
  F:	lib/sbitmap.c
 +F:	lib/tests/sbitmap_kunit.c
 =20
  BLOCK LAYER DEVICE DRIVER API [RUST]
  M:	Andreas Hindborg <a.hindborg@kernel.org>
@@@ -5083,12 -4992,6 +5083,12 @@@ L:	bpf@vger.kernel.or
  S:	Maintained
  F:	arch/loongarch/net/
 =20
 +BPF JIT for M68K
 +M:	Kuan-Wei Chiu <visitorckw@gmail.com>
 +L:	bpf@vger.kernel.org
 +S:	Maintained
 +F:	arch/m68k/net/
 +
  BPF JIT for MIPS (32-BIT AND 64-BIT)
  M:	Johan Almbladh <johan.almbladh@anyfinetworks.com>
  M:	Paul Burton <paulburton@kernel.org>
@@@ -5400,7 -5303,6 +5400,7 @@@ F:	Documentation/devicetree/bindings/pc
  F:	drivers/pci/controller/pcie-brcmstb.c
  F:	drivers/platform/raspberrypi/vchiq-*
  F:	drivers/staging/vc04_services
 +F:	include/linux/raspberrypi/mmal*
  F:	include/linux/raspberrypi/vchiq*
  N:	bcm2711
  N:	bcm2712
@@@ -5472,14 -5374,11 +5472,14 @@@ M:	Rafa=C5=82 Mi=C5=82ecki <zajec5@gmail=
=2Ecom
  R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadco=
m.com>
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  S:	Maintained
 +F:	Documentation/admin-guide/perf/bcm5301x-axi-pmu.rst
 +F:	Documentation/devicetree/bindings/perf/brcm,bcm5301x-axi-pmu.yaml
  F:	arch/arm/boot/dts/broadcom/bcm-ns.dtsi
  F:	arch/arm/boot/dts/broadcom/bcm470*
  F:	arch/arm/boot/dts/broadcom/bcm5301*
  F:	arch/arm/boot/dts/broadcom/bcm953012*
  F:	arch/arm/mach-bcm/bcm_5301x.c
 +F:	drivers/perf/bcm5301x_axi_pmu.c
 =20
  BROADCOM BCM53573 ARM ARCHITECTURE
  M:	Florian Fainelli <florian.fainelli@broadcom.com>
@@@ -5490,12 -5389,6 +5490,12 @@@ S:	Maintaine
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
@@@ -5814,10 -5707,7 +5814,10 @@@ F:	drivers/pmdomain/bcm/bcm-pmb.
  F:	include/dt-bindings/soc/bcm-pmb.h
 =20
  BROADCOM SPECIFIC AMBA DRIVER (BCMA)
 +M:	Florian Fainelli <florian.fainelli@broadcom.com>
  M:	Rafa=C5=82 Mi=C5=82ecki <zajec5@gmail.com>
 +R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadco=
m.com>
 +T:	git https://github.com/broadcom/stblinux.git
  L:	linux-wireless@vger.kernel.org
  S:	Maintained
  F:	drivers/bcma/
@@@ -5890,13 -5780,6 +5890,13 @@@ L:	netdev@vger.kernel.or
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
@@@ -6137,7 -6020,6 +6137,7 @@@ S:	Maintaine
  F:	Documentation/networking/j1939.rst
  F:	include/uapi/linux/can/j1939.h
  F:	net/can/j1939/
 +F:	tools/testing/selftests/net/can/*j1939*
 =20
  CANAAN/KENDRYTE K210 SOC FPIOA DRIVER
  M:	Damien Le Moal <dlemoal@kernel.org>
@@@ -6220,8 -6102,9 +6220,8 @@@ F:	net/sched/sch_etf.
  F:	net/sched/sch_taprio.c
 =20
  CC2520 IEEE-802.15.4 RADIO DRIVER
 -M:	Stefan Schmidt <stefan@datenfreihafen.org>
  L:	linux-wpan@vger.kernel.org
 -S:	Odd Fixes
 +S:	Orphaned
  F:	Documentation/devicetree/bindings/net/ieee802154/cc2520.txt
  F:	drivers/net/ieee802154/cc2520.c
 =20
@@@ -6355,7 -6238,7 +6355,7 @@@ F:	Documentation/hwmon/powerz.rs
  F:	drivers/hwmon/powerz.c
 =20
  CHARLIEPLEX KEYPAD DRIVER
 -M:	Hugo Villeneuve <hvilleneuve@dimonoff.com>
 +M:	Hugo Villeneuve <hugo@hugovil.com>
  S:	Supported
  W:	http://www.mosaic-industries.com/embedded-systems/microcontroller-proj=
ects/electronic-circuits/matrix-keypad-scan-decode
  F:	Documentation/devicetree/bindings/input/gpio-charlieplex-keypad.yaml
@@@ -6365,7 -6248,6 +6365,7 @@@ CHECKPATC
  M:	Andy Whitcroft <apw@canonical.com>
  M:	Joe Perches <joe@perches.com>
  S:	Maintained
 +F:	scripts/*.checkpatch
  F:	scripts/checkpatch.pl
 =20
  CHECKPATCH DOCUMENTATION
@@@ -6438,13 -6320,6 +6438,13 @@@ M:	Thomas Wei=C3=9Fschuh <linux@weissschu=
h.
  S:	Maintained
  F:	drivers/leds/leds-cros_ec.c
 =20
 +CHROMEOS EC POWER MONITORING
 +M:	Daniel Balint <dbalint@google.com>
 +L:	chrome-platform@lists.linux.dev
 +L:	linux-iio@vger.kernel.org
 +S:	Maintained
 +F:	drivers/iio/adc/cros_ec_pwrmon.c
 +
  CHROMEOS EC SUBDRIVERS
  M:	Benson Leung <bleung@chromium.org>
  R:	Guenter Roeck <groeck@chromium.org>
@@@ -6632,13 -6507,6 +6632,13 @@@ M:	Satish Kharat <satishkh@cisco.com
  S:	Supported
  F:	drivers/infiniband/hw/usnic/
 =20
 +CIX USB TYPE-C PD CONTROLLER
 +M:	Gary Yang <gary.yang@cixtech.com>
 +L:	linux-usb@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/usb/realtek,rts5453h.yaml
 +F:	drivers/usb/typec/cix_pd.c
 +
  CLANG CONTEXT ANALYSIS
  M:	Marco Elver <elver@google.com>
  R:	Bart Van Assche <bvanassche@acm.org>
@@@ -6842,11 -6710,11 +6842,11 @@@ M:	Davidlohr Bueso <dave@stgolabs.net
  M:	Jonathan Cameron <jic23@kernel.org>
  M:	Dave Jiang <dave.jiang@intel.com>
  M:	Alison Schofield <alison.schofield@intel.com>
 -M:	Vishal Verma <vishal.l.verma@intel.com>
 -M:	Dan Williams <djbw@kernel.org>
 +R:	Vishal Verma <vishal@kernel.org>
  R:	Ira Weiny <iweiny@kernel.org>
  R:	Li Ming <ming.li@zohomail.com>
  R:	Richard Cheng <icheng@nvidia.com>
 +R:	Ben Cheatham <benjamin.cheatham@amd.com>
  L:	linux-cxl@vger.kernel.org
  S:	Maintained
  F:	Documentation/driver-api/cxl
@@@ -6888,7 -6756,7 +6888,7 @@@ F:	tools/testing/selftests/filesystems/
  CONFIGFS [RUST]
  M:	Andreas Hindborg <a.hindborg@kernel.org>
  S:	Supported
 -T:	git git://git.kernel.org/pub/scm/linux/kernel/git/a.hindborg/linux.git=
 configfs-next
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/a.hindborg/configfs.=
git configfs-next
  F:	rust/kernel/configfs.rs
  F:	samples/rust/rust_configfs.rs
 =20
@@@ -6937,7 -6805,7 +6937,7 @@@ F:	tools/testing/selftests/cgroup
 =20
  CONTROL GROUP - BLOCK IO CONTROLLER (BLKIO)
  M:	Tejun Heo <tj@kernel.org>
 -M:	Josef Bacik <josef@toxicpanda.com>
 +M:	Josef Bacik <josef@bacik.io>
  M:	Jens Axboe <axboe@kernel.dk>
  L:	cgroups@vger.kernel.org
  L:	linux-block@vger.kernel.org
@@@ -6982,10 -6850,8 +6982,10 @@@ M:	Michal Hocko <mhocko@kernel.org
  M:	Roman Gushchin <roman.gushchin@linux.dev>
  M:	Shakeel Butt <shakeel.butt@linux.dev>
  R:	Muchun Song <muchun.song@linux.dev>
 +R:	Harry Yoo <harry@kernel.org>
  L:	cgroups@vger.kernel.org
  L:	linux-mm@kvack.org
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
  S:	Maintained
  F:	Documentation/admin-guide/cgroup-v1/memory.rst
  F:	include/linux/memcontrol.h
@@@ -7018,10 -6884,8 +7018,10 @@@ F:	drivers/firmware/coreboot
  F:	include/linux/coreboot.h
 =20
  CORETEMP HARDWARE MONITORING DRIVER
 +M:	Aveline Noir <jm5905938@gmail.com>
 +M:	Asaf Nuri Bertizlio=C4=9Flu <asafbertizlioglu@gmail.com>
  L:	linux-hwmon@vger.kernel.org
 -S:	Orphan
 +S:	Maintained
  F:	Documentation/hwmon/coretemp.rst
  F:	drivers/hwmon/coretemp.c
 =20
@@@ -7089,7 -6953,6 +7089,7 @@@ F:	drivers/cpufreq/virtual-cpufreq.
  CPU FREQUENCY SCALING FRAMEWORK
  M:	"Rafael J. Wysocki" <rafael@kernel.org>
  M:	Viresh Kumar <viresh.kumar@linaro.org>
 +R:	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
  L:	linux-pm@vger.kernel.org
  S:	Maintained
  B:	https://bugzilla.kernel.org
@@@ -7250,7 -7113,6 +7250,7 @@@ S:	Supporte
  T:	git https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git
  F:	include/linux/cred.h
  F:	kernel/cred.c
 +F:	kernel/cred_kunit.c
  F:	rust/kernel/cred.rs
  F:	Documentation/security/credentials.rst
 =20
@@@ -7488,6 -7350,25 +7488,6 @@@ S:	Maintaine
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
@@@ -7726,9 -7607,10 +7726,9 @@@ S:	Maintaine
  F:	scripts/dev-needs.sh
 =20
  DEVICE DIRECT ACCESS (DAX)
 -M:	Dan Williams <djbw@kernel.org>
 -M:	Vishal Verma <vishal.l.verma@intel.com>
  M:	Dave Jiang <dave.jiang@intel.com>
  M:	Alison Schofield <alison.schofield@intel.com>
 +R:	Vishal Verma <vishal@kernel.org>
  L:	nvdimm@lists.linux.dev
  L:	linux-cxl@vger.kernel.org
  S:	Supported
@@@ -7966,7 -7848,7 +7966,7 @@@ T:	git git://git.kernel.org/pub/scm/lin
  F:	fs/dlm/
 =20
  DMA BUFFER SHARING FRAMEWORK
 -M:	Sumit Semwal <sumit.semwal@linaro.org>
 +M:	Sumit Semwal <sumits@kernel.org>
  M:	Christian K=C3=B6nig <christian.koenig@amd.com>
  M:	Philipp Stanner <phasta@kernel.org>
  L:	linux-media@vger.kernel.org
@@@ -8039,7 -7921,7 +8039,7 @@@ F:	rust/kernel/scatterlist.r
  F:	samples/rust/rust_dma.rs
 =20
  DMA-BUF HEAPS FRAMEWORK
 -M:	Sumit Semwal <sumit.semwal@linaro.org>
 +M:	Sumit Semwal <sumits@kernel.org>
  R:	Benjamin Gaignard <benjamin.gaignard@collabora.com>
  R:	Brian Starkey <Brian.Starkey@arm.com>
  R:	John Stultz <jstultz@google.com>
@@@ -8201,14 -8083,6 +8201,14 @@@ F:	Documentation/networking/device_driv
  F:	drivers/net/ethernet/freescale/dpaa2/dpaa2-switch*
  F:	drivers/net/ethernet/freescale/dpaa2/dpsw*
 =20
 +DPLL SIMULATOR DRIVER (dpllsim)
 +M:	Petr Oros <poros@redhat.com>
 +L:	netdev@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/driver-api/dpllsim.rst
 +F:	drivers/dpll/dpllsim/
 +F:	tools/testing/selftests/drivers/dpll/
 +
  DPLL SUBSYSTEM
  M:	Vadim Fedorenko <vadim.fedorenko@linux.dev>
  M:	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
@@@ -8223,7 -8097,6 +8223,7 @@@ F:	Documentation/netlink/specs/dpll.yam
  F:	drivers/dpll/
  F:	include/linux/dpll.h
  F:	include/uapi/linux/dpll.h
 +F:	tools/testing/selftests/drivers/dpll/
 =20
  DRBD DRIVER
  M:	Philipp Reisner <philipp.reisner@linbit.com>
@@@ -8304,7 -8177,6 +8304,7 @@@ F:	include/linux/power/smartreflex.
  DRM ACCEL DRIVERS FOR INTEL VPU
  M:	Karol Wachowski <karol.wachowski@linux.intel.com>
  M:	Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>
 +M:	Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
  L:	dri-devel@lists.freedesktop.org
  S:	Supported
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
@@@ -8317,7 -8189,6 +8317,7 @@@ DRM ACCEL DRIVER FOR ROCKCHIP NP
  M:	Tomeu Vizoso <tomeu@tomeuvizoso.net>
  R:	Heiko Stuebner <heiko@sntech.de>
  L:	dri-devel@lists.freedesktop.org
 +L:	linux-rockchip@lists.infradead.org
  S:	Supported
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
  F:	Documentation/accel/rocket/
@@@ -8343,12 -8214,6 +8343,12 @@@ S:	Supporte
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
  F:	drivers/gpu/drm/sun4i/sun8i*
 =20
 +DRM DRIVER FOR ANAPASS ANA38407 PANELS
 +M:	Nizat Mikayilli <nacht@dxdmail.cc>
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/display/panel/anapass,ana38407.yaml
 +F:	drivers/gpu/drm/panel/panel-anapass-ana38407.c
 +
  DRM DRIVER FOR APPLE TOUCH BARS
  M:	Aun-Ali Zaidi <admin@kodeit.net>
  M:	Aditya Garg <aditya.garg@linux.dev>
@@@ -8458,12 -8323,6 +8458,12 @@@ T:	git https://gitlab.freedesktop.org/d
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
@@@ -8533,6 -8392,7 +8533,6 @@@ F:	Documentation/devicetree/bindings/di
  F:	drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
 =20
  DRM DRIVER FOR LG SW43408 PANELS
 -M:	Sumit Semwal <sumit.semwal@linaro.org>
  M:	Casey Connolly <casey.connolly@linaro.org>
  S:	Maintained
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
@@@ -8605,14 -8465,9 +8605,14 @@@ F:	Documentation/devicetree/bindings/di
  F:	Documentation/devicetree/bindings/display/msm/qcom,adreno-rgmu.yaml
  F:	Documentation/devicetree/bindings/opp/opp-v2-qcom-adreno.yaml
  F:	drivers/gpu/drm/msm/adreno/
 -F:	drivers/gpu/drm/msm/msm_gpu.*
 -F:	drivers/gpu/drm/msm/msm_gpu_devfreq.*
 +F:	drivers/gpu/drm/msm/msm_fence.*
 +F:	drivers/gpu/drm/msm/msm_gem*
 +F:	drivers/gpu/drm/msm/msm_gpu*
 +F:	drivers/gpu/drm/msm/msm_perfcntr.*
  F:	drivers/gpu/drm/msm/msm_ringbuffer.*
 +F:	drivers/gpu/drm/msm/msm_ringbuffer.*
 +F:	drivers/gpu/drm/msm/msm_submitqueue.*
 +F:	drivers/gpu/drm/msm/msm_syncobj.*
  F:	drivers/gpu/drm/msm/registers/adreno/
  F:	include/uapi/drm/msm_drm.h
 =20
@@@ -8670,7 -8525,7 +8670,7 @@@ F:	Documentation/devicetree/bindings/di
  F:	drivers/gpu/drm/panel/panel-novatek-nt36532.c
 =20
  DRM DRIVER FOR NOVATEK NT36672A PANELS
 -M:	Sumit Semwal <sumit.semwal@linaro.org>
 +M:	Alexey Minnekhanov <alexeymin@minlexx.ru>
  S:	Maintained
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
  F:	Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
@@@ -8784,12 -8639,6 +8784,12 @@@ S:	Maintaine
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
@@@ -8960,7 -8809,6 +8960,7 @@@ M:	Louis Chauvet <louis.chauvet@bootlin
  R:	Haneen Mohammed <hamohammed.sa@gmail.com>
  R:	Simona Vetter <simona@ffwll.ch>
  R:	Melissa Wen <melissa.srw@gmail.com>
 +R:	Oarora Etimis <oaroraetimis@gmail.com>
  L:	dri-devel@lists.freedesktop.org
  S:	Maintained
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
@@@ -9312,7 -9160,6 +9312,7 @@@ L:	dri-devel@lists.freedesktop.or
  S:	Maintained
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
  F:	Documentation/devicetree/bindings/display/ti/ti,am625-oldi.yaml
 +F:	Documentation/devicetree/bindings/display/ti/ti,am62l-dss.yaml
  F:	Documentation/devicetree/bindings/display/ti/ti,am65x-dss.yaml
  F:	Documentation/devicetree/bindings/display/ti/ti,j721e-dss.yaml
  F:	Documentation/devicetree/bindings/display/ti/ti,k2g-dss.yaml
@@@ -9511,7 -9358,7 +9511,7 @@@ F:	include/drm/ttm
  GPU BUDDY ALLOCATOR
  M:	Matthew Auld <matthew.auld@intel.com>
  M:	Arun Pravin <arunpravin.paneerselvam@amd.com>
 -R:	Joel Fernandes <joelagnelf@nvidia.com>
 +R:	Joel Fernandes <jfern@kernel.org>
  L:	dri-devel@lists.freedesktop.org
  S:	Maintained
  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
@@@ -9743,7 -9590,7 +9743,7 @@@ F:	Documentation/devicetree/bindings/me
  F:	drivers/edac/armada_xp_*
 =20
  EDAC-AST2500
 -M:	Stefan Schaeckeler <sschaeck@cisco.com>
 +R:	Ryan Chen <ryan_chen@aspeedtech.com>
  S:	Supported
  F:	Documentation/devicetree/bindings/edac/aspeed,ast2400-sdram-edac.yaml
  F:	drivers/edac/aspeed_edac.c
@@@ -9767,6 -9614,11 +9767,6 @@@ L:	linux-mips@vger.kernel.or
  S:	Maintained
  F:	drivers/edac/octeon_edac*
 =20
 -EDAC-CAVIUM THUNDERX
 -L:	linux-edac@vger.kernel.org
 -S:	Orphan
 -F:	drivers/edac/thunderx_edac*
 -
  EDAC-CORE
  M:	Borislav Petkov <bp@alien8.de>
  M:	Tony Luck <tony.luck@intel.com>
@@@ -9790,6 -9642,11 +9790,6 @@@ L:	linux-edac@vger.kernel.or
  S:	Supported
  F:	drivers/edac/dmc520_edac.c
 =20
 -EDAC-E752X
 -L:	linux-edac@vger.kernel.org
 -S:	Orphan
 -F:	drivers/edac/e752x_edac.c
 -
  EDAC-E7XXX
  L:	linux-edac@vger.kernel.org
  S:	Maintained
@@@ -9814,8 -9671,17 +9814,8 @@@ L:	linux-edac@vger.kernel.or
  S:	Maintained
  F:	drivers/edac/i10nm_base.c
 =20
 -EDAC-I3000
 -L:	linux-edac@vger.kernel.org
 -S:	Orphan
 -F:	drivers/edac/i3000_edac.c
 -
 -EDAC-I3200
 -L:	linux-edac@vger.kernel.org
 -S:	Orphan
 -F:	drivers/edac/i3200_edac.c
 -
  EDAC-I5000
 +R:	Andrew Luebke <andrew.luebke@gmail.com>
  L:	linux-edac@vger.kernel.org
  S:	Maintained
  F:	drivers/edac/i5000_edac.c
@@@ -9838,6 -9704,11 +9838,6 @@@ L:	linux-edac@vger.kernel.or
  S:	Maintained
  F:	drivers/edac/i7core_edac.c
 =20
 -EDAC-I82975X
 -L:	linux-edac@vger.kernel.org
 -S:	Orphan
 -F:	drivers/edac/i82975x_edac.c
 -
  EDAC-IE31200
  M:	Jason Baron <jbaron@akamai.com>
  L:	linux-edac@vger.kernel.org
@@@ -9857,6 -9728,11 +9857,6 @@@ L:	linux-edac@vger.kernel.or
  S:	Maintained
  F:	drivers/edac/intel-bff.c
 =20
 -EDAC-MPC85XX
 -L:	linux-edac@vger.kernel.org
 -S:	Orphan
 -F:	drivers/edac/mpc85xx_edac.[ch]
 -
  EDAC-NPCM
  M:	Marvin Lin <kflin@nuvoton.com>
  M:	Stanley Chu <yschu@nuvoton.com>
@@@ -9903,19 -9779,10 +9903,19 @@@ L:	linux-edac@vger.kernel.or
  S:	Odd Fixes
  F:	drivers/edac/ti_edac.c
 =20
 -EDAC-X38
 +EDAC ORPHANED DRIVERS
  L:	linux-edac@vger.kernel.org
  S:	Orphan
 +F:	Documentation/devicetree/bindings/edac/apm,xgene-edac.yaml
 +F:	drivers/edac/e752x_edac.c
 +F:	drivers/edac/i3000_edac.c
 +F:	drivers/edac/i3200_edac.c
 +F:	drivers/edac/i82875p_edac.c
 +F:	drivers/edac/i82975x_edac.c
 +F:	drivers/edac/mpc85xx_edac.[ch]
 +F:	drivers/edac/thunderx_edac*
  F:	drivers/edac/x38_edac.c
 +F:	drivers/edac/xgene_edac.c
 =20
  EDIROL UA-101/UA-1000 DRIVER
  M:	Clemens Ladisch <clemens@ladisch.de>
@@@ -9961,15 -9828,9 +9961,15 @@@ T:	git git://linuxtv.org/media.gi
  F:	Documentation/admin-guide/media/em28xx*
  F:	drivers/media/usb/em28xx/
 =20
 +EMDOOR INTEL EWMI DRIVER
 +M:	Ziqiang Xia <xiazq123666@gmail.com>
 +L:	platform-driver-x86@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi
 +F:	drivers/platform/x86/emdoor-intel-wmi.c
 +
  EMMC CMDQ HOST CONTROLLER INTERFACE (CQHCI) DRIVER
  M:	Adrian Hunter <adrian.hunter@intel.com>
 -M:	Asutosh Das <quic_asutoshd@quicinc.com>
  R:	Ritesh Harjani <ritesh.list@gmail.com>
  L:	linux-mmc@vger.kernel.org
  S:	Supported
@@@ -10437,12 -10298,12 +10437,12 @@@ F:	include/linux/fcntl.
  F:	include/uapi/linux/fcntl.h
 =20
  FILESYSTEM DIRECT ACCESS (DAX)
 -M:	Dan Williams <djbw@kernel.org>
 +M:	Alistair Popple <apopple@nvidia.com>
  R:	Matthew Wilcox <willy@infradead.org>
  R:	Jan Kara <jack@suse.cz>
  L:	linux-fsdevel@vger.kernel.org
  L:	nvdimm@lists.linux.dev
 -S:	Supported
 +S:	Maintained
  F:	fs/dax.c
  F:	include/linux/dax.h
  F:	include/trace/events/fs_dax.h
@@@ -10504,16 -10365,13 +10504,16 @@@ M:	Paulo Alcantara <pc@manguebit.org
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
@@@ -10524,6 -10382,13 +10524,6 @@@ S:	Maintaine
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
@@@ -10542,7 -10407,7 +10542,7 @@@ F:	sound/firewire
  FIREWIRE MEDIA DRIVERS (firedtv)
  M:	Stefan Richter <stefanr@s5r6.in-berlin.de>
  L:	linux-media@vger.kernel.org
 -L:	linux1394-devel@lists.sourceforge.net
 +L:	linux1394@lists.linux.dev
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media.=
git
  F:	drivers/media/firewire/
@@@ -10551,7 -10416,7 +10551,7 @@@ FIREWIRE SBP-2 TARGE
  M:	Chris Boot <bootc@bootc.net>
  L:	linux-scsi@vger.kernel.org
  L:	target-devel@vger.kernel.org
 -L:	linux1394-devel@lists.sourceforge.net
 +L:	linux1394@lists.linux.dev
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/nab/lio-core-2.6.git=
 master
  F:	drivers/target/sbp/
@@@ -10559,7 -10424,7 +10559,7 @@@
  FIREWIRE SUBSYSTEM
  M:	Takashi Sakamoto <o-takashi@sakamocchi.jp>
  M:	Takashi Sakamoto <takaswie@kernel.org>
 -L:	linux1394-devel@lists.sourceforge.net
 +L:	linux1394@lists.linux.dev
  S:	Maintained
  W:	http://ieee1394.docs.kernel.org/
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.g=
it
@@@ -10580,7 -10445,7 +10580,7 @@@ FIRMWARE FRAMEWORK FOR ARMV8-
  M:	Sudeep Holla <sudeep.holla@kernel.org>
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  S:	Maintained
 -F:	drivers/firmware/arm_ffa/
 +F:	drivers/firmware/arm/ffa/
  F:	include/linux/arm_ffa.h
 =20
  FIRMWARE LOADER (request_firmware)
@@@ -10600,8 -10465,9 +10600,8 @@@ S:	Maintaine
  F:	drivers/nvmem/layouts/fixed-layout.c
 =20
  FLEXTIMER FTM-QUADDEC DRIVER
 -M:	Patrick Havelange <patrick.havelange@essensium.com>
  L:	linux-iio@vger.kernel.org
 -S:	Maintained
 +S:	Orphan
  F:	Documentation/devicetree/bindings/counter/fsl,ftm-quaddec.yaml
  F:	drivers/counter/ftm-quaddec.c
 =20
@@@ -10857,16 -10723,6 +10857,16 @@@ F:	drivers/perf/fsl_imx8_ddr_perf.
  F:	drivers/perf/fsl_imx9_ddr_perf.c
  F:	tools/perf/pmu-events/arch/arm64/freescale/
 =20
 +FREESCALE IMX GPIO DRIVER
 +M:	Peng Fan <peng.fan@nxp.com>
 +L:	linux-gpio@vger.kernel.org
 +L:	imx@lists.linux.dev
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/gpio/fsl-imx-gpio.yaml
 +F:	Documentation/devicetree/bindings/gpio/gpio-vf610.yaml
 +F:	drivers/gpio/gpio-mxc.c
 +F:	drivers/gpio/gpio-vf610.c
 +
  FREESCALE IMX I2C DRIVER
  M:	Oleksij Rempel <o.rempel@pengutronix.de>
  R:	Pengutronix Kernel Team <kernel@pengutronix.de>
@@@ -11282,6 -11138,7 +11282,6 @@@ F:	Documentation/hwmon/gsc-hwmon.rs
  F:	drivers/hwmon/gsc-hwmon.c
  F:	drivers/mfd/gateworks-gsc.c
  F:	include/linux/mfd/gsc.h
 -F:	include/linux/platform_data/gsc_hwmon.h
 =20
  GCC PLUGINS
  M:	Kees Cook <kees@kernel.org>
@@@ -11357,9 -11214,7 +11357,9 @@@ F:	kernel/entry
  GENERIC GPIO I2C DRIVER
  M:	Wolfram Sang <wsa+renesas@sang-engineering.com>
  S:	Supported
 +F:	drivers/i2c/algos/i2c-algo-bit.c
  F:	drivers/i2c/busses/i2c-gpio.c
 +F:	include/linux/i2c-algo-bit.h
  F:	include/linux/platform_data/i2c-gpio.h
 =20
  GENERIC GPIO I2C MULTIPLEXER DRIVER
@@@ -11430,7 -11285,6 +11430,7 @@@ S:	Supporte
  C:	irc://irc.oftc.net/bcache
  F:	include/linux/generic-radix-tree.h
  F:	lib/generic-radix-tree.c
 +F:	lib/tests/genradix_kunit.c
 =20
  GENERIC RESISTIVE TOUCHSCREEN ADC DRIVER
  M:	Eugen Hristev <ehristev@kernel.org>
@@@ -11507,13 -11361,6 +11507,13 @@@ L:	platform-driver-x86@vger.kernel.or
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
@@@ -11881,8 -11728,7 +11881,8 @@@ M:	Guenter Roeck <linux@roeck-us.net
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
@@@ -12007,12 -11853,6 +12007,12 @@@ F:	include/uapi/linux/hid
  F:	samples/hid/
  F:	tools/testing/selftests/hid/
 =20
 +HID HP DRIVER
 +M:	Sofia Schneider <sofia@schn.dev>
 +L:	linux-input@vger.kernel.org
 +S:	Maintained
 +F:	drivers/hid/hid-hp.c
 +
  HID HYPERX DRIVER
  M:	Benjamin Blume <benjaminblume@posteo.de>
  L:	linux-input@vger.kernel.org
@@@ -12388,7 -12228,6 +12388,7 @@@ F:	drivers/hwmon/honor-fmi.
 =20
  HP BIOSCFG DRIVER
  M:	Jorge Lopez <jorge.lopez2@hp.com>
 +R:	Muhammad Bilal <meatuni001@gmail.com>
  L:	platform-driver-x86@vger.kernel.org
  S:	Maintained
  F:	drivers/platform/x86/hp/hp-bioscfg/
@@@ -12521,8 -12360,10 +12521,8 @@@ F:	Documentation/ABI/testing/sysfs-kern
  F:	Documentation/admin-guide/cgroup-v1/hugetlb.rst
  F:	Documentation/admin-guide/mm/hugetlbpage.rst
  F:	Documentation/mm/hugetlbfs_reserv.rst
 -F:	Documentation/mm/vmemmap_dedup.rst
  F:	fs/hugetlbfs/
  F:	include/linux/hugetlb*
 -F:	include/linux/vmemmap-optimization.h
  F:	include/trace/events/hugetlbfs.h
  F:	mm/hugetlb.c
  F:	mm/hugetlb_cgroup.c
@@@ -12545,6 -12386,7 +12545,6 @@@ F:	drivers/media/platform/st/sti/hv
 =20
  HWPOISON MEMORY FAILURE HANDLING
  M:	Miaohe Lin <linmiaohe@huawei.com>
 -R:	Naoya Horiguchi <nao.horiguchi@gmail.com>
  L:	linux-mm@kvack.org
  S:	Maintained
  F:	Documentation/ABI/testing/sysfs-memory-page-offline
@@@ -12552,8 -12394,6 +12552,8 @@@ F:	include/linux/memory-failure.
  F:	include/trace/events/memory-failure.h
  F:	mm/hwpoison-inject.c
  F:	mm/memory-failure.c
 +F:	mm/memory-failure.h
 +F:	tools/mm/memory-failure/
  F:	tools/testing/selftests/mm/memory-failure.c
 =20
  HYCON HY46XX TOUCHSCREEN SUPPORT
@@@ -12569,13 -12409,6 +12569,13 @@@ L:	linux-kernel@vger.kernel.or
  S:	Maintained
  F:	arch/x86/kernel/cpu/hygon.c
 =20
 +HYNETEK HUSB320 TYPE-C DRIVER
 +M:	Hongyang Zhao <hongyang.zhao@163.com>
 +L:	linux-usb@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/usb/hynetek,husb320.yaml
 +F:	drivers/usb/typec/husb320.c
 +
  HYNIX HI556 SENSOR DRIVER
  M:	Sakari Ailus <sakari.ailus@linux.intel.com>
  L:	linux-media@vger.kernel.org
@@@ -12595,25 -12428,10 +12595,25 @@@ L:	linux-media@vger.kernel.or
  S:	Maintained
  F:	drivers/media/i2c/hi847.c
 =20
 +HYPER-V IOMMU DRIVER
 +M:	Yu Zhang <zhangyu1@linux.microsoft.com>
 +R:	Jacob Pan <jacob.pan@linux.microsoft.com>
 +R:	Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
 +R:	Tianyu Lan <Tianyu.Lan@microsoft.com>
 +L:	iommu@lists.linux.dev
 +L:	linux-hyperv@vger.kernel.org
 +S:	Supported
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/iommu/linux.git
 +F:	drivers/iommu/hyperv/
 +
  Hyper-V/Azure CORE AND DRIVERS
 -M:	Haiyang Zhang <haiyangz@microsoft.com>
 -M:	Wei Liu <wei.liu@kernel.org>
 +M:	Allen Pais <apais@linux.microsoft.com>
  M:	Dexuan Cui <decui@microsoft.com>
 +M:	Haiyang Zhang <haiyangz@microsoft.com>
 +M:	Hamza Mahfooz <hamza@kernel.org>
 +M:	Naman Jain <namjain@linux.microsoft.com>
 +M:	Saurabh Sengar <ssengar@linux.microsoft.com>
 +M:	Wei Liu <wei.liu@kernel.org>
  L:	linux-hyperv@vger.kernel.org
  S:	Supported
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/hyperv/linux.git
@@@ -12632,6 -12450,7 +12632,6 @@@ F:	drivers/clocksource/hyperv_timer.
  F:	drivers/hid/hid-hyperv.c
  F:	drivers/hv/
  F:	drivers/input/serio/hyperv-keyboard.c
 -F:	drivers/iommu/hyperv/
  F:	drivers/net/ethernet/microsoft/
  F:	drivers/net/hyperv/
  F:	drivers/pci/controller/pci-hyperv-intf.c
@@@ -13042,6 -12861,7 +13042,6 @@@ F:	drivers/clk/clk-versaclock5.
 =20
  IEEE 802.15.4 SUBSYSTEM
  M:	Alexander Aring <alex.aring@gmail.com>
 -M:	Stefan Schmidt <stefan@datenfreihafen.org>
  M:	Miquel Raynal <miquel.raynal@bootlin.com>
  L:	linux-wpan@vger.kernel.org
  S:	Maintained
@@@ -13164,7 -12984,6 +13164,7 @@@ M:	Rodrigo Alencar <rodrigo.alencar@ana
  L:	linux-iio@vger.kernel.org
  S:	Maintained
  F:	drivers/iio/test/iio-test-channel-prefix.c
 +F:	drivers/iio/test/iio-test-channel-write.c
  F:	drivers/iio/test/iio-test-format.c
 =20
  IIO UNIT CONVERTER
@@@ -13182,12 -13001,6 +13182,12 @@@ M:	Stanislaw Gruszka <stf_xl@wp.pl
  S:	Maintained
  F:	drivers/usb/atm/ueagle-atm.c
 =20
 +ILITEK ILI97680A PANEL DRIVER
 +M:	Venkat Yadlapati <venkat.yadlapati@yahoo.com>
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/display/panel/ilitek,ili97680a.yaml
 +F:	drivers/gpu/drm/panel/panel-ilitek-ili97680a.c
 +
  IMAGIS TOUCHSCREEN DRIVER
  M:	Markuss Broks <markuss.broks@gmail.com>
  S:	Maintained
@@@ -13289,7 -13102,6 +13289,7 @@@ L:	linux-rdma@vger.kernel.or
  S:	Supported
  W:	https://github.com/linux-rdma/rdma-core
  Q:	http://patchwork.kernel.org/project/linux-rdma/list/
 +P:	Documentation/infiniband/maintainer-profile.rst
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git for-ne=
xt
  F:	Documentation/devicetree/bindings/infiniband/
  F:	Documentation/infiniband/
@@@ -13317,9 -13129,8 +13317,9 @@@ L:	linux-mips@vger.kernel.or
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
@@@ -13342,12 -13153,6 +13342,12 @@@ F:	include/linux/mfd/ingenic-tcu.
  F:	sound/soc/codecs/jz47*
  F:	sound/soc/jz4740/
 =20
 +INGENIC X1600 ADC DRIVER
 +M:	Olivier Louvignes <olivier@mgcrea.io>
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/iio/adc/ingenic,x1600-adc.yaml
 +F:	drivers/iio/adc/ingenic-x1600-adc.c
 +
  INJOINIC IP5xxx POWER BANK IC DRIVER
  M:	Samuel Holland <samuel@sholland.org>
  S:	Maintained
@@@ -13506,7 -13311,6 +13506,7 @@@ M:	Sakari Ailus <sakari.ailus@linux.int
  R:	Antti Laakso <antti.laakso@linux.intel.com>
  L:	linux-media@vger.kernel.org
  S:	Maintained
 +F:	Documentation/ABI/testing/sysfs-bus-i2c-devices-cvs
  F:	drivers/media/i2c/cvs/
 =20
  INTEL CPU family model numbers
@@@ -13524,8 -13328,8 +13524,8 @@@ F:	drivers/mtd/devices/mtd_intel_dg.
  F:	include/linux/intel_dg_nvm_aux.h
 =20
  INTEL DRM DISPLAY FOR XE AND I915 DRIVERS
 -M:	Jani Nikula <jani.nikula@linux.intel.com>
  M:	Rodrigo Vivi <rodrigo.vivi@intel.com>
 +M:	Uma Shankar <uma.shankar@intel.com>
  L:	intel-gfx@lists.freedesktop.org
  L:	intel-xe@lists.freedesktop.org
  S:	Supported
@@@ -13535,10 -13339,10 +13535,10 @@@ F:	drivers/gpu/drm/xe/compat-i915-hea=
de
  F:	include/drm/intel/
 =20
  INTEL DRM I915 DRIVER (Meteor Lake, DG2 and older excluding Poulsbo, Moor=
estown and derivative)
 -M:	Jani Nikula <jani.nikula@linux.intel.com>
  M:	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
  M:	Rodrigo Vivi <rodrigo.vivi@intel.com>
  M:	Tvrtko Ursulin <tursulin@ursulin.net>
 +M:	Uma Shankar <uma.shankar@intel.com>
  L:	intel-gfx@lists.freedesktop.org
  S:	Supported
  W:	https://drm.pages.freedesktop.org/intel-docs/
@@@ -13577,26 -13381,13 +13577,26 @@@ S:	Supporte
  F:	drivers/platform/x86/intel/ehl_pse_io.c
  F:	include/linux/ehl_pse_io_aux.h
 =20
 +INTEL ETHERNET CLIENT DRIVERS
 +M:	Tony Nguyen <anthony.l.nguyen@intel.com>
 +M:	Przemek Kitszel <przemyslaw.kitszel@intel.com>
 +M:	Jacob Keller <jacob.e.keller@intel.com>
 +R:	Dima Ruinskiy <dima.ruinskiy@intel.com>
 +L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
 +S:	Maintained
 +F:	drivers/net/ethernet/intel/e1000e/
 +F:	drivers/net/ethernet/intel/igc/
 +
  INTEL ETHERNET DRIVERS
  M:	Tony Nguyen <anthony.l.nguyen@intel.com>
  M:	Przemek Kitszel <przemyslaw.kitszel@intel.com>
 +M:	Jacob Keller <jacob.e.keller@intel.com>
 +R:	Alexander Lobakin <aleksander.lobakin@intel.com>
 +R:	Maciej Fijalkowski <maciej.fijalkowski@intel.com>
  L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
  S:	Maintained
  W:	https://www.intel.com/content/www/us/en/support.html
 -Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
 +Q:	https://patchwork.kernel.org/project/intel-wired-lan/list/
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
  F:	Documentation/networking/device_drivers/ethernet/intel/
@@@ -13604,41 -13395,6 +13604,41 @@@ F:	drivers/net/ethernet/intel
  F:	drivers/net/ethernet/intel/*/
  F:	include/linux/net/intel/
 =20
 +INTEL ETHERNET I40E DRIVER
 +M:	Tony Nguyen <anthony.l.nguyen@intel.com>
 +M:	Przemek Kitszel <przemyslaw.kitszel@intel.com>
 +M:	Jacob Keller <jacob.e.keller@intel.com>
 +L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
 +S:	Supported
 +F:	drivers/net/ethernet/intel/i40e/
 +
 +INTEL ETHERNET ICE DRIVER
 +M:	Tony Nguyen <anthony.l.nguyen@intel.com>
 +M:	Przemek Kitszel <przemyslaw.kitszel@intel.com>
 +M:	Jacob Keller <jacob.e.keller@intel.com>
 +L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
 +S:	Supported
 +F:	drivers/net/ethernet/intel/ice/
 +
 +INTEL ETHERNET IDPF DRIVER
 +M:	Tony Nguyen <anthony.l.nguyen@intel.com>
 +M:	Przemek Kitszel <przemyslaw.kitszel@intel.com>
 +M:	Jacob Keller <jacob.e.keller@intel.com>
 +R:	Emil Tantilov <emil.s.tantilov@intel.com>
 +L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
 +S:	Supported
 +F:	drivers/net/ethernet/intel/idpf/
 +
 +INTEL ETHERNET LEGACY DRIVERS
 +M:	Tony Nguyen <anthony.l.nguyen@intel.com>
 +M:	Przemek Kitszel <przemyslaw.kitszel@intel.com>
 +M:	Jacob Keller <jacob.e.keller@intel.com>
 +L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
 +S:	Odd Fixes
 +F:	drivers/net/ethernet/intel/e100.c
 +F:	drivers/net/ethernet/intel/e1000/
 +F:	drivers/net/ethernet/intel/fm10k/
 +
  INTEL ETHERNET PROTOCOL DRIVER FOR RDMA
  M:	Tatyana Nikolova <tatyana.e.nikolova@intel.com>
  M:	Jacob Moroni <jmoroni@google.com>
@@@ -13685,6 -13441,7 +13685,6 @@@ F:	drivers/platform/x86/intel/hid.
 =20
  INTEL I/OAT DMA DRIVER
  M:	Dave Jiang <dave.jiang@intel.com>
 -R:	Dan Williams <djbw@kernel.org>
  L:	dmaengine@vger.kernel.org
  S:	Supported
  Q:	https://patchwork.kernel.org/project/linux-dmaengine/list/
@@@ -13770,7 -13527,7 +13770,7 @@@ F:	drivers/staging/media/ipu3
 =20
  INTEL IPU6 INPUT SYSTEM DRIVER
  M:	Sakari Ailus <sakari.ailus@linux.intel.com>
 -R:	Antti Laakso <antti.laakso@linux.intel.com>
 +M:	Antti Laakso <antti.laakso@linux.intel.com>
  R:	"Sapre, Sarang" <sarang.sapre@intel.com>
  R:	Divyamani Tripathi <divyamani.tripathi@intel.com>
  R:	Manik Bajpai <manik.bajpai@intel.com>
@@@ -13990,7 -13747,6 +13990,7 @@@ S:	Supporte
  F:	Documentation/ABI/testing/sysfs-class-issei
  F:	Documentation/driver-api/issei/issei.rst
  F:	drivers/misc/issei/
 +F:	include/linux/issei_device.h
  F:	include/uapi/linux/issei.h
 =20
  INTEL SGX
@@@ -14112,10 -13868,8 +14112,10 @@@ T:	git git://linuxtv.org/media.gi
  F:	drivers/media/pci/intel/ivsc/
 =20
  INTEL WMI SLIM BOOTLOADER (SBL) FIRMWARE UPDATE DRIVER
 +L:	platform-driver-x86@vger.kernel.org
  S:	Orphan
  W:	https://slimbootloader.github.io/security/firmware-update.html
 +F:	Documentation/ABI/testing/sysfs-platform-intel-wmi-sbl-fw-update
  F:	drivers/platform/x86/intel/wmi/sbl-fw-update.c
 =20
  INTEL WMI THUNDERBOLT FORCE POWER DRIVER
@@@ -14346,11 -14100,9 +14346,11 @@@ F:	net/netfilter/ipvs
 =20
  IRON DEVICE AUDIO CODEC DRIVERS
  M:	Kiseok Jo <kiseok.jo@irondevice.com>
 +M:	Hyunuk Son <hyunuk.son@irondevice.com>
  L:	linux-sound@vger.kernel.org
  S:	Maintained
  F:	Documentation/devicetree/bindings/sound/irondevice,*
 +F:	sound/soc/codecs/ma5311.*
  F:	sound/soc/codecs/sma*
 =20
  IRQ DOMAINS (IRQ NUMBER MAPPING LIBRARY)
@@@ -14495,15 -14247,7 +14495,15 @@@ S:	Maintaine
  T:	git git://linuxtv.org/media.git
  F:	Documentation/devicetree/bindings/media/i2c/ite,it6625.yaml
  F:	drivers/media/i2c/it6625.c
 -F:	include/uapi/linux/it6625.h
 +
 +ITE IT8851 TYPE-C PD CONTROLLER DRIVER
 +M:	Amber Kao <amber.kao@ite.com.tw>
 +R:	Jeson Yang <jeson.yang@ite.com.tw>
 +R:	Yaode Fang <Yaode.Fang@ite.com.tw>
 +L:	linux-usb@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/usb/ite,it8851.yaml
 +F:	drivers/usb/typec/ucsi/ucsi_itepd.c
 =20
  IVTV VIDEO4LINUX DRIVER
  M:	Andy Walls <awalls@md.metrocast.net>
@@@ -14589,15 -14333,6 +14589,15 @@@ S:	Maintaine
  F:	Documentation/hwmon/k8temp.rst
  F:	drivers/hwmon/k8temp.c
 =20
 +KALLSYMS LINEINFO
 +M:	Sasha Levin <sashal@kernel.org>
 +S:	Maintained
 +F:	Documentation/admin-guide/kallsyms-lineinfo.rst
 +F:	include/linux/mod_lineinfo.h
 +F:	lib/tests/lineinfo_kunit.c
 +F:	scripts/gen-mod-lineinfo.sh
 +F:	scripts/gen_lineinfo.c
 +
  KANDOU KB9002 PCIE RETIMER HWMON DRIVER
  M:	Andy Chung <andy.chung@amd.com>
  L:	linux-hwmon@vger.kernel.org
@@@ -14631,8 -14366,8 +14631,8 @@@ S:	Odd Fixe
  Q:	https://patchwork.kernel.org/project/linux-kbuild/list/
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git
  F:	Documentation/kbuild/kconfig*
 +F:	scripts/config
  F:	scripts/Kconfig.include
 -F:	scripts/Kconfig.toolchain
  F:	scripts/kconfig/
 =20
  KCORE
@@@ -14664,31 -14399,23 +14664,31 @@@ F:	Documentation/dev-tools/kcsan.rs
  F:	include/linux/kcsan*.h
  F:	kernel/kcsan/
  F:	lib/Kconfig.kcsan
 +F:	rust/kernel/kcsan_test.rs
  F:	scripts/Makefile.kcsan
 =20
  KDUMP
  M:	Andrew Morton <akpm@linux-foundation.org>
  M:	Baoquan He <baoquan.he@linux.dev>
  M:	Mike Rapoport <rppt@kernel.org>
 -M:	Pasha Tatashin <pasha.tatashin@soleen.com>
 +M:	Pasha Tatashin <tatashin@kernel.org>
  M:	Pratyush Yadav <pratyush@kernel.org>
  L:	kexec@lists.infradead.org
  S:	Maintained
 +C:	irc://irc.oftc.net/liveupdate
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
@@@ -14715,7 -14442,6 +14715,7 @@@ F:	Documentation/kbuild
  F:	Makefile
  F:	scripts/*vmlinux*
  F:	scripts/Kbuild*
 +F:	scripts/Kconfig.toolchain
  F:	scripts/Makefile*
  F:	scripts/bash-completion/
  F:	scripts/basic/
@@@ -14913,7 -14639,7 +14913,7 @@@ F:	arch/loongarch/include/asm/kvm
  F:	arch/loongarch/include/uapi/asm/kvm*
  F:	arch/loongarch/kvm/
  F:	tools/testing/selftests/kvm/*/loongarch/
 -F:	tools/testing/selftests/kvm/lib/loongarch/
 +F:	tools/testing/selftests/kvm/loongarch/
 =20
  KERNEL VIRTUAL MACHINE FOR MIPS (KVM/mips)
  M:	Huacai Chen <chenhuacai@kernel.org>
@@@ -15027,37 -14753,31 +15027,37 @@@ KEXE
  M:	Andrew Morton <akpm@linux-foundation.org>
  M:	Baoquan He <baoquan.he@linux.dev>
  M:	Mike Rapoport <rppt@kernel.org>
 -M:	Pasha Tatashin <pasha.tatashin@soleen.com>
 +M:	Pasha Tatashin <tatashin@kernel.org>
  M:	Pratyush Yadav <pratyush@kernel.org>
  L:	kexec@lists.infradead.org
  W:	http://kernel.org/pub/linux/utils/kernel/kexec/
 +C:	irc://irc.oftc.net/liveupdate
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 +F:	drivers/of/kexec.c
  F:	include/linux/kexec.h
 +F:	include/linux/purgatory.h
  F:	include/uapi/linux/kexec.h
 +F:	kernel/Kconfig.kexec
 +F:	kernel/irq/kexec.c
  F:	kernel/kexec*
 +F:	tools/testing/selftests/kexec/
 =20
  KEXEC HANDOVER (KHO)
  M:	Mike Rapoport <rppt@kernel.org>
 -M:	Pasha Tatashin <pasha.tatashin@soleen.com>
 +M:	Pasha Tatashin <tatashin@kernel.org>
  M:	Pratyush Yadav <pratyush@kernel.org>
 -R:	Alexander Graf <graf@amazon.com>
 -L:	kexec@lists.infradead.org
 +L:	liveupdate@lists.linux.dev
  L:	linux-mm@kvack.org
  S:	Maintained
 +C:	irc://irc.oftc.net/liveupdate
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
  F:	Documentation/admin-guide/mm/kho.rst
  F:	Documentation/core-api/kho/*
 +F:	drivers/of/kexec.c
  F:	include/asm-generic/kexec_handover.h
  F:	include/linux/kexec_handover.h
  F:	include/linux/kho/
 -F:	include/linux/kho_block.h
 -F:	kernel/liveupdate/kexec_handover*
 +F:	kernel/liveupdate/kho_*
  F:	lib/test_kho.c
  F:	tools/testing/selftests/kho/
 =20
@@@ -15453,14 -15173,6 +15453,14 @@@ S:	Maintaine
  F:	Documentation/ABI/testing/sysfs-driver-lenovo-yb9-kbdock
  F:	drivers/platform/x86/lenovo/yb9-kbdock.c
 =20
 +LENOVO YOGA SLIM 7X GEN 11 EMBEDDED CONTROLLER DRIVER
 +M:	Oleg Keri <okerixx@gmail.com>
 +L:	linux-arm-msm@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/ABI/testing/sysfs-driver-lenovo-yoga-slim7x-gen11-ec
 +F:	Documentation/devicetree/bindings/embedded-controller/lenovo,yoga-slim=
7x-gen11-ec.yaml
 +F:	drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c
 +
  LETSKETCH HID TABLET DRIVER
  M:	Hans de Goede <hansg@kernel.org>
  L:	linux-input@vger.kernel.org
@@@ -15496,6 -15208,13 +15496,6 @@@ Q:	http://patchwork.linuxtv.org/project
  T:	git git://linuxtv.org/mkrufky/tuners.git
  F:	drivers/media/dvb-frontends/lgdt3305.*
 =20
 -LIBATA PATA ARASAN COMPACT FLASH CONTROLLER
 -M:	Viresh Kumar <vireshk@kernel.org>
 -L:	linux-ide@vger.kernel.org
 -S:	Maintained
 -F:	drivers/ata/pata_arasan_cf.c
 -F:	include/linux/pata_arasan_cf_data.h
 -
  LIBATA PATA FARADAY FTIDE010 AND GEMINI SATA BRIDGE DRIVERS
  M:	Linus Walleij <linusw@kernel.org>
  L:	linux-ide@vger.kernel.org
@@@ -15529,7 -15248,6 +15529,7 @@@ F:	Documentation/devicetree/bindings/at
  F:	drivers/ata/
  F:	include/linux/ata.h
  F:	include/linux/libata.h
 +F:	include/linux/pata_arasan_cf_data.h
 =20
  LIBETH COMMON ETHERNET LIBRARY
  M:	Alexander Lobakin <aleksander.lobakin@intel.com>
@@@ -15552,9 -15270,10 +15552,9 @@@ F:	include/linux/net/intel/libie
  K:	libie
 =20
  LIBNVDIMM BTT: BLOCK TRANSLATION TABLE
 -M:	Vishal Verma <vishal.l.verma@intel.com>
 -M:	Dan Williams <djbw@kernel.org>
  M:	Dave Jiang <dave.jiang@intel.com>
  M:	Alison Schofield <alison.schofield@intel.com>
 +R:	Vishal Verma <vishal@kernel.org>
  L:	nvdimm@lists.linux.dev
  S:	Supported
  Q:	https://patchwork.kernel.org/project/linux-nvdimm/list/
@@@ -15562,9 -15281,10 +15562,9 @@@ P:	Documentation/nvdimm/maintainer-entr
  F:	drivers/nvdimm/btt*
 =20
  LIBNVDIMM PMEM: PERSISTENT MEMORY DRIVER
 -M:	Dan Williams <djbw@kernel.org>
 -M:	Vishal Verma <vishal.l.verma@intel.com>
  M:	Dave Jiang <dave.jiang@intel.com>
  M:	Alison Schofield <alison.schofield@intel.com>
 +R:	Vishal Verma <vishal@kernel.org>
  L:	nvdimm@lists.linux.dev
  S:	Supported
  Q:	https://patchwork.kernel.org/project/linux-nvdimm/list/
@@@ -15580,9 -15300,10 +15580,9 @@@ F:	Documentation/devicetree/bindings/pm
  F:	drivers/nvdimm/of_pmem.c
 =20
  LIBNVDIMM: NON-VOLATILE MEMORY DEVICE SUBSYSTEM
 -M:	Dan Williams <djbw@kernel.org>
 -M:	Vishal Verma <vishal.l.verma@intel.com>
  M:	Dave Jiang <dave.jiang@intel.com>
  M:	Alison Schofield <alison.schofield@intel.com>
 +R:	Vishal Verma <vishal@kernel.org>
  R:	Ira Weiny <iweiny@kernel.org>
  L:	nvdimm@lists.linux.dev
  S:	Supported
@@@ -15719,7 -15440,7 +15719,7 @@@ M:	Luc Maranget <luc.maranget@inria.fr
  M:	"Paul E. McKenney" <paulmck@kernel.org>
  R:	Akira Yokosawa <akiyks@gmail.com>
  R:	Daniel Lustig <dlustig@nvidia.com>
 -R:	Joel Fernandes <joelagnelf@nvidia.com>
 +R:	Joel Fernandes <jfern@kernel.org>
  L:	linux-kernel@vger.kernel.org
  L:	linux-arch@vger.kernel.org
  L:	lkmm@lists.linux.dev
@@@ -15770,14 -15491,13 +15770,14 @@@ N:	lite
 =20
  LIVE PATCHING
  M:	Josh Poimboeuf <jpoimboe@kernel.org>
 -M:	Miroslav Benes <mbenes@suse.cz>
 +M:	Miroslav Benes <mbenes@kernel.org>
  M:	Petr Mladek <pmladek@suse.com>
  M:	Joe Lawrence <joe.lawrence@redhat.com>
  M:	Song Liu <song@kernel.org>
  L:	live-patching@vger.kernel.org
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/livepatching/livepat=
ching.git
 +F:	Documentation/ABI/removed/sysfs-kernel-livepatch
  F:	Documentation/ABI/testing/sysfs-kernel-livepatch
  F:	Documentation/livepatch/
  F:	arch/powerpc/include/asm/livepatch.h
@@@ -15789,13 -15509,12 +15789,13 @@@ F:	scripts/livepatch
  F:	tools/testing/selftests/livepatch/
 =20
  LIVE UPDATE
 -M:	Pasha Tatashin <pasha.tatashin@soleen.com>
 +M:	Pasha Tatashin <tatashin@kernel.org>
  M:	Mike Rapoport <rppt@kernel.org>
  M:	Pratyush Yadav <pratyush@kernel.org>
 -L:	kexec@lists.infradead.org
 +L:	liveupdate@lists.linux.dev
  L:	linux-kernel@vger.kernel.org
  S:	Maintained
 +C:	irc://irc.oftc.net/liveupdate
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
  F:	Documentation/core-api/liveupdate.rst
  F:	Documentation/mm/memfd_preservation.rst
@@@ -16082,13 -15801,6 +16082,13 @@@ F:	Documentation/devicetree/bindings/hw
  F:	Documentation/hwmon/lt3074.rst
  F:	drivers/hwmon/pmbus/lt3074.c
 =20
 +LT8491 BATTERY CHARGER DRIVER
 +M:	John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
 +L:	linux-pm@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/power/supply/adi,lt8491.yaml
 +F:	drivers/power/supply/lt8491_charger.c
 +
  LTC1660 DAC DRIVER
  M:	Marcus Folkesson <marcus.folkesson@gmail.com>
  L:	linux-iio@vger.kernel.org
@@@ -16382,14 -16094,6 +16382,14 @@@ L:	linux-mips@vger.kernel.or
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
@@@ -16679,6 -16383,12 +16679,6 @@@ W:	https://ez.analog.com/linux-software
  F:	Documentation/devicetree/bindings/rtc/adi,max31335.yaml
  F:	drivers/rtc/rtc-max31335.c
 =20
 -MAX6650 HARDWARE MONITOR AND FAN CONTROLLER DRIVER
 -L:	linux-hwmon@vger.kernel.org
 -S:	Orphan
 -F:	Documentation/hwmon/max6650.rst
 -F:	drivers/hwmon/max6650.c
 -
  MAX9286 QUAD GMSL DESERIALIZER DRIVER
  M:	Jacopo Mondi <jacopo+renesas@jmondi.org>
  M:	Kieran Bingham <kieran.bingham+renesas@ideasonboard.com>
@@@ -16850,12 -16560,6 +16850,12 @@@ S:	Supporte
  F:	Documentation/devicetree/bindings/power/supply/maxim,max77976.yaml
  F:	drivers/power/supply/max77976_charger.c
 =20
 +MAXIM MAX98390 HDA SIDE CODEC DRIVER
 +M:	Stephan Lensky <linux@slensky.com>
 +L:	linux-sound@vger.kernel.org
 +S:	Maintained
 +F:	sound/hda/codecs/side-codecs/max98390_hda*
 +
  MAXIM MUIC CHARGER DRIVERS FOR EXYNOS BASED BOARDS
  M:	Krzysztof Kozlowski <krzk@kernel.org>
  S:	Maintained
@@@ -16947,7 -16651,7 +16947,7 @@@ MCP4018 AND MCP4531 MICROCHIP DIGITAL P
  M:	Peter Rosin <peda@lysator.liu.se>
  L:	linux-iio@vger.kernel.org
  S:	Maintained
 -F:	Documentation/ABI/testing/sysfs-bus-iio-potentiometer-mcp4531
 +F:	Documentation/devicetree/bindings/iio/potentiometer/adi,ad5246-005.yaml
  F:	drivers/iio/potentiometer/mcp4018.c
  F:	drivers/iio/potentiometer/mcp4531.c
 =20
@@@ -16966,8 -16670,9 +16966,8 @@@ F:	Documentation/devicetree/bindings/ii
  F:	drivers/iio/dac/mcp4821.c
 =20
  MCR20A IEEE-802.15.4 RADIO DRIVER
 -M:	Stefan Schmidt <stefan@datenfreihafen.org>
  L:	linux-wpan@vger.kernel.org
 -S:	Odd Fixes
 +S:	Orphaned
  W:	https://github.com/xueliu/mcr20a-linux
  F:	Documentation/devicetree/bindings/net/ieee802154/mcr20a.txt
  F:	drivers/net/ieee802154/mcr20a.c
@@@ -17393,13 -17098,6 +17393,13 @@@ M:	Roman Vivchar <rva333@protonmail.com
  S:	Maintained
  F:	drivers/nvmem/mt6323-efuse.c
 =20
 +MEDIATEK MT6397 PMIC AUXADC DRIVER
 +M:	Ryan Brue <ryanbrue.dev@gmail.com>
 +L:	linux-iio@vger.kernel.org
 +S:	Maintained
 +F:	drivers/iio/adc/mt6397-auxadc.c
 +F:	include/dt-bindings/iio/adc/mediatek,mt6397-auxadc.h
 +
  MEDIATEK MT6735 CLOCK & RESET DRIVERS
  M:	Yassine Oudjana <y.oudjana@protonmail.com>
  L:	linux-clk@vger.kernel.org
@@@ -17766,7 -17464,6 +17766,7 @@@ S:	Maintaine
  F:	Documentation/mm/allocation-profiling.rst
  F:	include/linux/alloc_tag.h
  F:	include/linux/pgalloc_tag.h
 +F:	include/trace/events/alloc_tag.h
  F:	include/uapi/linux/alloc_tag.h
  F:	mm/alloc_tag.c
  F:	tools/testing/selftests/alloc_tag/
@@@ -17831,42 -17528,25 +17831,42 @@@ F:	mm/mmzone.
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
  L:	linux-mm@kvack.org
  S:	Maintained
 +T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
  F:	include/linux/execmem.h
  F:	mm/execmem.c
 =20
  MEMORY MANAGEMENT - GUP (GET USER PAGES)
  M:	David Hildenbrand <david@kernel.org>
 -R:	Jason Gunthorpe <jgg@nvidia.com>
  R:	John Hubbard <jhubbard@nvidia.com>
 -R:	Peter Xu <peterx@redhat.com>
  L:	linux-mm@kvack.org
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
@@@ -17881,6 -17561,7 +17881,6 @@@ F:	tools/testing/selftests/mm/gup_longt
  MEMORY MANAGEMENT - KSM (Kernel Samepage Merging)
  M:	David Hildenbrand <david@kernel.org>
  R:	Xu Xin <xu.xin@linux.dev>
 -R:	Chengming Zhou <chengming.zhou@linux.dev>
  L:	linux-mm@kvack.org
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
@@@ -17913,20 -17594,15 +17913,20 @@@ MEMORY MANAGEMENT - MEMORY MA
  M:	Muchun Song <muchun.song@linux.dev>
  M:	Mike Rapoport <rppt@kernel.org>
  M:	David Hildenbrand <david@kernel.org>
 +R:	Lance Yang <lance.yang@linux.dev> (VMEMMAP OPTIMIZATION)
 +R:	Qi Zheng <qi.zheng@linux.dev> (VMEMMAP OPTIMIZATION)
  L:	linux-mm@kvack.org
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
  F:	Documentation/mm/memory-model.rst
 +F:	Documentation/mm/vmemmap_dedup.rst
  F:	arch/*/include/asm/sparsemem.h
  F:	include/asm-generic/memory_model.h
 +F:	include/linux/vmemmap-optimization.h
  F:	mm/sparse-vmemmap.c
  F:	mm/sparse.c
  F:	mm/sparse.h
 +F:	mm/vmemmap-optimization.c
  K:	(?i:vmemmap)
 =20
  MEMORY MANAGEMENT - MGLRU (MULTI-GEN LRU)
@@@ -17936,6 -17612,8 +17936,6 @@@ R:	Barry Song <baohua@kernel.org
  R:	Qi Zheng <qi.zheng@linux.dev>
  R:	Shakeel Butt <shakeel.butt@linux.dev>
  R:	Axel Rasmussen <axelrasmussen@google.com>
 -R:	Yuanchu Xie <yuanchu@google.com>
 -R:	Wei Xu <weixugc@google.com>
  R:	Baoquan He <baoquan.he@linux.dev>
  R:	Baolin Wang <baolin.wang@linux.alibaba.com>
  L:	linux-mm@kvack.org
@@@ -17946,15 -17624,15 +17946,15 @@@ F:	Documentation/admin-guide/mm/multi=
ge
  F:	Documentation/mm/multigen_lru.rst
  F:	include/linux/mm_inline.h
  F:	include/linux/mmzone.h
 +F:	mm/trace_vmscan.h
  F:	mm/vmscan.c
 +F:	mm/vmscan.h
  F:	mm/workingset.c
 =20
  MEMORY MANAGEMENT - MIGRATION
  M:	David Hildenbrand <david@kernel.org>
  R:	Zi Yan <ziy@nvidia.com>
  R:	Matthew Brost <matthew.brost@intel.com>
 -R:	Joshua Hahn <joshua.hahnjy@gmail.com>
 -R:	Byungchul Park <byungchul@sk.com>
  R:	Gregory Price <gourry@gourry.net>
  R:	Ying Huang <ying.huang@linux.alibaba.com>
  R:	Alistair Popple <apopple@nvidia.com>
@@@ -18054,7 -17732,6 +18054,7 @@@ M:	Michal Hocko <mhocko@suse.com
  R:	David Rientjes <rientjes@google.com>
  R:	Shakeel Butt <shakeel.butt@linux.dev>
  L:	linux-mm@kvack.org
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git oom/for=
-next
  S:	Maintained
  F:	include/linux/oom.h
  F:	include/trace/events/oom.h
@@@ -18068,7 -17745,6 +18068,7 @@@ R:	Suren Baghdasaryan <surenb@google.co
  R:	Michal Hocko <mhocko@suse.com>
  R:	Brendan Jackman <brendan.jackman@linux.dev>
  R:	Zi Yan <ziy@nvidia.com>
 +R:	Harry Yoo <harry@kernel.org>
  L:	linux-mm@kvack.org
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc.git pa=
ge_alloc/for-next
@@@ -18108,9 -17784,8 +18108,9 @@@ R:	Qi Zheng <qi.zheng@linux.dev
  R:	Shakeel Butt <shakeel.butt@linux.dev>
  L:	linux-mm@kvack.org
  S:	Maintained
 -F:	include/trace/events/vmscan.h
 +F:	mm/trace_vmscan.h
  F:	mm/vmscan.c
 +F:	mm/vmscan.h
  F:	mm/workingset.c
 =20
  MEMORY MANAGEMENT - RMAP (REVERSE MAPPING)
@@@ -18120,6 -17795,7 +18120,6 @@@ R:	Rik van Riel <riel@surriel.com
  R:	Liam R. Howlett <liam@infradead.org>
  R:	Vlastimil Babka <vbabka@kernel.org>
  R:	Harry Yoo <harry@kernel.org>
 -R:	Jann Horn <jannh@google.com>
  R:	Lance Yang <lance.yang@linux.dev>
  L:	linux-mm@kvack.org
  S:	Maintained
@@@ -18135,7 -17811,6 +18135,7 @@@ M:	Andrew Morton <akpm@linux-foundation
  M:	Mike Rapoport <rppt@kernel.org>
  L:	linux-mm@kvack.org
  S:	Maintained
 +T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
  F:	include/linux/secretmem.h
  F:	mm/secretmem.c
 =20
@@@ -18162,6 -17837,9 +18162,6 @@@ MEMORY MANAGEMENT - SLAB ALLOCATO
  M:	Vlastimil Babka <vbabka@kernel.org>
  M:	Harry Yoo <harry@kernel.org>
  R:	Hao Li <hao.li@linux.dev>
 -R:	Christoph Lameter <cl@gentwo.org>
 -R:	David Rientjes <rientjes@google.com>
 -R:	Roman Gushchin <roman.gushchin@linux.dev>
  L:	linux-mm@kvack.org
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for=
-next
@@@ -18188,6 -17866,7 +18188,6 @@@ MEMORY MANAGEMENT - SWA
  M:	Andrew Morton <akpm@linux-foundation.org>
  M:	Chris Li <chrisl@kernel.org>
  M:	Kairui Song <kasong@tencent.com>
 -R:	Kemeng Shi <shikemeng@huaweicloud.com>
  R:	Nhat Pham <nphamcs@gmail.com>
  R:	Baoquan He <baoquan.he@linux.dev>
  R:	Barry Song <baohua@kernel.org>
@@@ -18210,7 -17889,9 +18210,7 @@@ MEMORY MANAGEMENT - THP (TRANSPARENT HU
  M:	David Hildenbrand <david@kernel.org>
  M:	Zi Yan <ziy@nvidia.com>
  R:	Baolin Wang <baolin.wang@linux.alibaba.com>
 -R:	Liam R. Howlett <liam@infradead.org>
  R:	Nico Pache <nico.pache@linux.dev>
 -R:	Ryan Roberts <ryan.roberts@arm.com>
  R:	Dev Jain <dev.jain@arm.com>
  R:	Barry Song <baohua@kernel.org>
  R:	Lance Yang <lance.yang@linux.dev>
@@@ -18240,7 -17921,6 +18240,7 @@@ M:	Mike Rapoport <rppt@kernel.org
  R:	Peter Xu <peterx@redhat.com>
  L:	linux-mm@kvack.org
  S:	Maintained
 +T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
  F:	Documentation/admin-guide/mm/userfaultfd.rst
  F:	include/asm-generic/pgtable_uffd.h
  F:	include/linux/userfaultfd_k.h
@@@ -18267,8 -17947,10 +18267,8 @@@ M:	Lorenzo Stoakes <ljs@kernel.org
  M:	Liam R. Howlett <liam@infradead.org>
  M:	Suren Baghdasaryan <surenb@google.com>
  R:	Vlastimil Babka <vbabka@kernel.org>
 -R:	Shakeel Butt <shakeel.butt@linux.dev>
  R:	Pedro Falcato <pfalcato@suse.de>
  R:	David Hildenbrand <david@kernel.org>
 -R:	Jann Horn <jannh@google.com>
  L:	linux-mm@kvack.org
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/vma.git for-next
@@@ -18574,16 -18256,6 +18574,16 @@@ L:	netdev@vger.kernel.or
  S:	Maintained
  F:	drivers/net/phy/microchip_t1.c
 =20
 +MICROCHIP LAN9645X ETHERNET SWITCH DRIVER
 +M:	Jens Emil Schulz =C3=98stergaard <jensemil.schulzostergaard@microchip.=
com>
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
@@@ -18611,14 -18283,6 +18611,14 @@@ L:	netdev@vger.kernel.or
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
@@@ -18651,7 -18315,7 +18651,7 @@@ F:	Documentation/devicetree/bindings/ii
  F:	drivers/iio/adc/mcp3911.c
 =20
  MICROCHIP MCP47A1 DAC DRIVER
 -M:	Joshua Crofts <joshua.crofts1@gmail.com>
 +M:	Joshua Crofts <crofts@kernel.org>
  S:	Maintained
  F:	Documentation/devicetree/bindings/iio/dac/microchip,mcp47a1.yaml
  F:	drivers/iio/dac/mcp47a1.c
@@@ -18785,9 -18449,10 +18785,9 @@@ F:	drivers/misc/atmel-ssc.
  F:	include/linux/atmel-ssc.h
 =20
  Microchip Timer Counter Block (TCB) Capture Driver
 -M:	Kamel Bouhara <kamel.bouhara@bootlin.com>
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  L:	linux-iio@vger.kernel.org
 -S:	Maintained
 +S:	Orphan
  F:	drivers/counter/microchip-tcb-capture.c
  F:	include/uapi/linux/counter/microchip-tcb-capture.h
 =20
@@@ -19199,7 -18864,6 +19199,7 @@@ M:	Dan Callaghan <dan.callaghan@morsemi
  R:	Arien Judge <arien.judge@morsemicro.com>
  L:	linux-wireless@vger.kernel.org
  S:	Supported
 +T:	git https://github.com/MorseMicro/linux-wireless.git
  F:	drivers/net/wireless/morsemicro/
 =20
  MOST(R) TECHNOLOGY DRIVER
@@@ -19230,7 -18894,6 +19230,7 @@@ M:	David Yang <mmyangfl@gmail.com
  L:	netdev@vger.kernel.org
  S:	Maintained
  F:	Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml
 +F:	Documentation/networking/devlink/yt921x.rst
  F:	drivers/net/dsa/motorcomm/
  F:	net/dsa/tag_yt921x.c
 =20
@@@ -19344,8 -19007,9 +19344,8 @@@ T:	git git://linuxtv.org/media.gi
  F:	drivers/media/radio/radio-mr800.c
 =20
  MRF24J40 IEEE 802.15.4 RADIO DRIVER
 -M:	Stefan Schmidt <stefan@datenfreihafen.org>
  L:	linux-wpan@vger.kernel.org
 -S:	Odd Fixes
 +S:	Orphaned
  F:	Documentation/devicetree/bindings/net/ieee802154/mrf24j40.txt
  F:	drivers/net/ieee802154/mrf24j40.c
 =20
@@@ -19368,13 -19032,6 +19368,13 @@@ L:	platform-driver-x86@vger.kernel.or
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
@@@ -19402,13 -19059,6 +19402,13 @@@ W:	https://linuxtv.or
  Q:	http://patchwork.linuxtv.org/project/linux-media/list/
  F:	drivers/media/usb/msi2500/
 =20
 +MSTAR MST3367 HDMI RECEIVER DRIVER
 +M:	Matthew Laux <matthew.laux@gmail.com>
 +L:	linux-media@vger.kernel.org
 +S:	Maintained
 +F:	drivers/media/i2c/mst3367.c
 +F:	include/media/i2c/mst3367.h
 +
  MSTAR INTERRUPT CONTROLLER DRIVER
  M:	Mark-PK Tsai <mark-pk.tsai@mediatek.com>
  M:	Daniel Palmer <daniel@thingy.jp>
@@@ -19491,7 -19141,6 +19491,7 @@@ L:	linux-mmc@vger.kernel.or
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/mmc.git
  F:	Documentation/devicetree/bindings/mmc/
 +F:	Documentation/driver-api/mmc/
  F:	drivers/mmc/
  F:	include/linux/mmc/
  F:	include/uapi/linux/mmc/
@@@ -19512,14 -19161,6 +19512,14 @@@ S:	Maintaine
  F:	Documentation/hwmon/d1u74t.rst
  F:	drivers/hwmon/pmbus/d1u74t.c
 =20
 +MURATA IRS-D200 PIR SENSOR DRIVER
 +M:	Waqar Hameed <waqar.hameed@axis.com>
 +L:	linux-iio@vger.kernel.org
 +L:	kernel@axis.com
 +S:	Supported
 +F:	Documentation/devicetree/bindings/iio/proximity/murata,irsd200.yaml
 +F:	drivers/iio/proximity/irsd200.c
 +
  MUSB MULTIPOINT HIGH SPEED DUAL-ROLE CONTROLLER
  M:	Bin Liu <b-liu@ti.com>
  L:	linux-usb@vger.kernel.org
@@@ -19564,36 -19205,6 +19564,36 @@@ S:	Orpha
  W:	https://www.cspi.com/ethernet-products/support/downloads/
  F:	drivers/net/ethernet/myricom/myri10ge/
 =20
 +NAMESPACES AND CONTAINERS:
 +M:	Christian Brauner <brauner@kernel.org>
 +R:	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
 +R:	Alexander Mikhalitsyn <alexander@mihalicyn.com>
 +L:	linux-kernel@vger.kernel.org
 +L:	linux-fsdevel@vger.kernel.org
 +S:	Maintained
 +F:	fs/*namespace.c
 +F:	fs/nsfs.c
 +F:	fs/proc/namespaces.c
 +F:	include/linux/*_namespace.h
 +F:	include/linux/ns/
 +F:	include/linux/ns_common.h
 +F:	include/linux/nsfs.h
 +F:	include/linux/nsproxy.h
 +F:	include/linux/nstree.h
 +F:	include/linux/proc_ns.h
 +F:	include/uapi/linux/nsfs.h
 +F:	ipc/namespace.c
 +F:	kernel/*_namespace.c
 +F:	kernel/nscommon.c
 +F:	kernel/nsproxy.c
 +F:	kernel/nstree.c
 +F:	kernel/ucount.c
 +F:	kernel/utsname.c
 +F:	rust/kernel/pid_namespace.rs
 +F:	tools/testing/selftests/filesystems/nsfs/
 +F:	tools/testing/selftests/namespaces/
 +F:	tools/testing/selftests/pid_namespace/
 +
  NAND FLASH SUBSYSTEM
  M:	Miquel Raynal <miquel.raynal@bootlin.com>
  R:	Richard Weinberger <richard@nod.at>
@@@ -19606,6 -19217,15 +19606,6 @@@ T:	git git://git.kernel.org/pub/scm/lin
  F:	drivers/mtd/nand/
  F:	include/linux/mtd/*nand*.h
 =20
 -NAMESPACES:
 -M:	Christian Brauner <christian@brauner.io>
 -R:	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
 -L:	linux-kernel@vger.kernel.org
 -S:	Maintained
 -F:	rust/kernel/pid_namespace.rs
 -F:	kernel/pid_namespace.c
 -F:	tools/testing/selftests/pid_namespace/
 -
  NATIONAL INSTRUMENTS SERIAL DRIVER
  M:	Chaitanya Vadrevu <chaitanya.vadrevu@emerson.com>
  L:	linux-serial@vger.kernel.org
@@@ -19731,7 -19351,7 +19731,7 @@@ S:	Odd Fixe
  F:	drivers/net/ethernet/netronome/
 =20
  NETWORK BLOCK DEVICE (NBD)
 -M:	Josef Bacik <josef@toxicpanda.com>
 +M:	Josef Bacik <josef@bacik.io>
  L:	linux-block@vger.kernel.org
  L:	nbd@other.debian.org
  S:	Maintained
@@@ -19790,7 -19410,7 +19790,7 @@@ X:	drivers/net/wireless
  NETWORKING DRIVERS (WIRELESS)
  M:	Johannes Berg <johannes@sipsolutions.net>
  L:	linux-wireless@vger.kernel.org
 -S:	Maintained
 +S:	Odd Fixes
  W:	https://wireless.docs.kernel.org/en/latest/
  Q:	https://patchwork.kernel.org/project/linux-wireless/list/
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless.git
@@@ -19904,7 -19524,6 +19904,7 @@@ F:	include/linux/sctp.
  F:	include/linux/seq_file_net.h
  F:	include/linux/skbuff*
  F:	include/net/
 +F:	include/uapi/linux/dcbnl.h
  F:	include/uapi/linux/ethtool.h
  F:	include/uapi/linux/genetlink.h
  F:	include/uapi/linux/hsr_netlink.h
@@@ -20211,7 -19830,6 +20211,7 @@@ F:	tools/testing/selftests/nci
  NFS, SUNRPC, AND LOCKD CLIENTS
  M:	Trond Myklebust <trondmy@kernel.org>
  M:	Anna Schumaker <anna@kernel.org>
 +R:	Benjamin Coddington <bcodding@hammerspace.com>
  L:	linux-nfs@vger.kernel.org
  S:	Maintained
  W:	http://client.linux-nfs.org
@@@ -20227,14 -19845,6 +20227,14 @@@ F:	include/uapi/linux/nfs
  F:	include/uapi/linux/sunrpc/
  F:	net/sunrpc/
 =20
 +NICERA D3-323-AA PIR SENSOR DRIVER
 +M:	Waqar Hameed <waqar.hameed@axis.com>
 +L:	linux-iio@vger.kernel.org
 +L:	kernel@axis.com
 +S:	Supported
 +F:	Documentation/devicetree/bindings/iio/proximity/nicera,d3323aa.yaml
 +F:	drivers/iio/proximity/d3323aa.c
 +
  NILFS2 FILESYSTEM
  M:	Ryusuke Konishi <konishi.ryusuke@gmail.com>
  M:	Viacheslav Dubeyko <slava@dubeyko.com>
@@@ -20278,12 -19888,11 +20278,12 @@@ T:	git git://git.kernel.org/pub/scm/l=
in
  F:	arch/nios2/
 =20
  NITRO ENCLAVES (NE)
 -M:	Alexandru Ciobotaru <alcioa@amazon.com>
 +M:	Alexander Graf <graf@amazon.com>
  R:	The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>
  L:	linux-kernel@vger.kernel.org
  S:	Supported
  W:	https://aws.amazon.com/ec2/nitro/nitro-enclaves/
 +F:	Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
  F:	Documentation/virt/ne_overview.rst
  F:	drivers/virt/nitro_enclaves/
  F:	include/linux/nitro_enclaves.h
@@@ -20392,8 -20001,6 +20392,8 @@@ F:	drivers/ntb/hw/intel
  NTFS FILESYSTEM
  M:	Namjae Jeon <linkinjeon@kernel.org>
  M:	Hyunchul Lee <hyc.lee@gmail.com>
 +R:	Baolin Liu <liubaolin12138@163.com>
 +R:	Baolin Liu <liubaolin@kylinos.cn>
  L:	ntfs@lists.linux.dev
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git
@@@ -20429,14 -20036,13 +20429,21 @@@ F:	drivers/nubus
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
+ NUVOTON MA35D1 SPI CONTROLLER DRIVER
+ M:	Miquel Raynal <miquel.raynal@bootlin.com>
+ L:	linux-spi@vger.kernel.org
+ S:	Maintained
+ F:	Documentation/devicetree/bindings/spi/nuvoton,ma35d1-qspi.yaml
+ F:	drivers/spi/spi-ma35d1-qspi.c
+=20
  NUVOTON NCT6694 MFD DRIVER
  M:	Ming Yu <tmyu0@nuvoton.com>
  S:	Supported
@@@ -20641,15 -20247,6 +20648,15 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/media/nxp,imx8-jpeg.yaml
  F:	drivers/media/platform/nxp/imx-jpeg
 =20
 +NXP i.MX 94 DCIF DRIVER
 +M:	Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
 +L:	dri-devel@lists.freedesktop.org
 +L:	imx@lists.linux.dev
 +S:	Maintained
 +T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
 +F:	Documentation/devicetree/bindings/display/imx/nxp,imx94-dcif.yaml
 +F:	drivers/gpu/drm/imx/dcif/
 +
  NXP i.MX 95 CSI PIXEL FORMATTER V4L2 DRIVER
  M:	Guoniu Zhou <guoniu.zhou@nxp.com>
  L:	imx@lists.linux.dev
@@@ -20669,14 -20266,6 +20676,14 @@@ F:	Documentation/devicetree/bindings/cl
  F:	drivers/clk/imx/
  F:	include/dt-bindings/clock/*imx*
 =20
 +NXP LAYERSCAPE RCW PAD-MUX DRIVER
 +M:	Vincent Jardin <vjardin@free.fr>
 +L:	linux-gpio@vger.kernel.org
 +L:	imx@lists.linux.dev
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/pinctrl/fsl,lx2160a-rcw-pinmux.yaml
 +F:	drivers/pinctrl/freescale/pinctrl-layerscape-rcw.c
 +
  NXP NETC ETHERNET SWITCH DRIVER
  M:	Wei Fang <wei.fang@nxp.com>
  R:	Clark Wang <xiaoning.wang@nxp.com>
@@@ -20766,13 -20355,6 +20773,13 @@@ F:	drivers/gpu/drm/bridge/tda998x_drv.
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
@@@ -20829,7 -20411,6 +20836,7 @@@ S:	Supporte
  F:	include/linux/objpool.h
  F:	lib/objpool.c
  F:	lib/test_objpool.c
 +F:	lib/tests/objpool_kunit.c
 =20
  OBJTOOL
  M:	Josh Poimboeuf <jpoimboe@kernel.org>
@@@ -20876,6 -20457,7 +20883,6 @@@ M:	Jarkko Nikula <jarkko.nikula@bitmer.
  L:	linux-sound@vger.kernel.org
  L:	linux-omap@vger.kernel.org
  S:	Maintained
 -F:	sound/soc/ti/n810.c
  F:	sound/soc/ti/omap*
  F:	sound/soc/ti/rx51.c
  F:	sound/soc/ti/sdma-pcm.*
@@@ -20915,6 -20497,7 +20922,6 @@@ M:	Roger Quadros <rogerq@kernel.org
  M:	Tony Lindgren <tony@atomide.com>
  L:	linux-omap@vger.kernel.org
  S:	Maintained
 -F:	arch/arm/mach-omap2/*gpmc*
  F:	drivers/memory/omap-gpmc.c
 =20
  OMAP GPIO DRIVER
@@@ -21048,6 -20631,13 +21055,6 @@@ F:	drivers/regulator/twl6030-regulator.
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
@@@ -21408,7 -20998,6 +21415,7 @@@ F:	include/linux/oa_tc6.
  OPEN FIRMWARE AND FLATTENED DEVICE TREE
  M:	Rob Herring <robh@kernel.org>
  M:	Saravana Kannan <saravanak@kernel.org>
 +R:	Marek Szyprowski <m.szyprowski@samsung.com>
  L:	devicetree@vger.kernel.org
  S:	Maintained
  Q:	http://patchwork.kernel.org/project/devicetree/list/
@@@ -21445,14 -21034,6 +21452,14 @@@ F:	include/dt-bindings
  F:	scripts/dtc/dt-check-style
  F:	scripts/dtc/dt-style-selftest/
 =20
 +OPEN SENSOR FUSION
 +M:	Jinseob Kim <kimjinseob88@gmail.com>
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/iio/opensensorfusion,osf.yaml
 +F:	Documentation/iio/open-sensor-fusion.rst
 +F:	drivers/iio/sensorhubs/osf/
 +K:	opensensorfusion
 +
  OPENCOMPUTE PTP CLOCK DRIVER
  M:	Vadim Fedorenko <vadim.fedorenko@linux.dev>
  L:	netdev@vger.kernel.org
@@@ -21558,7 -21139,7 +21565,7 @@@ S:	Maintaine
  W:	https://linuxtv.org
  Q:	http://patchwork.linuxtv.org/project/linux-media/list/
  T:	git git://linuxtv.org/mhadli/v4l-dvb-davinci_devices.git
 -F:	Documentation/devicetree/bindings/media/i2c/ovti,ov2659.txt
 +F:	Documentation/devicetree/bindings/media/i2c/ovti,ov2659.yaml
  F:	drivers/media/i2c/ov2659.c
  F:	include/media/i2c/ov2659.h
 =20
@@@ -21635,7 -21216,7 +21642,7 @@@ F:	include/trace/events/page_pool.
  F:	net/core/page_pool.c
 =20
  PAGE TABLE CHECK
 -M:	Pasha Tatashin <pasha.tatashin@soleen.com>
 +M:	Pasha Tatashin <tatashin@kernel.org>
  M:	Andrew Morton <akpm@linux-foundation.org>
  L:	linux-mm@kvack.org
  S:	Maintained
@@@ -21739,7 -21320,7 +21746,7 @@@ F:	drivers/hwmon/pc87360.
  PC8736x GPIO DRIVER
  M:	Jim Cromie <jim.cromie@gmail.com>
  S:	Maintained
 -F:	drivers/char/pc8736x_gpio.c
 +F:	drivers/gpio/gpio-pc8736x.c
 =20
  PC87427 HARDWARE MONITORING DRIVER
  M:	Jean Delvare <jdelvare@suse.com>
@@@ -22022,22 -21603,6 +22029,22 @@@ L:	linux-pci@vger.kernel.or
  S:	Supported
  F:	Documentation/PCI/pci-error-recovery.rst
 =20
 +PCI LIVE UPDATE
 +M:	David Matlack <dmatlack@google.com>
 +R:	Pasha Tatashin <tatashin@kernel.org>
 +R:	Mike Rapoport <rppt@kernel.org>
 +R:	Pratyush Yadav <pratyush@kernel.org>
 +L:	liveupdate@lists.linux.dev
 +L:	linux-pci@vger.kernel.org
 +S:	Maintained
 +C:	irc://irc.oftc.net/liveupdate
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 +F:	Documentation/PCI/liveupdate.rst
 +F:	drivers/pci/liveupdate.c
 +F:	drivers/pci/liveupdate.h
 +F:	include/linux/kho/abi/pci.h
 +F:	include/linux/pci_liveupdate.h
 +
  PCI MSI DRIVER FOR ALTERA MSI IP
  L:	linux-pci@vger.kernel.org
  S:	Orphan
@@@ -22102,7 -21667,6 +22109,7 @@@ Q:	https://patchwork.kernel.org/project
  B:	https://bugzilla.kernel.org
  C:	irc://irc.oftc.net/linux-pci
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git
 +F:	Documentation/ABI/testing/sysfs-bus-pci-devices-aer
  F:	Documentation/ABI/testing/sysfs-devices-pci-host-bridge
  F:	Documentation/PCI/
  F:	Documentation/devicetree/bindings/pci/
@@@ -22128,7 -21692,6 +22135,7 @@@ F:	rust/helpers/pci.
  F:	rust/kernel/pci.rs
  F:	rust/kernel/pci/
  F:	samples/rust/rust_driver_pci.rs
 +F:	samples/rust/rust_driver_sriov/
 =20
  PCIE BANDWIDTH CONTROLLER
  M:	Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
@@@ -22193,7 -21756,7 +22200,7 @@@ PCIE DRIVER FOR HISILICON ST
  M:	Shawn Guo <shawnguo@kernel.org>
  L:	linux-pci@vger.kernel.org
  S:	Maintained
 -F:	Documentation/devicetree/bindings/pci/hisilicon-histb-pcie.txt
 +F:	Documentation/devicetree/bindings/pci/hisilicon,hi3798cv200-pcie.yaml
  F:	drivers/pci/controller/dwc/pcie-histb.c
 =20
  PCIE DRIVER FOR INTEL KEEM BAY
@@@ -22314,18 -21877,6 +22321,18 @@@ PDS DSC VIRTIO DATA PATH ACCELERATO
  R:	Brett Creeley <brett.creeley@amd.com>
  F:	drivers/vdpa/pds/
 =20
 +PEAK-SYSTEM CAN DRIVERS
 +M:	St=C3=A9phane Grosjean <s.grosjean@peak-system.fr>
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
@@@ -22350,10 -21901,11 +22357,10 @@@ L:	netdev@vger.kernel.or
  S:	Maintained
  F:	Documentation/networking/device_drivers/ethernet/pensando/ionic.rst
  F:	drivers/net/ethernet/pensando/
 +F:	include/linux/ionic/
 =20
  PER-CPU MEMORY ALLOCATOR
  M:	Dennis Zhou <dennis@kernel.org>
 -M:	Tejun Heo <tj@kernel.org>
 -M:	Christoph Lameter <cl@gentwo.org>
  L:	linux-mm@kvack.org
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/dennis/percpu.git
@@@ -22499,16 -22051,12 +22506,16 @@@ PIN CONTROLLER - AIROH
  M:	Lorenzo Bianconi <lorenzo@kernel.org>
  L:	linux-mediatek@lists.infradead.org (moderated for non-subscribers)
  S:	Maintained
 +F:	Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml
 +F:	Documentation/devicetree/bindings/pinctrl/airoha,an7589-pinctrl.yaml
  F:	Documentation/devicetree/bindings/pinctrl/airoha,en7581-pinctrl.yaml
  F:	drivers/pinctrl/airoha/pinctrl-airoha.c
 +F:	drivers/pinctrl/airoha/pinctrl-an7589.c
 =20
  PIN CONTROLLER - AMD
  M:	Basavaraj Natikar <Basavaraj.Natikar@amd.com>
  M:	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
 +R:	Mario Limonciello (AMD) <superm1@kernel.org>
  S:	Maintained
  F:	drivers/pinctrl/pinctrl-amd.c
 =20
@@@ -22527,6 -22075,7 +22534,6 @@@ F:	drivers/pinctrl/freescale
  F:	drivers/pinctrl/nxp/
 =20
  PIN CONTROLLER - INTEL
 -M:	Mika Westerberg <mika.westerberg@linux.intel.com>
  M:	Andy Shevchenko <andy@kernel.org>
  S:	Supported
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/intel.git
@@@ -22619,7 -22168,6 +22626,7 @@@ F:	drivers/pinctrl/samsung
  PIN CONTROLLER - SINGLE
  M:	Tony Lindgren <tony@atomide.com>
  M:	Haojian Zhuang <haojian.zhuang@linaro.org>
 +M:	Alexander Sverdlin <asv@kernel.org>
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  L:	linux-omap@vger.kernel.org
  S:	Maintained
@@@ -22776,7 -22324,7 +22783,7 @@@ M:	Lorenzo Pieralisi <lpieralisi@kernel
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  S:	Maintained
  F:	Documentation/devicetree/bindings/arm/psci.yaml
 -F:	drivers/firmware/psci/
 +F:	drivers/firmware/arm/psci/
  F:	include/linux/psci.h
  F:	include/uapi/linux/psci.h
 =20
@@@ -23027,8 -22575,9 +23034,8 @@@ T:	git git://linuxtv.org/media.gi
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
@@@ -23218,7 -22767,7 +23225,7 @@@ F:	drivers/scsi/qla1280.[ch
 =20
  QLOGIC QLA2XXX FC-SCSI DRIVER
  M:	Nilesh Javali <njavali@marvell.com>
 -M:	GR-QLogic-Storage-Upstream@marvell.com
 +M:	GR-FC-Storage-Upstream@marvell.com
  L:	linux-scsi@vger.kernel.org
  S:	Supported
  F:	drivers/scsi/qla2xxx/
@@@ -23324,7 -22873,6 +23331,7 @@@ N:	ath12
 =20
  QUALCOMM ATHEROS ATH10K WIRELESS DRIVER
  M:	Jeff Johnson <jjohnson@kernel.org>
 +M:	Loic Poulain <loic.poulain@oss.qualcomm.com>
  L:	linux-wireless@vger.kernel.org
  L:	ath10k@lists.infradead.org
  S:	Supported
@@@ -23674,6 -23222,7 +23681,6 @@@ F:	include/linux/if_rmnet.
 =20
  QUALCOMM SPMI CONTROLLER (PMIC ARBITER) DRIVER
  M:	Abel Vesa <abelvesa@kernel.org>
 -M:	David Collins <david.collins@oss.qualcomm.com>
  L:	linux-arm-msm@vger.kernel.org
  S:	Maintained
  F:	Documentation/devicetree/bindings/spmi/qcom,*spmi-pmic-arb*.yaml
@@@ -23729,14 -23278,12 +23736,14 @@@ S:	Supporte
  W:	https://wireless.docs.kernel.org/en/latest/en/users/drivers/wcn36xx.ht=
ml
  F:	drivers/net/wireless/ath/wcn36xx/
 =20
 -QUANTENNA QTNFMAC WIRELESS DRIVER
 -M:	Igor Mitsyanko <imitsyanko@quantenna.com>
 -R:	Sergey Matyukevich <geomatsi@gmail.com>
 -L:	linux-wireless@vger.kernel.org
 +QUIC PROTOCOL
 +M:	Xin Long <lucien.xin@gmail.com>
 +L:	quic@lists.linux.dev
  S:	Maintained
 -F:	drivers/net/wireless/quantenna/
 +W:	https://github.com/lxin/quic
 +F:	include/linux/quic.h
 +F:	include/uapi/linux/quic.h
 +F:	net/quic/
 =20
  RADEON and AMDGPU DRM DRIVERS
  M:	Alex Deucher <alexander.deucher@amd.com>
@@@ -23890,13 -23437,6 +23897,13 @@@ F:	drivers/clk/clk-rp1.
  F:	drivers/misc/rp1/
  F:	drivers/pinctrl/pinctrl-rp1.c
 =20
 +RAZER PWM PC FAN CONTROLLER DRIVER
 +M:	Victor Chernyakin <chernyakin.victor.j@outlook.com>
 +L:	linux-hwmon@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/hwmon/razer_pwm_pc_fan_controller.rst
 +F:	drivers/hwmon/razer_pwm_pc_fan_controller.c
 +
  RC-CORE / LIRC FRAMEWORK
  M:	Sean Young <sean@mess.org>
  L:	linux-media@vger.kernel.org
@@@ -24001,7 -23541,7 +24008,7 @@@ READ-COPY UPDATE (RCU
  M:	"Paul E. McKenney" <paulmck@kernel.org>
  M:	Frederic Weisbecker <frederic@kernel.org> (kernel/rcu/tree_nocb.h)
  M:	Neeraj Upadhyay <neeraj.upadhyay@kernel.org> (kernel/rcu/tasks.h)
 -M:	Joel Fernandes <joelagnelf@nvidia.com>
 +M:	Joel Fernandes <jfern@kernel.org>
  M:	Josh Triplett <josh@joshtriplett.org>
  M:	Boqun Feng <boqun@kernel.org>
  M:	Uladzislau Rezki <urezki@gmail.com>
@@@ -24009,7 -23549,6 +24016,7 @@@ R:	Steven Rostedt <rostedt@goodmis.org
  R:	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
  R:	Lai Jiangshan <jiangshanlai@gmail.com>
  R:	Zqiang <qiang.zhang@linux.dev>
 +R:	Puranjay Mohan <puranjay@kernel.org>
  L:	rcu@vger.kernel.org
  S:	Supported
  W:	http://www.rdrop.com/users/paulmck/RCU/
@@@ -24076,13 -23615,6 +24083,13 @@@ S:	Maintaine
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
@@@ -24108,13 -23640,6 +24115,13 @@@ M:	Hao-Wen Ting <haowen.ting@realtek.co
  S:	Maintained
  F:	drivers/clocksource/timer-realtek.c
 =20
 +REALTEK WIRELESS DRIVER (generic)
 +M:	Ping-Ke Shih <pkshih@realtek.com>
 +L:	linux-wireless@vger.kernel.org
 +S:	Maintained
 +T:	git https://github.com/pkshih/rtw.git
 +F:	drivers/net/wireless/realtek/
 +
  REALTEK WIRELESS DRIVER (rtlwifi family)
  M:	Ping-Ke Shih <pkshih@realtek.com>
  L:	linux-wireless@vger.kernel.org
@@@ -24136,12 -23661,11 +24143,12 @@@ S:	Maintaine
  T:	git https://github.com/pkshih/rtw.git
  F:	drivers/net/wireless/realtek/rtw89/
 =20
 -REDMIBOOK WMI DRIVERS
 -M:	Gladyshev Ilya <foxido@foxido.dev>
 +BITLAND LAPTOP DRIVER
 +M:	Mingyou Chen <qby140326@gmail.com>
 +M:	Ilya Gladyshev <ilya.gladyshev@linux.dev>
  L:	platform-driver-x86@vger.kernel.org
  S:	Maintained
 -F:	drivers/platform/x86/redmi-wmi.c
 +F:	drivers/platform/x86/bitland-mifs-wmi.c
 =20
  REDPINE WIRELESS DRIVER
  L:	linux-wireless@vger.kernel.org
@@@ -24272,13 -23796,6 +24279,13 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/mtd/renesas-nandc.yaml
  F:	drivers/mtd/nand/raw/renesas-nand-controller.c
 =20
 +RENESAS R-CAR GEN4 GPTP DRIVER
 +M:	Niklas S=C3=B6derlund <niklas.soderlund@ragnatech.se>
 +L:	linux-renesas-soc@vger.kernel.org
 +S:	Supported
 +F:	Documentation/devicetree/bindings/ptp/renesas,rcar-gen4-gptp.yaml
 +F:	drivers/ptp/ptp_rcar_gen4.c
 +
  RENESAS R-CAR GYROADC DRIVER
  M:	Marek Vasut <marek.vasut+renesas@mailbox.org>
  L:	linux-iio@vger.kernel.org
@@@ -24552,14 -24069,6 +24559,14 @@@ F:	include/linux/rhashtable.
  F:	lib/rhashtable.c
  F:	lib/test_rhashtable.c
 =20
 +RICHTEK RTQ2886B HARDWARE MONITOR DRIVER
 +M:	ChiYuan Huang <cy_huang@richtek.com>
 +L:	linux-hwmon@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/hwmon/pmbus/richtek,rtq2886b.yaml
 +F:	Documentation/hwmon/rtq2886b.rst
 +F:	drivers/hwmon/pmbus/rtq2886b.c
 +
  RICOH R5C592 MEMORYSTICK DRIVER
  M:	Maxim Levitsky <maximlevitsky@gmail.com>
  S:	Maintained
@@@ -24594,6 -24103,14 +24601,6 @@@ F:	Documentation/devicetree/bindings/ri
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
@@@ -24661,32 -24178,13 +24668,32 @@@ F:	drivers/spi/spi-mpfs.
  F:	drivers/usb/musb/mpfs.c
  F:	include/soc/microchip/mpfs.h
 =20
 +RISC-V MIPS SoC SUPPORT
 +M:	Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
 +L:	linux-riscv@lists.infradead.org
 +S:	Supported
 +T:	git https://github.com/aleksapaunovic-htec/linux.git
 +F:	Documentation/devicetree/bindings/riscv/mips.yaml
 +F:	arch/riscv/boot/dts/mips/
 +
  RISC-V MISC SOC SUPPORT
  M:	Conor Dooley <conor@kernel.org>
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
@@@ -24763,20 -24261,29 +24770,20 @@@ L:	linux-riscv@lists.infradead.or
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
@@@ -25043,12 -24550,12 +25050,12 @@@ F:	drivers/media/dvb-frontends/rtl283=
2_
  RTL8180 WIRELESS DRIVER
  L:	linux-wireless@vger.kernel.org
  S:	Orphan
 +T:	git https://github.com/pkshih/rtw.git
  F:	drivers/net/wireless/realtek/rtl818x/rtl8180/
 =20
  RTL8187 WIRELESS DRIVER
 -M:	Hin-Tak Leung <hintak.leung@gmail.com>
  L:	linux-wireless@vger.kernel.org
 -S:	Maintained
 +S:	Orphan
  T:	git https://github.com/pkshih/rtw.git
  F:	drivers/net/wireless/realtek/rtl818x/rtl8187/
 =20
@@@ -25145,7 -24652,7 +25152,7 @@@ F:	rust/kernel/generated_arch_reachable
  F:	rust/kernel/generated_arch_warn_asm.rs.S
 =20
  RUST [INTEROP]
 -M:	Joel Fernandes <joelagnelf@nvidia.com>
 +M:	Joel Fernandes <jfern@kernel.org>
  M:	Alexandre Courbot <acourbot@nvidia.com>
  L:	rust-for-linux@vger.kernel.org
  S:	Maintained
@@@ -25158,7 -24665,6 +25165,7 @@@ M:	Alexandre Courbot <acourbot@nvidia.c
  R:	Yury Norov <yury.norov@gmail.com>
  L:	rust-for-linux@vger.kernel.org
  S:	Maintained
 +T:	git https://github.com/Rust-for-Linux/linux.git num-next
  F:	rust/kernel/num.rs
  F:	rust/kernel/num/
 =20
@@@ -25428,7 -24934,7 +25435,7 @@@ F:	drivers/clk/samsung/clk-exynos2200.
  F:	include/dt-bindings/clock/samsung,exynos2200-cmu.h
 =20
  SAMSUNG EXYNOS850 SoC SUPPORT
 -M:	Sam Protsenko <semen.protsenko@linaro.org>
 +M:	Sam Protsenko <joe.skb7@gmail.com>
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  L:	linux-samsung-soc@vger.kernel.org
  S:	Maintained
@@@ -25455,7 -24961,7 +25462,7 @@@ F:	include/linux/firmware/samsung/exyno
 =20
  SAMSUNG EXYNOS ACPM THERMAL DRIVER
  M:	Tudor Ambarus <tudor.ambarus@linaro.org>
 -L:	linux-kernel@vger.kernel.org
 +L:	linux-pm@vger.kernel.org
  L:	linux-samsung-soc@vger.kernel.org
  S:	Supported
  F:	Documentation/devicetree/bindings/thermal/google,gs101-tmu-top.yaml
@@@ -25810,8 -25316,8 +25817,8 @@@ F:	include/linux/scx200.
  SCx200 GPIO DRIVER
  M:	Jim Cromie <jim.cromie@gmail.com>
  S:	Maintained
 -F:	drivers/char/scx200_gpio.c
 -F:	include/linux/scx200_gpio.h
 +F:	drivers/gpio/gpio-scx200.c
 +F:	include/linux/scx200.h
 =20
  SCx200 HRT CLOCKSOURCE DRIVER
  M:	Jim Cromie <jim.cromie@gmail.com>
@@@ -25928,9 -25434,9 +25935,9 @@@ M:	Lorenzo Pieralisi <lpieralisi@kernel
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
@@@ -26008,12 -25514,6 +26015,12 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/iio/chemical/sensirion,scd4x.yaml
  F:	drivers/iio/chemical/scd4x.c
 =20
 +SENSIRION SDP31 DIFFERENTIAL PRESSURE SENSOR DRIVER
 +M:	Muhammad Abu Bakar <m.abubakar365@yahoo.com>
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/iio/pressure/sensirion,sdp31.yaml
 +F:	drivers/iio/pressure/sdp31.c
 +
  SENSIRION SDP500 DIFFERENTIAL PRESSURE SENSOR DRIVER
  M:	Petar Stoykov <petar.stoykov@prodrive-technologies.com>
  S:	Maintained
@@@ -26048,7 -25548,6 +26055,7 @@@ L:	linux-serial@vger.kernel.or
  S:	Maintained
  F:	Documentation/devicetree/bindings/serial/serial.yaml
  F:	drivers/tty/serdev/
 +F:	include/linux/device-id/serdev.h
  F:	include/linux/serdev.h
  F:	rust/helpers/serdev.c
  F:	rust/kernel/serdev.rs
@@@ -26078,11 -25577,6 +26085,11 @@@ S:	Maintaine
  F:	Documentation/networking/devlink/sfc.rst
  F:	drivers/net/ethernet/sfc/
 =20
 +SFC SIENA NETWORK DRIVER
 +L:	netdev@vger.kernel.org
 +S:	Orphan
 +F:	drivers/net/ethernet/sfc/siena/
 +
  SFCTEMP HWMON DRIVER
  M:	Emil Renner Berthing <kernel@esmil.dk>
  M:	Hal Feng <hal.feng@starfivetech.com>
@@@ -26230,13 -25724,6 +26237,13 @@@ F:	drivers/media/mmc/siano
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
@@@ -26273,23 -25760,6 +26280,23 @@@ N:	sifiv
  K:	fu[57]40
  K:	[^@]sifive
 =20
 +SIFLOWER SF19A2890 PINCTRL DRIVER
 +M:	Joseph Telaak <joseph@telaak.dev>
 +L:	linux-gpio@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/pinctrl/siflower,sf19a2890-pinctrl.y=
aml
 +F:	drivers/pinctrl/pinctrl-sf19a2890.c
 +
 +SIFLOWER SF19A2890 SOC SUPPORT
 +M:	Joseph Telaak <joseph@telaak.dev>
 +L:	linux-mips@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/mips/siflower.yaml
 +F:	arch/mips/boot/dts/siflower/
 +F:	arch/mips/configs/sf19a2890_defconfig
 +F:	arch/mips/include/asm/mach-siflower/
 +N:	sf19a2890
 +
  SILEAD TOUCHSCREEN DRIVER
  M:	Hans de Goede <hansg@kernel.org>
  L:	linux-input@vger.kernel.org
@@@ -26305,13 -25775,6 +26312,13 @@@ S:	Supporte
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
@@@ -26439,8 -25902,6 +26446,8 @@@ R:	Tom Talpey <tom@talpey.com
  L:	linux-cifs@vger.kernel.org
  L:	samba-technical@lists.samba.org (moderated for non-subscribers)
  S:	Maintained
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git k=
smbd-for-next
 +T:	git https://git.manguebit.org/linux.git cifs-next
  F:	fs/smb/client/smbdirect.*
  F:	fs/smb/smbdirect/
  F:	fs/smb/server/transport_rdma.*
@@@ -26572,7 -26033,7 +26579,7 @@@ M:	James Morse <james.morse@arm.com
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  S:	Maintained
  F:	Documentation/devicetree/bindings/arm/firmware/sdei.txt
 -F:	drivers/firmware/arm_sdei*
 +F:	drivers/firmware/arm/sdei*
  F:	include/linux/arm_sdei.h
  F:	include/uapi/linux/arm_sdei.h
 =20
@@@ -26594,7 -26055,7 +26601,7 @@@ SOFTWARE RAID (Multiple Disks) SUPPOR
  M:	Song Liu <song@kernel.org>
  M:	Yu Kuai <yukuai@fygo.io>
  R:	Li Nan <magiclinan@didiglobal.com>
 -R:	Xiao Ni <xiao@kernel.org>
 +R:	Ni Xiao <nixiao@fygo.io>
  L:	linux-raid@vger.kernel.org
  S:	Supported
  Q:	https://patchwork.kernel.org/project/linux-raid/list/
@@@ -26758,11 -26219,12 +26765,11 @@@ S:	Maintaine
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
@@@ -26774,13 -26236,6 +26781,13 @@@ T:	git git://git.kernel.org/pub/scm/lin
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
@@@ -26951,6 -26406,7 +26958,6 @@@ F:	include/dt-bindings/reset/spacemit,k
 =20
  SPANISH DOCUMENTATION
  M:	Carlos Bilbao <carlos.bilbao@kernel.org>
 -R:	Avadhut Naik <avadhut.naik@amd.com>
  S:	Maintained
  F:	Documentation/translations/sp_SP/
 =20
@@@ -27015,6 -26471,7 +27022,6 @@@ F:	drivers/clk/spear
  F:	drivers/pinctrl/spear/
 =20
  SPI NOR SUBSYSTEM
 -M:	Pratyush Yadav <pratyush@kernel.org>
  M:	Michael Walle <mwalle@kernel.org>
  R:	Takahiro Kuwano <takahiro.kuwano@infineon.com>
  L:	linux-mtd@lists.infradead.org
@@@ -27053,7 -26510,7 +27060,7 @@@ M:	Stephen Boyd <sboyd@kernel.org
  M:	Abel Vesa <abelvesa@kernel.org>
  L:	linux-kernel@vger.kernel.org
  S:	Maintained
 -T:	git git://git.kernel.org/pub/scm/linux/kernel/git/sboyd/spmi.git
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/spmi/linux.git
  F:	Documentation/devicetree/bindings/spmi/
  F:	drivers/spmi/
  F:	include/dt-bindings/spmi/spmi.h
@@@ -27391,7 -26848,7 +27398,7 @@@ F:	Documentation/devicetree/bindings/pe
  F:	drivers/perf/starfive_starlink_pmu.c
 =20
  STARFIVE TRNG DRIVER
 -M:	Jia Jie Ho <jiajie.ho@starfivetech.com>
 +M:	Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
  S:	Supported
  F:	Documentation/devicetree/bindings/rng/starfive*
  F:	drivers/char/hw_random/jh7110-trng.c
@@@ -27411,27 -26868,12 +27418,27 @@@ F:	Documentation/devicetree/bindings/=
ph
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
  F:	Documentation/devicetree/bindings/interrupt-controller/starfive,jhb100=
-intc.yaml
  F:	drivers/irqchip/irq-starfive-jhb100-intc.c
 =20
 +STARFIVE JHB100 PECI DRIVER
 +M:	Changhuang Liang <changhuang.liang@starfivetech.com>
 +M:	Mason Huo <mason.huo@starfivetech.com>
 +L:	openbmc@lists.ozlabs.org (moderated for non-subscribers)
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/peci/starfive,jhb100-peci.yaml
 +F:	drivers/peci/controller/peci-starfive.c
 +
  STARFIVE JHB100 PINCTRL DRIVERS
  M:	Changhuang Liang <changhuang.liang@starfivetech.com>
  M:	Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
@@@ -27440,26 -26882,6 +27447,26 @@@ S:	Maintaine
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
 +STARTECH USB3HDCAP VIDEO CAPTURE DRIVER
 +M:	Matthew Laux <matthew.laux@gmail.com>
 +L:	linux-media@vger.kernel.org
 +S:	Maintained
 +F:	drivers/media/usb/usb3hdcap/
 +
  STATIC BRANCH/CALL
  M:	Peter Zijlstra <peterz@infradead.org>
  M:	Josh Poimboeuf <jpoimboe@kernel.org>
@@@ -27870,8 -27292,8 +27877,8 @@@ S:	Maintaine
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
@@@ -27890,7 -27312,7 +27897,7 @@@ L:	imx@lists.linux.de
  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
  S:	Maintained
  F:	Documentation/devicetree/bindings/firmware/nxp,*scmi.yaml
 -F:	drivers/firmware/arm_scmi/vendors/imx/
 +F:	drivers/firmware/arm/scmi/vendors/imx/
 =20
  SYSTEM RESET/SHUTDOWN DRIVERS
  M:	Sebastian Reichel <sre@kernel.org>
@@@ -28030,21 -27452,6 +28037,21 @@@ W:	https://linuxtv.or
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
@@@ -28106,7 -27513,6 +28113,7 @@@ M:	Mehdi Djait <mehdi.djait@bootlin.com
  L:	linux-media@vger.kernel.org
  S:	Maintained
  F:	drivers/media/i2c/tw9900.c
 +F:	include/media/i2c/tw9900.h
 =20
  TECHWELL TW9910 VIDEO DECODER
  L:	linux-media@vger.kernel.org
@@@ -28269,7 -27675,6 +28276,7 @@@ M:	Sen Wang <sen@ti.com
  L:	linux-sound@vger.kernel.org
  S:	Maintained
  F:	Documentation/devicetree/bindings/sound/ti,tas2552.yaml
 +F:	Documentation/devicetree/bindings/sound/ti,tas2557.yaml
  F:	Documentation/devicetree/bindings/sound/ti,tas2562.yaml
  F:	Documentation/devicetree/bindings/sound/ti,tas2770.yaml
  F:	Documentation/devicetree/bindings/sound/ti,tas27xx.yaml
@@@ -28389,12 -27794,6 +28396,12 @@@ F:	include/dt-bindings/soc/ti,sci_pm_do
  F:	include/linux/soc/ti/ti_sci_inta_msi.h
  F:	include/linux/soc/ti/ti_sci_protocol.h
 =20
 +TEXAS INSTRUMENTS' TLA2528 ADC DRIVER
 +M:	Maxime Chevallier <maxime.chevallier@bootlin.com>
 +S:	Supported
 +F:	Documentation/devicetree/bindings/iio/adc/ti,tla2528.yaml
 +F:	drivers/iio/adc/ti-tla2528.c
 +
  TEXAS INSTRUMENTS' TMP117 TEMPERATURE SENSOR DRIVER
  M:	Puranjay Mohan <puranjay@kernel.org>
  L:	linux-iio@vger.kernel.org
@@@ -28550,7 -27949,6 +28557,7 @@@ M:	David Lechner <dlechner@baylibre.com
  L:	linux-iio@vger.kernel.org
  S:	Maintained
  F:	Documentation/devicetree/bindings/iio/adc/ti,ads112c14.yaml
 +F:	Documentation/iio/ads112c14.rst
  F:	drivers/iio/adc/ti-ads112c14.c
 =20
  TI ADS1018 ADC DRIVER
@@@ -28560,15 -27958,8 +28567,15 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
  F:	drivers/iio/adc/ti-ads1018.c
 =20
 +TI ADS1262 ADC DRIVER
 +M:	Kurt Borja <kuurtb@gmail.com>
 +L:	linux-iio@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/iio/adc/ti,ads1262.yaml
 +F:	drivers/iio/adc/ti-ads1262.c
 +
  TI ADS7924 ADC DRIVER
 -M:	Hugo Villeneuve <hvilleneuve@dimonoff.com>
 +M:	Hugo Villeneuve <hugo@hugovil.com>
  L:	linux-iio@vger.kernel.org
  S:	Supported
  F:	Documentation/devicetree/bindings/iio/adc/ti,ads7924.yaml
@@@ -28598,14 -27989,6 +28605,14 @@@ L:	linux-omap@vger.kernel.or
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
@@@ -28695,12 -28078,6 +28702,12 @@@ S:	Maintaine
  F:	drivers/net/ethernet/ti/cpsw*
  F:	drivers/net/ethernet/ti/davinci*
 =20
 +TI FDC1004 DRIVER
 +M:	Victor Chernyakin <chernyakin.victor.j@outlook.com>
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/iio/cdc/ti,fdc1004.yaml
 +F:	drivers/iio/cdc/fdc1004.c
 +
  TI FLASH MEDIA MEMORYSTICK/MMC DRIVERS
  M:	Alex Dubov <oakad@yahoo.com>
  S:	Maintained
@@@ -28781,12 -28158,6 +28788,12 @@@ S:	Maintaine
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
  M:	Leonard G=C3=B6hrs <l.goehrs@pengutronix.de>
  R:	kernel@pengutronix.de
@@@ -28919,37 -28290,12 +28926,37 @@@ S:	Maintaine
  W:	https://tomoyo.sourceforge.net/
  F:	security/tomoyo/
 =20
 +TOPPING AUDIO INTERFACE VENDOR CONTROLS
 +M:	Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
 +L:	linux-sound@vger.kernel.org
 +L:	linux-input@vger.kernel.org
 +S:	Maintained
 +F:	drivers/hid/hid-topping.c
 +F:	include/sound/topping.h
 +F:	sound/usb/mixer_topping.c
 +F:	sound/usb/mixer_topping.h
 +
  TOPSTAR LAPTOP EXTRAS DRIVER
  M:	Herton Ronaldo Krzesinski <herton@canonical.com>
  L:	platform-driver-x86@vger.kernel.org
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
@@@ -28961,7 -28307,6 +28968,7 @@@ TORTURE-TEST MODULE
  M:	Davidlohr Bueso <dave@stgolabs.net>
  M:	"Paul E. McKenney" <paulmck@kernel.org>
  M:	Josh Triplett <josh@joshtriplett.org>
 +M:	Joel Fernandes <jfern@kernel.org>
  L:	linux-kernel@vger.kernel.org
  S:	Supported
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/rcu/linux.git rcu/dev
@@@ -28970,7 -28315,6 +28977,7 @@@ F:	kernel/locking/locktorture.
  F:	kernel/rcu/rcuscale.c
  F:	kernel/rcu/rcutorture.c
  F:	kernel/rcu/refscale.c
 +F:	kernel/scftorture.c
  F:	kernel/torture.c
 =20
  TOSHIBA ACPI EXTRAS DRIVER
@@@ -29013,14 -28357,6 +29020,14 @@@ F:	Documentation/devicetree/bindings/me
  F:	drivers/media/i2c/tc358743*
  F:	include/media/i2c/tc358743.h
 =20
 +TOSHIBA TC9564 MSIGEN DRIVER
 +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
 +M:	Daniel Thompson <danielt@kernel.org>
 +M:	Alex Elder <elder@kernel.org>
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-=
msigen.yaml
 +F:	drivers/irqchip/irq-tc9564-msigen.c
 +
  TOSHIBA TC9564 PCI DRIVER
  M:	Alex Elder <elder@kernel.org>
  M:	Daniel Thompson <danielt@kernel.org>
@@@ -29035,7 -28371,7 +29042,7 @@@ S:	Maintaine
  F:	drivers/platform/x86/toshiba-wmi.c
 =20
  TOUCH OVERLAY
 -M:	Javier Carrasco <javier.carrasco@wolfvision.net>
 +M:	Javier Carrasco <javier.carrasco.cruz@gmail.com>
  L:	linux-input@vger.kernel.org
  S:	Maintained
  F:	drivers/input/touch-overlay.c
@@@ -29056,14 -28392,6 +29063,14 @@@ F:	include/linux/tpm*.
  F:	include/uapi/linux/vtpm_proxy.h
  F:	tools/testing/selftests/tpm2/
 =20
 +TPM TEE DRIVER FOR DISCRETE TPM
 +R:	Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>
 +L:	linux-integrity@vger.kernel.org
 +S:	Supported
 +F:	drivers/char/tpm/tpm_optee.c
 +F:	drivers/char/tpm/tpm_optee.h
 +F:	drivers/char/tpm/tpm_optee_dtpm.c
 +
  TPS546D24 DRIVER
  M:	Duke Du <dukedu83@gmail.com>
  L:	linux-hwmon@vger.kernel.org
@@@ -29181,15 -28509,11 +29188,15 @@@ M:	Jason Gunthorpe <jgg@nvidia.com
  R:	Lukas Wunner <lukas@wunner.de>
  L:	linux-coco@lists.linux.dev
  S:	Maintained
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tsm/linux.git
  F:	Documentation/ABI/testing/configfs-tsm-report
 -F:	Documentation/driver-api/coco/
 +F:	Documentation/driver-api/attestation.rst
  F:	Documentation/driver-api/pci/tsm.rst
 +F:	drivers/attestation/
 +F:	drivers/crypto/ccp/sev-dev-tio.*
 +F:	drivers/crypto/ccp/sev-dev-tsm.c
  F:	drivers/pci/tsm.c
 -F:	drivers/virt/coco/guest/
 +F:	drivers/virt/coco/tsm-core.c
  F:	include/linux/*tsm*.h
  F:	samples/tsm-mr/
 =20
@@@ -29463,9 -28787,7 +29470,9 @@@ M:	Sai Krishna Potthuri <sai.krishna.po
  M:	Ajay Neeli <ajay.neeli@amd.com>
  S:	Maintained
  F:	Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
 +F:	drivers/firmware/xilinx/zynqmp-ufs.c
  F:	drivers/ufs/host/ufs-amd-versal2.c
 +F:	include/linux/firmware/xlnx-zynqmp-ufs.h
 =20
  UNIVERSAL FLASH STORAGE HOST CONTROLLER DRIVER DWC HOOKS
  M:	Pedro Sousa <pedrom.sousa@synopsys.com>
@@@ -29504,12 -28826,6 +29511,12 @@@ L:	linux-scsi@vger.kernel.or
  S:	Maintained
  F:	drivers/ufs/host/ufs-renesas.c
 =20
 +UNIVERSAL FLASH STORAGE HOST CONTROLLER DRIVER STARFIVE
 +M:	Minda Chen <minda.chen@starfivetech.com>
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/ufs/starfive,jhb100-ufs.yaml
 +F:	drivers/ufs/host/ufs-starfive.c
 +
  UNIWILL LAPTOP DRIVER
  M:	Armin Wolf <W_Armin@gmx.de>
  L:	platform-driver-x86@vger.kernel.org
@@@ -30026,7 -29342,6 +30033,7 @@@ F:	drivers/media/i2c/mt
  F:	drivers/media/i2c/og*
  F:	drivers/media/i2c/ov*
  F:	drivers/media/i2c/s5*
 +F:	drivers/media/i2c/sony-starvis*
  F:	drivers/media/i2c/vd55g1.c
  F:	drivers/media/i2c/vd56g3.c
  F:	drivers/media/i2c/vgxy61.c
@@@ -30070,8 -29385,6 +30077,8 @@@ F:	drivers/vfio/cdx/
 =20
  VFIO DRIVER
  M:	Alex Williamson <alex@shazbot.org>
 +M:	Simon Song <xinmengs@nvidia.com> (RUST)
 +M:	Danilo Krummrich <dakr@kernel.org> (RUST)
  L:	kvm@vger.kernel.org
  S:	Maintained
  T:	git https://github.com/awilliam/linux-vfio.git
@@@ -30082,9 -29395,6 +30089,9 @@@ F:	drivers/vfio
  F:	include/linux/vfio.h
  F:	include/linux/vfio_pci_core.h
  F:	include/uapi/linux/vfio.h
 +F:	rust/helpers/vfio.c
 +F:	rust/kernel/vfio.rs
 +F:	rust/kernel/vfio/
  F:	tools/testing/selftests/vfio/
 =20
  VFIO FSL-MC DRIVER
@@@ -30227,6 -29537,7 +30234,6 @@@ S:	Maintaine
  F:	drivers/media/platform/video-mux.c
 =20
  VIDEOBUF2 FRAMEWORK
 -M:	Tomasz Figa <tfiga@chromium.org>
  M:	Marek Szyprowski <m.szyprowski@samsung.com>
  L:	linux-media@vger.kernel.org
  S:	Maintained
@@@ -30259,7 -29570,7 +30266,7 @@@ F:	virt/lib
 =20
  VIRTIO AND VHOST VSOCK DRIVER
  M:	Stefan Hajnoczi <stefanha@redhat.com>
 -M:	Stefano Garzarella <sgarzare@redhat.com>
 +M:	Stefano Garzarella <sgarzare@osdev.it>
  M:	Bobby Eshleman <bobbyeshleman@meta.com>
  L:	kvm@vger.kernel.org
  L:	virtualization@lists.linux.dev
@@@ -30364,7 -29675,6 +30371,7 @@@ L:	linux-fsdevel@vger.kernel.or
  S:	Supported
  W:	https://virtio-fs.gitlab.io/
  F:	Documentation/filesystems/virtiofs.rst
 +F:	fs/fuse/dax.c
  F:	fs/fuse/virtio_fs.c
  F:	include/uapi/linux/virtio_fs.h
 =20
@@@ -30528,12 -29838,6 +30535,12 @@@ S:	Maintaine
  F:	drivers/input/serio/userio.c
  F:	include/uapi/linux/userio.h
 =20
 +VISHAY VCNL36829 PROXIMITY SENSOR DRIVER
 +M:	Liu Yufei <lyf98405@gmail.com>
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/iio/proximity/vishay,vcnl36829.yaml
 +F:	drivers/iio/proximity/vcnl36829.c
 +
  VISHAY VEML3235 AMBIENT LIGHT SENSOR DRIVER
  M:	Javier Carrasco <javier.carrasco.cruz@gmail.com>
  S:	Maintained
@@@ -30541,7 -29845,7 +30548,7 @@@ F:	Documentation/devicetree/bindings/ii
  F:	drivers/iio/light/veml3235.c
 =20
  VISHAY VEML3328 RGB IR LIGHT SENSOR DRIVER
 -M:	Joshua Crofts <joshua.crofts1@gmail.com>
 +M:	Joshua Crofts <crofts@kernel.org>
  S:	Maintained
  F:	drivers/iio/light/veml3328.c
 =20
@@@ -30584,7 -29888,7 +30591,7 @@@ T:	git git://linuxtv.org/media.gi
  F:	drivers/media/test-drivers/vivid/*
 =20
  VM SOCKETS (AF_VSOCK)
 -M:	Stefano Garzarella <sgarzare@redhat.com>
 +M:	Stefano Garzarella <sgarzare@osdev.it>
  M:	Bobby Eshleman <bobbyeshleman@meta.com>
  L:	virtualization@lists.linux.dev
  L:	netdev@vger.kernel.org
@@@ -30811,8 -30115,7 +30818,8 @@@ M:	Guenter Roeck <linux@roeck-us.net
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
@@@ -30846,13 -30149,6 +30853,13 @@@ L:	linux-input@vger.kernel.or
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
@@@ -30922,6 -30218,7 +30929,6 @@@ F:	Documentation/devicetree/bindings/mf
  F:	Documentation/devicetree/bindings/regulator/wlf,arizona.yaml
  F:	Documentation/devicetree/bindings/sound/trivial-codec.yaml
  F:	Documentation/devicetree/bindings/sound/wlf,*.yaml
 -F:	Documentation/devicetree/bindings/sound/wm*
  F:	Documentation/hwmon/wm83??.rst
  F:	arch/arm/mach-s3c/mach-crag6410*
  F:	drivers/clk/clk-wm83*.c
@@@ -31079,7 -30376,6 +31086,7 @@@ X86 M
  M:	Dave Hansen <dave.hansen@linux.intel.com>
  M:	Andy Lutomirski <luto@kernel.org>
  M:	Peter Zijlstra <peterz@infradead.org>
 +R:	Rik van Riel <riel@surriel.com>
  L:	linux-kernel@vger.kernel.org
  S:	Maintained
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86/mm
@@@ -31099,7 -30395,6 +31106,7 @@@ L:	platform-driver-x86@vger.kernel.or
  S:	Maintained
  Q:	https://patchwork.kernel.org/project/platform-driver-x86/list/
  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/pdx86/platform-drive=
rs-x86.git
 +F:	drivers/platform/asus/
  F:	drivers/platform/olpc/
  F:	drivers/platform/x86/
  F:	include/linux/platform_data/x86/
@@@ -31133,11 -30428,8 +31140,11 @@@ L:	linux-coco@lists.linux.de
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
@@@ -31172,18 -30464,6 +31179,18 @@@ C:	https://rust-for-linux.zulipchat.co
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
@@@ -31220,7 -30500,6 +31227,7 @@@ F:	net/core/xdp.
  F:	samples/bpf/xdp*
  F:	tools/testing/selftests/bpf/*/*xdp*
  F:	tools/testing/selftests/bpf/*xdp*
 +F:	tools/testing/selftests/net/*xdp*
  K:	(?:\b|_)xdp(?:\b|_)
 =20
  XDP SOCKETS (AF_XDP)
@@@ -31238,8 -30517,7 +31245,8 @@@ F:	include/net/xsk_buff_pool.
  F:	include/uapi/linux/if_xdp.h
  F:	include/uapi/linux/xdp_diag.h
  F:	net/xdp/
 -F:	tools/testing/selftests/bpf/*xsk*
 +F:	tools/testing/selftests/drivers/net/xsk.py
 +F:	tools/testing/selftests/net/lib/xsk/
 =20
  XEN BLOCK SUBSYSTEM
  M:	Roger Pau Monn=C3=A9 <roger@xenproject.org>
@@@ -31289,8 -30567,8 +31296,8 @@@ F:	arch/x86/platform/pvh
  F:	arch/x86/xen/
 =20
  XEN NETWORK BACKEND DRIVER
 -M:	Wei Liu <wei.liu@kernel.org>
 -M:	Paul Durrant <paul@xen.org>
 +M:	Juergen Gross <jgross@suse.com>
 +R:	Chunjie Zhu <chunjie.zhu@citrix.com>
  L:	xen-devel@lists.xenproject.org (moderated for non-subscribers)
  L:	netdev@vger.kernel.org
  S:	Supported
@@@ -31353,12 -30631,6 +31360,12 @@@ F:	fs/xfs
  F:	include/uapi/linux/dqblk_xfs.h
  F:	include/uapi/linux/fsmap.h
 =20
 +XIAOMI WMI KEYS DRIVER
 +M:	Lucy Wong <lucywong2778@gmail.com>
 +L:	platform-driver-x86@vger.kernel.org
 +S:	Maintained
 +F:	drivers/platform/x86/xiaomi-wmi-keys.c
 +
  XILINX AMS DRIVER
  M:	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
  M:	Conall O'Griofa <conall.ogriofa@amd.com>
@@@ -31381,30 -30653,12 +31388,30 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/net/can/xilinx,can.yaml
  F:	drivers/net/can/xilinx_can.c
 =20
 +XILINX CRYPTO AND NVM FIRMWARE DRIVER
 +M:	Harsh Jain <h.jain@amd.com>
 +L:	git@amd.com
 +S:	Maintained
 +F:	drivers/firmware/xilinx/zynqmp-crypto.c
 +F:	drivers/firmware/xilinx/zynqmp-nvm.c
 +F:	include/linux/firmware/xlnx-zynqmp-crypto.h
 +F:	include/linux/firmware/xlnx-zynqmp-nvm.h
 +
  XILINX EVENT MANAGEMENT DRIVER
  M:	Michal Simek <michal.simek@amd.com>
  S:	Maintained
  F:	drivers/soc/xilinx/xlnx_event_manager.c
  F:	include/linux/firmware/xlnx-event-manager.h
 =20
 +XILINX FPGA AND PDI FIRMWARE DRIVER
 +M:	Aravind Thokala <Aravind.Thokala@amd.com>
 +L:	git@amd.com
 +S:	Maintained
 +F:	drivers/firmware/xilinx/zynqmp-fpga.c
 +F:	drivers/firmware/xilinx/zynqmp-pdi.c
 +F:	include/linux/firmware/xlnx-zynqmp-fpga.h
 +F:	include/linux/firmware/xlnx-zynqmp-pdi.h
 +
  XILINX GPIO DRIVER
  M:	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
  R:	Srinivas Neeli <srinivas.neeli@amd.com>
@@@ -31420,16 -30674,6 +31427,16 @@@ L:	netdev@vger.kernel.or
  S:	Orphan
  F:	drivers/net/ethernet/xilinx/ll_temac*
 =20
 +XILINX PM FIRMWARE DRIVER
 +M:	Jay Buddhabhatti <jay.buddhabhatti@amd.com>
 +L:	git@amd.com
 +S:	Maintained
 +F:	drivers/firmware/xilinx/zynqmp-core.c
 +F:	drivers/firmware/xilinx/zynqmp-debug.c
 +F:	drivers/firmware/xilinx/zynqmp-debug.h
 +F:	drivers/firmware/xilinx/zynqmp-pm.c
 +F:	include/linux/firmware/xlnx-zynqmp.h
 +
  XILINX PWM DRIVER
  M:	Sean Anderson <sean.anderson@linux.dev>
  S:	Maintained
@@@ -31501,8 -30745,8 +31508,8 @@@ F:	drivers/edac/versalnet_edac.
  F:	include/linux/cdx/edac_cdx_pcol.h
 =20
  XILINX VERSAL SYSMON DRIVER
 -M:	Salih Erim <salih.erim@amd.com>
  M:	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
 +M:	Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
  L:	linux-iio@vger.kernel.org
  S:	Maintained
  F:	Documentation/devicetree/bindings/iio/adc/xlnx,versal-sysmon.yaml
@@@ -31518,14 -30762,6 +31525,14 @@@ F:	Documentation/devicetree/bindings/wa
  F:	drivers/watchdog/of_xilinx_wdt.c
  F:	drivers/watchdog/xilinx_wwdt.c
 =20
 +XILINX XADC DRIVER
 +M:	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
 +M:	Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
 +L:	linux-iio@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/iio/adc/xlnx,xadc.yaml
 +F:	drivers/iio/adc/xilinx-xadc*
 +
  XILINX XDMA DRIVER
  M:	Lizhi Hou <lizhi.hou@amd.com>
  M:	Brian Xu <brian.xu@amd.com>
@@@ -31622,6 -30858,12 +31629,6 @@@ F:	Documentation/userspace-api/netlink/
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
@@@ -31647,14 -30889,6 +31654,14 @@@ L:	linux-kernel@vger.kernel.or
  S:	Maintained
  F:	arch/x86/kernel/cpu/zhaoxin.c
 =20
 +ZLIB LIBRARY
 +M:	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
 +S:	Supported
 +F:	include/linux/zlib.h
 +F:	lib/zlib_deflate/
 +F:	lib/zlib_dfltcc/
 +F:	lib/zlib_inflate/
 +
  ZONED BLOCK DEVICE (BLOCK LAYER)
  M:	Damien Le Moal <dlemoal@kernel.org>
  L:	linux-block@vger.kernel.org
@@@ -31690,11 -30924,10 +31697,11 @@@ Q:	https://patchwork.linuxtv.org/proj=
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
@@@ -31734,6 -30967,7 +31741,6 @@@ ZSWAP COMPRESSED SWAP CACHIN
  M:	Johannes Weiner <hannes@cmpxchg.org>
  M:	Yosry Ahmed <yosry@kernel.org>
  M:	Nhat Pham <nphamcs@gmail.com>
 -R:	Chengming Zhou <chengming.zhou@linux.dev>
  L:	linux-mm@kvack.org
  S:	Maintained
  F:	Documentation/admin-guide/mm/zswap.rst

--+La1eazidkmBhe1J
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmszs6YACgkQJNaLcl1U
h9D45Af/Vzg1TULdYRpYax/MYaIJwHw/8V1MwJ49V+/6ag/iNy5CiggbUgvP0eiw
TAxa6wHyJ+gWP6vApTi+Yq58nsvA62Sv6yobK+W3J55/2iNBjMqpyRkx9DnyDakp
34D7+IqJ+PhpDmCoZNurBNu4+hs8BdCK7GI5CKjH+rAmP67RqlGjsisM083VDsQr
T/tBX2plmufOI1vn+No9ZJqou84SEFYcIZGPaqGv0yjv2zTB2J2W1NX+iZpaWq2f
VnJRPx0rmujke4yjbnr04JKMfRcNycsKH4gxQvzYjKObheySQhww+fOa2tXgovNj
egFW+9TKCa15sFAUsgs/BO+rj2c5fQ==
=1JdI
-----END PGP SIGNATURE-----

--+La1eazidkmBhe1J--
