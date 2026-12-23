Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029251;
	b=GNCKWrIuLIqzL5n8GQ5YVfeKJ+7kpG7KqSAKotdma/4Rr7k8Qhl1PSodpATdZAbuY9Ow
	 y3jKiLb/Gd2qMfS/EnzH7SIxslY6qTgRnqlgvHJK/eM5wKl2z1OcFJFbdxxjmxmLj+0Cg
	 y4EAx/PlzG2Xl6um9X71wIeJU0q7+plpZCPGUDqkg0ZlTg4kzgJ/o0Zl1SxfYtaRT2lZA
	 MXAsBPsInDrGqOal+6aLI9aSwoPMJ9dRfF4v3WzUnw3ulzn+j1fCe8cc5OPdRjE9HAKJC
	 7sxDULs3x/Dog8UTLn+OS/SHUVtazY0M7Yow4ltLOoZqIckOMhg23ekejSdEYJsoUtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029251;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=sKIJJhtKpW8XV0UIsjCVrSn+B4Hb/Y4nsJDwCBuEWYA=;
	b=eKlrCf0+KRhrGOMLoccDrpcnIVRWNwRzgLCkLbz/a62obP7AwDbCBvirdBrZB+GJB+zw
	 iSx8KlcTzSYgiUy6msGtgiDi0Ky+//iiXyxHF/viUSQ274l7JECo3XVN6OkRLw5uzezPD
	 FsOLIqAcwoiHygpa550u/0IoyC+tJOoV9/8GVE6gn/WS0ryQMWBFj+JM+HO/heyOPeDCq
	 hu/56+iteLQYYTNG4mKnZGVEMziOkaFlUbF7cYZNY3byctSftIfEri68puyzwj0Q/Wxdw
	 6bbx3wO/dN4CF+Dy1FBvMG5nvF6GOcJt4I3XJf6AukpjEDo3rO4y01x5PkkwrdpM6dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTHRLQb1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5614A606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTHRLQb1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8E881F000D9;
	Wed, 23 Dec 2026 12:34:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029251;
	bh=sKIJJhtKpW8XV0UIsjCVrSn+B4Hb/Y4nsJDwCBuEWYA=;
	h=Date:From:To:Cc:Subject;
	b=WTHRLQb1S3kXfIMUAGJiQ60GNmTHjsjble97KHjC8/SlYxutJCw8dsgcHMirjsGv6
	 WqHE91Nk6fL0YcrqnwY0u86ttmygdLcwMMajFWSnZ+AeRMeaE2uw+VhlQIk2LXmNn4
	 dNUVOw7/OCSodri6sJuCuLmTzBc0H+o3gmjUaboiP4qi5X04yC5SxeMBtgp+w537kS
	 8pQzeHwODqIJYRqcamUve+qQD9kBNYmKiVSiYuwri6l/jO7gt3PnPa4v+sOSpUFMxF
	 gnyjsM1VZOVQSeC9lba0qkB9nSyFFVjYD1Qw8QLVQGe6WZe6bTx/WgPGXRybQD68Lq
	 /+jqwtvX/pagw==
Date: Wed, 23 Dec 2026 12:34:06 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Pavel Machek <pavel@ucw.cz>
Subject: [GIT PULL] LEDs for v7.5
Message-ID: <20261223123406.GG13269@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Good afternoon Linus,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  leds-next-7.5

for you to fetch changes up to 811324a0480318c72c662f66b2f895998ded4be7:

  leds: flash: qcom: Add PMI632 flash subtype (2026-12-16 11:43:06 +0000)

----------------------------------------------------------------
Akshat Rawat (1):
      leds: class-flash: Use sysfs_emit() instead of sprintf()

Alexander Kurz (2):
      leds: mc13783: Use unified device property API
      leds: leds-mc13783: Enable driver for deferred probe

Alexander Sverdlin (3):
      leds: trigger: netdev: Put netdev on activate error path
      leds: trigger: netdev: Fix sysfs_update_group() races
      leds: trigger: netdev: Report invalid interval to user space

Andy Shevchenko (1):
      leds: mlxcpld: Unify the close of the comment block

Armin Wolf (9):
      leds: class: Constify sysfs attributes
      leds: multicolor: Constify sysfs attributes
      leds: flash: Constify sysfs attributes
      leds: class: Create "brightness_hw_changed" attribute atomically
      leds: class: Fix race condition when creating the device
      leds: class: Access brightness_hw_changed exactly once
      leds: class: Use correct type for brightness_hw_changed field
      leds: class: Split led_classdev_register_ext()
      leds: Support custom sysfs groups on multicolor and flash LEDs

Arnd Bergmann (1):
      leds: asus-aura-scsi: Add CONFIG_SCSI_DH dependency

Arthur Crepin Leblond (3):
      leds: lp55xx: Add program and mux base pages to the device config
      leds: leds-lp5569: Place the LED mapping table in the lower half of the SRAM
      Documentation: leds: lp55xx: Add an LP5569 example

Cong Nguyen (3):
      leds: flash: tps6131x: Put the LED child node reference
      leds: sgm3140: Put the child node reference on success
      leds: rt4505: Put the child node reference

Danish Khateeb (1):
      leds: tca6507: Fix use-after-free on unbind

Dmitry Ilvokhin (1):
      leds: pwm: Switch to __nonnull_args() macro

Flavio Amieiro (2):
      dt-bindings: leds: Add issi,is31fl3206 to leds-is31fl32xx
      leds: is31f132xx: Add support for is31fl3206

George Neacsu (1):
      leds: flash: leds-qcom-flash: Release all V4L2 flash devices

Gu Bin (1):
      tools/leds/uledmon: Reject device names that are too long

Joseph Telaak (11):
      leds: rgb: ktd202x: Fix the flash period of short blinks on 32 bit
      leds: rgb: ktd202x: Fix an out-of-bounds read with unused channels
      leds: rgb: ktd202x: Never program an on time of zero
      leds: rgb: ktd202x: Fix a division by zero with long blinks
      leds: rgb: ktd202x: Keep the unlit colors of a blinking LED off
      dt-bindings: leds: kinetic,ktd202x: Add Etek ET6326
      leds: rgb: ktd202x: Add Etek ET6326 support
      leds: rgb: ktd202x: Add hardware pattern support
      leds: rgb: ktd202x: Limit the LED current to led-max-microamp
      leds: rgb: ktd202x: Fail the probe when the chip does not answer
      leds: rgb: ktd202x: Don't let a blinking LED retime another one

Konrad Dybcio (2):
      dt-bindings: leds: qcom,spmi-flash-led: Add PMI632
      leds: flash: qcom: Add PMI632 flash subtype

Krzysztof Kozlowski (1):
      dt-bindings: leds: ti,lm36922: Correct filename to match convention

Lee Jones (21):
      leds: lm3532: Propagate error from devm_regulator_get()
      leds: lm3532: Use dev_err_probe() when lm3532_parse_node() fails
      leds: trigger: netdev: Hold RTNL lock across hw_control_get_device() in activate
      leds: aw2013: Guard LED array index in aw2013_probe_dt()
      leds: pca955x: Take a reference on the child firmware node
      leds: lp50xx: Guard sub-LED count in lp50xx_probe_dt()
      leds: trigger: netdev: Serialise work cancellation and state updates
      leds: sgm3140: Replace powerdown timer with delayed work
      leds: sgm3140: Cancel powerdown work via devres after LED unregistration
      leds: class: Initialise trigger_lock before exposing sysfs attributes
      leds: class: Unlock led_access before unregistering device on error
      leds: aat1290: Retain child device_node reference for device lifetime
      leds: aat1290: Prevent out-of-bounds read in aat1290_brightness_to_intensity()
      leds: flash: Avoid divide-by-zero in led_clamp_align()
      leds: lm3532: Validate LED string indices in lm3532_parse_node()
      leds: lm3532: Clamp full-scale current to minimum bound
      leds: aat1290: Avoid leaking devres pinctrl handles on strobe source changes
      leds: aw2013: Unlock chip mutex before registering LEDs
      leds: is31fl32xx: Clamp channel current limit in is31fl3293_reset()
      leds: flash: Terminate sysfs_groups array with NULL
      leds: lm3692x: Use devm_mutex_init() to avoid premature mutex destruction

Liang Haowen (1):
      leds: asus-aura-scsi: Add ASUS Aura RGB LED driver for ROG NVMe enclosures

Lin Tzu Yang (1):
      leds: trigger: tty: Fix overflow in ttyname show

Nguyen Minh Tien (1):
      dt-bindings: leds: sun50i-a100: Add Allwinner A733 compatible

Nikolai Dokutovich (1):
      leds: led-class-flash: Fix the parameter name in the 'led_set_flash_duration' doc

Pawel Zalewski (1):
      leds: nic78bx: Use named initializers for acpi_device_id

Pengpeng Hou (5):
      leds: pca995x: Select REGMAP_I2C
      leds: lp5860: Select REGMAP_SPI for the SPI interface
      leds: lm3697: Select REGMAP_I2C
      leds: aw200xx: Select REGMAP_I2C
      leds: an30259a: Select REGMAP_I2C

Peter LaDow (4):
      leds: rgb: lp5860: Fix off-by-one bounds checks for LED channels
      dt-bindings: leds: ti,lp5860: Document I2C interface
      leds: rgb: lp5860: Consolidate common probe setup in lp5860_device_init()
      leds: rgb: lp5860: Add I2C interface support

Priyanka Mani (1):
      leds: ledtrig-tty: Fix memory leak in ttyname_store() on timeout

Roman Vivchar (1):
      dt-bindings: leds: irled: pwm-ir-tx: Add power supply support

Rosen Penev (1):
      leds: is31fl32xx: Fix NULL pointer dereference when binding via I2C ID table

Siqi Chen (1):
      leds: as3668: Propagate chip ID read errors

Svyatoslav Ryhel (4):
      dt-bindings: leds: skyworks,aat1290: Document AAT1270 Current Regulator for Flash LEDs
      dt-bindings: leds: skyworks,aat1290: Document FLINH pin
      leds: aat1290: Add support for AAT1270 Current Regulator for Flash LEDs
      leds: Add driver for MAX8907 LED cell

Vadim Pasternak (1):
      leds: mlxreg: Fix missing fan LEDs on systems reporting a unit count

Wayne Ho (2):
      Documentation: ABI: leds: Drop stale gpio trigger reference for inverted
      Documentation: ABI: leds: Document timer, heartbeat and activity attributes

Wentao Liang (1):
      leds: netxbig: Fix platform device reference leak on successful probe

Xu Rao (1):
      leds: pwm: Fix active-low brightness with default-state keep

Yige Jiang (1):
      leds: pwm-multicolor: Manage the multi-led node reference

Yuanfu Xie (1):
      leds: lp55xx: Set each->chip before registering the LED

Zhu Jun (1):
      leds: pca963x: Preserve SMBus errors in power management callbacks

Ziheng Wei (1):
      leds: lm3642: Fix container_of() member confusion in pin attributes

 Documentation/ABI/testing/sysfs-class-led          |  73 ++-
 .../ABI/testing/sysfs-class-led-trigger-oneshot    |  29 --
 .../bindings/leds/allwinner,sun50i-a100-ledc.yaml  |   1 +
 .../devicetree/bindings/leds/irled/pwm-ir-tx.yaml  |   4 +
 .../devicetree/bindings/leds/kinetic,ktd202x.yaml  |  15 +-
 .../devicetree/bindings/leds/leds-is31fl32xx.txt   |   1 +
 .../devicetree/bindings/leds/leds-lp5860.yaml      |  44 ++
 .../bindings/leds/qcom,spmi-flash-led.yaml         |   1 +
 .../devicetree/bindings/leds/skyworks,aat1290.yaml |  13 +-
 .../leds/{ti.lm36922.yaml => ti,lm36922.yaml}      |   2 +-
 Documentation/leds/index.rst                       |   1 +
 Documentation/leds/leds-ktd202x.rst                |  51 ++
 Documentation/leds/leds-lp55xx.rst                 |  24 +
 drivers/leds/Kconfig                               |  14 +
 drivers/leds/Makefile                              |   1 +
 drivers/leds/flash/leds-aat1290.c                  | 109 +++-
 drivers/leds/flash/leds-qcom-flash.c               |  30 +-
 drivers/leds/flash/leds-rt4505.c                   |   3 +-
 drivers/leds/flash/leds-sgm3140.c                  |  36 +-
 drivers/leds/flash/leds-tps6131x.c                 |   9 +
 drivers/leds/led-class-flash.c                     | 172 ++++---
 drivers/leds/led-class-multicolor.c                |  39 +-
 drivers/leds/led-class.c                           | 246 ++++++---
 drivers/leds/leds-as3668.c                         |   7 +-
 drivers/leds/leds-aw2013.c                         |  57 ++-
 drivers/leds/leds-is31fl32xx.c                     |  57 ++-
 drivers/leds/leds-lm3532.c                         |  33 +-
 drivers/leds/leds-lm3642.c                         |   4 +-
 drivers/leds/leds-lm3692x.c                        |   6 +-
 drivers/leds/leds-lp50xx.c                         |   8 +
 drivers/leds/leds-lp5523.c                         |   4 +
 drivers/leds/leds-lp5569.c                         |  53 +-
 drivers/leds/leds-lp55xx-common.c                  |  16 +-
 drivers/leds/leds-lp55xx-common.h                  |   6 +
 drivers/leds/leds-lp8501.c                         |   2 +
 drivers/leds/leds-max8907.c                        |  99 ++++
 drivers/leds/leds-mc13783.c                        |  37 +-
 drivers/leds/leds-mlxcpld.c                        |   8 +-
 drivers/leds/leds-mlxreg.c                         |  24 +-
 drivers/leds/leds-netxbig.c                        |  74 +--
 drivers/leds/leds-nic78bx.c                        |   2 +-
 drivers/leds/leds-pca955x.c                        |  19 +-
 drivers/leds/leds-pca963x.c                        |  16 +-
 drivers/leds/leds-pwm.c                            |  13 +-
 drivers/leds/leds-tca6507.c                        |  20 +-
 drivers/leds/leds.h                                |   3 +
 drivers/leds/rgb/Kconfig                           |  29 +-
 drivers/leds/rgb/Makefile                          |   2 +
 drivers/leds/rgb/leds-asus-aura-scsi.c             | 404 +++++++++++++++
 drivers/leds/rgb/leds-ktd202x.c                    | 570 +++++++++++++++++----
 drivers/leds/rgb/leds-lp5860-core.c                |  43 +-
 drivers/leds/rgb/leds-lp5860-i2c.c                 | 121 +++++
 drivers/leds/rgb/leds-lp5860-spi.c                 |  40 +-
 drivers/leds/rgb/leds-lp5860.h                     |   2 +-
 drivers/leds/rgb/leds-pwm-multicolor.c             |  31 +-
 drivers/leds/trigger/ledtrig-netdev.c              | 124 +++--
 drivers/leds/trigger/ledtrig-tty.c                 |   6 +-
 include/linux/led-class-flash.h                    |   7 +-
 include/linux/leds.h                               |   2 +-
 include/linux/mfd/max8907.h                        |   2 +-
 tools/leds/uledmon.c                               |   6 +
 61 files changed, 2212 insertions(+), 663 deletions(-)
 rename Documentation/devicetree/bindings/leds/{ti.lm36922.yaml => ti,lm36922.yaml} (97%)
 create mode 100644 Documentation/leds/leds-ktd202x.rst
 create mode 100644 drivers/leds/leds-max8907.c
 create mode 100644 drivers/leds/rgb/leds-asus-aura-scsi.c
 create mode 100644 drivers/leds/rgb/leds-lp5860-i2c.c

-- 
Lee Jones
