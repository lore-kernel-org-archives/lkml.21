Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281493;
	b=1pGaXZm36bwDLe7D2xazhBYWfV8vUX9poCJEU0NpgO0OM8QfofsBFMlTzCnvLEy9jYAD
	 MvKosBV2iBMqrEtuQFEOwtgUlcru0UyXgMXw6SOc8B5KFnXzS/U4yKC9xygWFBevsBY/Y
	 J5LhCqizOFC5Ii17xIQgVP9vW4JRCT4fembKuJU0cN7ha5r5DDfX/9Xk3nU0qI9gDrMhT
	 98TEtsd3kQqY8ugP04UCmsBr4Sk1pkyG+kTKv8KNAw+9xhA7UBU0rj5CUlml3OJGtA3/O
	 Uiba25eB7sVRKRLD8D611rsfvKyPGvA5KxYlajHWuWzlvCoaF8tk1O9G+fhNb2voWXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281493;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=QZQ8uWh2F6YJlCSdUlTEbrJhpcdEdKOHK0KNvkmUqOY=;
	b=Mmvf4PXsp7vofNohCOyK+iId5fk7dawoHpBGU0fYZdsYrVZgNLr42tFFVCs6mzV1FT9y
	 hbjr+aXGiuQXSbYUtZQExqxvhkUDuRyagMYhgF1OsWywSrZSJFHmRWorRcELSxD4UMOCE
	 Fnrs4z/8sLhW/9QzDNKOk6YTSEa/+t8rYu35VImFz7k5uLKHoscIVSYhIFW85ddz8ggPX
	 08XiliIIgKqrQUF7s2ozAmE1p/B5iJFzemBIhWibFuMzPiHgb1Z4e5hOT8U+ir8F9C4mA
	 pZuCofs31bDK4gIafbAlM6zueMGvaktZLHS+uXakv4G0G8KXuo2HVHYhTh9EKyfaJrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGhYz5Ev;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832A1606A31D;
	Mon, 14 Dec 2026 20:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGhYz5Ev
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9B281F00936;
	Mon, 14 Dec 2026 20:51:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281493;
	bh=QZQ8uWh2F6YJlCSdUlTEbrJhpcdEdKOHK0KNvkmUqOY=;
	h=Date:From:To:Cc:Subject;
	b=LGhYz5Ev9+/o3sEEm2RLRHS6cPuIfqEWyfp2KrVN7oI+CxyTLRLHSusj+HhMO6Mxa
	 LvwdsZ8QV/+3RLW/+KP+LbpBOLa5NNEWxq9hhlTP9utAAYy3stbrxC8nf17cGQ1QeC
	 bIq7cwkBanhCwTyZk3AVn1Q2NEdklRZTWNSekfi02mDTPJt6jE8BJIeC4w2ghtkFfl
	 QyAJtzkE1BzFJBe5Je3ftlnMv0FPPl/s5p+SYq6DIwpgAgwRrZY9HIr4Z2779Dd89d
	 hs9JhOpnLPaQ4D+b60HyNI9AL4sGFw78cwFVWk4Ucd7nlQZqfDR5Bjg9qIkmYfhyU7
	 PqHX4URRPfrXw==
Date: Mon, 14 Dec 2026 14:51:30 -0600
From: Rob Herring <robh@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Saravana Kannan <saravanak@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [GIT PULL] Devicetree updates for v7.5
Message-ID: <20261214205130.GA2570604-robh@kernel.org>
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

Linus,

Please pull DT updates for v7.5.

Rob


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/robh/linux.git tags/devicetree-for-7.5

for you to fetch changes up to 5eff4d14b8b39ad211dfcec3bc9f97dcd1ad8747:

  of: address: Use pr_debug() for bad cell counts in address translation (2026-12-14 13:01:48 -0600)

----------------------------------------------------------------
Devicetree updates for v7.5:

DT core:
- Quiet some address translation errors to debug messages

- Add fw_devlink handling for GPIO, PWM, and clock nexus maps

- Add fw_devlink between PCI host bridge and root port supplies

- Simplify reserved memory handling to use early memory alloc

- Fix a stack overflow in of_parse_phandle_with_args_map()

- Fix an error path cleanup memory leak on changeset attach failure

- Drop the DT refcount underflow unit-tests

- Remove unit-test child node devices on driver unbind

- Add support for building DTBs with directory target rules

DT bindings:
- Convert AS3722 PMIC and ux500 USB to DT schema

- Add schemas for legacy i.MX display nodes, QCom PM8550B, and MT6572
  Mali

- Add Arm China STAR-MC1 and Cortex-M33 CPUs

- Split out simple dual-link DSI panels to separate schema

- Correct schemas to use hex address unit-address patterns

- Fix some property name typos in if/then schemas

- Add dependentRequired and dependentSchemas examples to example-schema

----------------------------------------------------------------
Abdurrahman Hussain (1):
      of/overlay: return ERR_PTR from dup_and_fixup_symbol_prop()

Chen-Yu Tsai (1):
      dt-bindings: usb: ti,usb8041: Fold in TI USB8020B

Danilo Krummrich (1):
      of: unittest: Remove refcount underflow tests

Ernest Van Hoecke (8):
      of: base: Fix stack overflow in of_parse_phandle_with_args_map()
      of: property: fw_devlink: Follow GPIO nexus maps
      of: property: fw_devlink: Report unsupported supplier linking
      of: unittest: Test fw_devlink with GPIO nexus maps
      of: property: fw_devlink: Follow PWM nexus maps
      of: unittest: Test fw_devlink with PWM nexus maps
      of: property: fw_devlink: Follow clock nexus maps
      of: unittest: Test fw_devlink with clock nexus maps

Etienne Tomiak (1):
      of: address: Use pr_debug() for bad cell counts in address translation

Fabio Estevam (1):
      dt-bindings: display: imx: Describe legacy display nodes

Gerard Marull-Paretas (2):
      dt-bindings: arm: cpus: Add Cortex-M33
      dt-bindings: arm: cpus: Add Arm China STAR-MC1

Hardeep Sharma (1):
      dt-bindings: soc: qcom,geni-se: Allow 1 or 2 address and size cells

Hugo Villeneuve (2):
      MAINTAINERS, mailmap: update Hugo Villeneuve's email address
      dt-bindings: update Hugo Villeneuve's email address

Kees Cook (1):
      dt-bindings: reserved-memory: ramoops: Update Kees's email

Krzysztof Kozlowski (2):
      dt-bindings: example-schema: Show example of dependentRequired and dependentSchemas
      dtc: dt-check-style: Check for closing bracket also on continued lines

Linus Walleij (1):
      dt-bindings: usb: ux500: Convert to DT schema

Manivannan Sadhasivam (1):
      of: property: Create devlink between PCI Host bridge and Root Port supplies

Marek Szyprowski (3):
      of: reserved_mem: group allocation helpers together
      of: reserved_mem: allocate and map the reserved_mem array early
      of: reserved_mem: Drop node_fixup, CMA can handle it internally again

Neil Armstrong (1):
      dt-bindings: usb: qcom,pmic-typec: document PM8550B

Rob Herring (Arm) (7):
      dt-bindings: Fix property name typos in if/then schemas
      kbuild: Convert %.dtb(o) targets to single target rules
      kbuild: Support directory targets for building DTBs
      dt-bindings: Use hex unit address patterns
      dt-bindings: power: Remove orphan mt6765-power.h include
      dt-bindings: display: Split out simple dual-link DSI panels
      MAINTAINERS: Add Marek Szyprowski as DT reserved-memory reviewer

Roman Vivchar (1):
      dt-bindings: gpu: arm,mali-utgard: add mt6572

Sasha Levin (1):
      of: reserved_mem: mark the early_memremap() array helpers __init

Selby Mashiki (1):
      of: overlay: fix device_node leak when attaching node to changeset fails

Shawn Guo (1):
      dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels

Thierry Reding (1):
      dt-bindings: mfd: as3722: Convert to json-schema

Tian Xuechen (1):
      of: unittest: Remove populated child devices on driver unbind

 .mailmap                                           |   1 +
 Documentation/devicetree/bindings/arm/cpus.yaml    |   2 +
 .../devicetree/bindings/clock/qcom,kpss-gcc.yaml   |   2 +-
 .../bindings/display/brcm,bcm2711-hdmi.yaml        |   2 +-
 .../bindings/display/imx/fsl,imx-fb-display.yaml   |  73 +++
 .../bindings/display/msm/dp-controller.yaml        |   2 +-
 .../display/panel/panel-simple-dsi-dual.yaml       |  72 +++
 .../bindings/display/panel/panel-simple-dsi.yaml   |   2 -
 .../bindings/display/xylon,logicvc-display.yaml    |   2 +-
 .../devicetree/bindings/dma/fsl,edma.yaml          |   2 +-
 .../embedded-controller/google,cros-ec.yaml        |   4 +-
 .../devicetree/bindings/example-schema.yaml        |  33 +-
 .../intel,ixp4xx-network-processing-engine.yaml    |   2 +-
 .../devicetree/bindings/gpio/gpio-mxs.yaml         |   4 +-
 .../devicetree/bindings/gpio/loongson,ls-gpio.yaml |   2 +-
 .../devicetree/bindings/gpu/arm,mali-utgard.yaml   |   1 +
 .../devicetree/bindings/hwmon/maxim,max31790.yaml  |   2 +-
 .../bindings/iio/adc/amlogic,meson-saradc.yaml     |   2 +-
 .../devicetree/bindings/iio/adc/st,stm32-adc.yaml  |   2 +-
 .../bindings/iio/adc/st,stm32-dfsdm-adc.yaml       |   6 +-
 .../devicetree/bindings/iio/adc/ti,ads7924.yaml    |   2 +-
 .../bindings/input/gpio-charlieplex-keypad.yaml    |   2 +-
 .../input/touchscreen/cypress,tt21000.yaml         |   2 +-
 .../bindings/media/mediatek,vcodec-encoder.yaml    |  12 +-
 .../devicetree/bindings/media/samsung,s5p-mfc.yaml |   2 +-
 .../ddr/jedec,sdram-channel.yaml                   |  12 +-
 .../bindings/memory-controllers/ingenic,nemc.yaml  |   2 +-
 .../memory-controllers/nvidia,tegra20-emc.yaml     |   4 +-
 .../devicetree/bindings/mfd/ams,as3722.yaml        | 276 ++++++++++++
 Documentation/devicetree/bindings/mfd/as3722.txt   | 214 ---------
 .../devicetree/bindings/mfd/st,stm32-lptimer.yaml  |   2 +-
 .../devicetree/bindings/mfd/st,stm32-timers.yaml   |   2 +-
 .../devicetree/bindings/misc/qcom,fastrpc.yaml     |   4 +-
 .../bindings/mmc/mmc-controller-common.yaml        |   2 +-
 .../bindings/net/cortina,gemini-ethernet.yaml      |   2 +-
 .../devicetree/bindings/pci/mediatek-pcie.yaml     |  12 +-
 .../bindings/phy/brcm,cygnus-pcie-phy.yaml         |   2 +-
 .../devicetree/bindings/phy/brcm,sata-phy.yaml     |   2 +-
 .../bindings/phy/socionext,uniphier-usb2-phy.yaml  |   2 +-
 .../bindings/regulator/as3722-regulator.txt        |  91 ----
 .../bindings/reserved-memory/ramoops.yaml          |   2 +-
 .../devicetree/bindings/serial/maxim,max310x.yaml  |   2 +-
 .../devicetree/bindings/serial/nxp,sc16is7xx.yaml  |   2 +-
 .../devicetree/bindings/soc/qcom/qcom,geni-se.yaml |   4 +-
 .../devicetree/bindings/sound/qcom,q6asm-dais.yaml |   2 +-
 .../bindings/sound/qcom,q6dsp-lpass-ports.yaml     |   2 +-
 .../devicetree/bindings/thermal/sprd-thermal.yaml  |   2 +-
 .../devicetree/bindings/usb/qcom,pmic-typec.yaml   |   1 +
 .../bindings/usb/stericsson,db8500-musb.yaml       |  79 ++++
 .../devicetree/bindings/usb/ti,usb8020b.yaml       |  69 ---
 .../devicetree/bindings/usb/ti,usb8041.yaml        |   5 +-
 .../devicetree/bindings/usb/ux500-usb.txt          |  50 ---
 MAINTAINERS                                        |   5 +-
 Makefile                                           |  40 +-
 drivers/of/address.c                               |   2 +-
 drivers/of/base.c                                  |   6 +
 drivers/of/fdt.c                                   |   3 -
 drivers/of/of_private.h                            |   2 -
 drivers/of/of_reserved_mem.c                       | 495 +++++++++------------
 drivers/of/overlay.c                               |  43 +-
 drivers/of/property.c                              |  82 +++-
 drivers/of/unittest-data/Makefile                  |   3 +
 drivers/of/unittest-data/tests-phandle.dtsi        |  81 ++++
 drivers/of/unittest.c                              | 125 ++++--
 include/dt-bindings/power/mt6765-power.h           |  14 -
 include/linux/of_reserved_mem.h                    |   2 -
 kernel/dma/contiguous.c                            |  17 +-
 scripts/Makefile.build                             |   7 +-
 scripts/Makefile.dtbs                              |   8 +-
 scripts/dtc/dt-check-style                         |  19 +-
 .../dt-style-selftest/bad/yaml-multi-close.yaml    |  13 +
 .../expected/yaml-multi-close.yaml.txt             |   1 +
 72 files changed, 1136 insertions(+), 919 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/imx/fsl,imx-fb-display.yaml
 create mode 100644 Documentation/devicetree/bindings/display/panel/panel-simple-dsi-dual.yaml
 create mode 100644 Documentation/devicetree/bindings/mfd/ams,as3722.yaml
 delete mode 100644 Documentation/devicetree/bindings/mfd/as3722.txt
 delete mode 100644 Documentation/devicetree/bindings/regulator/as3722-regulator.txt
 create mode 100644 Documentation/devicetree/bindings/usb/stericsson,db8500-musb.yaml
 delete mode 100644 Documentation/devicetree/bindings/usb/ti,usb8020b.yaml
 delete mode 100644 Documentation/devicetree/bindings/usb/ux500-usb.txt
 delete mode 100644 include/dt-bindings/power/mt6765-power.h
