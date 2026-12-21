Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878960;
	b=zR1dLntdTFnMZCAtShY/JducW5xGhhmqO1cwcyPhNZo35qnoAYOrWYbmceIYn7+nCT6/
	 PPonxtXyvmeKQq77/g8o87TNOTY4q8MHghT8GV9hqY7fQEChnRqJ6sqD4q4IztB0aw8tP
	 zHIiU2XgCEjnJxPNyYeZ64Ci9Zy9/IU9uFzGLNM2mIvWta6dee3DvMU4BRdP5cPpKLmy1
	 adsbpzuO5MBAPJog3jQGpntELrRi074GqpkJAt30xDSsJxabHcVHR+f6Sa8/YiaKdnbS6
	 fN1F7zGGAuSfr8WmjnmCCwbEIrcc5sXSEEc8szjDZmYYjp+jj4VuhVhYMtDwvIWZhHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878960;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xbRp3krVL3ev16/T8AvweahcGrqdubjX6sb0fi1Dhc4=;
	b=iSP7Lm1+4qh0Aa1mBj/O+Zw7UT6rn2zA0s9QyKIalmzr/3Qjp1NJrLCQy3onkGRi1UrM
	 nlz/MHRdypbK2Wf3cBYbCXAt8Mj7A/ML9gQIWLNna3Jvqw+Q8hvgpHPS0OlIiPD1/NDrh
	 jzlkSF1GGP+LN//5a+lxZOvaWr/APPFMFfB90X3v0wF2U5f397RQz1gsePScIgB/bpr5c
	 IMXjxfAlS4AtyFOaAYyfk57/PeZyqizQF+LRRqeRNrYdZYxMpkJGJX/bW2TTGiyTmq+LU
	 flTBcUmKh4ea7S84FzUvWd7TEjDttg0rqVs9OGqw8DPxDh3dRaPJNhZ6R+TZ0GLoumA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2qt1bd9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC376606AB00
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2qt1bd9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9F81F000D9;
	Mon, 21 Dec 2026 18:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878960;
	bh=xbRp3krVL3ev16/T8AvweahcGrqdubjX6sb0fi1Dhc4=;
	h=From:To:Cc:Subject:Date;
	b=j2qt1bd9ktoorn1KIcflyV40r9E/p7oEvLI11vR7DY4m/49RtqFIlJIXTslgUJAG7
	 qiFlvsYMk349LppcPmF2RcsgeIyoDlg773q8bc/Ctvx4INX9cqs85zsDYj8u7RRssz
	 ASeuM4zAKQwuhpNVqwOVzcmpNcVUD7Cvdr+fJf23MPfMkle1oeM9FyjTel9bdSXKou
	 3lF5BTWviuLl+V60qtwzO1cAb48FoDuIJUyEEKCswdAMIBcsjIH1DO2gb2ONsorfa+
	 ZWnkIcx4LRKwtB0ojDSH6sF72/qkw7SJG9UFQarP1UWYvh3T4iMhndODjFSqqoZ7y4
	 z25n7rnuDQrUA==
From: Mark Brown <broonie@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>
Subject: [GIT PULL] regulator: Updates for v7.5
Message-Id: <179787892732.830165.12384671611339605562.b4-pr@b4>
Date: Mon, 21 Dec 2026 18:48:47 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=15166; i=broonie@kernel.org;
 h=from:subject:message-id; bh=7PYp/5F1BxOntlbcuX8sVJio/jx/mn8xG7agRYMU0WU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLI1S9aaxNwwm6l2ktX97C/NU013HY90soknuPVoBdXuZ
 bjgohzeUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgInMns7wz2KSoA3rh0Xrz90M
 Xinuy8z69LHikqcFWh7+LhcyPW74HGH4p5i78tXB/RoGnEurO8+eDHO508IY0bZ/z1oprYCpmvK
 fGAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git tags/regulator-v7.5

for you to fetch changes up to e6581ea5f055e3bdbe2d8333c477f8c4f939e49f:

  regulator: aat2870: Duplicate regulator data per device (2026-12-15 15:53:59 +0000)

----------------------------------------------------------------
regulator: Updates for v7.5

Along with the wave of minor bug fixes and improvements we're seeing
everywhere we've got quite a large collection of new drivers this time
around, and a couple of API improvements as well.

 - An API which allows consumers to add a delay after power up if and
   only if the regulator is powered on, reducing startup times if the
   supply is already on.
 - Helpers for voltage selectors that cover two registers.
 - Support for Mediatek MT6373, Qualcomm LCDB, PM660, PM6450, PM8550B
   and PMI8998, Texas Instruments LM51772, Willsemi WL2868C and X-Powers
   AXP318W.

This has also pulled in an MFD tag as a dependency for the X-Powers
driver, and you will also see one modify/delete conflict with mfd in
drivers/regulator/dbx500-prcmu.c due to that driver being removed by MFD
after some of the cleanups updated it.  There's one power supply change
as well, that came along with the Qualcomm USB regulator drivers that
were added.

----------------------------------------------------------------
Andre Przywara (3):
      dt-bindings: mfd: x-powers,axp152: Document AXP318W
      mfd: axp20x: Add support for AXP318W PMIC
      regulator: axp20x: add support for the AXP318W

AngeloGioacchino Del Regno (2):
      regulator: dt-bindings: Document MediaTek MT6373 PMIC Regulators
      regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators

Brian Masney (1):
      regulator: convert to subsys_platform_driver()

Chen-Yu Tsai (1):
      regulator: core: Add "enable and wait" functions

Chengyu Liu (1):
      regulator: disable disable_work for good in regulator_unregister()

Cong Nguyen (2):
      regulator: qcom-labibb: print the real error when registration fails
      regulator: qcom-labibb: use the platform device in dev_err_probe()

Daniel Almeida (1):
      rust: regulator: remove devm_enable() and devm_enable_optional()

David Heidelberg (4):
      regulator: dt-bindings: qcom,usb-vbus-regulator: Add pmi8998 and pm660
      regulator: qcom_usb_vbus: Fix the MODULE_LICENSE() string
      regulator: qcom_usb_vbus: Add support for pmi8998
      power: supply: qcom_smbx: Stop clearing software control select

Dmitry Baryshkov (2):
      regulator: dt-bindings: add Qualcomm LCDB regulator
      regulator: add Qualcomm LCDB driver

Dmitry Torokhov (6):
      regulator: devres: release enable GPIO on devres_alloc() failure
      regulator: arizona-ldo1: fix OF node leak on enable GPIO error
      regulator: arizona: always parse device tree properties
      regulator: arizona: stop using platform data for init_data
      regulator: arizona: simplify Device Tree property parsing
      regulator: arizona-ldo1: clean up coding style

Eric Yun Lin Chiang (1):
      regulator: qcom_spmi: Initialise OCP work before requesting its IRQ

Haowen Tu (1):
      ASoC: pcm3168a: Leave cache-only mode before resetting on resume

Jerome Berclaz (1):
      regulator: tps65910: keep external control of always-on rails at shutdown

Jerome Brunet (2):
      mfd: axp20x: Constify axp313 and axp717 cells
      mfd: axp20x-i2c: Fix i2c instantiation

Jesse Casco (1):
      regulator: qcom-rpmh: Don't overwrite the initial mode with the boot readback

Jiale Yao (1):
      regulator: core: flush deferred disables before suspend

Jiawen Liu (2):
      regulator: fp9931: handle no-PM cleanup registration failure
      regulator: fp9931: fail probe if runtime PM setup fails

Konrad Dybcio (2):
      regulator: dt-bindings: qcom,rpmh: Add PM6450
      regulator: qcom-rpmh: Add PM6450 support

Lee Jones (15):
      regulator: irq_helpers: Clear caller handle in regulator_irq_helper_cancel()
      regulator: arizona-ldo1: Avoid double gpiod_put() on enable GPIO
      regulator: core: Flush delayed disable_work before releasing supply in regulator_unregister()
      regulator: arizona-micsupp: Cancel check_cp_work on device teardown
      regulator: core: Hold supply device reference until constraints are resolved in regulator_resolve_supply()
      regulator: core: Use ktime_get_boottime() in set_machine_constraints()
      regulator: bq257xx: Propagate GPIO error in bq257xx_reg_dt_parse_gpio()
      regulator: tps6594-regulator: Fix LDO4 n_voltages in tps6594_ldo_regs
      regulator: max8907: Avoid NULL idata dereference in max8907_regulator_probe()
      regulator: rt6190: Check pm_runtime_resume_and_get() return value in rt6190_out_enable()
      regulator: tps65910: Fix OOB read and bit shift in external sleep config
      regulator: tps6594-regulator: Use dedicated handler for external regulator IRQs
      regulator: tps6594-regulator: Bind IRQ resources to child platform device
      regulator: of: Guard against NULL device_node in of_regulator_bulk_get_all()
      regulator: aat2870: Duplicate regulator data per device

Mark Brown (15):
      sy7636a: power the panel only during updates
      regulator: qcom: enable display card support on SM8150 HDK
      regulator: Fix teardown races, reference counting, and error handling
      regulator: core: Add "enable and wait" functions
      regulator: Add TI LM51772 buck-boost voltage regulator
      regulator: Merge up fixes
      regulator: add the Will Semiconductor WL2868C camera PMIC
      regulator: qcom_usb_vbus: support PM8550B
      regulator: Enable Qualcomm VBUS block on PMI8998 and PM660
      regulator: arizona: clean up Device Tree and platform data handling
      regulator: dt-bindings: maxim,max8907: for Mark
      regulator: Merge MFD dependencies for AXP318W
      regulator: Add support for MediaTek MT6373 SPMI PMIC regulators
      regulator: tps6594-regulator: Fix external IRQ handler and devres binding
      regulator: RPMH regulator support for PM6450

Neil Armstrong (2):
      regulator: dt-bindings: qcom,usb-vbus-regulator: document PM8550B
      regulator: qcom_usb_vbus: add PM8550B support

Pablo Mazzini (6):
      regulator: sy7636a: fix the chip name
      regulator: sy7636a: add VCOM voltage control
      regulator: sy7636a: wait for power good on enable
      regulator: sy7636a: don't wait for power good if already on
      regulator: sy7636a: bind to the I2C device directly
      hwmon: sy7636a: read the temperature only while the rails are on

Paul Louvel (3):
      regulator: dt-bindings: Add TI LM51772 support
      regulator: core: Support regulators where the voltage selector spans two registers
      regulator: Add TI LM51772 support

Peng Fan (1):
      regulator: Convert to subsys_platform_driver()

Pengpeng Hou (1):
      regulator: qcom-refgen: select the MMIO regmap backend

Qianhui Xu (2):
      regulator: dt-bindings: willsemi,wl2868c: add the WL2868C camera PMIC
      regulator: willsemi,wl2868c: add the WL2868C camera PMIC driver

Robert Ijtsma (1):
      regulator: qcom-rpmh: support XOB-configured LDO and SMPS rails via cmd-db

Surendra Singh Chouhan (1):
      regulator: sgm3804: handle gpiod_get_value_cansleep() error returns

Svyatoslav Ryhel (3):
      regulator: dt-bindings: maxim,max8907: Convert to DT schema
      regulator: dt-bindings: maxim,max8907: Document LED support
      regulator: dt-bindings: maxim,max8907: Document io-channel-cells property

Thomas Fourier (1):
      regulator: dbx500: Prevent double free in ux500_regulator_debug_init()

Tian Xuechen (1):
      regulator: act8865: Tie the power-off handler to the PMIC

Tuo Li (1):
      regulator: core: Fix NULL pointer dereference in regulator_ena_gpio_request()

Xu Rao (2):
      regulator: tps6287x: Supply range data during registration
      regulator: vctrl: Calculate OVP delay before updating selector

Yaohan Li (1):
      regulator: qcom-labibb: stop the recovery workers on teardown

Yuanfu Xie (1):
      regulator: rpi-panel-attiny: set regmap before registering regulator

Zhu Jun (2):
      regulator: tps65023: Check the I2C voltage control setup error
      regulator: qcom_usb_vbus: Check the VBUS control source update

 .../devicetree/bindings/mfd/x-powers,axp152.yaml   |  29 +-
 .../devicetree/bindings/regulator/max8907.txt      |  69 --
 .../bindings/regulator/maxim,max8907.yaml          | 290 +++++++
 .../regulator/mediatek,mt6373-regulator.yaml       | 130 +++
 .../bindings/regulator/qcom,pm8150l-lcdb.yaml      |  81 ++
 .../bindings/regulator/qcom,rpmh-regulator.yaml    |  25 +
 .../regulator/qcom,usb-vbus-regulator.yaml         |  62 +-
 .../devicetree/bindings/regulator/ti,lm51772.yaml  | 230 ++++++
 .../bindings/regulator/willsemi,wl2868c.yaml       |  99 +++
 MAINTAINERS                                        |  13 +
 drivers/hwmon/Kconfig                              |   2 +-
 drivers/hwmon/sy7636a-hwmon.c                      |  64 +-
 drivers/mfd/Kconfig                                |  10 -
 drivers/mfd/axp20x-i2c.c                           |  26 +-
 drivers/mfd/axp20x-rsb.c                           |   1 +
 drivers/mfd/axp20x.c                               |  93 ++-
 drivers/mfd/simple-mfd-i2c.c                       |  11 -
 drivers/power/supply/qcom_smbx.c                   |  14 -
 drivers/regulator/88pm8607.c                       |  13 +-
 drivers/regulator/Kconfig                          |  49 +-
 drivers/regulator/Makefile                         |   4 +
 drivers/regulator/aat2870-regulator.c              |  43 +-
 drivers/regulator/act8865-regulator.c              |  17 +-
 drivers/regulator/arizona-ldo1.c                   | 107 +--
 drivers/regulator/arizona-micsupp.c                |  66 +-
 drivers/regulator/as3711-regulator.c               |  13 +-
 drivers/regulator/axp20x-regulator.c               | 319 ++++++-
 drivers/regulator/bq257xx-regulator.c              |  20 +-
 drivers/regulator/core.c                           | 197 ++++-
 drivers/regulator/da903x-regulator.c               |  13 +-
 drivers/regulator/da9052-regulator.c               |  13 +-
 drivers/regulator/da9055-regulator.c               |  13 +-
 drivers/regulator/da9062-regulator.c               |  13 +-
 drivers/regulator/da9063-regulator.c               |  13 +-
 drivers/regulator/dbx500-prcmu.c                   |  13 +-
 drivers/regulator/devres.c                         |   6 +-
 drivers/regulator/fixed.c                          |  13 +-
 drivers/regulator/fp9931.c                         |  10 +-
 drivers/regulator/gpio-regulator.c                 |  13 +-
 drivers/regulator/helpers.c                        |  67 +-
 drivers/regulator/irq_helpers.c                    |   2 +-
 drivers/regulator/lm51772-regulator.c              | 913 +++++++++++++++++++++
 drivers/regulator/lp8788-buck.c                    |  13 +-
 drivers/regulator/max77693-regulator.c             |  13 +-
 drivers/regulator/max8907-regulator.c              |  17 +-
 drivers/regulator/max8925-regulator.c              |  13 +-
 drivers/regulator/max8997-regulator.c              |  13 +-
 drivers/regulator/max8998.c                        |  13 +-
 drivers/regulator/mc13783-regulator.c              |  13 +-
 drivers/regulator/mc13892-regulator.c              |  13 +-
 drivers/regulator/mt6373-regulator.c               | 762 +++++++++++++++++
 drivers/regulator/of_regulator.c                   |   9 +-
 drivers/regulator/palmas-regulator.c               |  13 +-
 drivers/regulator/qcom-labibb-regulator.c          | 200 ++++-
 drivers/regulator/qcom-lcdb-regulator.c            | 494 +++++++++++
 drivers/regulator/qcom-rpmh-regulator.c            |  90 +-
 drivers/regulator/qcom_rpm-regulator.c             |  12 +-
 drivers/regulator/qcom_smd-regulator.c             |  12 +-
 drivers/regulator/qcom_spmi-regulator.c            |  10 +-
 drivers/regulator/qcom_usb_vbus-regulator.c        |  51 +-
 drivers/regulator/rc5t583-regulator.c              |  13 +-
 drivers/regulator/rpi-panel-attiny-regulator.c     |   4 +-
 drivers/regulator/rt6190-regulator.c               |   4 +-
 drivers/regulator/sgm3804-regulator.c              |  17 +-
 drivers/regulator/sy7636a-regulator.c              | 167 +++-
 drivers/regulator/tps6105x-regulator.c             |  13 +-
 drivers/regulator/tps6287x-regulator.c             |   2 +-
 drivers/regulator/tps65023-regulator.c             |   6 +-
 drivers/regulator/tps6507x-regulator.c             |  13 +-
 drivers/regulator/tps65090-regulator.c             |  13 +-
 drivers/regulator/tps65217-regulator.c             |  13 +-
 drivers/regulator/tps6586x-regulator.c             |  13 +-
 drivers/regulator/tps65910-regulator.c             |  53 +-
 drivers/regulator/tps6594-regulator.c              |  22 +-
 drivers/regulator/tps68470-regulator.c             |  12 +-
 drivers/regulator/twl-regulator.c                  |  12 +-
 drivers/regulator/twl6030-regulator.c              |  12 +-
 drivers/regulator/vctrl-regulator.c                |   2 +-
 drivers/regulator/wl2868c-regulator.c              | 301 +++++++
 drivers/regulator/wm8350-regulator.c               |  13 +-
 drivers/regulator/wm8400-regulator.c               |  13 +-
 include/linux/mfd/axp20x.h                         | 148 +++-
 include/linux/mfd/sy7636a.h                        |  34 -
 include/linux/regulator/consumer.h                 |  23 +-
 include/linux/regulator/driver.h                   |   4 +
 include/linux/regulator/mt6373-regulator.h         | 155 ++++
 rust/helpers/regulator.c                           |  18 +-
 rust/kernel/regulator.rs                           |  63 +-
 sound/soc/codecs/pcm3168a.c                        |   5 +-
 89 files changed, 5161 insertions(+), 967 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/regulator/max8907.txt
 create mode 100644 Documentation/devicetree/bindings/regulator/maxim,max8907.yaml
 create mode 100644 Documentation/devicetree/bindings/regulator/mediatek,mt6373-regulator.yaml
 create mode 100644 Documentation/devicetree/bindings/regulator/qcom,pm8150l-lcdb.yaml
 create mode 100644 Documentation/devicetree/bindings/regulator/ti,lm51772.yaml
 create mode 100644 Documentation/devicetree/bindings/regulator/willsemi,wl2868c.yaml
 create mode 100644 drivers/regulator/lm51772-regulator.c
 create mode 100644 drivers/regulator/mt6373-regulator.c
 create mode 100644 drivers/regulator/qcom-lcdb-regulator.c
 create mode 100644 drivers/regulator/wl2868c-regulator.c
 delete mode 100644 include/linux/mfd/sy7636a.h
 create mode 100644 include/linux/regulator/mt6373-regulator.h

-- 
Mark Brown <broonie@kernel.org>

