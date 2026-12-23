Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029185;
	b=QYOUo+mKlmzTEd7t2vKgE9StnZRLEMK/HEB4BXQODo+OZf8T+feDHHik6zbK3/O4r+6q
	 u8Oq46m7EJX8/WE4boQ2BGL+E3vD53VtETWWJi8sSoRz7oMC67FOW/HFx9UuucXDs53Ey
	 hgfOfcVPq/3juPhDVI9nJm/x8DCRdn6vW+LcEMs/JOzG9y8FKxd6kDNJFRevzRrGHMmdb
	 gLonde+0igDb1NPnU8Y4e59uKUtgzAVM3OsTh6JQZlZPSOVKLyADf8Vv/Dv+pBBeOABm3
	 jeiqWjF44k2eCvGQqaR03TT0tc/o8tv9/K7KtwXdxx/eDGO/UhI4A2lOg0oaSTkNq2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029185;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=M04IXRVe2KZB0O9WouTGrdgP7yfMxW6PC0cAGfOjeFA=;
	b=UzqlptZnJVKGAkkD2X1enpWzJoIFevyte/7oTGIymO0/Dohd+IIezks8fUY/LZc0x1EA
	 U2g5Mvn+p9sSHV7IrZvoZ0zeiCEaTnzzjoIbh+fUghEl5977kCPJ3WD9CfWMoSbCjU/zb
	 gPXG5NgopKbDgUcejhECHy8osz641rb+LxdG2jZXPPu91OP0DXWMNfxjRGZTQtrs0cgXn
	 RUvUCyDmlA1dmBE+MrUQQIUABWAWAqYqsVy6QVbsuaIVkERFkk+PrWX00Em2Fz47Un+tz
	 Cdw+h7OD/54JoRFH1LmjT/kz6GmKNvxpIVwZTSdef1YQN3TFhVcL22Ooz6L4WTrq5JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS66EqUt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F67606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS66EqUt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B19BE1F000D9;
	Wed, 23 Dec 2026 12:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029184;
	bh=M04IXRVe2KZB0O9WouTGrdgP7yfMxW6PC0cAGfOjeFA=;
	h=Date:From:To:Cc:Subject;
	b=fS66EqUt6L/Aw+mHps8sq9G3Ue/v4XIcYmA04U1Zz/BjelTae3Xkh2Xdpd9+g5pn6
	 X6c7JVmAsiLGJIUH5uqMFKGpsu0pOTQfCJ00z07Z62U/dbJpj0YRFWjsHJBSwDPmII
	 uW4+UUguNOuwltnEdygtEdXu6klqeFCLvEVn1MJKigQWU76nk1la2AypqYSc/92Jy5
	 Za96SDCA+bMOQwHm/nmF6No6wY/zW3IpxQQtE8GUPb5JDSAR7KYPVO/Ynoke7JqcX1
	 TzDoJXO2FhW5u+CbPFMEJhMJzZ4eNdi+xgLsvyBPYN9GMc7Fk+4sei0MNWOhK74PCc
	 xV3OJF8iVFhUw==
Date: Wed, 23 Dec 2026 12:32:59 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] MFD for v7.5
Message-ID: <20261223123259.GF13269@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Good afternoon Linus,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  mfd-next-7.5

for you to fetch changes up to 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9:

  mfd: da9052: Balance the parent IRQ wake reference (2026-12-16 15:10:59 +0000)

----------------------------------------------------------------
Alexander Stein (1):
      mfd: tps65910: Fix GPIO amount for TPS65910

Andre Przywara (2):
      dt-bindings: mfd: x-powers,axp152: Document AXP318W
      mfd: axp20x: Add support for AXP318W PMIC

Andrej Picej (1):
      mfd: da9061: Make register CONFIG_I writable

André Draszik (2):
      mfd: max77759: Set zero DMA mask
      mfd: max77759: Use REGCACHE_FLAT_S regmap caches

Arash Golgol (1):
      mfd: rk8xx-core: Don't stop RTC during RK809/RK817 probe

Artur Kowalski (1):
      mfd: tps6586x: Leave warm and soft restarts to other handlers

Arun Iyengar (1):
      mfd: syscon: Put the clock after regmap_exit()

Bart Van Assche (1):
      mfd: twl4030-irq: Fix a lock leak in twl4030_sih_bus_sync_unlock()

Charles Keepax (5):
      mfd: cs42l43: Add load detection register needed for cs42l43b
      mfd: cs42l43: Stop using legacy SoundWire IRQ callback
      soundwire: Add a helper function to indicate a device will detach
      mfd: cs42l43: Move to core detach helper
      mfd: cs42l43: Add new register and bits needed for dual jack support

Chrispine Tinega (3):
      mfd: tps65219: Correct the MASK_EFFECT field of MASK_CONFIG
      regulator: dt-bindings: ti,tps65219: Add ti,no-warm-shutdown
      mfd: tps65219: Keep running past the warm threshold when asked

Cosmin Tanislav (3):
      mfd: rz-mtu3: Do not use struct rz_mtu3_channel::dev
      mfd: rz-mtu3: Reuse shared_reg_update_bit() in start_stop_ch()
      mfd: rz-mtu3: Enable runtime PM

Cunhao Lu (1):
      dt-bindings: mfd: syscon: Add RK3572 QoS register compatible

Dawid Glazik (1):
      dt-bindings: mfd: syscon: Add aspeed,ast2600-i3c-global compatible

Dmitry Osipenko (2):
      mfd: tps65910: Use devm_register_power_off_handler()
      mfd: tps65910: Add restart handler

Fabricio Akio (1):
      dt-bindings: mfd: cirrus,madera: Reference the SPI peripheral properties

Frank Li (1):
      mfd: stm32-timers: Use dmaengine_desc_set_callback()

Geert Uytterhoeven (1):
      mfd: MFD_ASUS_TRANSFORMER_EC should depend on ARCH_TEGRA

Guangshuo Li (6):
      mfd: da9055: Fix potential use-after-free during removal
      mfd: atc260x: Fix potential use-after-free on probe failure
      mfd: stmpe: Fix potential use-after-free during removal
      mfd: stmfx: Fix potential IRQ action leaks on removal
      mfd: wm8994: Fix potential use-after-free during removal
      mfd: palmas: Fix potential IRQ action leaks on removal

Hyunjung Ko (1):
      mfd: si476x-i2c: Cancel RDS drainer work before freeing RDS FIFO

Icenowy Zheng (1):
      dt-bindings: mfd: syscon: Add T-Head TH1520 compatibles

Ilia Snezhkov (1):
      mfd: mt6358: Fix MT6358_AUD_TOP and MT6358_MISC_TOP interrupt status bit shifts

James Clark (1):
      dt-bindings: mfd: syscon: Add TI AM654 Global Timebase Counter (GTC)

Janne Grunau (1):
      dt-bindings: mfd: apple,smc: Add t8122-smc compatible

Jerome Brunet (2):
      mfd: axp20x: Constify axp313 and axp717 cells
      mfd: axp20x-i2c: Fix i2c instantiation

Jishnu Prakash (1):
      mfd: qcom-pm8008: Drop GPIO support

John Crispin (1):
      dt-bindings: mfd: syscon: Add airoha,an7589-iomux

Jun Yan (1):
      dt-bindings: mfd: bq25703a: Fix input current limit default

Krzysztof Kozlowski (3):
      MAINTAINERS: mfd: Drop MEN F21BMC (bouncing email)
      mfd: Constify mfd_cell arrays
      mfd: cgbc: Allow compile testing

Lee Jones (28):
      Merge branches 'ib-mfd-asoc-7.5', 'ib-mfd-gpio-watchdog-7.5', 'ib-mfd-input-leds-power-7.5' and 'ib-mfd-regulator-7.5' into ibs-for-mfd-merged
      Merge branches 'ib-mfd-clk-hwmon-pmdomain-reset-7.5', 'ib-mfd-regulator-ux500-7.5' and 'ib-mfd-soundwire-7.5' into ibs-for-mfd-merged
      mfd: nct6694: Allocate USB DMA buffers with kzalloc_obj()
      mfd: ls2kbmc: Unregister GPIO GSI via devm_add_action_or_reset()
      mfd: ls2kbmc: Cancel reset work on teardown via devm_work_autocancel()
      mfd: ls2kbmc: Allocate simplefb platform_data on the heap
      mfd: bd96801: Allocate watchdog IRQ resource on the heap
      mfd: ti_am335x_tscadc: Retrieve parent driver data via dev_get_drvdata()
      mfd: db8500-prcmu: Make AB8500 cell and IRQ resource static
      mfd: nct6694: Do not resubmit interrupt URB on endpoint stall (-EPIPE)
      mfd: ioc3: Request parent IRQ via request_irq() and free before domain removal
      mfd: intel-lpss: Remove registered MFD child devices on probe failure
      mfd: max8907: Manage power-off handler via devm_register_sys_off_handler()
      mfd: twl-core: Clear pm_power_off callback in twl_remove()
      mfd: loongson-se: Check return value of dma_set_mask_and_coherent()
      mfd: loongson-se: Zero-initialise controller command structures
      mfd: loongson-se: Reinitialise completions and wait uninterruptibly for commands
      mfd: loongson-se: Zero-allocate driver data and initialise engine completions in probe
      mfd: loongson-se: Prevent out-of-bounds engine access in se_irq_handler()
      mfd: loongson-se: Stop controller and mask interrupts on teardown and shutdown
      mfd: loongson-se: Validate engine ID, DMA buffer size, and IRQ registration
      mfd: abx500-core: Unregister device ops on devm release
      mfd: ab8500-core: Register sysfs attribute groups via devm_device_add_group()
      mfd: mt6397: Manage IRQ domain lifecycle with devres
      mfd: mt6397: Unregister PM notifier on probe failure and unbind
      mfd: ti_am335x_tscadc: Remove redundant ti_tscadc_dev_get() helper
      mfd: twl-core: Clear twl_priv pointer on teardown and probe failure
      mfd: twl-core: Reset twl_priv using devm_add_action_or_reset()

Linus Walleij (8):
      mfd/regulator: db8500-prcmu: Remove EPOD regulators
      dt-bindings: mfd: Describe the BCM6846 PMC complex
      mfd: bcmbca-pmb: Add a shared BCMBCA PMC3 PMB transport
      pmdomain: bcm: Add BCMBCA PMB power domains
      reset: Add BCMBCA block resets through the PMB
      clk: bcm: Add BCMBCA PMB clocks
      hwmon: Add Broadcom PMB PVTMON monitoring
      dt-bindings: mfd: ab8500: Describe the ULP PLL supply

Luca Leonardo Scorcia (1):
      mfd: mt6397: Use MFD_CELL_* to describe sub-devices

Marek Szyprowski (1):
      mfd: wm8994: Enable runtime PM before registering IRQ chip and children

Markus Haberlander (1):
      mfd: cgbc-core: Add support for conga-PA7

Michal Miroslaw (6):
      mfd: Add driver for ASUS Transformer embedded controller
      input: serio: Add driver for ASUS Transformer dock keyboard and touchpad
      input: keyboard: Add driver for ASUS Transformer dock multimedia keys
      leds: Add driver for ASUS Transformer LEDs
      power: supply: Add driver for ASUS Transformer battery
      power: supply: Add charger driver for Asus Transformers

Navon John Lukose (1):
      mfd: intel-lpss: Set d3hot_delay to 0

Nhat Tran (1):
      mfd: rz-mtu3: Fix MTU5 timer start register offset

Pawel Zalewski (2):
      mfd: intel-lpss-acpi: Use named initializers for acpi_device_id
      mfd: Use named initializers for acpi_device_id

Peng Fan (1):
      mfd: qcom-pm8xxx/tps65911: Convert to subsys_platform_driver()

Pengpeng Hou (1):
      mfd: max77714: Select REGMAP_IRQ

Qunqin Zhao (1):
      mfd: loongson-se: Add multi-node support

Riccardo Oliva (1):
      mfd: dln2: Clean up dln2_unregister_event_cb() loop logic

Rob Herring (Arm) (4):
      dt-bindings: mfd: max77620: Add gpio-hog nodes
      dt-bindings: mfd: Add HiSilicon reboot mode syscon schema
      dt-bindings: mfd: syscon: Add MSM8996 SAW3 registers
      dt-bindings: mfd: Add Marvell AP806/CP110 system controller schema

Rosen Penev (1):
      mfd: twl-core: Embed the twl_client array in twl_private

Runyu Xiao (1):
      mfd: lp8788: Free IRQ with the registered dev_id

Ryan Brue (1):
      dt-bindings: mfd: mediatek: mt6397: Describe the RTC's 32 kHz output

ShanShanZhang (2):
      mfd: qcom-pm8xxx: Use raw spinlock for SSBI regmap
      mfd: fsl-imx25-tsadc: Use raw spinlock for regmap

Shao Mingyin (3):
      mfd: tps65219: Fix the TPS65214 main IRQ bit mapping
      mfd: arizona: Free only registered diagnostic IRQs
      mfd: da9052: Balance the parent IRQ wake reference

Shaunak Datar (2):
      dt-bindings: mfd: nokia,retu: Convert to DT Schema
      dt-bindings: mfd: atmel,at91sam9260-smc: Convert to DT schema

Stanislav Aleksandrov (1):
      dt-bindings: mfd: qcom,tcsr: Add Halliday TCSR

Stefan Christ (1):
      mfd: da9062: Make register CONFIG_I writable

Stefan Dösinger (1):
      mfd: zx297520v3: Add a clock and reset MFD driver

Svyatoslav Ryhel (2):
      dt-bindings: embedded-controller: document ASUS Transformer EC
      mfd: max8907: Add LED cell

Thomas Perrot (Schneider Electric) (5):
      dt-bindings: vendor-prefixes: Add AAEON vendor prefix
      dt-bindings: mfd: Add AAEON embedded controller
      mfd: aaeon: Add SRG-IMX8P MCU driver
      gpio: aaeon: Add GPIO driver for SRG-IMX8P MCU
      watchdog: aaeon: Add watchdog driver for SRG-IMX8P MCU

Tian Xuechen (2):
      mfd: lp873x: Remove the child devices on unbind
      mfd: tps65218: Fix potential use-after-free by child devices

Uwe Kleine-König (The Capable Hub) (17):
      mfd: bcm2835-pm: Remove member of struct bcm2835_pm that is only used locally
      mfd: bcm2835-pm: Drop unused header
      mfd: kempld: Simplify device abstraction
      mfd: lp87565: Explicitly set driver data for the generic dt compatible
      mfd: mt6360: Drop irrelevant __maybe_unused
      mfd: rt4831: Drop irrelevant __maybe_unused
      mfd: Drop unused assignment of i2c_device_id driver data
      mfd: Drop unused assignment of platform_device_id driver data
      mfd: intel-m10-bmc-pmci: Use named initializers for dfl_device_id array
      mfd: Use named initializers for arrays of i2c_device_id
      mfd: twl6030: Use named initializers for of_device_id
      mfd: Use PCI_DEVICE* macros to initialize pci_device_id arrays
      mfd: Use named initializers for platform_device_id array
      mfd: Unify style of dmi_system_id arrays
      mfd: Unify style of i2c_device_id arrays
      mfd: Unify style of of_device_id arrays
      mfd: Unify style of pci_device_id arrays

Weibin Liu (1):
      mfd: sprd-sc27xx: Pass byte length to spi_read()

Xiangwu Lai (1):
      mfd: cros_ec: Drop OF node reference in ec_device_probe()

Yuvan Shen (1):
      mfd: macsmc: Hold the lock while reading key info

shao.mingyin@zte.com.cn (1):
      mfd: gateworks-gsc: Propagate I2C read errors

 .../embedded-controller/asus,tf201-ec-pad.yaml     | 119 +++++
 .../bindings/mfd/aaeon,srg-imx8p-mcu.yaml          |  73 +++
 .../devicetree/bindings/mfd/apple,smc.yaml         |   4 +-
 .../bindings/mfd/atmel,at91sam9260-smc.yaml        |  99 ++++
 .../devicetree/bindings/mfd/atmel-smc.txt          |  22 -
 .../devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml  | 238 +++++++++
 .../devicetree/bindings/mfd/cirrus,madera.yaml     |   1 +
 .../bindings/mfd/hisilicon,hi6220-reboot-mode.yaml |  34 ++
 .../mfd/marvell,ap806-cp110-system-controller.yaml |  59 +++
 .../devicetree/bindings/mfd/maxim,max77620.yaml    |   7 +
 .../devicetree/bindings/mfd/mediatek,mt6397.yaml   |   6 +
 .../devicetree/bindings/mfd/nokia,retu.yaml        |  52 ++
 .../devicetree/bindings/mfd/qcom,tcsr.yaml         |   1 +
 Documentation/devicetree/bindings/mfd/retu.txt     |  24 -
 .../devicetree/bindings/mfd/stericsson,ab8500.yaml |  19 +
 Documentation/devicetree/bindings/mfd/syscon.yaml  |  12 +
 .../devicetree/bindings/mfd/ti,bq25703a.yaml       |   2 +-
 .../devicetree/bindings/mfd/x-powers,axp152.yaml   |  29 +-
 .../devicetree/bindings/regulator/ti,tps65219.yaml |  10 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 Documentation/hwmon/bcm_pmb_pvtmon.rst             |  53 ++
 Documentation/hwmon/index.rst                      |   1 +
 Documentation/watchdog/watchdog-parameters.rst     |   8 +
 MAINTAINERS                                        |  35 +-
 arch/arm/mach-ux500/Kconfig                        |   1 -
 drivers/clk/bcm/Kconfig                            |  11 +
 drivers/clk/bcm/Makefile                           |   1 +
 drivers/clk/bcm/clk-bcmbca-pmb.c                   | 382 ++++++++++++++
 drivers/gpio/Kconfig                               |   9 +
 drivers/gpio/Makefile                              |   1 +
 drivers/gpio/gpio-aaeon-mcu.c                      | 235 +++++++++
 drivers/hwmon/Kconfig                              |  18 +
 drivers/hwmon/Makefile                             |   1 +
 drivers/hwmon/bcm_pmb_pvtmon.c                     | 231 +++++++++
 drivers/iio/adc/ti_am335x_adc.c                    |   2 +-
 drivers/input/keyboard/Kconfig                     |  10 +
 drivers/input/keyboard/Makefile                    |   1 +
 drivers/input/keyboard/asus-transformer-ec-keys.c  | 216 ++++++++
 drivers/input/serio/Kconfig                        |  15 +
 drivers/input/serio/Makefile                       |   1 +
 drivers/input/serio/asus-transformer-ec-kbc.c      | 258 ++++++++++
 drivers/input/touchscreen/ti_am335x_tsc.c          |   2 +-
 drivers/leds/Kconfig                               |  11 +
 drivers/leds/Makefile                              |   1 +
 drivers/leds/leds-asus-transformer-ec.c            | 114 +++++
 drivers/mfd/88pm800.c                              |   4 +-
 drivers/mfd/88pm805.c                              |   4 +-
 drivers/mfd/88pm860x-core.c                        |   8 +-
 drivers/mfd/Kconfig                                |  55 +-
 drivers/mfd/Makefile                               |   5 +
 drivers/mfd/aaeon-mcu.c                            | 227 +++++++++
 drivers/mfd/aat2870-core.c                         |   2 +-
 drivers/mfd/ab8500-core.c                          |  19 +-
 drivers/mfd/ab8500-sysctrl.c                       |   4 +-
 drivers/mfd/abx500-core.c                          |  29 +-
 drivers/mfd/ac100.c                                |   4 +-
 drivers/mfd/act8945a.c                             |   8 +-
 drivers/mfd/adp5520.c                              |   4 +-
 drivers/mfd/altera-a10sr.c                         |   2 +-
 drivers/mfd/altera-sysmgr.c                        |   2 +-
 drivers/mfd/arizona-core.c                         |  48 +-
 drivers/mfd/arizona-i2c.c                          |  14 +-
 drivers/mfd/arizona-spi.c                          |   2 +-
 drivers/mfd/as3711.c                               |   8 +-
 drivers/mfd/as3722.c                               |   8 +-
 drivers/mfd/asus-transformer-ec.c                  | 551 +++++++++++++++++++++
 drivers/mfd/atc260x-core.c                         |   4 +-
 drivers/mfd/atmel-hlcdc.c                          |   2 +-
 drivers/mfd/atmel-smc.c                            |   2 +-
 drivers/mfd/axp20x-i2c.c                           |  30 +-
 drivers/mfd/axp20x-rsb.c                           |   3 +-
 drivers/mfd/axp20x.c                               |  93 +++-
 drivers/mfd/bcm2835-pm.c                           |  15 +-
 drivers/mfd/bcm590xx.c                             |   4 +-
 drivers/mfd/bcmbca_pmc3_pmb.c                      | 291 +++++++++++
 drivers/mfd/bd9571mwv.c                            |   6 +-
 drivers/mfd/bq257xx.c                              |   8 +-
 drivers/mfd/cgbc-core.c                            |  11 +-
 drivers/mfd/cros_ec_dev.c                          |  23 +-
 drivers/mfd/cs40l50-i2c.c                          |   6 +-
 drivers/mfd/cs40l50-spi.c                          |   2 +-
 drivers/mfd/cs42l43-i2c.c                          |  10 +-
 drivers/mfd/cs42l43-sdw.c                          |  11 +-
 drivers/mfd/cs42l43.c                              |  47 +-
 drivers/mfd/cs42l43.h                              |   2 +-
 drivers/mfd/cs5535-mfd.c                           |   4 +-
 drivers/mfd/da903x.c                               |   6 +-
 drivers/mfd/da9052-i2c.c                           |  12 +-
 drivers/mfd/da9052-irq.c                           |  12 +-
 drivers/mfd/da9055-core.c                          |   2 +-
 drivers/mfd/da9055-i2c.c                           |   4 +-
 drivers/mfd/da9062-core.c                          |   8 +-
 drivers/mfd/da9063-i2c.c                           |  11 +-
 drivers/mfd/da9150-core.c                          |   4 +-
 drivers/mfd/db8500-prcmu.c                         | 251 +---------
 drivers/mfd/dln2.c                                 |   9 +-
 drivers/mfd/exynos-lpass.c                         |   2 +-
 drivers/mfd/fsl-imx25-tsadc.c                      |   1 +
 drivers/mfd/gateworks-gsc.c                        |  21 +-
 drivers/mfd/hi6421-pmic-core.c                     |   6 +-
 drivers/mfd/hi655x-pmic.c                          |   4 +-
 drivers/mfd/intel-lpss-acpi.c                      |  58 +--
 drivers/mfd/intel-lpss-pci.c                       |   1 +
 drivers/mfd/intel-lpss.c                           |   1 +
 drivers/mfd/intel-m10-bmc-pmci.c                   |   2 +-
 drivers/mfd/intel_pmc_bxt.c                        |   2 +-
 drivers/mfd/intel_quark_i2c_gpio.c                 |   6 +-
 drivers/mfd/intel_soc_pmic_bxtwc.c                 |   4 +-
 drivers/mfd/intel_soc_pmic_chtdc_ti.c              |   6 +-
 drivers/mfd/intel_soc_pmic_chtwc.c                 |   4 +-
 drivers/mfd/intel_soc_pmic_crc.c                   |  12 +-
 drivers/mfd/intel_soc_pmic_mrfld.c                 |   4 +-
 drivers/mfd/ioc3.c                                 |  36 +-
 drivers/mfd/janz-cmodio.c                          |  14 +-
 drivers/mfd/kempld-core.c                          |  68 +--
 drivers/mfd/khadas-mcu.c                           |   2 +-
 drivers/mfd/lm3533-core.c                          |   2 +-
 drivers/mfd/lochnagar-i2c.c                        |   2 +-
 drivers/mfd/loongson-se.c                          | 120 ++++-
 drivers/mfd/lp3943.c                               |   4 +-
 drivers/mfd/lp873x.c                               |  15 +-
 drivers/mfd/lp87565.c                              |   9 +-
 drivers/mfd/lp8788-irq.c                           |   5 +-
 drivers/mfd/lp8788.c                               |   2 +-
 drivers/mfd/lpc_ich.c                              |   2 +-
 drivers/mfd/ls2k-bmc-core.c                        |  27 +-
 drivers/mfd/macsmc.c                               |   6 +-
 drivers/mfd/madera-core.c                          |   2 +-
 drivers/mfd/madera-i2c.c                           |  18 +-
 drivers/mfd/max14577.c                             |   6 +-
 drivers/mfd/max7360.c                              |   2 +-
 drivers/mfd/max77541.c                             |   4 +-
 drivers/mfd/max77620.c                             |   8 +-
 drivers/mfd/max77686.c                             |   2 +-
 drivers/mfd/max77693.c                             |   4 +-
 drivers/mfd/max77705.c                             |   2 +-
 drivers/mfd/max77714.c                             |   2 +-
 drivers/mfd/max77759.c                             |  16 +-
 drivers/mfd/max77843.c                             |   8 +-
 drivers/mfd/max8907.c                              |  35 +-
 drivers/mfd/max8925-i2c.c                          |   6 +-
 drivers/mfd/max8997.c                              |   6 +-
 drivers/mfd/max8998.c                              |   6 +-
 drivers/mfd/mc13xxx-spi.c                          |   6 +-
 drivers/mfd/menelaus.c                             |   2 +-
 drivers/mfd/menf21bmc.c                            |   4 +-
 drivers/mfd/mp2629.c                               |   2 +-
 drivers/mfd/mt6358-irq.c                           |  17 +-
 drivers/mfd/mt6360-core.c                          |   6 +-
 drivers/mfd/mt6370.c                               |   2 +-
 drivers/mfd/mt6397-core.c                          | 188 ++-----
 drivers/mfd/mt6397-irq.c                           |  31 +-
 drivers/mfd/mxs-lradc.c                            |  10 +-
 drivers/mfd/nct6694.c                              |  23 +-
 drivers/mfd/ntxec.c                                |   4 +-
 drivers/mfd/omap-usb-host.c                        |   4 +-
 drivers/mfd/palmas.c                               |  82 ++-
 drivers/mfd/pf1550.c                               |   2 +-
 drivers/mfd/qcom-pm8008.c                          |  20 +-
 drivers/mfd/qcom-pm8xxx.c                          |  40 +-
 drivers/mfd/rave-sp.c                              |   4 +-
 drivers/mfd/rc5t583.c                              |   4 +-
 drivers/mfd/rdc321x-southbridge.c                  |   2 +-
 drivers/mfd/retu-mfd.c                             |   4 +-
 drivers/mfd/rk8xx-core.c                           |   1 -
 drivers/mfd/rk8xx-i2c.c                            |   2 +-
 drivers/mfd/rk8xx-spi.c                            |   2 +-
 drivers/mfd/rohm-bd71828.c                         |   4 +-
 drivers/mfd/rohm-bd718x7.c                         |   6 +-
 drivers/mfd/rohm-bd9576.c                          |   6 +-
 drivers/mfd/rohm-bd96801.c                         |  11 +-
 drivers/mfd/rsmu_core.c                            |   8 +-
 drivers/mfd/rsmu_i2c.c                             |  18 +-
 drivers/mfd/rsmu_spi.c                             |   2 +-
 drivers/mfd/rt4831.c                               |   6 +-
 drivers/mfd/rt5033.c                               |   4 +-
 drivers/mfd/rt5120.c                               |   2 +-
 drivers/mfd/rz-mtu3.c                              |  74 +--
 drivers/mfd/sec-acpm.c                             |   6 +-
 drivers/mfd/sec-i2c.c                              |  22 +-
 drivers/mfd/si476x-i2c.c                           |  10 +-
 drivers/mfd/simple-mfd-i2c.c                       |   2 +-
 drivers/mfd/sky81452.c                             |   4 +-
 drivers/mfd/sm501.c                                |   4 +-
 drivers/mfd/smpro-core.c                           |   2 +-
 drivers/mfd/sprd-sc27xx-spi.c                      |   4 +-
 drivers/mfd/ssbi.c                                 |  14 +-
 drivers/mfd/stm32-lptimer.c                        |   4 +-
 drivers/mfd/stm32-timers.c                         |   7 +-
 drivers/mfd/stmfx.c                                |  14 +-
 drivers/mfd/stmpe-i2c.c                            |  34 +-
 drivers/mfd/stmpe-spi.c                            |  14 +-
 drivers/mfd/stmpe.c                                |   4 +-
 drivers/mfd/stpmic1.c                              |   4 +-
 drivers/mfd/stw481x.c                              |   8 +-
 drivers/mfd/sun6i-prcm.c                           |   2 +-
 drivers/mfd/syscon.c                               |   9 +-
 drivers/mfd/tc3589x.c                              |  14 +-
 drivers/mfd/ti-lmu.c                               |  10 +-
 drivers/mfd/ti_am335x_tscadc.c                     |   7 +-
 drivers/mfd/timberdale.c                           |   2 +-
 drivers/mfd/tps6105x.c                             |   6 +-
 drivers/mfd/tps65010.c                             |  10 +-
 drivers/mfd/tps6507x.c                             |   6 +-
 drivers/mfd/tps65086.c                             |   4 +-
 drivers/mfd/tps65090.c                             |   6 +-
 drivers/mfd/tps65217.c                             |   6 +-
 drivers/mfd/tps65218.c                             |  17 +-
 drivers/mfd/tps65219.c                             |  37 +-
 drivers/mfd/tps6586x.c                             |   9 +-
 drivers/mfd/tps65910.c                             |  48 +-
 drivers/mfd/tps65911-comparator.c                  |  13 +-
 drivers/mfd/tps65912-i2c.c                         |   4 +-
 drivers/mfd/tps65912-spi.c                         |   2 +-
 drivers/mfd/tps6594-i2c.c                          |  12 +-
 drivers/mfd/tps6594-spi.c                          |  12 +-
 drivers/mfd/tqmx86.c                               |   2 +-
 drivers/mfd/twl-core.c                             |  83 ++--
 drivers/mfd/twl4030-audio.c                        |   4 +-
 drivers/mfd/twl4030-irq.c                          |   3 +-
 drivers/mfd/twl4030-power.c                        |   2 +-
 drivers/mfd/twl6030-irq.c                          |   6 +-
 drivers/mfd/twl6040.c                              |   4 +-
 drivers/mfd/upboard-fpga.c                         |   6 +-
 drivers/mfd/vexpress-sysreg.c                      |   6 +-
 drivers/mfd/vx855.c                                |   2 +-
 drivers/mfd/wm831x-core.c                          |   2 +-
 drivers/mfd/wm831x-i2c.c                           |  14 +-
 drivers/mfd/wm8350-i2c.c                           |   6 +-
 drivers/mfd/wm8400-core.c                          |   4 +-
 drivers/mfd/wm8994-core.c                          |  31 +-
 drivers/mfd/zte-zx297520v3-crm.c                   | 106 ++++
 drivers/pmdomain/bcm/Kconfig                       |  10 +
 drivers/pmdomain/bcm/Makefile                      |   1 +
 drivers/pmdomain/bcm/bcmbca-pmb.c                  | 279 +++++++++++
 drivers/power/supply/Kconfig                       |  22 +
 drivers/power/supply/Makefile                      |   2 +
 drivers/power/supply/asus-transformer-ec-battery.c | 289 +++++++++++
 drivers/power/supply/asus-transformer-ec-charger.c | 208 ++++++++
 drivers/regulator/Kconfig                          |  11 -
 drivers/regulator/Makefile                         |   2 -
 drivers/regulator/db8500-prcmu.c                   | 501 -------------------
 drivers/regulator/dbx500-prcmu.c                   | 155 ------
 drivers/regulator/dbx500-prcmu.h                   |  55 --
 drivers/reset/Kconfig                              |  13 +
 drivers/reset/Makefile                             |   1 +
 drivers/reset/reset-bcmbca-pmb.c                   | 227 +++++++++
 drivers/soundwire/bus.h                            |   6 -
 drivers/watchdog/Kconfig                           |  11 +
 drivers/watchdog/Makefile                          |   1 +
 drivers/watchdog/aaeon_mcu_wdt.c                   | 174 +++++++
 include/dt-bindings/clock/brcm,bcm6846-pmb.h       |  42 ++
 include/dt-bindings/power/brcm,bcm6846-pmb.h       |  12 +
 include/dt-bindings/reset/brcm,bcm6846-pmb.h       |  11 +
 include/linux/mfd/aaeon-mcu.h                      |  46 ++
 include/linux/mfd/arizona/core.h                   |   1 +
 include/linux/mfd/asus-transformer-ec.h            | 100 ++++
 include/linux/mfd/axp20x.h                         | 148 +++++-
 include/linux/mfd/bcm2835-pm.h                     |   9 -
 include/linux/mfd/bcmbca-pmb.h                     |  11 +
 include/linux/mfd/cs42l43-regs.h                   |  15 +
 include/linux/mfd/cs42l43.h                        |   1 -
 include/linux/mfd/da9052/da9052.h                  |   1 +
 include/linux/mfd/kempld.h                         |  12 -
 include/linux/mfd/loongson-se.h                    |   8 +-
 include/linux/mfd/mt6358/core.h                    |   2 +-
 include/linux/mfd/rz-mtu3.h                        |   7 +-
 include/linux/mfd/ti_am335x_tscadc.h               |   7 -
 include/linux/mfd/tps65219.h                       |   8 +-
 include/linux/mfd/tps65910.h                       |   2 +-
 include/linux/regulator/db8500-prcmu.h             |  38 --
 include/linux/soundwire/sdw.h                      |  26 +
 272 files changed, 6492 insertions(+), 2167 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/embedded-controller/asus,tf201-ec-pad.yaml
 create mode 100644 Documentation/devicetree/bindings/mfd/aaeon,srg-imx8p-mcu.yaml
 create mode 100644 Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
 delete mode 100644 Documentation/devicetree/bindings/mfd/atmel-smc.txt
 create mode 100644 Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
 create mode 100644 Documentation/devicetree/bindings/mfd/hisilicon,hi6220-reboot-mode.yaml
 create mode 100644 Documentation/devicetree/bindings/mfd/marvell,ap806-cp110-system-controller.yaml
 create mode 100644 Documentation/devicetree/bindings/mfd/nokia,retu.yaml
 delete mode 100644 Documentation/devicetree/bindings/mfd/retu.txt
 create mode 100644 Documentation/hwmon/bcm_pmb_pvtmon.rst
 create mode 100644 drivers/clk/bcm/clk-bcmbca-pmb.c
 create mode 100644 drivers/gpio/gpio-aaeon-mcu.c
 create mode 100644 drivers/hwmon/bcm_pmb_pvtmon.c
 create mode 100644 drivers/input/keyboard/asus-transformer-ec-keys.c
 create mode 100644 drivers/input/serio/asus-transformer-ec-kbc.c
 create mode 100644 drivers/leds/leds-asus-transformer-ec.c
 create mode 100644 drivers/mfd/aaeon-mcu.c
 create mode 100644 drivers/mfd/asus-transformer-ec.c
 create mode 100644 drivers/mfd/bcmbca_pmc3_pmb.c
 create mode 100644 drivers/mfd/zte-zx297520v3-crm.c
 create mode 100644 drivers/pmdomain/bcm/bcmbca-pmb.c
 create mode 100644 drivers/power/supply/asus-transformer-ec-battery.c
 create mode 100644 drivers/power/supply/asus-transformer-ec-charger.c
 delete mode 100644 drivers/regulator/db8500-prcmu.c
 delete mode 100644 drivers/regulator/dbx500-prcmu.c
 delete mode 100644 drivers/regulator/dbx500-prcmu.h
 create mode 100644 drivers/reset/reset-bcmbca-pmb.c
 create mode 100644 drivers/watchdog/aaeon_mcu_wdt.c
 create mode 100644 include/dt-bindings/clock/brcm,bcm6846-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm6846-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm6846-pmb.h
 create mode 100644 include/linux/mfd/aaeon-mcu.h
 create mode 100644 include/linux/mfd/asus-transformer-ec.h
 create mode 100644 include/linux/mfd/bcmbca-pmb.h
 delete mode 100644 include/linux/regulator/db8500-prcmu.h

-- 
Lee Jones
