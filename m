Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067629;
	b=eGaN3ZFoq1Owm5Sn9S/MuCmyMs5lWtCEyHoI1K4IQcltLoBq2z/1aflgq83/LYPC8z20
	 UeWkSA8TD9gbgM4JA06+pXwzjS7SN8AO98lfmHG4jTPjvE+p/N4VOCAJletTq84QgKFla
	 umPdPITo47t0kKvVcrny9rvtGeyvsLXUasoxffoU0qnL/m81Qnay4O03iFeU7sn56Makj
	 p6p+h+ThiddKB26Vd2SR/5Yy6ZgR6xYRil51s9oMecnJMCXKiqDc3dEefRufYnuJwWhRi
	 1nmOLrsNyNjwDKnq4I63V42BbK/n9Iecdruz32mkyeLWPwfsnojFq85GCXOXq8ClgEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067629;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:References:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=o8GFIQGPzYF9uqwwpmIQ9Tly6ljVsUQbAQ546aI9pqg=;
	b=qVJ8OOe8mXhxLadHxM1wxqn2swEvYeKBrhC1Fe4F3Fw+KYJoMw95eTq08yObYPXyLfOO
	 qUepm3wZzOBzlqOARC1C9kV/jWaWvbpdfHvuG+oJz9Li9znLYGc2O3ebRi4ZK9mjVgUXf
	 E0GW6j6nKAvCPILL+6crou0Ki2hhUycg9Fx4o9NjwgaPtb/Q5fHvj+Q1fgJkwCCADEc5B
	 N/OWaWSMUvtakcwmvR83RIFAkF5lRgMDRseSBpQdchKJWs7vQHXUryU++Dzd2+X2i0BAK
	 IeOkRqsApSiiTuhxWPYWSl8hFZYRf6sFZg4RA64aBQSrF+xSAnWyrgUROLpbjRWVIWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JC2tvsG1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A19606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JC2tvsG1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AACAF1F000DA;
	Wed, 23 Dec 2026 23:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067629;
	bh=o8GFIQGPzYF9uqwwpmIQ9Tly6ljVsUQbAQ546aI9pqg=;
	h=Date:From:To:Cc:Subject:References;
	b=JC2tvsG1jpLGRGFo/wYFfE27bR6Yk6cfMuojYxDludIr0r9A6hCEucozyGzkgGh3m
	 M4uzDbeqWWHYw8RYVcDVA0wxia9Jzo/VPrVXP5P8Mjm24Hkrh30PW31ytPjCAok0o9
	 Njw3D1puUF9CoFAGoKGWk4fC7B6W77yCwjZJOHvAPW6lwSDCoOuCxSuBDJBrFA/X2n
	 ZdJbOQa7ldTgNKJuxJPWqsDSd+mzoNjVVjv+yyoz2Wa5i+SPjGdlOtEp1eP8NyoADe
	 nXznGcxS6ADhVhLf40p+FPVd+U0eQ/ITwYaFPStsOG/yT58vX1KX9GozUowxK7dtpF
	 /ZWFcPLnZZ9Mg==
Date: Thu, 24 Dec 2026 00:13:45 +0100
From: Thomas Gleixner <tglx@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, x86@kernel.org
Subject: [GIT pull] irq/drivers for v7.5-rc1
References: <179806758089.2122741.8623621352650262847.tglx@fw13>
Message-ID: <179806758333.2122741.4325115060667017018.tglx@fw13>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Linus,

please pull the latest irq/drivers branch from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq-drivers-2026=
-12-23

up to:  c6fd6bc69baa: irqchip/riscv-imsic: Use the global config for ACPI fwn=
ode lookup


Updates for interrupt chip drivers:

  - Add a guard() variant for handling the entry/exit in chained interrupt
    handlers and bulk convert the users over.

  - Force synchronous probing for the RISCV APLIC to prevent shared state
    corruption on asynchronous probing.

  - Ensure that all write buffers are flushed on ATH79 devices.

  - Provide a mechanism to pass init time data for the init() callbacks of
    generic interrupt chips and the interrupt domain.

  - A new driver for the CS75XX peripheral interrupt controller.

  - A new driver for the TC9564 SoC MSIGEN chip.

  - A rather large update for the ARM GIC V5 driver to address an assorted
    pile of shortcomings.

  - The usual fixes and improvements all over the place.

Thanks,

	tglx

------------------>
Akshat Singh (3):
      dt-bindings: interrupt-controller: econet,en751221-intc: Allow up to 6 =
parent interrupts
      irqchip/econet-en751221: Chain the handler to all parent interrupts
      mips: dts: Connect the EcoNet EN751221 intc to IP2-IP6

Alex Elder (1):
      dt-bindings: interrupt-controller: Introduce toshiba,tc9564-msigen.yaml

Daniel Thompson (1):
      irqchip: Introduce TC9564 SoC MSIGEN support

Eliav Farber (5):
      irqchip/alpine-msi: Use SPDX-License-Identifier
      irqchip/alpine-msi: Drop redundant asm/msi.h include
      irqchip/alpine-msi: Add missing space after comma in GENMASK_ULL
      irqchip/alpine-msi: Fix format and wording of the registration debug pr=
int
      irqchip/alpine-msi: Add debug logging for MSI allocation

Fabio Estevam (1):
      irqchip/imx-irqsteer: Validate IRQ count before creating domain

Fil Dunsky (3):
      irqdomain: Pass temporary data to initialization callbacks
      dt-bindings: interrupt-controller: Add Cortina Systems CS7542 periphera=
l interrupt controller
      irqchip: Add Cortina Systems CS75xx peripheral interrupt controller

Fuad Tabba (6):
      irqchip/gic-v3-its: Order table zeroing before the GIC can see it
      irqchip/gic-v4.1: Clean the vPE table to PoC
      irqchip/gic-v3-its: Align sub-page ITTs to 256 bytes
      irqchip/gic-v3-its: Zero ITTs reused from the ITT pool
      irqchip/gic-v3-its: Free the page when gen_pool_add() fails
      irqchip/gic-v5: Clean a level 2 device table before making it valid

Guangshuo Li (2):
      irqchip/xilinx: Fix potential stale domain on initialization failure
      irqchip/qcom-mpm: Fix potential stale power domain on probe failure

Jia He (1):
      irqchip/gic-v3-its: Work around GIC-700/700T/720AE VMAPP errata

Jindong Yue (1):
      irqchip/imx-irqsteer: Allow building as module

Joshua Covington (1):
      irqchip/bcm2712-mip: Drop MSI_CHIP_FLAG_SET_ACK

Konrad Dybcio (1):
      irqchip/qcom-pdc: Handle ESPIs in qcom,pdc-ranges

Lorenzo Pieralisi (1):
      irqchip/gic-v3: Rename nmi to pseudo_nmi

Nicolai Buchwitz (1):
      irqchip/bcm2712-mip: Fix multi-MSI allocation for non-power-of-two coun=
ts

Peng Fan (4):
      genirq/chip: Add guard_chained_irq() cleanup helper
      irqchip: Convert chained handlers to guard_chained_irq()
      irqchip/imx-mu-msi: Fix MSI dispatch through the parent domain
      irqchip/imx-mu-msi: Fix PM domain teardown on probe errors

Rosen Penev (3):
      dt-bindings: interrupt-controller: qca,ar7100-cpu-intc: Allow shared wr=
ite buffer interrupts
      irqchip/ath79-cpu: Flush every write buffer of a shared interrupt
      MIPS: ath79: Flush the DDR write buffers of an interrupt in parallel

Sascha Bischoff (12):
      irqchip/gic-v5: Reject SPIs not backed by an IRS
      irqchip/gic-v5: Only set IRS DPS when 1ofN routing is supported
      irqchip/gic-v5: Serialise ITS invalidation commands
      irqchip/gic-v5: Use linear DT and ITT when L2 covers all IDs
      irqchip/gic-v5: Honour ACPI ITS noncoherent flag
      irqchip/gic-v5: Use firmware node name in ITS warning
      irqchip/gic-v5: Invalidate ITS device cache before freeing ITT
      irqchip/gic-v5: Clean only the allocated linear device table size
      irqchip/gic-v5: Release ITS MMIO region on DT probe failure
      irqchip/gic-v5: Retain the ITT when device invalidation times out
      irqchip/gic-v5: Invalidate the L1 DTE when allocating an L2 device table
      irqchip/gic-v5: Serialise IRS synchronisation requests

Shankar C (1):
      irqchip/riscv-imsic: Use the global config for ACPI fwnode lookup

Troy Mitchell (2):
      irqchip/riscv-aplic: Use handle_edge_irq() for edge-triggered MSI sourc=
es
      irqchip/riscv-aplic: Apply pending affinity changes for level MSI sourc=
es

Vladimir Kondratiev (2):
      irqchip/riscv-aplic: Do not mark the syscore registered flag ro_after_i=
nit
      irqchip/riscv-aplic: Force synchronous probing

Vladimir Murzin (1):
      irqchip/gic-v5: Rename gicv5_hwirq_init() to gicv5_hwirq_set_priority()

Yoshifumi SHU (1):
      Revert "irqchip: nvic: Fix offset for Interrupt Priority Offsets"

Yuho Choi (1):
      irqchip/gic-v3-its: Drop ITS node reference on its_of_probe() errors

Yuwei Chen (1):
      irqchip/ath79-cpu: Plug device node leak in ar79_cpu_intc_of_init()

Zenghui Yu (2):
      irqchip/gic-v5: Move the ISTE/IST size helpers to the shared header
      irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time ch=
eck

Zhipeng Wang (8):
      irqchip/imx-irqsteer: Call chained_irq_exit() on the handler error path
      irqchip/imx-irqsteer: Dispose of parent IRQ mappings in remove()
      irqchip/imx-irqsteer: Convert to devm_pm_runtime_set_active_enabled()
      irqchip/imx-irqsteer: Mask all interrupts in probe()
      irqchip/imx-irqsteer: Let devres own the clock
      irqchip/imx-irqsteer: Dispose of child IRQ mappings in remove()
      genirq/irqdomain: Add devm_irq_domain_create_linear()
      irqchip/imx-irqsteer: Use devm_irq_domain_create_linear()

Zyta Szpak (2):
      irqchip/mediatek: Add Kconfig option for MediaTek SYSIRQ and CIRQ
      irqchip/mediatek: Add OF and HAS_IOMEM dependencies for MTK_IRQ


 Documentation/arch/arm64/silicon-errata.rst        |   6 +
 .../interrupt-controller/cortina,cs7542-intc.yaml  |  57 +++++
 .../interrupt-controller/econet,en751221-intc.yaml |   9 +-
 .../interrupt-controller/qca,ar7100-cpu-intc.yaml  |   5 +-
 .../toshiba,tc9564-msigen.yaml                     |  71 ++++++
 MAINTAINERS                                        |   8 +
 arch/arm64/kvm/vgic/vgic-v5-tables.c               |   4 -
 arch/mips/ath79/common.c                           |  52 +++--
 arch/mips/boot/dts/econet/en751221.dtsi            |   7 +-
 arch/mips/include/asm/mach-ath79/ath79.h           |   2 +-
 drivers/irqchip/Kconfig                            |  42 +++-
 drivers/irqchip/Makefile                           |   4 +-
 drivers/irqchip/exynos-combiner.c                  |   7 +-
 drivers/irqchip/irq-aclint-sswi.c                  |   4 +-
 drivers/irqchip/irq-alpine-msi.c                   |  20 +-
 drivers/irqchip/irq-armada-370-xp.c                |   4 +-
 drivers/irqchip/irq-aspeed-i2c-ic.c                |   4 +-
 drivers/irqchip/irq-aspeed-scu-ic.c                |   8 +-
 drivers/irqchip/irq-ast2700-intc1.c                |   4 +-
 drivers/irqchip/irq-ath79-cpu.c                    |  45 ++--
 drivers/irqchip/irq-ath79-misc.c                   |   5 +-
 drivers/irqchip/irq-bcm2712-mip.c                  |  15 +-
 drivers/irqchip/irq-bcm2836.c                      |   4 +-
 drivers/irqchip/irq-bcm6345-l1.c                   |   4 +-
 drivers/irqchip/irq-bcm7038-l1.c                   |   4 +-
 drivers/irqchip/irq-bcm7120-l2.c                   |   4 +-
 drivers/irqchip/irq-brcmstb-l2.c                   |   4 +-
 drivers/irqchip/irq-cs75xx.c                       | 134 ++++++++++++
 drivers/irqchip/irq-dw-apb-ictl.c                  |   4 +-
 drivers/irqchip/irq-econet-en751221.c              |  37 +++-
 drivers/irqchip/irq-gic-v3-its.c                   |  61 +++++-
 drivers/irqchip/irq-gic-v3.c                       |  28 +--
 drivers/irqchip/irq-gic-v5-irs.c                   |  61 +++---
 drivers/irqchip/irq-gic-v5-its.c                   |  89 ++++++--
 drivers/irqchip/irq-gic-v5.c                       |  28 ++-
 drivers/irqchip/irq-gic.c                          |   6 +-
 drivers/irqchip/irq-goldfish-pic.c                 |   4 +-
 drivers/irqchip/irq-idt3243x.c                     |   4 +-
 drivers/irqchip/irq-imx-intmux.c                   |   4 +-
 drivers/irqchip/irq-imx-irqsteer.c                 |  84 ++++----
 drivers/irqchip/irq-imx-mu-msi.c                   |  73 ++++---
 drivers/irqchip/irq-ingenic-tcu.c                  |   4 +-
 drivers/irqchip/irq-lan966x-oic.c                  |   3 +-
 drivers/irqchip/irq-loongarch-avec.c               |   4 +-
 drivers/irqchip/irq-loongson-eiointc.c             |   4 +-
 drivers/irqchip/irq-loongson-htpic.c               |   3 +-
 drivers/irqchip/irq-loongson-htvec.c               |   4 +-
 drivers/irqchip/irq-loongson-liointc.c             |   4 +-
 drivers/irqchip/irq-loongson-pch-lpc.c             |   3 +-
 drivers/irqchip/irq-lpc32xx.c                      |   4 +-
 drivers/irqchip/irq-ls-scfg-msi.c                  |   4 +-
 drivers/irqchip/irq-ls1x.c                         |   4 +-
 drivers/irqchip/irq-mmp.c                          |   7 +-
 drivers/irqchip/irq-mscc-ocelot.c                  |   4 +-
 drivers/irqchip/irq-mvebu-pic.c                    |   4 +-
 drivers/irqchip/irq-mvebu-sei.c                    |   4 +-
 drivers/irqchip/irq-nvic.c                         |   2 +-
 drivers/irqchip/irq-pruss-intc.c                   |   4 +-
 drivers/irqchip/irq-qcom-mpm.c                     |   4 +-
 drivers/irqchip/irq-realtek-rtl.c                  |   7 +-
 drivers/irqchip/irq-riscv-aplic-direct.c           |   4 +-
 drivers/irqchip/irq-riscv-aplic-main.c             |  13 +-
 drivers/irqchip/irq-riscv-aplic-msi.c              |  20 +-
 drivers/irqchip/irq-riscv-imsic-early.c            |  20 +-
 drivers/irqchip/irq-sifive-plic.c                  |   8 +-
 drivers/irqchip/irq-sp7021-intc.c                  |   4 +-
 drivers/irqchip/irq-starfive-jhb100-intc.c         |   4 +-
 drivers/irqchip/irq-stm32-exti.c                   |   4 +-
 drivers/irqchip/irq-sunxi-nmi.c                    |   3 +-
 drivers/irqchip/irq-tc9564-msigen.c                | 238 +++++++++++++++++++=
++
 drivers/irqchip/irq-ti-sci-inta.c                  |   4 +-
 drivers/irqchip/irq-ts4800.c                       |   7 +-
 drivers/irqchip/irq-versatile-fpga.c               |   7 +-
 drivers/irqchip/irq-vic.c                          |   4 +-
 drivers/irqchip/irq-vt8500.c                       |   3 +-
 drivers/irqchip/irq-xilinx-intc.c                  |   7 +-
 drivers/irqchip/irq-xilinx-smmu-csr.c              |   4 +-
 drivers/irqchip/qcom-irq-combiner.c                |   4 +-
 drivers/irqchip/qcom-pdc.c                         |  11 +-
 drivers/misc/Kconfig                               |   1 +
 include/linux/irqchip/arm-gic-v5.h                 |   6 +
 include/linux/irqchip/chained_irq.h                |  36 ++++
 include/linux/irqchip/riscv-imsic.h                |   8 +-
 include/linux/irqdomain.h                          |  37 ++++
 kernel/irq/irqdomain.c                             |   3 +
 85 files changed, 1181 insertions(+), 376 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/co=
rtina,cs7542-intc.yaml
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/to=
shiba,tc9564-msigen.yaml
 create mode 100644 drivers/irqchip/irq-cs75xx.c
 create mode 100644 drivers/irqchip/irq-tc9564-msigen.c

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch=
/arm64/silicon-errata.rst
index afe109afe692..185b73be2eb3 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -281,6 +281,12 @@ stable kernels.
 +----------------+-----------------+-----------------+----------------------=
-------+
 | ARM            | GIC-700         | #2941627        | ARM64_ERRATUM_2941627=
       |
 +----------------+-----------------+-----------------+----------------------=
-------+
+| ARM            | GIC-700         | #4850137        | N/A                  =
       |
++----------------+-----------------+-----------------+----------------------=
-------+
+| ARM            | GIC-700T        | #4860755        | N/A                  =
       |
++----------------+-----------------+-----------------+----------------------=
-------+
+| ARM            | GIC-720AE       | #4860751        | N/A                  =
       |
++----------------+-----------------+-----------------+----------------------=
-------+
 | ARM            | SI L1           | #4311569        | ARM64_ERRATUM_4311569=
       |
 +----------------+-----------------+-----------------+----------------------=
-------+
 | ARM            | CMN-650         | #3642720        | N/A                  =
       |
diff --git a/Documentation/devicetree/bindings/interrupt-controller/cortina,c=
s7542-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/cort=
ina,cs7542-intc.yaml
new file mode 100644
index 000000000000..2963acaf7d28
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/cortina,cs7542-i=
ntc.yaml
@@ -0,0 +1,57 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/cortina,cs7542-intc.=
yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 peripheral interrupt controller
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The low speed peripherals of the Cortina Systems CS75xx (Goldengate G2)
+  SoCs (two software interrupts, two timers, the AXI bridge, SPI, the five
+  GPIO banks, I2C, MDIO, SSP and the random number generator) share one GIC
+  interrupt. This controller has a status register showing the level of the
+  15 sources and an enable register to mask them. The sources are cleared in
+  the peripherals themselves.
+
+properties:
+  compatible:
+    const: cortina,cs7542-intc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  "#interrupt-cells":
+    const: 1
+    description:
+      The number of the source, 0 to 14. All sources are active high level
+      interrupts.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-controller
+  - "#interrupt-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    interrupt-controller@f0070004 {
+        compatible =3D "cortina,cs7542-intc";
+        reg =3D <0xf0070004 0x8>;
+        interrupts =3D <GIC_SPI 3 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-controller;
+        #interrupt-cells =3D <1>;
+    };
diff --git a/Documentation/devicetree/bindings/interrupt-controller/econet,en=
751221-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/eco=
net,en751221-intc.yaml
index 44c09785e6bb..098fdeaa38f7 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/econet,en751221-=
intc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/econet,en751221-=
intc.yaml
@@ -34,8 +34,13 @@ properties:
   interrupt-controller: true
=20
   interrupts:
-    maxItems: 1
-    description: Interrupt line connecting this controller to its parent.
+    minItems: 1
+    maxItems: 6
+    description:
+      CPU interrupt lines connecting this controller to its parent. The
+      controller presents the number of the pending interrupt plus one, in
+      binary, on the CPU interrupt lines IP2-IP7, so it can be connected to
+      up to six of them.
=20
   econet,shadow-interrupts:
     $ref: /schemas/types.yaml#/definitions/uint32-matrix
diff --git a/Documentation/devicetree/bindings/interrupt-controller/qca,ar710=
0-cpu-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qca,=
ar7100-cpu-intc.yaml
index ab32a91af4c4..becec88061d7 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qca,ar7100-cpu-i=
ntc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qca,ar7100-cpu-i=
ntc.yaml
@@ -29,7 +29,10 @@ properties:
     const: 1
=20
   qca,ddr-wb-channel-interrupts:
-    description: List of interrupts needing a write buffer flush
+    description:
+      List of interrupts needing a write buffer flush. An interrupt shared by
+      several devices that use different write buffers is listed once for
+      each of them, and all of their write buffers are flushed.
     $ref: /schemas/types.yaml#/definitions/uint32-array
=20
   qca,ddr-wb-channels:
diff --git a/Documentation/devicetree/bindings/interrupt-controller/toshiba,t=
c9564-msigen.yaml b/Documentation/devicetree/bindings/interrupt-controller/to=
shiba,tc9564-msigen.yaml
new file mode 100644
index 000000000000..fa427a5b4670
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-m=
sigen.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/toshiba,tc9564-msige=
n.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Toshiba TC9564 MSIGEN Interrupt Controller
+
+maintainers:
+  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+  - Daniel Thompson < <danielt@kernel.org>
+  - Alex Elder <elder@kernel.org>
+
+description: >
+  The Toshiba TC9564 is an SoC accessed by a host system through the
+  upstream PCIe port on the PCIe switch it implements.  The chip includes
+  an embedded PCIe endpoint with two PCI functions that provide access
+  to various peripherals within the SoC via their BARs.  The peripherals
+  include an interrupt controller associated with each PCI function.
+
+  The TC9564 MSIGEN (MSI Generator) implements an interrupt controller
+  with 23 hardware interrupt lines.  It aggregates these internal
+  interrupt signals and delivers them as PCIe MSIs to the host.  Each
+  PCIe function has an MSIGEN instance.
+
+  Each MSIGEN uses a gated clock and reset line.  These are provided
+  by the clock and reset controllers internal to the TC9564.
+
+allOf:
+  - $ref: /schemas/interrupt-controller.yaml#
+
+properties:
+  compatible:
+    const: toshiba,tc9564-msigen
+
+  reg:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  '#interrupt-cells':
+    const: 1
+
+  clocks:
+    maxItems: 1
+    description: Gated clock from the TC9564 clock controller
+
+  resets:
+    maxItems: 1
+    description: Reset signal from the TC9564 reset controller
+
+required:
+  - compatible
+  - reg
+  - interrupt-controller
+  - '#interrupt-cells'
+  - clocks
+  - resets
+
+additionalProperties: false
+
+examples:
+  - |
+    interrupt-controller@f000 {
+        compatible =3D "toshiba,tc9564-msigen";
+        reg =3D <0xf000 0x100>;
+        interrupt-controller;
+        #interrupt-cells =3D <1>;
+        clocks =3D <&tc9564_clock0 2>;
+        resets =3D <&tc9564_clock0 0>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..899a5bd1bedd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28332,6 +28332,14 @@ F:	Documentation/devicetree/bindings/media/i2c/toshi=
ba,tc358743.yaml
 F:	drivers/media/i2c/tc358743*
 F:	include/media/i2c/tc358743.h
=20
+TOSHIBA TC9564 MSIGEN DRIVER
+M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+M:	Daniel Thompson <danielt@kernel.org>
+M:	Alex Elder <elder@kernel.org>
+S:	Maintained
+F:	Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msi=
gen.yaml
+F:	drivers/irqchip/irq-tc9564-msigen.c
+
 TOSHIBA TC9564 PCI DRIVER
 M:	Alex Elder <elder@kernel.org>
 M:	Daniel Thompson <danielt@kernel.org>
diff --git a/arch/arm64/kvm/vgic/vgic-v5-tables.c b/arch/arm64/kvm/vgic/vgic-=
v5-tables.c
index d577e485ebe9..ac797edf71bb 100644
--- a/arch/arm64/kvm/vgic/vgic-v5-tables.c
+++ b/arch/arm64/kvm/vgic/vgic-v5-tables.c
@@ -75,10 +75,6 @@ static DEFINE_XARRAY(vm_info);
 #define GICV5_ISTL2E_PRIORITY		GENMASK(15, 11)
 #define GICV5_ISTL2E_IAFFID		GENMASK(31, 16)
=20
-#define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
-#define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
-	(BIT(id_bits) * GICV5_ISTE_SIZE(istsz))
-
 /*
  * The LPI and SPI configuration is stored in the 2nd and 3rd 64-bit chunks =
of
  * the VMTE (0-based). We call this a section here in an attempt to simplify=
 the
diff --git a/arch/mips/ath79/common.c b/arch/mips/ath79/common.c
index 137abbc65c60..672e84090d51 100644
--- a/arch/mips/ath79/common.c
+++ b/arch/mips/ath79/common.c
@@ -9,6 +9,7 @@
  *  Parts of this file are based on Atheros' 2.6.15/2.6.31 BSP
  */
=20
+#include <linux/bitops.h>
 #include <linux/kernel.h>
 #include <linux/export.h>
 #include <linux/types.h>
@@ -53,21 +54,48 @@ void ath79_ddr_ctrl_init(void)
 }
 EXPORT_SYMBOL_GPL(ath79_ddr_ctrl_init);
=20
-void ath79_ddr_wb_flush(u32 reg)
+static void __ath79_ddr_wb_flush(unsigned long chans)
 {
-	void __iomem *flush_reg =3D ath79_ddr_wb_flush_base + (reg * 4);
-
-	/* Flush the DDR write buffer. */
-	__raw_writel(0x1, flush_reg);
-	while (__raw_readl(flush_reg) & 0x1)
-		;
+	u32 __iomem *base =3D ath79_ddr_wb_flush_base;
+	unsigned int chan;
+
+	/*
+	 * Start every flush before waiting for any of them, so that the
+	 * write buffers drain in parallel instead of one after the other.
+	 */
+	for_each_set_bit(chan, &chans, 32)
+		__raw_writel(0x1, base + chan);
+
+	for_each_set_bit(chan, &chans, 32) {
+		while (__raw_readl(base + chan) & 0x1)
+			;
+	}
+}
=20
-	/* It must be run twice. */
-	__raw_writel(0x1, flush_reg);
-	while (__raw_readl(flush_reg) & 0x1)
-		;
+/**
+ * ath79_ddr_wb_flush - flush DDR write buffers
+ * @chans: mask of the write buffer channels to flush
+ *
+ * Every DMA master of the SoC (the Ethernet MACs, USB, PCIe, WMAC) writes
+ * to DDR through its own write buffer in the DDR controller. The buffer
+ * may still hold data when the device raises its interrupt, so it has to
+ * be flushed before the interrupt handler looks at the DMA'd memory.
+ * Setting bit 0 of the channel's flush register starts the flush, and the
+ * controller clears it once the buffer is empty.
+ */
+void ath79_ddr_wb_flush(unsigned long chans)
+{
+	/*
+	 * The AR7100 datasheet says to flush twice, after reading the
+	 * interrupt status of the device, to ensure that its descriptor
+	 * updates have reached memory before software reads them. It does
+	 * not say why a single flush is not enough. The datasheets of the
+	 * later SoCs drop the note, but nothing says the need went away, so
+	 * flush twice on all of them.
+	 */
+	__ath79_ddr_wb_flush(chans);
+	__ath79_ddr_wb_flush(chans);
 }
-EXPORT_SYMBOL_GPL(ath79_ddr_wb_flush);
=20
 void ath79_ddr_set_pci_windows(void)
 {
diff --git a/arch/mips/boot/dts/econet/en751221.dtsi b/arch/mips/boot/dts/eco=
net/en751221.dtsi
index 57ae84a8a9f8..5e3f626b5d60 100644
--- a/arch/mips/boot/dts/econet/en751221.dtsi
+++ b/arch/mips/boot/dts/econet/en751221.dtsi
@@ -66,7 +66,12 @@ intc: interrupt-controller@1fb40000 {
 		compatible =3D "econet,en751221-intc";
 		reg =3D <0x1fb40000 0x100>;
 		interrupt-parent =3D <&cpuintc>;
-		interrupts =3D <2>;
+		/*
+		 * The number of the pending interrupt plus one is presented in
+		 * binary on IP2-IP7. IP7 is left out: the CPU can also signal its
+		 * own timer on it, and only hwirq 31, which is unused, needs it.
+		 */
+		interrupts =3D <2>, <3>, <4>, <5>, <6>;
=20
 		interrupt-controller;
 		#interrupt-cells =3D <1>;
diff --git a/arch/mips/include/asm/mach-ath79/ath79.h b/arch/mips/include/asm=
/mach-ath79/ath79.h
index 70cda74494a4..15897d0f570d 100644
--- a/arch/mips/include/asm/mach-ath79/ath79.h
+++ b/arch/mips/include/asm/mach-ath79/ath79.h
@@ -145,7 +145,7 @@ static inline int soc_is_qca956x(void)
 	return soc_is_qca9561() || soc_is_qca9563();
 }
=20
-void ath79_ddr_wb_flush(unsigned int reg);
+void ath79_ddr_wb_flush(unsigned long chans);
 void ath79_ddr_set_pci_windows(void);
=20
 extern void __iomem *ath79_pll_base;
diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 136bab41f801..639c4c26d194 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -187,6 +187,18 @@ config BRCMSTB_L2_IRQ
 	select GENERIC_IRQ_CHIP
 	select IRQ_DOMAIN
=20
+config CS75XX_INTC
+	bool "Cortina Systems CS75xx peripheral interrupt controller"
+	depends on OF
+	depends on HAS_IOMEM
+	select GENERIC_IRQ_CHIP
+	select IRQ_DOMAIN
+	help
+	  Support for the interrupt controller of the Cortina Systems
+	  CS75xx SoCs that combines the interrupts of the low speed
+	  peripherals (timers, GPIO banks, I2C, MDIO, SPI) into a single
+	  GIC interrupt. Say Y if you have a board with such an SoC.
+
 config DAVINCI_CP_INTC
 	bool
 	select GENERIC_IRQ_CHIP
@@ -557,7 +569,7 @@ config CSKY_APB_INTC
 	  the controller's register.
=20
 config IMX_IRQSTEER
-	bool "i.MX IRQSTEER support"
+	tristate "i.MX IRQSTEER support"
 	depends on ARCH_MXC || ARCH_S32 || COMPILE_TEST
 	default y if ARCH_MXC || ARCH_S32
 	select IRQ_DOMAIN
@@ -645,6 +657,7 @@ config RISCV_APLIC_MSI
 	bool
 	depends on RISCV_APLIC
 	select GENERIC_MSI_IRQ
+	select IRQ_FASTEOI_HIERARCHY_HANDLERS
 	default RISCV_APLIC
=20
 config RISCV_IMSIC
@@ -793,6 +806,21 @@ config MST_IRQ
 	help
 	  Support MStar Interrupt Controller.
=20
+config MTK_IRQ
+	bool "MediaTek Interrupt Controller"
+	depends on OF && HAS_IOMEM
+	depends on ARCH_MEDIATEK || COMPILE_TEST
+	default ARCH_MEDIATEK
+	select IRQ_DOMAIN
+	select IRQ_DOMAIN_HIERARCHY
+	help
+	  Support for the MediaTek System Interrupt Controller (SYSIRQ) and
+	  Core Interrupt Controller (CIRQ) found on various MediaTek SoCs.
+	  SYSIRQ provides interrupt polarity configuration in front of the
+	  GIC, while CIRQ records and flushes external interrupts during
+	  system suspend and resume when the primary interrupt controller
+	  is powered down.
+
 config WPCM450_AIC
 	bool "Nuvoton WPCM450 Advanced Interrupt Controller"
 	depends on ARCH_WPCM450
@@ -852,4 +880,16 @@ config IRQCHIP_XILINX_SMMU_CSR
 	  ZynqMP-class platforms where a vendor CSR block mediates SMMU
 	  interrupts.
=20
+# Selecting GENERIC_IRQ_CHIP for irq_generic_chip_ops leads to a recursive
+# dependency, so we depend on it here instead.
+config TC9564_MSIGEN
+	tristate "Toshiba TC9564 MSI distributor"
+	depends on ARM64
+	depends on GENERIC_IRQ_CHIP
+	depends on PCI_MSI
+	help
+	  This enables support for the "MSIGEN" MSI distributor embedded
+	  in the Toshiba TC9564.  This device receives wired interrupts
+	  within the TC9564 and raises them to the host using MSI.
+
 endmenu
diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
index 16a5fd126c9a..d54caa57fbee 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -72,7 +72,7 @@ obj-$(CONFIG_BCM7120_L2_IRQ)		+=3D irq-bcm7120-l2.o
 obj-$(CONFIG_BRCMSTB_L2_IRQ)		+=3D irq-brcmstb-l2.o
 obj-$(CONFIG_KEYSTONE_IRQ)		+=3D irq-keystone.o
 obj-$(CONFIG_MIPS_GIC)			+=3D irq-mips-gic.o
-obj-$(CONFIG_ARCH_MEDIATEK)		+=3D irq-mtk-sysirq.o irq-mtk-cirq.o
+obj-$(CONFIG_MTK_IRQ)			+=3D irq-mtk-sysirq.o irq-mtk-cirq.o
 obj-$(CONFIG_ARCH_DIGICOLOR)		+=3D irq-digicolor.o
 obj-$(CONFIG_ARCH_SA1100)		+=3D irq-sa11x0.o
 obj-$(CONFIG_INGENIC_IRQ)		+=3D irq-ingenic.o
@@ -136,3 +136,5 @@ obj-$(CONFIG_MCHP_EIC)			+=3D irq-mchp-eic.o
 obj-$(CONFIG_SOPHGO_SG2042_MSI)		+=3D irq-sg2042-msi.o
 obj-$(CONFIG_SUNPLUS_SP7021_INTC)	+=3D irq-sp7021-intc.o
 obj-$(CONFIG_IRQCHIP_XILINX_SMMU_CSR)	+=3D irq-xilinx-smmu-csr.o
+obj-$(CONFIG_CS75XX_INTC)		+=3D irq-cs75xx.o
+obj-$(CONFIG_TC9564_MSIGEN)		+=3D irq-tc9564-msigen.o
diff --git a/drivers/irqchip/exynos-combiner.c b/drivers/irqchip/exynos-combi=
ner.c
index d9d408cb4711..992711639ba7 100644
--- a/drivers/irqchip/exynos-combiner.c
+++ b/drivers/irqchip/exynos-combiner.c
@@ -68,21 +68,18 @@ static void combiner_handle_cascade_irq(struct irq_desc *=
desc)
 	unsigned long status;
 	int ret;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	status =3D readl_relaxed(chip_data->base + COMBINER_INT_STATUS);
 	status &=3D chip_data->irq_mask;
=20
 	if (status =3D=3D 0)
-		goto out;
+		return;
=20
 	combiner_irq =3D chip_data->hwirq_offset + __ffs(status);
 	ret =3D generic_handle_domain_irq(combiner_irq_domain, combiner_irq);
 	if (unlikely(ret))
 		handle_bad_irq(desc);
-
- out:
-	chained_irq_exit(chip, desc);
 }
=20
 #ifdef CONFIG_SMP
diff --git a/drivers/irqchip/irq-aclint-sswi.c b/drivers/irqchip/irq-aclint-s=
swi.c
index 34572db94f3d..db3d1c642a48 100644
--- a/drivers/irqchip/irq-aclint-sswi.c
+++ b/drivers/irqchip/irq-aclint-sswi.c
@@ -33,14 +33,12 @@ static void aclint_sswi_ipi_handle(struct irq_desc *desc)
 {
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	csr_clear(CSR_IP, IE_SIE);
 	aclint_sswi_ipi_clear();
=20
 	ipi_mux_process();
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int aclint_sswi_starting_cpu(unsigned int cpu)
diff --git a/drivers/irqchip/irq-alpine-msi.c b/drivers/irqchip/irq-alpine-ms=
i.c
index 6764d64e7950..c13646c763d3 100644
--- a/drivers/irqchip/irq-alpine-msi.c
+++ b/drivers/irqchip/irq-alpine-msi.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0
 /*
  * Annapurna Labs MSIX support services
  *
  * Copyright (C) 2016, Amazon.com, Inc. or its affiliates. All Rights Reserv=
ed.
  *
  * Antoine Tenart <antoine.tenart@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
=20
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
@@ -24,7 +21,6 @@
 #include <linux/slab.h>
=20
 #include <asm/irq.h>
-#include <asm/msi.h>
=20
 /* MSIX message address format: local GIC target */
 #define ALPINE_MSIX_SPI_TARGET_CLUSTER0		BIT(16)
@@ -108,6 +104,8 @@ static int alpine_msix_middle_domain_alloc(struct irq_dom=
ain *domain, unsigned i
 	struct alpine_msix_data *priv =3D domain->host_data;
 	int sgi, err, i;
=20
+	pr_debug("trying to allocate %u MSIs starting from %u\n", nr_irqs, virq);
+
 	sgi =3D alpine_msix_allocate_sgi(priv, nr_irqs);
 	if (sgi < 0)
 		return sgi;
@@ -120,6 +118,9 @@ static int alpine_msix_middle_domain_alloc(struct irq_dom=
ain *domain, unsigned i
 		irq_domain_set_hwirq_and_chip(domain, virq + i, sgi + i,
 					      &middle_irq_chip, priv);
 	}
+
+	pr_debug("allocated %u MSIs starting from %u\n", nr_irqs, virq);
+
 	return 0;
=20
 err_sgi:
@@ -136,6 +137,8 @@ static void alpine_msix_middle_domain_free(struct irq_dom=
ain *domain, unsigned i
=20
 	irq_domain_free_irqs_parent(domain, virq, nr_irqs);
 	alpine_msix_free_sgi(priv, d->hwirq, nr_irqs);
+
+	pr_debug("freed %u MSIs starting from %u\n", nr_irqs, virq);
 }
=20
 static const struct irq_domain_ops alpine_msix_middle_domain_ops =3D {
@@ -214,7 +217,7 @@ static int alpine_msix_init(struct device_node *node, str=
uct device_node *parent
 	 * To select the primary GIC as the target GIC, bits [18:17] must be set
 	 * to 0x0. In this case, bit 16 (SPI_TARGET_CLUSTER0) must be set.
 	 */
-	priv->addr =3D res.start & GENMASK_ULL(63,20);
+	priv->addr =3D res.start & GENMASK_ULL(63, 20);
 	priv->addr |=3D ALPINE_MSIX_SPI_TARGET_CLUSTER0;
=20
 	if (of_property_read_u32(node, "al,msi-base-spi", &priv->spi_first)) {
@@ -233,12 +236,15 @@ static int alpine_msix_init(struct device_node *node, s=
truct device_node *parent
 		return -ENOMEM;
 	priv->msi_map =3D msi_map;
=20
-	pr_debug("Registering %d msixs, starting at %d\n", priv->num_spis, priv->sp=
i_first);
+	pr_debug("Registering %u MSIs, starting at SPI %u\n", priv->num_spis, priv-=
>spi_first);
=20
 	ret =3D alpine_msix_init_domains(priv, node);
 	if (ret)
 		return ret;
=20
+	pr_info("initialized successfully, SPI %u to %u\n",
+		priv->spi_first, priv->spi_first + priv->num_spis - 1);
+
 	retain_and_null_ptr(priv);
 	retain_and_null_ptr(msi_map);
 	return 0;
diff --git a/drivers/irqchip/irq-armada-370-xp.c b/drivers/irqchip/irq-armada=
-370-xp.c
index 1ba82ac0c26b..c643ce1f4d93 100644
--- a/drivers/irqchip/irq-armada-370-xp.c
+++ b/drivers/irqchip/irq-armada-370-xp.c
@@ -675,7 +675,7 @@ static void mpic_handle_cascade_irq(struct irq_desc *desc)
 	u32 irqsrc, cpuid;
 	irq_hw_number_t i;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	cause =3D readl_relaxed(mpic->per_cpu + MPIC_PPI_CAUSE);
 	cpuid =3D cpu_logical_map(smp_processor_id());
@@ -696,8 +696,6 @@ static void mpic_handle_cascade_irq(struct irq_desc *desc)
=20
 		generic_handle_domain_irq(mpic->domain, i);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void __exception_irq_entry mpic_handle_irq(struct pt_regs *regs)
diff --git a/drivers/irqchip/irq-aspeed-i2c-ic.c b/drivers/irqchip/irq-aspeed=
-i2c-ic.c
index 7996fd5cbae6..0598d352f543 100644
--- a/drivers/irqchip/irq-aspeed-i2c-ic.c
+++ b/drivers/irqchip/irq-aspeed-i2c-ic.c
@@ -35,12 +35,10 @@ static void aspeed_i2c_ic_irq_handler(struct irq_desc *de=
sc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	unsigned long bit, status;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	status =3D readl(i2c_ic->base);
 	for_each_set_bit(bit, &status, ASPEED_I2C_IC_NUM_BUS)
 		generic_handle_domain_irq(i2c_ic->irq_domain, bit);
-
-	chained_irq_exit(chip, desc);
 }
=20
 /*
diff --git a/drivers/irqchip/irq-aspeed-scu-ic.c b/drivers/irqchip/irq-aspeed=
-scu-ic.c
index 097cf45b2126..44b51f1102ef 100644
--- a/drivers/irqchip/irq-aspeed-scu-ic.c
+++ b/drivers/irqchip/irq-aspeed-scu-ic.c
@@ -70,7 +70,7 @@ static void aspeed_scu_ic_irq_handler_combined(struct irq_d=
esc *desc)
 	unsigned long bit, enabled, max, status;
 	unsigned int sts, mask;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	mask =3D scu_ic->irq_enable << ASPEED_SCU_IC_STATUS_SHIFT;
 	/*
@@ -95,8 +95,6 @@ static void aspeed_scu_ic_irq_handler_combined(struct irq_d=
esc *desc)
 		writel((readl(scu_ic->base) & ~mask) | BIT(bit + ASPEED_SCU_IC_STATUS_SHIF=
T),
 		       scu_ic->base);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void aspeed_scu_ic_irq_handler_split(struct irq_desc *desc)
@@ -106,7 +104,7 @@ static void aspeed_scu_ic_irq_handler_split(struct irq_de=
sc *desc)
 	unsigned long bit, enabled, max, status;
 	unsigned int sts;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	sts =3D readl(scu_ic->base + scu_ic->isr);
 	enabled =3D sts & scu_ic->irq_enable;
@@ -121,8 +119,6 @@ static void aspeed_scu_ic_irq_handler_split(struct irq_de=
sc *desc)
 		/* Clear interrupt */
 		writel(BIT(bit), scu_ic->base + scu_ic->isr);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void aspeed_scu_ic_irq_mask_combined(struct irq_data *data)
diff --git a/drivers/irqchip/irq-ast2700-intc1.c b/drivers/irqchip/irq-ast270=
0-intc1.c
index df6acbafce2d..f27ca46f4392 100644
--- a/drivers/irqchip/irq-ast2700-intc1.c
+++ b/drivers/irqchip/irq-ast2700-intc1.c
@@ -54,7 +54,7 @@ static void aspeed_intc1_irq_handler(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	unsigned long bit, status;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (int bank =3D 0; bank < INTC1_BANK_NUM; bank++) {
 		status =3D readl(intc1->base + INTC1_ISR + (INTC1_BANK_SIZE * bank));
@@ -66,8 +66,6 @@ static void aspeed_intc1_irq_handler(struct irq_desc *desc)
 			writel(BIT(bit), intc1->base + INTC1_ISR + (INTC1_BANK_SIZE * bank));
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void aspeed_intc1_irq_mask(struct irq_data *data)
diff --git a/drivers/irqchip/irq-ath79-cpu.c b/drivers/irqchip/irq-ath79-cpu.c
index 9b7273a7f8ce..9d9dd3204824 100644
--- a/drivers/irqchip/irq-ath79-cpu.c
+++ b/drivers/irqchip/irq-ath79-cpu.c
@@ -10,6 +10,7 @@
  *  Parts of this file are based on Atheros' 2.6.15/2.6.31 BSP
  */
=20
+#include <linux/bits.h>
 #include <linux/interrupt.h>
 #include <linux/irqchip.h>
 #include <linux/of.h>
@@ -18,18 +19,28 @@
 #include <asm/mach-ath79/ath79.h>
=20
 /*
- * The IP2/IP3 lines are tied to a PCI/WMAC/USB device. Drivers for
- * these devices typically allocate coherent DMA memory, however the
- * DMA controller may still have some unsynchronized data in the FIFO.
- * Issue a flush in the handlers to ensure that the driver sees
- * the update.
+ * The MIPS core has 8 interrupt lines: IP0/IP1 are software interrupts,
+ * IP7 is the CP0 timer, and IP2-IP6 are wired by the SoC to its devices.
+ * The wiring is fixed in hardware. Several devices can share a line, like
+ * the WMAC and the PCIe root complex on IP2 of AR934x, and their drivers
+ * then request the interrupt with IRQF_SHARED.
  *
- * This array map the interrupt lines to the DDR write buffer channels.
+ * Each DMA master writes to DDR through its own write buffer in the DDR
+ * controller, and each write buffer has its own flush register. When a
+ * device raises its interrupt, its last DMA writes may still sit in its
+ * write buffer, so the handler could read stale descriptors or data.
+ *
+ * The CPU interrupt says nothing about which device on a shared line
+ * raised it. So before running the handlers of a line, flush the write
+ * buffers of every device wired to it. Each handler then sees its
+ * device's data, checks its own status, and returns IRQ_NONE if it was
+ * not the source.
+ *
+ * irq_wb_chans maps each CPU interrupt line to the mask of the write
+ * buffer channels to flush, from the qca,ddr-wb-channel-interrupts and
+ * qca,ddr-wb-channels properties.
  */
-
-static unsigned irq_wb_chan[8] =3D {
-	-1, -1, -1, -1, -1, -1, -1, -1,
-};
+static u32 irq_wb_chans[8];
=20
 asmlinkage void plat_irq_dispatch(void)
 {
@@ -46,8 +57,8 @@ asmlinkage void plat_irq_dispatch(void)
 	pending >>=3D CAUSEB_IP;
 	while (pending) {
 		irq =3D fls(pending) - 1;
-		if (irq < ARRAY_SIZE(irq_wb_chan) && irq_wb_chan[irq] !=3D -1)
-			ath79_ddr_wb_flush(irq_wb_chan[irq]);
+		if (irq < ARRAY_SIZE(irq_wb_chans) && irq_wb_chans[irq])
+			ath79_ddr_wb_flush(irq_wb_chans[irq]);
 		do_IRQ(MIPS_CPU_IRQ_BASE + irq);
 		pending &=3D ~BIT(irq);
 	}
@@ -58,7 +69,7 @@ static int __init ar79_cpu_intc_of_init(
 {
 	int err, i, count;
=20
-	/* Fill the irq_wb_chan table */
+	/* Fill the irq_wb_chans table */
 	count =3D of_count_phandle_with_args(
 		node, "qca,ddr-wb-channels", "#qca,ddr-wb-channel-cells");
=20
@@ -68,7 +79,7 @@ static int __init ar79_cpu_intc_of_init(
=20
 		of_property_read_u32_index(
 			node, "qca,ddr-wb-channel-interrupts", i, &irq);
-		if (irq >=3D ARRAY_SIZE(irq_wb_chan))
+		if (irq >=3D ARRAY_SIZE(irq_wb_chans))
 			continue;
=20
 		err =3D of_parse_phandle_with_args(
@@ -78,7 +89,11 @@ static int __init ar79_cpu_intc_of_init(
 		if (err)
 			return err;
=20
-		irq_wb_chan[irq] =3D args.args[0];
+		if (args.args[0] >=3D 32)
+			return -EINVAL;
+
+		irq_wb_chans[irq] |=3D BIT(args.args[0]);
+		of_node_put(args.np);
 	}
=20
 	return mips_cpu_irq_of_init(node, parent);
diff --git a/drivers/irqchip/irq-ath79-misc.c b/drivers/irqchip/irq-ath79-mis=
c.c
index 258b8e9a2d57..dac0c69da64b 100644
--- a/drivers/irqchip/irq-ath79-misc.c
+++ b/drivers/irqchip/irq-ath79-misc.c
@@ -38,14 +38,13 @@ static void ath79_misc_irq_handler(struct irq_desc *desc)
 	void __iomem *base =3D domain->host_data;
 	u32 pending;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	pending =3D __raw_readl(base + AR71XX_RESET_REG_MISC_INT_STATUS) &
 		  __raw_readl(base + AR71XX_RESET_REG_MISC_INT_ENABLE);
=20
 	if (!pending) {
 		spurious_interrupt();
-		chained_irq_exit(chip, desc);
 		return;
 	}
=20
@@ -55,8 +54,6 @@ static void ath79_misc_irq_handler(struct irq_desc *desc)
 		generic_handle_domain_irq(domain, bit);
 		pending &=3D ~BIT(bit);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void ar71xx_misc_irq_unmask(struct irq_data *d)
diff --git a/drivers/irqchip/irq-bcm2712-mip.c b/drivers/irqchip/irq-bcm2712-=
mip.c
index 06a6ab6270ad..5a13bb4c18f6 100644
--- a/drivers/irqchip/irq-bcm2712-mip.c
+++ b/drivers/irqchip/irq-bcm2712-mip.c
@@ -71,15 +71,24 @@ static struct irq_chip mip_middle_irq_chip =3D {
=20
 static int mip_alloc_hwirq(struct mip_priv *mip, unsigned int nr_irqs)
 {
+	unsigned long hwirq;
+
 	guard(spinlock)(&mip->lock);
-	return bitmap_find_free_region(mip->bitmap, mip->num_msis, ilog2(nr_irqs));
+	hwirq =3D bitmap_find_next_zero_area_off(mip->bitmap, mip->num_msis, 0,
+					       nr_irqs, roundup_pow_of_two(nr_irqs) - 1,
+					       mip->msi_offset);
+	if (hwirq >=3D mip->num_msis)
+		return -ENOSPC;
+
+	bitmap_set(mip->bitmap, hwirq, nr_irqs);
+	return hwirq;
 }
=20
 static void mip_free_hwirq(struct mip_priv *mip, unsigned int hwirq,
 			   unsigned int nr_irqs)
 {
 	guard(spinlock)(&mip->lock);
-	bitmap_release_region(mip->bitmap, hwirq, ilog2(nr_irqs));
+	bitmap_clear(mip->bitmap, hwirq, nr_irqs);
 }
=20
 static int mip_middle_domain_alloc(struct irq_domain *domain, unsigned int v=
irq,
@@ -163,7 +172,7 @@ static const struct irq_domain_ops mip_middle_domain_ops =
=3D {
 static const struct msi_parent_ops mip_msi_parent_ops =3D {
 	.supported_flags	=3D MIP_MSI_FLAGS_SUPPORTED,
 	.required_flags		=3D MIP_MSI_FLAGS_REQUIRED,
-	.chip_flags		=3D MSI_CHIP_FLAG_SET_EOI | MSI_CHIP_FLAG_SET_ACK,
+	.chip_flags		=3D MSI_CHIP_FLAG_SET_EOI,
 	.bus_select_token       =3D DOMAIN_BUS_GENERIC_MSI,
 	.bus_select_mask	=3D MATCH_PCI_MSI,
 	.prefix			=3D "MIP-MSI-",
diff --git a/drivers/irqchip/irq-bcm2836.c b/drivers/irqchip/irq-bcm2836.c
index fafd1f71348e..2837ce0e4de8 100644
--- a/drivers/irqchip/irq-bcm2836.c
+++ b/drivers/irqchip/irq-bcm2836.c
@@ -159,15 +159,13 @@ static void bcm2836_arm_irqchip_handle_ipi(struct irq_d=
esc *desc)
 	int cpu =3D smp_processor_id();
 	u32 mbox_val;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	mbox_val =3D readl_relaxed(intc.base + LOCAL_MAILBOX0_CLR0 + 16 * cpu);
 	if (mbox_val) {
 		int hwirq =3D ffs(mbox_val) - 1;
 		generic_handle_domain_irq(ipi_domain, hwirq);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void bcm2836_arm_irqchip_ipi_ack(struct irq_data *d)
diff --git a/drivers/irqchip/irq-bcm6345-l1.c b/drivers/irqchip/irq-bcm6345-l=
1.c
index d446d8124a8b..e9a337ced1b1 100644
--- a/drivers/irqchip/irq-bcm6345-l1.c
+++ b/drivers/irqchip/irq-bcm6345-l1.c
@@ -120,7 +120,7 @@ static void bcm6345_l1_irq_handle(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	unsigned int idx;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (idx =3D 0; idx < intc->n_words; idx++) {
 		int base =3D idx * IRQS_PER_WORD;
@@ -135,8 +135,6 @@ static void bcm6345_l1_irq_handle(struct irq_desc *desc)
 				spurious_interrupt();
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static inline void __bcm6345_l1_unmask(struct irq_data *d)
diff --git a/drivers/irqchip/irq-bcm7038-l1.c b/drivers/irqchip/irq-bcm7038-l=
1.c
index 54a8557ef557..3b24a258e75b 100644
--- a/drivers/irqchip/irq-bcm7038-l1.c
+++ b/drivers/irqchip/irq-bcm7038-l1.c
@@ -123,7 +123,7 @@ static void bcm7038_l1_irq_handle(struct irq_desc *desc)
 	cpu =3D intc->cpus[0];
 #endif
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (idx =3D 0; idx < intc->n_words; idx++) {
 		int base =3D idx * IRQS_PER_WORD;
@@ -138,8 +138,6 @@ static void bcm7038_l1_irq_handle(struct irq_desc *desc)
 		for_each_set_bit(hwirq, &pending, IRQS_PER_WORD)
 			generic_handle_domain_irq(intc->domain, base + hwirq);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void __bcm7038_l1_unmask(struct irq_data *d, unsigned int cpu_idx)
diff --git a/drivers/irqchip/irq-bcm7120-l2.c b/drivers/irqchip/irq-bcm7120-l=
2.c
index a98f0ee46b6c..3428b5fd29dc 100644
--- a/drivers/irqchip/irq-bcm7120-l2.c
+++ b/drivers/irqchip/irq-bcm7120-l2.c
@@ -59,7 +59,7 @@ static void bcm7120_l2_intc_irq_handle(struct irq_desc *des=
c)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	unsigned int idx;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (idx =3D 0; idx < b->n_words; idx++) {
 		int base =3D idx * IRQS_PER_WORD;
@@ -76,8 +76,6 @@ static void bcm7120_l2_intc_irq_handle(struct irq_desc *des=
c)
 		for_each_set_bit(hwirq, &pending, IRQS_PER_WORD)
 			generic_handle_domain_irq(b->domain, base + hwirq);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void bcm7120_l2_intc_suspend(struct irq_chip_generic *gc)
diff --git a/drivers/irqchip/irq-brcmstb-l2.c b/drivers/irqchip/irq-brcmstb-l=
2.c
index d336ac822ea0..cb5365356841 100644
--- a/drivers/irqchip/irq-brcmstb-l2.c
+++ b/drivers/irqchip/irq-brcmstb-l2.c
@@ -68,7 +68,7 @@ static void brcmstb_l2_intc_irq_handle(struct irq_desc *des=
c)
 	unsigned int irq;
 	u32 status;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	status =3D irq_reg_readl(b->gc, b->status_offset) &
 		~(irq_reg_readl(b->gc, b->mask_offset));
@@ -88,8 +88,6 @@ static void brcmstb_l2_intc_irq_handle(struct irq_desc *des=
c)
 out:
 	/* Don't ack parent before all device writes are done */
 	wmb();
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void __brcmstb_l2_intc_suspend(struct irq_data *d, bool save)
diff --git a/drivers/irqchip/irq-cs75xx.c b/drivers/irqchip/irq-cs75xx.c
new file mode 100644
index 000000000000..399a42b1f39b
--- /dev/null
+++ b/drivers/irqchip/irq-cs75xx.c
@@ -0,0 +1,134 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Cortina Systems CS75xx peripheral interrupt controller
+ *
+ * The low speed peripherals on the register bus (timers, GPIO banks, I2C,
+ * MDIO, SPI, ...) share a single GIC interrupt. A status register shows
+ * the level of the 15 sources and an enable register masks them; there is
+ * nothing to acknowledge, the sources are cleared in the peripherals.
+ */
+
+#include <linux/bitops.h>
+#include <linux/cleanup.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/irq.h>
+#include <linux/irqchip.h>
+#include <linux/irqchip/chained_irq.h>
+#include <linux/irqdomain.h>
+#include <linux/of.h>
+#include <linux/of_address.h>
+#include <linux/of_irq.h>
+
+#define CS75XX_INTC_STATUS	0x00
+#define CS75XX_INTC_ENABLE	0x04
+
+#define CS75XX_INTC_NR_IRQS	15
+
+static void cs75xx_intc_handler(struct irq_desc *desc)
+{
+	struct irq_domain *domain =3D irq_desc_get_handler_data(desc);
+	struct irq_chip *chip =3D irq_desc_get_chip(desc);
+	struct irq_chip_generic *gc;
+	unsigned long pending;
+	unsigned int hwirq;
+
+	gc =3D irq_get_domain_generic_chip(domain, 0);
+	guard_chained_irq(chip, desc);
+
+	scoped_guard(raw_spinlock, &gc->lock)
+		pending =3D readl(gc->reg_base + CS75XX_INTC_STATUS) & gc->mask_cache;
+	for_each_set_bit(hwirq, &pending, CS75XX_INTC_NR_IRQS)
+		generic_handle_domain_irq(domain, hwirq);
+}
+
+struct cs75xx_intc_setup {
+	void __iomem	*base;
+	unsigned int	parent_irq;
+};
+
+static int __init cs75xx_intc_chip_init(struct irq_chip_generic *gc)
+{
+	const struct cs75xx_intc_setup *setup =3D gc->domain->init_data;
+
+	gc->reg_base =3D setup->base;
+	gc->chip_types[0].regs.mask =3D CS75XX_INTC_ENABLE;
+	gc->chip_types[0].chip.irq_mask =3D irq_gc_mask_clr_bit;
+	gc->chip_types[0].chip.irq_unmask =3D irq_gc_mask_set_bit;
+	return 0;
+}
+
+static int __init cs75xx_intc_domain_init(struct irq_domain *domain)
+{
+	const struct cs75xx_intc_setup *setup =3D domain->init_data;
+
+	irq_set_chained_handler_and_data(setup->parent_irq, cs75xx_intc_handler, do=
main);
+	return 0;
+}
+
+static int __init cs75xx_intc_init(struct device_node *np, struct device_nod=
e *parent)
+{
+	struct cs75xx_intc_setup setup;
+	struct irq_domain_chip_generic_info gc_info =3D {
+		.name			=3D "cs75xx-intc",
+		.handler		=3D handle_level_irq,
+		.irqs_per_chip		=3D CS75XX_INTC_NR_IRQS,
+		.num_ct			=3D 1,
+		.irq_flags_to_clear	=3D IRQ_NOREQUEST,
+		.irq_flags_to_set	=3D IRQ_LEVEL | IRQ_NOPROBE,
+		.gc_flags		=3D IRQ_GC_INIT_MASK_CACHE,
+		.init			=3D cs75xx_intc_chip_init,
+	};
+	struct irq_domain_info info =3D {
+		.fwnode			=3D of_fwnode_handle(np),
+		.size			=3D CS75XX_INTC_NR_IRQS,
+		.hwirq_max		=3D CS75XX_INTC_NR_IRQS,
+		.ops			=3D &irq_generic_chip_ops,
+		.dgc_info		=3D &gc_info,
+		.init			=3D cs75xx_intc_domain_init,
+		.init_data		=3D &setup,
+	};
+	struct irq_domain *domain;
+	struct resource res;
+	int ret, parent_irq;
+	void __iomem *base;
+
+	ret =3D of_address_to_resource(np, 0, &res);
+	if (ret)
+		return ret;
+
+	base =3D of_io_request_and_map(np, 0, of_node_full_name(np));
+	if (IS_ERR(base)) {
+		pr_err("%pOF: unable to map registers\n", np);
+		return PTR_ERR(base);
+	}
+
+	/* Mask everything before the chained handler is installed */
+	writel(0, base + CS75XX_INTC_ENABLE);
+
+	parent_irq =3D irq_of_parse_and_map(np, 0);
+	if (!parent_irq) {
+		pr_err("%pOF: unable to map parent interrupt\n", np);
+		ret =3D -EINVAL;
+		goto err_unmap;
+	}
+
+	setup.base =3D base;
+	setup.parent_irq =3D parent_irq;
+	domain =3D irq_domain_instantiate(&info);
+	if (IS_ERR(domain)) {
+		ret =3D PTR_ERR(domain);
+		goto err_dispose;
+	}
+
+	return 0;
+
+err_dispose:
+	irq_dispose_mapping(parent_irq);
+err_unmap:
+	iounmap(base);
+	release_mem_region(res.start, resource_size(&res));
+	return ret;
+}
+
+IRQCHIP_DECLARE(cs7542_intc, "cortina,cs7542-intc", cs75xx_intc_init);
diff --git a/drivers/irqchip/irq-dw-apb-ictl.c b/drivers/irqchip/irq-dw-apb-i=
ctl.c
index 4240a0dbf627..b3673bc1205c 100644
--- a/drivers/irqchip/irq-dw-apb-ictl.c
+++ b/drivers/irqchip/irq-dw-apb-ictl.c
@@ -54,7 +54,7 @@ static void dw_apb_ictl_handle_irq_cascaded(struct irq_desc=
 *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	int n;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (n =3D 0; n < d->revmap_size; n +=3D 32) {
 		struct irq_chip_generic *gc =3D irq_get_domain_generic_chip(d, n);
@@ -67,8 +67,6 @@ static void dw_apb_ictl_handle_irq_cascaded(struct irq_desc=
 *desc)
 			stat &=3D ~BIT(hwirq);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int dw_apb_ictl_irq_domain_alloc(struct irq_domain *domain, unsigned =
int virq,
diff --git a/drivers/irqchip/irq-econet-en751221.c b/drivers/irqchip/irq-econ=
et-en751221.c
index 2ca5d901866f..6449c7c8cdc1 100644
--- a/drivers/irqchip/irq-econet-en751221.c
+++ b/drivers/irqchip/irq-econet-en751221.c
@@ -18,6 +18,15 @@
  * When VPE#1 requests IRQ 30, the driver manipulates the mask bit for IRQ 2=
9,
  * telling the hardware to mask VPE#1's view of IRQ 30.
  *
+ * The controller does not give each source its own CPU interrupt line. It
+ * presents the number of the pending interrupt plus one, in binary, on the
+ * CPU interrupt lines IP2-IP7, which a CPU in VEIC mode takes as the vector.
+ * Without VEIC, IRQ 21, for example, shows up as 22 =3D 0b010110 on IP3, IP4
+ * and IP6, so the controller is chained to every CPU line listed in its
+ * "interrupts" property. Chained to IP2 alone, it would see the odd-numbered
+ * IRQs only when an even-numbered one, such as the timer, happened to run
+ * the handler.
+ *
  * Copyright (C) 2025 Caleb James DeLisle <cjd@cjdns.fr>
  */
=20
@@ -140,20 +149,21 @@ static void econet_intc_from_parent(struct irq_desc *de=
sc)
 	struct irq_domain *domain;
 	u32 pending0, pending1;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	pending0 =3D ioread32(econet_intc.membase + REG_PENDING0);
 	pending1 =3D ioread32(econet_intc.membase + REG_PENDING1);
=20
-	if (unlikely(!(pending0 | pending1))) {
-		spurious_interrupt();
-	} else {
+	/*
+	 * An interrupt usually raises several CPU lines. It is handled when
+	 * the first of them runs this function, and the others find nothing
+	 * pending.
+	 */
+	if (pending0 | pending1) {
 		domain =3D irq_desc_get_handler_data(desc);
 		econet_intc_handle_pending(domain, pending0, 0);
 		econet_intc_handle_pending(domain, pending1, 32);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 /*
@@ -461,7 +471,22 @@ static int __init econet_intc_of_init(struct device_node=
 *node, struct device_no
 		if (ret)
 			return ret;
 	} else {
+		int nr_parents =3D of_irq_count(node);
+
 		irq_set_chained_handler_and_data(irq, econet_intc_from_parent, domain);
+
+		for (int i =3D 1; i < nr_parents; i++) {
+			int parent =3D irq_of_parse_and_map(node, i);
+
+			if (!parent) {
+				pr_warn("%pOF: DT: Failed to get IRQ %d from 'interrupts'\n",
+					node, i);
+				continue;
+			}
+
+			irq_set_chained_handler_and_data(parent, econet_intc_from_parent,
+							 domain);
+		}
 	}
=20
 	econet_intc.domain =3D domain;
diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-it=
s.c
index 282e4bafb084..dc269d652255 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -49,6 +49,7 @@
 #define ITS_FLAGS_WORKAROUND_CAVIUM_23144	(1ULL << 2)
 #define ITS_FLAGS_FORCE_NON_SHAREABLE		(1ULL << 3)
 #define ITS_FLAGS_WORKAROUND_HISILICON_162100801	(1ULL << 4)
+#define ITS_FLAGS_VMAPP_NEEDS_VSYNC		(1ULL << 5)
=20
 #define RD_LOCAL_LPI_ENABLED                    BIT(0)
 #define RD_LOCAL_PENDTABLE_PREALLOCATED         BIT(1)
@@ -233,6 +234,9 @@ static struct page *its_alloc_pages_node(int node, gfp_t =
gfp,
 	if (ret)
 		return NULL;
=20
+	/* Order the zeroing before any store that exposes the page to the GIC */
+	dsb(ishst);
+
 	return page;
 }
=20
@@ -267,14 +271,19 @@ static void *itt_alloc_pool(int node, int size)
=20
 	do {
 		addr =3D gen_pool_alloc(itt_pool, size);
-		if (addr)
+		if (addr) {
+			memset((void *)addr, 0, size);
 			break;
+		}
=20
-		page =3D its_alloc_pages_node(node, GFP_KERNEL | __GFP_ZERO, 0);
+		page =3D its_alloc_pages_node(node, GFP_KERNEL, 0);
 		if (!page)
 			break;
=20
-		gen_pool_add(itt_pool, (unsigned long)page_address(page), PAGE_SIZE, node);
+		if (gen_pool_add(itt_pool, (unsigned long)page_address(page), PAGE_SIZE, n=
ode)) {
+			its_free_pages(page_address(page), 0);
+			break;
+		}
 	} while (!addr);
=20
 	return (void *)addr;
@@ -895,9 +904,11 @@ static struct its_vpe *its_build_vmapp_cmd(struct its_no=
de *its,
 			its_encode_alloc(cmd, alloc);
 			/*
 			 * Unmapping a VPE is self-synchronizing on GICv4.1,
-			 * no need to issue a VSYNC.
+			 * no need to issue a VSYNC, except on parts that can
+			 * still write to the VPT after the unmap.
 			 */
-			vpe =3D NULL;
+			if (!(its->flags & ITS_FLAGS_VMAPP_NEEDS_VSYNC))
+				vpe =3D NULL;
 		}
=20
 		goto out;
@@ -3004,6 +3015,9 @@ static int allocate_vpe_l1_table(void)
 	pa =3D virt_to_phys(page_address(page));
 	WARN_ON(!IS_ALIGNED(pa, psz));
=20
+	/* Make sure the GIC will observe the zeroed table */
+	gic_flush_dcache_to_poc(page_address(page), np * PAGE_SIZE);
+
 	val |=3D FIELD_PREP(GICR_VPROPBASER_4_1_ADDR, pa >> 12);
 	if (rdists_support_shareable()) {
 		val |=3D GICR_VPROPBASER_RaWb;
@@ -4892,6 +4906,14 @@ static bool its_set_non_coherent(void *data)
 	return true;
 }
=20
+static bool its_enable_vmapp_vsync(void *data)
+{
+	struct its_node *its =3D data;
+
+	its->flags |=3D ITS_FLAGS_VMAPP_NEEDS_VSYNC;
+	return true;
+}
+
 static bool __maybe_unused its_enable_quirk_hip09_162100801(void *data)
 {
 	struct its_node *its =3D data;
@@ -4988,6 +5010,24 @@ static const struct gic_quirk its_quirks[] =3D {
 		.init   =3D its_enable_rk3588001,
 	},
 #endif
+	{
+		.desc	=3D "ITS: GIC-700 erratum 4850137",
+		.iidr	=3D 0x0400043b,
+		.mask	=3D 0xff000fff,
+		.init	=3D its_enable_vmapp_vsync,
+	},
+	{
+		.desc	=3D "ITS: GIC-700T erratum 4860755",
+		.iidr	=3D 0x0800043b,
+		.mask	=3D 0xff000fff,
+		.init	=3D its_enable_vmapp_vsync,
+	},
+	{
+		.desc	=3D "ITS: GIC-720AE erratum 4860751",
+		.iidr	=3D 0x0700043b,
+		.mask	=3D 0xff000fff,
+		.init	=3D its_enable_vmapp_vsync,
+	},
 	{
 		.desc   =3D "ITS: non-coherent attribute",
 		.property =3D "dma-noncoherent",
@@ -5572,7 +5612,6 @@ static void its_node_destroy(struct its_node *its)
=20
 static int __init its_of_probe(struct device_node *node)
 {
-	struct device_node *np;
 	struct resource res;
 	int err;
=20
@@ -5582,8 +5621,8 @@ static int __init its_of_probe(struct device_node *node)
 	 * reset, don't even try to go any further, as this could
 	 * result in something even worse.
 	 */
-	for (np =3D of_find_matching_node(node, its_device_id); np;
-	     np =3D of_find_matching_node(np, its_device_id)) {
+	for (struct device_node *np __free(device_node) =3D of_find_matching_node(n=
ode, its_device_id);
+	     np; np =3D of_find_matching_node(np, its_device_id)) {
 		if (!of_device_is_available(np) ||
 		    !of_property_read_bool(np, "msi-controller") ||
 		    of_address_to_resource(np, 0, &res))
@@ -5594,8 +5633,8 @@ static int __init its_of_probe(struct device_node *node)
 			return err;
 	}
=20
-	for (np =3D of_find_matching_node(node, its_device_id); np;
-	     np =3D of_find_matching_node(np, its_device_id)) {
+	for (struct device_node *np __free(device_node) =3D of_find_matching_node(n=
ode, its_device_id);
+	     np; np =3D of_find_matching_node(np, its_device_id)) {
 		struct its_node *its;
=20
 		if (!of_device_is_available(np))
@@ -5849,7 +5888,7 @@ int __init its_init(struct fwnode_handle *handle, struc=
t rdists *rdists,
 	bool has_v4_1 =3D false;
 	int err;
=20
-	itt_pool =3D gen_pool_create(get_order(ITS_ITT_ALIGN), -1);
+	itt_pool =3D gen_pool_create(ilog2(ITS_ITT_ALIGN), -1);
 	if (!itt_pool)
 		return -ENOMEM;
=20
diff --git a/drivers/irqchip/irq-gic-v3.c b/drivers/irqchip/irq-gic-v3.c
index 94873646d46f..d9049c0679ff 100644
--- a/drivers/irqchip/irq-gic-v3.c
+++ b/drivers/irqchip/irq-gic-v3.c
@@ -87,7 +87,7 @@ static DEFINE_STATIC_KEY_TRUE(supports_deactivate_key);
 #define GIC_LINE_NR	min(GICD_TYPER_SPIS(gic_data.rdists.gicd_typer), 1020U)
 #define GIC_ESPI_NR	GICD_TYPER_ESPIS(gic_data.rdists.gicd_typer)
=20
-static bool nmi_support_forbidden;
+static bool pseudo_nmi_support_forbidden;
=20
 /*
  * There are 16 SGIs, though we only actually use 8 in Linux. The other 8 SG=
Is
@@ -117,7 +117,7 @@ static bool nmi_support_forbidden;
  * - Figure 4-7 Secure read of the priority field for a Non-secure Group 1
  *   interrupt.
  */
-static DEFINE_STATIC_KEY_FALSE(supports_pseudo_nmis);
+static DEFINE_STATIC_KEY_FALSE(supports_pseudo_nmi);
=20
 static u32 gic_get_pribits(void)
 {
@@ -187,7 +187,7 @@ static void __init gic_prio_init(void)
 				pr_warn("Broken GIC integration, security disabled\n");
 		} else {
 			pr_warn("Broken GIC integration, pNMI forbidden\n");
-			nmi_support_forbidden =3D true;
+			pseudo_nmi_support_forbidden =3D true;
 		}
 	}
=20
@@ -514,10 +514,10 @@ static void gic_unmask_irq(struct irq_data *d)
 	gic_poke_irq(d, GICD_ISENABLER);
 }
=20
-static inline bool gic_supports_nmi(void)
+static inline bool gic_supports_pseudo_nmi(void)
 {
 	return IS_ENABLED(CONFIG_ARM64_PSEUDO_NMI) &&
-	       static_branch_likely(&supports_pseudo_nmis);
+	       static_branch_likely(&supports_pseudo_nmi);
 }
=20
 static int gic_irq_set_irqchip_state(struct irq_data *d,
@@ -600,7 +600,7 @@ static int gic_irq_nmi_setup(struct irq_data *d)
 {
 	struct irq_desc *desc =3D irq_to_desc(d->irq);
=20
-	if (!gic_supports_nmi())
+	if (!gic_supports_pseudo_nmi())
 		return -EINVAL;
=20
 	if (gic_peek_irq(d, GICD_ISENABLER)) {
@@ -628,7 +628,7 @@ static void gic_irq_nmi_teardown(struct irq_data *d)
 {
 	struct irq_desc *desc =3D irq_to_desc(d->irq);
=20
-	if (WARN_ON(!gic_supports_nmi()))
+	if (WARN_ON(!gic_supports_pseudo_nmi()))
 		return;
=20
 	if (gic_peek_irq(d, GICD_ISENABLER)) {
@@ -806,7 +806,7 @@ static inline void gic_complete_ack(u32 irqnr)
=20
 static bool gic_rpr_is_nmi_prio(void)
 {
-	if (!gic_supports_nmi())
+	if (!gic_supports_pseudo_nmi())
 		return false;
=20
 	return unlikely(gic_read_rpr() =3D=3D GICV3_PRIO_NMI);
@@ -913,7 +913,7 @@ static void __gic_handle_irq_from_irqsoff(struct pt_regs =
*regs)
=20
 static void __exception_irq_entry gic_handle_irq(struct pt_regs *regs)
 {
-	if (unlikely(gic_supports_nmi() && !interrupts_enabled(regs)))
+	if (unlikely(gic_supports_pseudo_nmi() && !interrupts_enabled(regs)))
 		__gic_handle_irq_from_irqsoff(regs);
 	else
 		__gic_handle_irq_from_irqson(regs);
@@ -1164,7 +1164,7 @@ static void gic_cpu_sys_reg_init(void)
 	/* Set priority mask register */
 	if (!gic_prio_masking_enabled()) {
 		write_gicreg(DEFAULT_PMR_VALUE, ICC_PMR_EL1);
-	} else if (gic_supports_nmi()) {
+	} else if (gic_supports_pseudo_nmi()) {
 		/*
 		 * Check that all CPUs use the same priority space.
 		 *
@@ -1958,15 +1958,15 @@ static const struct gic_quirk gic_quirks[] =3D {
 	}
 };
=20
-static void gic_enable_nmi_support(void)
+static void gic_enable_pseudo_nmi(void)
 {
-	if (!gic_prio_masking_enabled() || nmi_support_forbidden)
+	if (!gic_prio_masking_enabled() || pseudo_nmi_support_forbidden)
 		return;
=20
 	pr_info("Pseudo-NMIs enabled using %s ICC_PMR_EL1 synchronisation\n",
 		gic_has_relaxed_pmr_sync() ? "relaxed" : "forced");
=20
-	static_branch_enable(&supports_pseudo_nmis);
+	static_branch_enable(&supports_pseudo_nmi);
=20
 	if (static_branch_likely(&supports_deactivate_key))
 		gic_eoimode1_chip.flags |=3D IRQCHIP_SUPPORTS_NMI;
@@ -2050,7 +2050,7 @@ static int __init gic_init_bases(phys_addr_t dist_phys_=
base,
 	gic_prio_init();
 	gic_dist_init();
 	gic_cpu_init();
-	gic_enable_nmi_support();
+	gic_enable_pseudo_nmi();
 	gic_smp_init();
 	gic_cpu_pm_init();
=20
diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-ir=
s.c
index 9d60f474aa4f..4d4933b6566b 100644
--- a/drivers/irqchip/irq-gic-v5-irs.c
+++ b/drivers/irqchip/irq-gic-v5-irs.c
@@ -7,21 +7,35 @@
=20
 #include <linux/acpi.h>
 #include <linux/kmemleak.h>
-#include <linux/log2.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
+#include <linux/spinlock.h>
=20
 #include <linux/irqchip.h>
 #include <linux/irqchip/arm-gic-v5.h>
=20
 /*
- * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
- * table. Systems supporting only a 1-level IST table aren't expected
- * to require more than 2^12 LPIs. Tweak as required.
+ * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks f=
or
+ * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
+ * LPI_ID_BITS_LINEAR represents the default number of LPI ID bits for such
+ * systems, which aren't expected to require too many LPIs. MIN_LPI_ID_BITS =
is
+ * at most 14 as per the architecture.
+ *
+ * On hardware with 2-level IST support, the driver opts into a linear table
+ * only when the whole ID space fits in one L2 table. The table is then at m=
ost
+ * 64KB, which is smaller than the size required in the linear table worst c=
ase
+ * scenario outlined above.
  */
 #define LPI_ID_BITS_LINEAR		12
+#define GICV5_LINEAR_IST_ID_BITS_MAX	MAX(LPI_ID_BITS_LINEAR, 14)
+
+static_assert(GICV5_LINEAR_IST_SIZE(GICV5_LINEAR_IST_ID_BITS_MAX,
+				    GICV5_IRS_IST_CFGR_ISTSZ_MAX) <=3D KMALLOC_MAX_SIZE,
+	      "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");
=20
 static DEFINE_PER_CPU_READ_MOSTLY(struct gicv5_irs_chip_data *, per_cpu_irs_=
data);
+/* Synchronization requests must not overlap in an IRS Domain. */
+static DEFINE_RAW_SPINLOCK(irs_sync_lock);
 static LIST_HEAD(irs_nodes);
=20
 static u32 irs_readl_relaxed(struct gicv5_irs_chip_data *irs_data,
@@ -78,20 +92,6 @@ static int __init gicv5_irs_init_ist_linear(struct gicv5_i=
rs_chip_data *irs_data
 	n =3D max(5, lpi_id_bits + 1 + istsz);
=20
 	l2istsz =3D BIT(n + 1);
-	/*
-	 * Check memory requirements. For a linear IST we cap the
-	 * number of ID bits to a value that should never exceed
-	 * kmalloc interface memory allocation limits, so this
-	 * check is really belt and braces.
-	 */
-	if (l2istsz > KMALLOC_MAX_SIZE) {
-		u8 lpi_id_cap =3D ilog2(KMALLOC_MAX_SIZE) - 2 + istsz;
-
-		pr_warn("Limiting LPI ID bits from %u to %u\n",
-			lpi_id_bits, lpi_id_cap);
-		lpi_id_bits =3D lpi_id_cap;
-		l2istsz =3D KMALLOC_MAX_SIZE;
-	}
=20
 	ist =3D kzalloc(l2istsz, GFP_KERNEL);
 	if (!ist)
@@ -317,9 +317,9 @@ static int __init gicv5_irs_init_ist(struct gicv5_irs_chi=
p_data *irs_data)
 	 * number of IDs.
 	 *
 	 * For 1-level tables, we should support a number of bits that
-	 * is >=3D min_lpi_id_bits but cap it to LPI_ID_BITS_LINEAR lest
-	 * the level 1-table gets too large and its memory allocation
-	 * may fail.
+	 * is >=3D min_lpi_id_bits but default to LPI_ID_BITS_LINEAR to keep
+	 * the table small. The worst case is checked at build time, see
+	 * GICV5_LINEAR_IST_ID_BITS_MAX.
 	 */
 	if (two_levels) {
 		lpi_id_bits =3D idr2_id_bits;
@@ -507,10 +507,11 @@ void gicv5_irs_syncr(void)
 		return;
=20
 	syncr =3D FIELD_PREP(GICV5_IRS_SYNCR_SYNC, 1);
+	guard(raw_spinlock_irqsave)(&irs_sync_lock);
 	irs_writel_relaxed(irs_data, syncr, GICV5_IRS_SYNCR);
=20
-	gicv5_wait_for_op(irs_data->irs_base, GICV5_IRS_SYNC_STATUSR,
-			  GICV5_IRS_SYNC_STATUSR_IDLE);
+	gicv5_wait_for_op_atomic(irs_data->irs_base, GICV5_IRS_SYNC_STATUSR,
+				 GICV5_IRS_SYNC_STATUSR_IDLE, NULL);
 }
=20
 int gicv5_irs_register_cpu(int cpuid)
@@ -541,12 +542,15 @@ int gicv5_irs_register_cpu(int cpuid)
 		return -ENXIO;
 	}
=20
-	cr0 =3D FIELD_PREP(GICV5_IRS_PE_CR0_DPS, 0x1);
-	irs_writel_relaxed(irs_data, cr0, GICV5_IRS_PE_CR0);
+	/* IRS_PE_CR0.DPS is RES0 when 1ofN routing is unsupported. */
+	if (gicv5_global_data.one_of_n) {
+		cr0 =3D FIELD_PREP(GICV5_IRS_PE_CR0_DPS, 0x1);
+		irs_writel_relaxed(irs_data, cr0, GICV5_IRS_PE_CR0);
=20
-	ret =3D gicv5_irs_wait_for_pe_cr0(irs_data);
-	if (ret)
-		return ret;
+		ret =3D gicv5_irs_wait_for_pe_cr0(irs_data);
+		if (ret)
+			return ret;
+	}
=20
 	pr_debug("CPU %d enabled PE IAFFID 0x%x\n", cpuid, iaffid);
=20
@@ -725,6 +729,7 @@ static int __init gicv5_irs_init(struct gicv5_irs_chip_da=
ta *irs_data)
 	if (list_empty(&irs_nodes)) {
 		idr =3D irs_readl_relaxed(irs_data, GICV5_IRS_IDR0);
 		gicv5_global_data.virt_capable =3D !!FIELD_GET(GICV5_IRS_IDR0_VIRT, idr);
+		gicv5_global_data.one_of_n =3D !!FIELD_GET(GICV5_IRS_IDR0_ONE_N, idr);
=20
 		idr =3D irs_readl_relaxed(irs_data, GICV5_IRS_IDR1);
 		irs_setup_pri_bits(idr);
diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-it=
s.c
index 28e39b065de0..5d8256834ab9 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -11,11 +11,13 @@
 #include <linux/iommu.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
+#include <linux/kmemleak.h>
 #include <linux/msi.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/of_irq.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
=20
 #include <linux/irqchip.h>
 #include <linux/irqchip/arm-gic-v5.h>
@@ -28,6 +30,8 @@
 struct gicv5_its_chip_data {
 	struct	xarray			its_devices;
 	struct	mutex			dev_alloc_lock;
+	/* Event and device invalidation commands share DIDR. */
+	raw_spinlock_t			inv_lock;
 	struct	fwnode_handle		*fwnode;
 	struct gicv5_its_devtab_cfg	devtab_cfgr;
 	void	__iomem			*its_base;
@@ -129,6 +133,8 @@ static int gicv5_its_itt_cache_inv(struct gicv5_its_chip_=
data *its, u32 device_i
 	eidr =3D FIELD_PREP(GICV5_ITS_EIDR_EVENTID, event_id);
 	eventr =3D FIELD_PREP(GICV5_ITS_INV_EVENTR_I, 0x1);
=20
+	guard(raw_spinlock_irqsave)(&its->inv_lock);
+
 	its_writeq_relaxed(its, didr, GICV5_ITS_DIDR);
 	its_writel_relaxed(its, eidr, GICV5_ITS_EIDR);
 	its_writel_relaxed(its, eventr, GICV5_ITS_INV_EVENTR);
@@ -160,6 +166,23 @@ static void gicv5_its_free_itt(struct gicv5_its_dev *its=
_dev)
 		gicv5_its_free_itt_two_level(its_dev);
 }
=20
+/* The ITS may still reference these allocations after its_dev is freed. */
+static void gicv5_its_itt_not_leak(struct gicv5_its_dev *its_dev)
+{
+	unsigned int i;
+
+	if (!its_dev->itt_cfg.l2itt) {
+		kmemleak_not_leak(its_dev->itt_cfg.linear.itt);
+		return;
+	}
+
+	for (i =3D 0; i < its_dev->itt_cfg.l2.num_l1_ents; i++)
+		kmemleak_not_leak(its_dev->itt_cfg.l2.l2ptrs[i]);
+
+	kmemleak_not_leak(its_dev->itt_cfg.l2.l2ptrs);
+	kmemleak_not_leak(its_dev->itt_cfg.l2.l1itt);
+}
+
 static int gicv5_its_create_itt_linear(struct gicv5_its_chip_data *its,
 				       struct gicv5_its_dev *its_dev,
 				       unsigned int event_id_bits)
@@ -332,7 +355,7 @@ static bool gicv5_its_l2sz_two_level(bool devtab, u32 its=
_idr1, u8 id_bits, u8 *
=20
 	l2_bits =3D gicv5_its_l2sz_to_l2_bits(l2_sz);
=20
-	if (l2_bits > id_bits)
+	if (l2_bits >=3D id_bits)
 		return false;
=20
 	*sz =3D l2_sz;
@@ -360,23 +383,33 @@ static __le64 *gicv5_its_device_get_itte_ref(struct gic=
v5_its_dev *its_dev,
 	return &l2_itt[l2_idx];
 }
=20
-static int gicv5_its_device_cache_inv(struct gicv5_its_chip_data *its,
-				      struct gicv5_its_dev *its_dev)
+static int __gicv5_its_device_cache_inv(struct gicv5_its_chip_data *its,
+					u32 device_id, u8 event_id_bits, bool l1)
 {
 	u32 devicer;
 	u64 didr;
=20
-	didr =3D FIELD_PREP(GICV5_ITS_DIDR_DEVICEID, its_dev->device_id);
+	didr =3D FIELD_PREP(GICV5_ITS_DIDR_DEVICEID, device_id);
 	devicer =3D FIELD_PREP(GICV5_ITS_INV_DEVICER_I, 0x1)	|
 		  FIELD_PREP(GICV5_ITS_INV_DEVICER_EVENTID_BITS,
-			     its_dev->itt_cfg.event_id_bits)	|
-		  FIELD_PREP(GICV5_ITS_INV_DEVICER_L1, 0x0);
+			     event_id_bits)			|
+		  FIELD_PREP(GICV5_ITS_INV_DEVICER_L1, l1);
+
+	guard(raw_spinlock_irqsave)(&its->inv_lock);
+
 	its_writeq_relaxed(its, didr, GICV5_ITS_DIDR);
 	its_writel_relaxed(its, devicer, GICV5_ITS_INV_DEVICER);
=20
 	return gicv5_its_cache_sync(its);
 }
=20
+static int gicv5_its_device_cache_inv(struct gicv5_its_chip_data *its,
+				      struct gicv5_its_dev *its_dev)
+{
+	return __gicv5_its_device_cache_inv(its, its_dev->device_id,
+					    its_dev->itt_cfg.event_id_bits, false);
+}
+
 /*
  * Allocate a level 2 device table entry, update L1 parent to reference it.
  * Only used for 2-level device tables, and it is called on demand.
@@ -407,6 +440,8 @@ static int gicv5_its_alloc_l2_devtab(struct gicv5_its_chi=
p_data *its,
 	if (!l2devtab)
 		return -ENOMEM;
=20
+	gicv5_its_dcache_clean(its, l2devtab, BIT(span) * sizeof(*l2devtab));
+
 	its->devtab_cfgr.l2.l2ptrs[l1_index] =3D l2devtab;
=20
 	l1dte =3D FIELD_PREP(GICV5_DTL1E_SPAN, span)			|
@@ -414,7 +449,12 @@ static int gicv5_its_alloc_l2_devtab(struct gicv5_its_ch=
ip_data *its,
 		FIELD_PREP(GICV5_DTL1E_VALID, 0x1);
 	its_write_table_entry(its, &l1devtab[l1_index], l1dte);
=20
-	return 0;
+	/*
+	 * Invalidate any cached L1 DTE before using the new L2 table.
+	 * With L1 set, EVENTID_BITS uses the maximum ITS_IDR2.EVENTID_BITS
+	 * value regardless of the supplied value.
+	 */
+	return __gicv5_its_device_cache_inv(its, l1_index << l2_bits, 0, true);
 }
=20
 static __le64 *gicv5_its_devtab_get_dte_ref(struct gicv5_its_chip_data *its,
@@ -532,8 +572,9 @@ static int gicv5_its_device_register(struct gicv5_its_chi=
p_data *its,
=20
 	ret =3D gicv5_its_device_cache_inv(its, its_dev);
 	if (ret) {
+		/* The ITS may still have a cached reference to the ITT. */
 		its_write_table_entry(its, dte, 0);
-		gicv5_its_free_itt(its_dev);
+		gicv5_its_itt_not_leak(its_dev);
 		return ret;
 	}
=20
@@ -548,6 +589,7 @@ static int gicv5_its_device_unregister(struct gicv5_its_c=
hip_data *its,
 				       struct gicv5_its_dev *its_dev)
 {
 	__le64 *dte;
+	int ret;
=20
 	dte =3D gicv5_its_devtab_get_dte_ref(its, its_dev->device_id, false);
=20
@@ -560,9 +602,16 @@ static int gicv5_its_device_unregister(struct gicv5_its_=
chip_data *its,
 	/* Zero everything - make it clear that this is an invalid entry */
 	its_write_table_entry(its, dte, 0);
=20
+	ret =3D gicv5_its_device_cache_inv(its, its_dev);
+	if (ret) {
+		gicv5_its_itt_not_leak(its_dev);
+		return ret;
+	}
+
+	/* Only release the ITT once the ITS has discarded its references. */
 	gicv5_its_free_itt(its_dev);
=20
-	return gicv5_its_device_cache_inv(its, its_dev);
+	return 0;
 }
=20
 /*
@@ -572,6 +621,7 @@ static int gicv5_its_device_unregister(struct gicv5_its_c=
hip_data *its,
 static int gicv5_its_alloc_devtab_linear(struct gicv5_its_chip_data *its,
 					u8 device_id_bits)
 {
+	u8 device_id_cap;
 	__le64 *devtab;
 	size_t sz;
 	u64 baser;
@@ -584,10 +634,8 @@ static int gicv5_its_alloc_devtab_linear(struct gicv5_it=
s_chip_data *its,
 	 * kmalloc limits so that the system can chug along with a linear
 	 * device table.
 	 */
-	sz =3D BIT_ULL(device_id_bits) * sizeof(*devtab);
-	if (sz > KMALLOC_MAX_SIZE) {
-		u8 device_id_cap =3D ilog2(KMALLOC_MAX_SIZE/sizeof(*devtab));
-
+	device_id_cap =3D ilog2(KMALLOC_MAX_SIZE / sizeof(*devtab));
+	if (device_id_bits > device_id_cap) {
 		pr_warn("Limiting device ID bits from %u to %u\n",
 			device_id_bits, device_id_cap);
 		device_id_bits =3D device_id_cap;
@@ -597,6 +645,7 @@ static int gicv5_its_alloc_devtab_linear(struct gicv5_its=
_chip_data *its,
 	if (!devtab)
 		return -ENOMEM;
=20
+	sz =3D BIT_ULL(device_id_bits) * sizeof(*devtab);
 	gicv5_its_dcache_clean(its, devtab, sz);
=20
 	cfgr =3D FIELD_PREP(GICV5_ITS_DT_CFGR_STRUCTURE,
@@ -1101,7 +1150,6 @@ static int gicv5_its_init_domain(struct gicv5_its_chip_=
data *its, struct irq_dom
 static int __init gicv5_its_init_bases(void __iomem *its_base, struct fwnode=
_handle *handle,
 				       struct irq_domain *parent_domain, bool noncoherent)
 {
-	struct device_node *np =3D to_of_node(handle);
 	struct gicv5_its_chip_data *its_node;
 	u32 cr0, cr1;
 	bool enabled;
@@ -1112,6 +1160,7 @@ static int __init gicv5_its_init_bases(void __iomem *it=
s_base, struct fwnode_han
 		return -ENOMEM;
=20
 	mutex_init(&its_node->dev_alloc_lock);
+	raw_spin_lock_init(&its_node->inv_lock);
 	xa_init(&its_node->its_devices);
 	its_node->fwnode =3D handle;
 	its_node->its_base =3D its_base;
@@ -1120,13 +1169,14 @@ static int __init gicv5_its_init_bases(void __iomem *=
its_base, struct fwnode_han
=20
 	cr0 =3D its_readl_relaxed(its_node, GICV5_ITS_CR0);
 	enabled =3D FIELD_GET(GICV5_ITS_CR0_ITSEN, cr0);
-	if (WARN(enabled, "ITS %s enabled, disabling it before proceeding\n", np->f=
ull_name)) {
+	if (WARN(enabled, "ITS %s enabled, disabling it before proceeding\n",
+		 fwnode_get_name(handle))) {
 		ret =3D gicv5_its_disable(its_node);
 		if (ret)
 			goto out_free_node;
 	}
=20
-	if (of_property_read_bool(np, "dma-noncoherent")) {
+	if (noncoherent) {
 		/*
 		 * A non-coherent ITS implies that some cache levels cannot be
 		 * used coherently by the cores and GIC. Our only option is to mark
@@ -1177,6 +1227,7 @@ static int __init gicv5_its_init_bases(void __iomem *it=
s_base, struct fwnode_han
 static int __init gicv5_its_init(struct device_node *node)
 {
 	void __iomem *its_base;
+	struct resource res;
 	int ret, idx;
=20
 	idx =3D of_property_match_string(node, "reg-names", "ns-config");
@@ -1185,6 +1236,11 @@ static int __init gicv5_its_init(struct device_node *n=
ode)
 		return -ENODEV;
 	}
=20
+	/* Save the region to release if ITS setup fails after mapping it. */
+	ret =3D of_address_to_resource(node, idx, &res);
+	if (ret)
+		return ret;
+
 	its_base =3D of_io_request_and_map(node, idx, of_node_full_name(node));
 	if (IS_ERR(its_base)) {
 		pr_err("%pOF: unable to map GICv5 ITS_CONFIG_FRAME\n", node);
@@ -1201,6 +1257,7 @@ static int __init gicv5_its_init(struct device_node *no=
de)
=20
 out_unmap:
 	iounmap(its_base);
+	release_mem_region(res.start, resource_size(&res));
 	return ret;
 }
=20
diff --git a/drivers/irqchip/irq-gic-v5.c b/drivers/irqchip/irq-gic-v5.c
index 8c0303af71e7..1bcae9c50edc 100644
--- a/drivers/irqchip/irq-gic-v5.c
+++ b/drivers/irqchip/irq-gic-v5.c
@@ -85,16 +85,17 @@ static void gicv5_ppi_priority_init(void)
 	isb();
 }
=20
-static void gicv5_hwirq_init(irq_hw_number_t hwirq, u8 priority, u8 hwirq_ty=
pe)
+static __always_inline void gicv5_hwirq_set_priority(irq_hw_number_t hwirq, =
u8 priority, u8 hwirq_type)
 {
 	u64 cdpri;
=20
-	if (hwirq_type =3D=3D GICV5_HWIRQ_TYPE_LPI || hwirq_type =3D=3D GICV5_HWIRQ=
_TYPE_SPI) {
-		cdpri =3D FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
-			FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
-			FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
-		gic_insn(cdpri, CDPRI);
-	}
+	BUILD_BUG_ON(hwirq_type !=3D GICV5_HWIRQ_TYPE_LPI && hwirq_type !=3D GICV5_=
HWIRQ_TYPE_SPI);
+
+	cdpri =3D FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
+		FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
+		FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
+
+	gic_insn(cdpri, CDPRI);
 }
=20
 static void gicv5_ppi_irq_mask(struct irq_data *d)
@@ -727,13 +728,22 @@ static int gicv5_irq_spi_domain_alloc(struct irq_domain=
 *domain, unsigned int vi
=20
 	irqd =3D irq_desc_get_irq_data(irq_to_desc(virq));
 	chip_data =3D gicv5_irs_lookup_by_spi_id(hwirq);
+	/*
+	 * The global SPI range may contain IDs not covered by any IRS, i.e., it
+	 * may have gaps, in which case there is no IRS to back the SPI. Catch
+	 * broken firmware trying to use any of those SPIs.
+	 */
+	if (!chip_data) {
+		pr_warn(FW_BUG "Unimplemented SPI (0x%lx)!\n", hwirq);
+		return -EINVAL;
+	}
=20
 	irq_domain_set_info(domain, virq, hwirq, &gicv5_spi_irq_chip, chip_data,
 			    handle_fasteoi_irq, NULL, NULL);
 	irq_set_probe(virq);
 	irqd_set_single_target(irqd);
=20
-	gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
+	gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
=20
 	return 0;
 }
@@ -824,7 +834,7 @@ static int gicv5_irq_lpi_domain_alloc(struct irq_domain *=
domain, unsigned int vi
 				    NULL, handle_fasteoi_irq, NULL, NULL);
 		irqd_set_single_target(irqd);
=20
-		gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
+		gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
 		gicv5_lpi_config_reset(irqd);
 	}
=20
diff --git a/drivers/irqchip/irq-gic.c b/drivers/irqchip/irq-gic.c
index a5ca04e9be64..97d398438b7e 100644
--- a/drivers/irqchip/irq-gic.c
+++ b/drivers/irqchip/irq-gic.c
@@ -379,20 +379,18 @@ static void gic_handle_cascade_irq(struct irq_desc *des=
c)
 	unsigned long status;
 	int ret;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	status =3D readl_relaxed(gic_data_cpu_base(chip_data) + GIC_CPU_INTACK);
=20
 	gic_irq =3D (status & GICC_IAR_INT_ID_MASK);
 	if (gic_irq =3D=3D GICC_INT_SPURIOUS)
-		goto out;
+		return;
=20
 	isb();
 	ret =3D generic_handle_domain_irq(chip_data->domain, gic_irq);
 	if (unlikely(ret))
 		handle_bad_irq(desc);
- out:
-	chained_irq_exit(chip, desc);
 }
=20
 static void gic_irq_print_chip(struct irq_data *d, struct seq_file *p)
diff --git a/drivers/irqchip/irq-goldfish-pic.c b/drivers/irqchip/irq-goldfis=
h-pic.c
index d458cf898f8e..6aa4acd8ab02 100644
--- a/drivers/irqchip/irq-goldfish-pic.c
+++ b/drivers/irqchip/irq-goldfish-pic.c
@@ -36,7 +36,7 @@ static void goldfish_pic_cascade(struct irq_desc *desc)
 	struct irq_chip *host_chip =3D irq_desc_get_chip(desc);
 	u32 pending, hwirq;
=20
-	chained_irq_enter(host_chip, desc);
+	guard_chained_irq(host_chip, desc);
=20
 	pending =3D readl(gfpic->base + GFPIC_REG_IRQ_PENDING);
 	while (pending) {
@@ -44,8 +44,6 @@ static void goldfish_pic_cascade(struct irq_desc *desc)
 		generic_handle_domain_irq(gfpic->irq_domain, hwirq);
 		pending &=3D ~(1 << hwirq);
 	}
-
-	chained_irq_exit(host_chip, desc);
 }
=20
 static const struct irq_domain_ops goldfish_irq_domain_ops =3D {
diff --git a/drivers/irqchip/irq-idt3243x.c b/drivers/irqchip/irq-idt3243x.c
index 8b150c7f7e46..6af1ddfc0e64 100644
--- a/drivers/irqchip/irq-idt3243x.c
+++ b/drivers/irqchip/irq-idt3243x.c
@@ -30,7 +30,7 @@ static void idt_irq_dispatch(struct irq_desc *desc)
 	struct irq_chip *host_chip =3D irq_desc_get_chip(desc);
 	u32 pending, hwirq;
=20
-	chained_irq_enter(host_chip, desc);
+	guard_chained_irq(host_chip, desc);
=20
 	pending =3D irq_reg_readl(idtpic->gc, IDT_PIC_IRQ_PEND);
 	pending &=3D ~idtpic->gc->mask_cache;
@@ -39,8 +39,6 @@ static void idt_irq_dispatch(struct irq_desc *desc)
 		generic_handle_domain_irq(idtpic->irq_domain, hwirq);
 		pending &=3D ~(1 << hwirq);
 	}
-
-	chained_irq_exit(host_chip, desc);
 }
=20
 static int idt_pic_init(struct device_node *of_node, struct device_node *par=
ent)
diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmu=
x.c
index de2a8f98f625..a363ddd8a40a 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -187,15 +187,13 @@ static void imx_intmux_irq_handler(struct irq_desc *des=
c)
 	unsigned long irqstat;
 	int pos;
=20
-	chained_irq_enter(irq_desc_get_chip(desc), desc);
+	guard_chained_irq(irq_desc_get_chip(desc), desc);
=20
 	/* read the interrupt source pending status of this channel */
 	irqstat =3D readl_relaxed(data->regs + CHANIPR(idx));
=20
 	for_each_set_bit(pos, &irqstat, 32)
 		generic_handle_domain_irq(irqchip_data->domain, pos);
-
-	chained_irq_exit(irq_desc_get_chip(desc), desc);
 }
=20
 static int imx_intmux_probe(struct platform_device *pdev)
diff --git a/drivers/irqchip/irq-imx-irqsteer.c b/drivers/irqchip/irq-imx-irq=
steer.c
index 87b07f517be3..d005edf1d80e 100644
--- a/drivers/irqchip/irq-imx-irqsteer.c
+++ b/drivers/irqchip/irq-imx-irqsteer.c
@@ -10,6 +10,7 @@
 #include <linux/irqchip/chained_irq.h>
 #include <linux/irqdomain.h>
 #include <linux/kernel.h>
+#include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_irq.h>
 #include <linux/platform_device.h>
@@ -147,7 +148,7 @@ static void imx_irqsteer_irq_handler(struct irq_desc *des=
c)
 	int hwirq;
 	int irq, i;
=20
-	chained_irq_enter(irq_desc_get_chip(desc), desc);
+	guard_chained_irq(irq_desc_get_chip(desc), desc);
=20
 	irq =3D irq_desc_get_irq(desc);
 	hwirq =3D imx_irqsteer_get_hwirq_base(data, irq);
@@ -171,8 +172,6 @@ static void imx_irqsteer_irq_handler(struct irq_desc *des=
c)
 		for_each_set_bit(pos, &irqmap, 32)
 			generic_handle_domain_irq(data->domain, pos + hwirq);
 	}
-
-	chained_irq_exit(irq_desc_get_chip(desc), desc);
 }
=20
 static int imx_irqsteer_probe(struct platform_device *pdev)
@@ -193,7 +192,7 @@ static int imx_irqsteer_probe(struct platform_device *pde=
v)
 		return PTR_ERR(data->regs);
 	}
=20
-	data->ipg_clk =3D devm_clk_get(&pdev->dev, "ipg");
+	data->ipg_clk =3D devm_clk_get_enabled(&pdev->dev, "ipg");
 	if (IS_ERR(data->ipg_clk))
 		return dev_err_probe(&pdev->dev, PTR_ERR(data->ipg_clk),
 				     "failed to get ipg clk\n");
@@ -217,6 +216,8 @@ static int imx_irqsteer_probe(struct platform_device *pde=
v)
 	 */
 	data->irq_count =3D DIV_ROUND_UP(irqs_num, 64);
 	data->reg_num =3D irqs_num / 32;
+	if (!data->irq_count || data->irq_count > CHAN_MAX_OUTPUT_INT)
+		return -EINVAL;
=20
 	if (IS_ENABLED(CONFIG_PM)) {
 		data->saved_reg =3D devm_kzalloc(&pdev->dev,
@@ -226,30 +227,33 @@ static int imx_irqsteer_probe(struct platform_device *p=
dev)
 			return -ENOMEM;
 	}
=20
-	ret =3D clk_prepare_enable(data->ipg_clk);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to enable ipg clk: %d\n", ret);
-		return ret;
-	}
-
 	/* steer all IRQs into configured channel */
 	if (irqsteer_has_chanctrl(data->devtype_data))
 		writel_relaxed(BIT(data->channel), data->regs + CHANCTRL);
=20
-	data->domain =3D irq_domain_create_linear(dev_fwnode(&pdev->dev), data->reg=
_num * 32,
-						&imx_irqsteer_domain_ops, data);
+	/*
+	 * Mask all interrupts before wiring up the chained handlers. CHANMASK
+	 * has inverted polarity (a set bit enables the interrupt), so writing
+	 * zero masks the source.
+	 */
+	for (i =3D 0; i < data->reg_num; i++)
+		writel_relaxed(0, data->regs + CHANMASK(i, data->reg_num));
+
+	platform_set_drvdata(pdev, data);
+
+	ret =3D devm_pm_runtime_set_active_enabled(&pdev->dev);
+	if (ret)
+		return ret;
+
+	data->domain =3D devm_irq_domain_create_linear(&pdev->dev, dev_fwnode(&pdev=
->dev),
+						     data->reg_num * 32,
+						     &imx_irqsteer_domain_ops, data);
 	if (!data->domain) {
 		dev_err(&pdev->dev, "failed to create IRQ domain\n");
-		ret =3D -ENOMEM;
-		goto out;
+		return -ENOMEM;
 	}
 	irq_domain_set_pm_device(data->domain, &pdev->dev);
=20
-	if (!data->irq_count || data->irq_count > CHAN_MAX_OUTPUT_INT) {
-		ret =3D -EINVAL;
-		goto out;
-	}
-
 	for (i =3D 0; i < data->irq_count; i++) {
 		data->irq[i] =3D irq_of_parse_and_map(np, i);
 		if (!data->irq[i])
@@ -260,33 +264,37 @@ static int imx_irqsteer_probe(struct platform_device *p=
dev)
 						 data);
 	}
=20
-	platform_set_drvdata(pdev, data);
-
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-
 	return 0;
-out:
-	clk_disable_unprepare(data->ipg_clk);
-	return ret;
 }
=20
 static void imx_irqsteer_remove(struct platform_device *pdev)
 {
 	struct irqsteer_data *irqsteer_data =3D platform_get_drvdata(pdev);
-	int i;
=20
-	for (i =3D 0; i < irqsteer_data->irq_count; i++) {
+	/*
+	 * The device may be runtime-suspended here, in which case the runtime
+	 * suspend callback has already dropped the clock enable count. Resume
+	 * it so the devres clk_disable_unprepare(), which runs after remove(),
+	 * finds the clock enabled and stays balanced. On success drop the
+	 * usage count again with pm_runtime_put_noidle(): it must not trigger a
+	 * suspend (which would re-disable the clock) and must not leak to the
+	 * next probe of this persistent device.
+	 */
+	int ret =3D pm_runtime_resume_and_get(&pdev->dev);
+
+	for (int i =3D 0; i < irqsteer_data->irq_count; i++) {
 		if (!irqsteer_data->irq[i])
 			break;
=20
-		irq_set_chained_handler_and_data(irqsteer_data->irq[i],
-						 NULL, NULL);
+		irq_set_chained_handler_and_data(irqsteer_data->irq[i], NULL, NULL);
+		irq_dispose_mapping(irqsteer_data->irq[i]);
 	}
=20
-	irq_domain_remove(irqsteer_data->domain);
+	for (unsigned int hwirq =3D 0; hwirq < irqsteer_data->reg_num * 32; hwirq++)
+		irq_dispose_mapping(irq_find_mapping(irqsteer_data->domain, hwirq));
=20
-	clk_disable_unprepare(irqsteer_data->ipg_clk);
+	if (ret >=3D 0)
+		pm_runtime_put_noidle(&pdev->dev);
 }
=20
 #ifdef CONFIG_PM
@@ -316,7 +324,7 @@ static int imx_irqsteer_suspend(struct device *dev)
 	struct irqsteer_data *irqsteer_data =3D dev_get_drvdata(dev);
=20
 	imx_irqsteer_save_regs(irqsteer_data);
-	clk_disable_unprepare(irqsteer_data->ipg_clk);
+	clk_disable(irqsteer_data->ipg_clk);
=20
 	return 0;
 }
@@ -326,7 +334,7 @@ static int imx_irqsteer_resume(struct device *dev)
 	struct irqsteer_data *irqsteer_data =3D dev_get_drvdata(dev);
 	int ret;
=20
-	ret =3D clk_prepare_enable(irqsteer_data->ipg_clk);
+	ret =3D clk_enable(irqsteer_data->ipg_clk);
 	if (ret) {
 		dev_err(dev, "failed to enable ipg clk: %d\n", ret);
 		return ret;
@@ -349,6 +357,7 @@ static const struct of_device_id imx_irqsteer_dt_ids[] =
=3D {
 	{ .compatible =3D "nxp,s32n79-irqsteer",	.data =3D &s32n79_data },
 	{},
 };
+MODULE_DEVICE_TABLE(of, imx_irqsteer_dt_ids);
=20
 static struct platform_driver imx_irqsteer_driver =3D {
 	.driver =3D {
@@ -359,4 +368,7 @@ static struct platform_driver imx_irqsteer_driver =3D {
 	.probe		=3D imx_irqsteer_probe,
 	.remove		=3D imx_irqsteer_remove,
 };
-builtin_platform_driver(imx_irqsteer_driver);
+module_platform_driver(imx_irqsteer_driver);
+
+MODULE_DESCRIPTION("i.MX IRQSTEER interrupt multiplexer/remapper driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/irqchip/irq-imx-mu-msi.c b/drivers/irqchip/irq-imx-mu-ms=
i.c
index c598f2f52fc6..2388f79b5081 100644
--- a/drivers/irqchip/irq-imx-mu-msi.c
+++ b/drivers/irqchip/irq-imx-mu-msi.c
@@ -197,12 +197,11 @@ static void imx_mu_msi_irq_handler(struct irq_desc *des=
c)
=20
 	status =3D imx_mu_read(msi_data, msi_data->cfg->xSR[IMX_MU_RSR]);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	for (i =3D 0; i < IMX_MU_CHANS; i++) {
 		if (status & IMX_MU_xSR_RFn(msi_data, i))
 			generic_handle_domain_irq(msi_data->msi_domain, i);
 	}
-	chained_irq_exit(chip, desc);
 }
=20
 #define IMX_MU_MSI_FLAGS_REQUIRED	(MSI_FLAG_USE_DEF_DOM_OPS |	\
@@ -238,6 +237,7 @@ static int imx_mu_msi_domains_init(struct imx_mu_msi *msi=
_data, struct device *d
 		return -ENOMEM;
 	}
 	parent->dev =3D parent->pm_dev =3D dev;
+	msi_data->msi_domain =3D parent;
 	return 0;
 }
=20
@@ -299,8 +299,8 @@ static const struct imx_mu_dcfg imx_mu_cfg_imx8ulp =3D {
 static int imx_mu_probe(struct platform_device *pdev, struct device_node *pa=
rent,
 			const struct imx_mu_dcfg *cfg)
 {
-	struct device_link *pd_link_a;
-	struct device_link *pd_link_b;
+	struct device_link *pd_link_a =3D NULL;
+	struct device_link *pd_link_b =3D NULL;
 	struct imx_mu_msi *msi_data;
 	struct resource *res;
 	struct device *pd_a;
@@ -344,33 +344,38 @@ static int imx_mu_probe(struct platform_device *pdev, s=
truct device_node *parent
 		return PTR_ERR(pd_a);
=20
 	pd_b =3D dev_pm_domain_attach_by_name(dev, "processor-b-side");
-	if (IS_ERR(pd_b))
-		return PTR_ERR(pd_b);
-
-	pd_link_a =3D device_link_add(dev, pd_a,
-			DL_FLAG_STATELESS |
-			DL_FLAG_PM_RUNTIME |
-			DL_FLAG_RPM_ACTIVE);
-
-	if (!pd_link_a) {
-		dev_err(dev, "Failed to add device_link to mu a.\n");
-		goto err_pd_a;
+	if (IS_ERR(pd_b)) {
+		ret =3D PTR_ERR(pd_b);
+		goto err_detach_a;
 	}
=20
-	pd_link_b =3D device_link_add(dev, pd_b,
-			DL_FLAG_STATELESS |
-			DL_FLAG_PM_RUNTIME |
-			DL_FLAG_RPM_ACTIVE);
-
+	if (pd_a) {
+		pd_link_a =3D device_link_add(dev, pd_a,
+					    DL_FLAG_STATELESS |
+					    DL_FLAG_PM_RUNTIME |
+					    DL_FLAG_RPM_ACTIVE);
+		if (!pd_link_a) {
+			dev_err(dev, "Failed to add device_link to mu a.\n");
+			ret =3D -ENODEV;
+			goto err_detach;
+		}
+	}
=20
-	if (!pd_link_b) {
-		dev_err(dev, "Failed to add device_link to mu a.\n");
-		goto err_pd_b;
+	if (pd_b) {
+		pd_link_b =3D device_link_add(dev, pd_b,
+					    DL_FLAG_STATELESS |
+					    DL_FLAG_PM_RUNTIME |
+					    DL_FLAG_RPM_ACTIVE);
+		if (!pd_link_b) {
+			dev_err(dev, "Failed to add device_link to mu b.\n");
+			ret =3D -ENODEV;
+			goto err_remove_link_a;
+		}
 	}
=20
 	ret =3D imx_mu_msi_domains_init(msi_data, dev);
 	if (ret)
-		goto err_dm_init;
+		goto err_remove_links;
=20
 	pm_runtime_enable(dev);
=20
@@ -380,12 +385,20 @@ static int imx_mu_probe(struct platform_device *pdev, s=
truct device_node *parent
=20
 	return 0;
=20
-err_dm_init:
-	device_link_remove(dev,	pd_b);
-err_pd_b:
-	device_link_remove(dev, pd_a);
-err_pd_a:
-	return -EINVAL;
+err_remove_links:
+	if (pd_link_b)
+		device_link_remove(dev, pd_b);
+err_remove_link_a:
+	if (pd_link_a)
+		device_link_remove(dev, pd_a);
+err_detach:
+	if (pd_b)
+		dev_pm_domain_detach(pd_b, true);
+err_detach_a:
+	if (pd_a)
+		dev_pm_domain_detach(pd_a, true);
+
+	return ret;
 }
=20
 static int __maybe_unused imx_mu_runtime_suspend(struct device *dev)
diff --git a/drivers/irqchip/irq-ingenic-tcu.c b/drivers/irqchip/irq-ingenic-=
tcu.c
index eebfdf107bd9..0cd0c74e2fc2 100644
--- a/drivers/irqchip/irq-ingenic-tcu.c
+++ b/drivers/irqchip/irq-ingenic-tcu.c
@@ -34,15 +34,13 @@ static void ingenic_tcu_intc_cascade(struct irq_desc *des=
c)
 	regmap_read(map, TCU_REG_TFR, &irq_reg);
 	regmap_read(map, TCU_REG_TMR, &irq_mask);
=20
-	chained_irq_enter(irq_chip, desc);
+	guard_chained_irq(irq_chip, desc);
=20
 	irq_reg &=3D ~irq_mask;
 	bits =3D irq_reg;
=20
 	for_each_set_bit(i, &bits, 32)
 		generic_handle_domain_irq(domain, i);
-
-	chained_irq_exit(irq_chip, desc);
 }
=20
 static void ingenic_tcu_gc_unmask_enable_reg(struct irq_data *d)
diff --git a/drivers/irqchip/irq-lan966x-oic.c b/drivers/irqchip/irq-lan966x-=
oic.c
index 5122f3f1b353..81fa81f868dd 100644
--- a/drivers/irqchip/irq-lan966x-oic.c
+++ b/drivers/irqchip/irq-lan966x-oic.c
@@ -131,11 +131,10 @@ static void lan966x_oic_irq_handler(struct irq_desc *de=
sc)
 	struct irq_domain *d =3D irq_desc_get_handler_data(desc);
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	lan966x_oic_irq_handler_domain(d, 0);
 	lan966x_oic_irq_handler_domain(d, 32);
 	lan966x_oic_irq_handler_domain(d, 64);
-	chained_irq_exit(chip, desc);
 }
=20
 static struct lan966x_oic_chip_regs lan966x_oic_chip_regs[3] =3D {
diff --git a/drivers/irqchip/irq-loongarch-avec.c b/drivers/irqchip/irq-loong=
arch-avec.c
index 53d7d23af9bb..8c7316f70930 100644
--- a/drivers/irqchip/irq-loongarch-avec.c
+++ b/drivers/irqchip/irq-loongarch-avec.c
@@ -224,7 +224,7 @@ static void avecintc_irq_dispatch(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	struct irq_desc *d;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while (true) {
 		unsigned long vector =3D csr_read(LOONGARCH_CSR_IRR);
@@ -241,8 +241,6 @@ static void avecintc_irq_dispatch(struct irq_desc *desc)
 			pr_warn("Unexpected IRQ occurs on CPU#%d [vector %ld]\n", smp_processor_i=
d(), vector);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int avecintc_alloc_vector(struct irq_data *irqd, struct avecintc_data=
 *adata)
diff --git a/drivers/irqchip/irq-loongson-eiointc.c b/drivers/irqchip/irq-loo=
ngson-eiointc.c
index ba6e8480e383..93f5aba1473d 100644
--- a/drivers/irqchip/irq-loongson-eiointc.c
+++ b/drivers/irqchip/irq-loongson-eiointc.c
@@ -313,7 +313,7 @@ static void eiointc_irq_dispatch(struct irq_desc *desc)
 	bool handled =3D false;
 	int i;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	/*
 	 * If EIOINTC_ROUTE_MULT_IP is set, every 64 interrupt vectors in
@@ -343,8 +343,6 @@ static void eiointc_irq_dispatch(struct irq_desc *desc)
=20
 	if (!handled)
 		spurious_interrupt();
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void eiointc_ack_irq(struct irq_data *d)
diff --git a/drivers/irqchip/irq-loongson-htpic.c b/drivers/irqchip/irq-loong=
son-htpic.c
index 2d78112f7fc7..896fa1daea26 100644
--- a/drivers/irqchip/irq-loongson-htpic.c
+++ b/drivers/irqchip/irq-loongson-htpic.c
@@ -32,7 +32,7 @@ static void htpic_irq_dispatch(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	uint32_t pending;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	pending =3D readl(priv->base);
 	/* Ack all IRQs at once, otherwise IRQ flood might happen */
 	writel(pending, priv->base);
@@ -51,7 +51,6 @@ static void htpic_irq_dispatch(struct irq_desc *desc)
 		generic_handle_domain_irq(priv->domain, bit);
 		pending &=3D ~BIT(bit);
 	}
-	chained_irq_exit(chip, desc);
 }
=20
 static void htpic_reg_init(void)
diff --git a/drivers/irqchip/irq-loongson-htvec.c b/drivers/irqchip/irq-loong=
son-htvec.c
index 75e40ba6069d..9c23ab234d25 100644
--- a/drivers/irqchip/irq-loongson-htvec.c
+++ b/drivers/irqchip/irq-loongson-htvec.c
@@ -44,7 +44,7 @@ static void htvec_irq_dispatch(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	struct htvec *priv =3D irq_desc_get_handler_data(desc);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (i =3D 0; i < priv->num_parents; i++) {
 		pending =3D readl(priv->base + 4 * i);
@@ -60,8 +60,6 @@ static void htvec_irq_dispatch(struct irq_desc *desc)
=20
 	if (!handled)
 		spurious_interrupt();
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void htvec_ack_irq(struct irq_data *d)
diff --git a/drivers/irqchip/irq-loongson-liointc.c b/drivers/irqchip/irq-loo=
ngson-liointc.c
index cf44a333b9c8..a8eac6d53f9b 100644
--- a/drivers/irqchip/irq-loongson-liointc.c
+++ b/drivers/irqchip/irq-loongson-liointc.c
@@ -76,7 +76,7 @@ static void liointc_chained_handle_irq(struct irq_desc *des=
c)
 	int core =3D liointc_core_id % LIOINTC_NUM_CORES;
 	u32 pending;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	pending =3D readl(handler->priv->core_isr[core]);
=20
@@ -96,8 +96,6 @@ static void liointc_chained_handle_irq(struct irq_desc *des=
c)
 		generic_handle_domain_irq(gc->domain, bit);
 		pending &=3D ~BIT(bit);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void liointc_set_bit(struct irq_chip_generic *gc,
diff --git a/drivers/irqchip/irq-loongson-pch-lpc.c b/drivers/irqchip/irq-loo=
ngson-pch-lpc.c
index 7117ca6fc2f0..9bcd106de33a 100644
--- a/drivers/irqchip/irq-loongson-pch-lpc.c
+++ b/drivers/irqchip/irq-loongson-pch-lpc.c
@@ -110,7 +110,7 @@ static void lpc_irq_dispatch(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	struct pch_lpc *priv =3D irq_desc_get_handler_data(desc);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	pending =3D readl(priv->base + LPC_INT_ENA);
 	pending &=3D readl(priv->base + LPC_INT_STS);
@@ -123,7 +123,6 @@ static void lpc_irq_dispatch(struct irq_desc *desc)
 		generic_handle_domain_irq(priv->lpc_domain, bit);
 		pending &=3D ~BIT(bit);
 	}
-	chained_irq_exit(chip, desc);
 }
=20
 static int pch_lpc_map(struct irq_domain *d, unsigned int irq,
diff --git a/drivers/irqchip/irq-lpc32xx.c b/drivers/irqchip/irq-lpc32xx.c
index 6ff93df614f8..52e790af00f9 100644
--- a/drivers/irqchip/irq-lpc32xx.c
+++ b/drivers/irqchip/irq-lpc32xx.c
@@ -155,15 +155,13 @@ static void lpc32xx_sic_handler(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	u32 hwirq =3D lpc32xx_ic_read(ic, LPC32XX_INTC_STAT), irq;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while (hwirq) {
 		irq =3D __ffs(hwirq);
 		hwirq &=3D ~BIT(irq);
 		generic_handle_domain_irq(ic->domain, irq);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int lpc32xx_irq_domain_map(struct irq_domain *id, unsigned int virq,
diff --git a/drivers/irqchip/irq-ls-scfg-msi.c b/drivers/irqchip/irq-ls-scfg-=
msi.c
index 4910f364e568..0692f6cfc53f 100644
--- a/drivers/irqchip/irq-ls-scfg-msi.c
+++ b/drivers/irqchip/irq-ls-scfg-msi.c
@@ -198,7 +198,7 @@ static void ls_scfg_msi_irq_handler(struct irq_desc *desc)
 	unsigned long val;
 	int pos, size, hwirq;
=20
-	chained_irq_enter(irq_desc_get_chip(desc), desc);
+	guard_chained_irq(irq_desc_get_chip(desc), desc);
=20
 	val =3D ioread32be(msir->reg);
=20
@@ -210,8 +210,6 @@ static void ls_scfg_msi_irq_handler(struct irq_desc *desc)
 			msir->srs;
 		generic_handle_domain_irq(msi_data->parent, hwirq);
 	}
-
-	chained_irq_exit(irq_desc_get_chip(desc), desc);
 }
=20
 static int ls_scfg_msi_domains_init(struct ls_scfg_msi *msi_data)
diff --git a/drivers/irqchip/irq-ls1x.c b/drivers/irqchip/irq-ls1x.c
index 208f9d4cd99f..9c3a8946674e 100644
--- a/drivers/irqchip/irq-ls1x.c
+++ b/drivers/irqchip/irq-ls1x.c
@@ -40,7 +40,7 @@ static void ls1x_chained_handle_irq(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	u32 pending;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	pending =3D readl(priv->intc_base + LS_REG_INTC_STATUS) &
 			readl(priv->intc_base + LS_REG_INTC_EN);
=20
@@ -53,8 +53,6 @@ static void ls1x_chained_handle_irq(struct irq_desc *desc)
 		generic_handle_domain_irq(priv->domain, bit);
 		pending &=3D ~BIT(bit);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void ls_intc_set_bit(struct irq_chip_generic *gc,
diff --git a/drivers/irqchip/irq-mmp.c b/drivers/irqchip/irq-mmp.c
index 8e210cb451be..9fe0085106eb 100644
--- a/drivers/irqchip/irq-mmp.c
+++ b/drivers/irqchip/irq-mmp.c
@@ -152,7 +152,7 @@ static void icu_mux_irq_demux(struct irq_desc *desc)
 	int i;
 	unsigned long mask, status, n;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (i =3D 1; i < max_icu_nr; i++) {
 		if (irq =3D=3D icu_data[i].cascade_irq) {
@@ -163,7 +163,7 @@ static void icu_mux_irq_demux(struct irq_desc *desc)
 	}
 	if (i >=3D max_icu_nr) {
 		pr_err("Spurious irq %d in MMP INTC\n", irq);
-		goto out;
+		return;
 	}
=20
 	mask =3D readl_relaxed(data->reg_mask);
@@ -175,9 +175,6 @@ static void icu_mux_irq_demux(struct irq_desc *desc)
 			generic_handle_irq(icu_data[i].virq_base + n);
 		}
 	}
-
-out:
-	chained_irq_exit(chip, desc);
 }
=20
 static int mmp_irq_domain_map(struct irq_domain *d, unsigned int irq,
diff --git a/drivers/irqchip/irq-mscc-ocelot.c b/drivers/irqchip/irq-mscc-oce=
lot.c
index 8cbc191f750b..ced780012591 100644
--- a/drivers/irqchip/irq-mscc-ocelot.c
+++ b/drivers/irqchip/irq-mscc-ocelot.c
@@ -107,7 +107,7 @@ static void ocelot_irq_handler(struct irq_desc *desc)
 	struct irq_chip_generic *gc =3D irq_get_domain_generic_chip(d, 0);
 	u32 reg =3D irq_reg_readl(gc, ICPU_CFG_INTR_DST_INTR_IDENT(p, 0));
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while (reg) {
 		u32 hwirq =3D __fls(reg);
@@ -115,8 +115,6 @@ static void ocelot_irq_handler(struct irq_desc *desc)
 		generic_handle_domain_irq(d, hwirq);
 		reg &=3D ~(BIT(hwirq));
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int __init vcoreiii_irq_init(struct device_node *node,
diff --git a/drivers/irqchip/irq-mvebu-pic.c b/drivers/irqchip/irq-mvebu-pic.c
index 10b85128183a..da02b69126d2 100644
--- a/drivers/irqchip/irq-mvebu-pic.c
+++ b/drivers/irqchip/irq-mvebu-pic.c
@@ -107,12 +107,10 @@ static void mvebu_pic_handle_cascade_irq(struct irq_des=
c *desc)
 	unsigned long irqmap, irqn;
=20
 	irqmap =3D readl_relaxed(pic->base + PIC_CAUSE);
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for_each_set_bit(irqn, &irqmap, BITS_PER_LONG)
 		generic_handle_domain_irq(pic->domain, irqn);
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void mvebu_pic_enable_percpu_irq(void *data)
diff --git a/drivers/irqchip/irq-mvebu-sei.c b/drivers/irqchip/irq-mvebu-sei.c
index 5822ea864765..ed1b67b936d7 100644
--- a/drivers/irqchip/irq-mvebu-sei.c
+++ b/drivers/irqchip/irq-mvebu-sei.c
@@ -316,7 +316,7 @@ static void mvebu_sei_handle_cascade_irq(struct irq_desc =
*desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	u32 idx;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (idx =3D 0; idx < SEI_IRQ_REG_COUNT; idx++) {
 		unsigned long irqmap;
@@ -333,8 +333,6 @@ static void mvebu_sei_handle_cascade_irq(struct irq_desc =
*desc)
 				dev_warn(sei->dev, "Spurious IRQ detected (hwirq %lu)\n", hwirq);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void mvebu_sei_reset(struct mvebu_sei *sei)
diff --git a/drivers/irqchip/irq-nvic.c b/drivers/irqchip/irq-nvic.c
index 2191a2b79578..9438891e66f2 100644
--- a/drivers/irqchip/irq-nvic.c
+++ b/drivers/irqchip/irq-nvic.c
@@ -26,7 +26,7 @@
=20
 #define NVIC_ISER		0x000
 #define NVIC_ICER		0x080
-#define NVIC_IPR		0x400
+#define NVIC_IPR		0x300
=20
 #define NVIC_MAX_BANKS		16
 /*
diff --git a/drivers/irqchip/irq-pruss-intc.c b/drivers/irqchip/irq-pruss-int=
c.c
index 5a3e9e5bccbe..51c66d58ff8b 100644
--- a/drivers/irqchip/irq-pruss-intc.c
+++ b/drivers/irqchip/irq-pruss-intc.c
@@ -475,7 +475,7 @@ static void pruss_intc_irq_handler(struct irq_desc *desc)
 	struct pruss_intc *intc =3D host_irq_data->intc;
 	u8 host_irq =3D host_irq_data->host_irq + FIRST_PRU_HOST_INT;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while (true) {
 		u32 hipir;
@@ -496,8 +496,6 @@ static void pruss_intc_irq_handler(struct irq_desc *desc)
 		if (WARN_ON_ONCE(err))
 			pruss_intc_write_reg(intc, PRU_INTC_SICR, hwirq);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static const char * const irq_names[MAX_NUM_HOST_IRQS] =3D {
diff --git a/drivers/irqchip/irq-qcom-mpm.c b/drivers/irqchip/irq-qcom-mpm.c
index 8c575d7ce8a1..79f67bbafd7c 100644
--- a/drivers/irqchip/irq-qcom-mpm.c
+++ b/drivers/irqchip/irq-qcom-mpm.c
@@ -441,7 +441,7 @@ static int qcom_mpm_probe(struct platform_device *pdev, s=
truct device_node *pare
 	if (IS_ERR(priv->mbox_chan)) {
 		ret =3D PTR_ERR(priv->mbox_chan);
 		dev_err(dev, "failed to acquire IPC channel: %d\n", ret);
-		return ret;
+		goto remove_provider;
 	}
=20
 	parent_domain =3D irq_find_host(parent);
@@ -473,6 +473,8 @@ static int qcom_mpm_probe(struct platform_device *pdev, s=
truct device_node *pare
 	irq_domain_remove(priv->domain);
 free_mbox:
 	mbox_free_channel(priv->mbox_chan);
+remove_provider:
+	of_genpd_del_provider(np);
 remove_genpd:
 	pm_genpd_remove(genpd);
 	return ret;
diff --git a/drivers/irqchip/irq-realtek-rtl.c b/drivers/irqchip/irq-realtek-=
rtl.c
index f1ab5a77dcef..556c87803313 100644
--- a/drivers/irqchip/irq-realtek-rtl.c
+++ b/drivers/irqchip/irq-realtek-rtl.c
@@ -163,20 +163,17 @@ static void realtek_irq_dispatch(struct irq_desc *desc)
 	unsigned long pending;
 	unsigned int hw_irq;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	pending =3D readl_be(REG(cpu, RTL_ICTL_GIMR)) &
 		  readl_be(REG(cpu, RTL_ICTL_GISR)) & output->mask;
=20
 	if (unlikely(!pending)) {
 		spurious_interrupt();
-		goto out;
+		return;
 	}
=20
 	for_each_set_bit(hw_irq, &pending, RTL_ICTL_NUM_INPUTS)
 		generic_handle_domain_irq(output->domain, hw_irq);
-
-out:
-	chained_irq_exit(chip, desc);
 }
=20
 static int __init realtek_setup_parents(struct device_node *node)
diff --git a/drivers/irqchip/irq-riscv-aplic-direct.c b/drivers/irqchip/irq-r=
iscv-aplic-direct.c
index 5a9650225dd8..d7f2d5072d3f 100644
--- a/drivers/irqchip/irq-riscv-aplic-direct.c
+++ b/drivers/irqchip/irq-riscv-aplic-direct.c
@@ -143,7 +143,7 @@ static void aplic_direct_handle_irq(struct irq_desc *desc)
 	irq_hw_number_t hw_irq;
 	int irq;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while ((hw_irq =3D readl(idc->regs + APLIC_IDC_CLAIMI))) {
 		hw_irq =3D hw_irq >> APLIC_IDC_TOPI_ID_SHIFT;
@@ -156,8 +156,6 @@ static void aplic_direct_handle_irq(struct irq_desc *desc)
 			generic_handle_irq(irq);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void aplic_idc_set_delivery(struct aplic_idc *idc, bool en)
diff --git a/drivers/irqchip/irq-riscv-aplic-main.c b/drivers/irqchip/irq-ris=
cv-aplic-main.c
index 1676d64e6e4a..7e3d647a0339 100644
--- a/drivers/irqchip/irq-riscv-aplic-main.c
+++ b/drivers/irqchip/irq-riscv-aplic-main.c
@@ -116,7 +116,12 @@ static struct syscore aplic_syscore =3D {
 	.ops =3D &aplic_syscore_ops,
 };
=20
-static bool aplic_syscore_registered __ro_after_init;
+/*
+ * Not __ro_after_init: probe can be deferred (e.g. MSI mode waiting for the
+ * IMSIC) and complete after the init memory is made read-only. Probing is
+ * synchronous (see aplic_driver), so no further serialization is needed.
+ */
+static bool aplic_syscore_registered;
=20
 static void aplic_syscore_init(void)
 {
@@ -409,6 +414,12 @@ static struct platform_driver aplic_driver =3D {
 		.name		=3D "riscv-aplic",
 		.of_match_table	=3D aplic_match,
 		.acpi_match_table =3D ACPI_PTR(aplic_acpi_match),
+		/*
+		 * Probes of multiple APLIC instances share global state (the
+		 * syscore registration and the parent interrupt of the
+		 * direct mode) and must not run concurrently.
+		 */
+		.probe_type	=3D PROBE_FORCE_SYNCHRONOUS,
 	},
 	.probe =3D aplic_probe,
 };
diff --git a/drivers/irqchip/irq-riscv-aplic-msi.c b/drivers/irqchip/irq-risc=
v-aplic-msi.c
index fb8d1838609f..7a8e569002c1 100644
--- a/drivers/irqchip/irq-riscv-aplic-msi.c
+++ b/drivers/irqchip/irq-riscv-aplic-msi.c
@@ -69,6 +69,24 @@ static int aplic_msi_irq_set_type(struct irq_data *d, unsi=
gned int type)
=20
 	if (rc)
 		return rc;
+
+	/*
+	 * Edge-triggered sources are fire and forget, so they must be
+	 * acknowledged before the handler runs. The edge flow handler also
+	 * replays an interrupt which arrives while the previous one is
+	 * still being handled on another CPU after an affinity change.
+	 *
+	 * Level-triggered sources use the fasteoi flow, but still need the
+	 * ack so that the IMSIC parent applies deferred affinity changes.
+	 */
+	if (type & IRQ_TYPE_EDGE_BOTH) {
+		irq_set_chip_handler_name_locked(d, irq_data_get_irq_chip(d),
+						 handle_edge_irq, "edge");
+	} else {
+		irq_set_chip_handler_name_locked(d, irq_data_get_irq_chip(d),
+						 handle_fasteoi_ack_irq, "fasteoi");
+	}
+
 	/*
 	 * Updating sourcecfg register for level-triggered interrupts
 	 * requires interrupt retriggering when APLIC is in MSI mode.
@@ -167,7 +185,7 @@ static const struct msi_domain_template aplic_msi_templat=
e =3D {
 	.info =3D {
 		.bus_token		=3D DOMAIN_BUS_WIRED_TO_MSI,
 		.flags			=3D MSI_FLAG_USE_DEV_FWNODE,
-		.handler		=3D handle_fasteoi_irq,
+		.handler		=3D handle_fasteoi_ack_irq,
 		.handler_name		=3D "fasteoi",
 	},
 };
diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/irq-ri=
scv-imsic-early.c
index 06726a062b75..ff11d315d431 100644
--- a/drivers/irqchip/irq-riscv-imsic-early.c
+++ b/drivers/irqchip/irq-riscv-imsic-early.c
@@ -102,7 +102,7 @@ static void imsic_handle_irq(struct irq_desc *desc)
 	 */
 	imsic_local_sync_all(false);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while ((local_id =3D csr_swap(CSR_TOPEI, 0))) {
 		local_id >>=3D TOPEI_ID_SHIFT;
@@ -120,8 +120,6 @@ static void imsic_handle_irq(struct irq_desc *desc)
=20
 		generic_handle_irq(lpriv->vectors[local_id].irq);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void imsic_hw_states_init(void)
@@ -248,18 +246,11 @@ IRQCHIP_DECLARE(riscv_imsic, "riscv,imsics", imsic_earl=
y_dt_init);
=20
 #ifdef CONFIG_ACPI
=20
-static struct fwnode_handle *imsic_acpi_fwnode;
-
-struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev)
-{
-	return imsic_acpi_fwnode;
-}
-EXPORT_SYMBOL_GPL(imsic_acpi_get_fwnode);
-
 static int __init imsic_early_acpi_init(union acpi_subtable_headers *header,
 					const unsigned long end)
 {
-	struct acpi_madt_imsic *imsic =3D (struct acpi_madt_imsic *)header;
+	struct fwnode_handle *imsic_acpi_fwnode;
+	struct acpi_madt_imsic *acpi_imsic =3D (struct acpi_madt_imsic *)header;
 	int rc;
=20
 	imsic_acpi_fwnode =3D irq_domain_alloc_named_fwnode("imsic");
@@ -269,7 +260,7 @@ static int __init imsic_early_acpi_init(union acpi_subtab=
le_headers *header,
 	}
=20
 	/* Setup IMSIC state */
-	rc =3D imsic_setup_state(imsic_acpi_fwnode, imsic);
+	rc =3D imsic_setup_state(imsic_acpi_fwnode, acpi_imsic);
 	if (rc) {
 		pr_err("%pfwP: failed to setup state (error %d)\n", imsic_acpi_fwnode, rc);
 		goto cleanup;
@@ -299,8 +290,9 @@ static int __init imsic_early_acpi_init(union acpi_subtab=
le_headers *header,
 	return 0;
=20
 cleanup:
+	if (imsic && imsic->global.fwnode =3D=3D imsic_acpi_fwnode)
+		imsic->global.fwnode =3D NULL;
 	irq_domain_free_fwnode(imsic_acpi_fwnode);
-	imsic_acpi_fwnode =3D NULL;
 	return rc;
 }
 IRQCHIP_ACPI_DECLARE(riscv_imsic, ACPI_MADT_TYPE_IMSIC, NULL,
diff --git a/drivers/irqchip/irq-sifive-plic.c b/drivers/irqchip/irq-sifive-p=
lic.c
index 55d94c49f083..85d1755e767d 100644
--- a/drivers/irqchip/irq-sifive-plic.c
+++ b/drivers/irqchip/irq-sifive-plic.c
@@ -388,7 +388,7 @@ static void plic_handle_irq(struct irq_desc *desc)
=20
 	WARN_ON_ONCE(!handler->present);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while ((hwirq =3D readl(claim))) {
 		int err =3D generic_handle_domain_irq(handler->priv->irqdomain,
@@ -398,8 +398,6 @@ static void plic_handle_irq(struct irq_desc *desc)
 					    handler->priv->fwnode, hwirq);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static u32 cp100_isolate_pending_irq(int nr_irq_groups, struct plic_handler =
*handler)
@@ -480,7 +478,7 @@ static void plic_handle_irq_cp100(struct irq_desc *desc)
=20
 	WARN_ON_ONCE(!handler->present);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while ((hwirq =3D cp100_get_hwirq(handler, claim))) {
 		int err =3D generic_handle_domain_irq(handler->priv->irqdomain, hwirq);
@@ -490,8 +488,6 @@ static void plic_handle_irq_cp100(struct irq_desc *desc)
 					    handler->priv->fwnode, hwirq);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void plic_set_threshold(struct plic_handler *handler, u32 threshold)
diff --git a/drivers/irqchip/irq-sp7021-intc.c b/drivers/irqchip/irq-sp7021-i=
ntc.c
index 2a6eda9ab62e..d6b271c2b901 100644
--- a/drivers/irqchip/irq-sp7021-intc.c
+++ b/drivers/irqchip/irq-sp7021-intc.c
@@ -170,7 +170,7 @@ static void sp_intc_handle_ext_cascaded(struct irq_desc *=
desc)
 	int ext_num =3D (uintptr_t)irq_desc_get_handler_data(desc);
 	int hwirq;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while ((hwirq =3D sp_intc_get_ext_irq(ext_num)) >=3D 0) {
 		if (unlikely(IS_GPIO_INT(hwirq) && TEST_STATE(hwirq, _IS_ACTIVE))) { // WO=
RKAROUND
@@ -180,8 +180,6 @@ static void sp_intc_handle_ext_cascaded(struct irq_desc *=
desc)
 			generic_handle_domain_irq(sp_intc.domain, hwirq);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static struct irq_chip sp_intc_chip =3D {
diff --git a/drivers/irqchip/irq-starfive-jhb100-intc.c b/drivers/irqchip/irq=
-starfive-jhb100-intc.c
index 838885b02f34..f08247f57145 100644
--- a/drivers/irqchip/irq-starfive-jhb100-intc.c
+++ b/drivers/irqchip/irq-starfive-jhb100-intc.c
@@ -176,7 +176,7 @@ static void starfive_intc_irq_handler(struct irq_desc *de=
sc)
 	unsigned long value;
 	int hwirq;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (int i =3D 0; i < STARFIVE_INTC_NUM; i++) {
 		value =3D ioread32(irqc->base + STARFIVE_INTC_SRC_INT(i));
@@ -192,8 +192,6 @@ static void starfive_intc_irq_handler(struct irq_desc *de=
sc)
 			__clear_bit(hwirq, &value);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int starfive_intc_probe(struct platform_device *pdev, struct device_n=
ode *parent)
diff --git a/drivers/irqchip/irq-stm32-exti.c b/drivers/irqchip/irq-stm32-ext=
i.c
index 5fdf335acb46..1a1d9fd67de4 100644
--- a/drivers/irqchip/irq-stm32-exti.c
+++ b/drivers/irqchip/irq-stm32-exti.c
@@ -122,7 +122,7 @@ static void stm32_irq_handler(struct irq_desc *desc)
 	unsigned long pending;
 	int n, i, irq_base =3D 0;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (i =3D 0; i < nbanks; i++, irq_base +=3D IRQS_PER_BANK) {
 		gc =3D irq_get_domain_generic_chip(domain, irq_base);
@@ -132,8 +132,6 @@ static void stm32_irq_handler(struct irq_desc *desc)
 				generic_handle_domain_irq(domain, irq_base + n);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int stm32_exti_set_type(struct irq_data *d,
diff --git a/drivers/irqchip/irq-sunxi-nmi.c b/drivers/irqchip/irq-sunxi-nmi.c
index fe32dfdc2dd0..3a5e81ddcb7c 100644
--- a/drivers/irqchip/irq-sunxi-nmi.c
+++ b/drivers/irqchip/irq-sunxi-nmi.c
@@ -97,9 +97,8 @@ static void sunxi_sc_nmi_handle_irq(struct irq_desc *desc)
 	struct irq_domain *domain =3D irq_desc_get_handler_data(desc);
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	generic_handle_domain_irq(domain, 0);
-	chained_irq_exit(chip, desc);
 }
=20
 static int sunxi_sc_nmi_set_type(struct irq_data *data, unsigned int flow_ty=
pe)
diff --git a/drivers/irqchip/irq-tc9564-msigen.c b/drivers/irqchip/irq-tc9564=
-msigen.c
new file mode 100644
index 000000000000..7b1fe5554d9a
--- /dev/null
+++ b/drivers/irqchip/irq-tc9564-msigen.c
@@ -0,0 +1,238 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/clk.h>
+#include <linux/interrupt.h>
+#include <linux/irqdesc.h>
+#include <linux/irqdomain.h>
+#include <linux/irq.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/pci.h>
+#include <linux/platform_device.h>
+#include <linux/reset.h>
+
+/*
+ * The MSIGEN interrupt controller collects events within the
+ * TC9564 chip and signals them as MSIs to the host.  Each of
+ * the two PCI functions within the TC9564 has an MSIGEN unit.
+ *
+ * The TC9564 is a fairly complex chip that attaches to a host
+ * via the upstream port of a PCIe switch it implements.  That
+ * switch has three downstream ports, and one of those has an
+ * embedded PCI endpoint.  The PCI endpoint implements two PCI
+ * functions, and a 10 Gbps-capable XGMAC interface is attached
+ * to each.
+ *
+ * PCIe BARs provide access to registers that manage these
+ * internal functions.  The SoC is modeled using a PCI endpoint
+ * bus in devicetree.  IP blocks (like MSIGEN) are then bound
+ * to platform drivers that do MMIO via the PCI BARs.  A PCI
+ * endpoint device is the parent of each endpoint bus, and
+ * the grandparent of the devices attached to each bus.
+ */
+
+/* 23 actual IRQs; IRQ bits 22 and 23 are reserved */
+#define MSIGEN_HWIRQ_COUNT		25
+
+#define MSIGEN_MSI_OUT_EN_OFFSET	0x0000
+#define MSIGEN_MSI_MASK_CLR_OFFSET	0x000c
+#define MSI_MASK_VALUE			BIT(0)
+#define MSIGEN_INT_STS_OFFSET		0x0010
+
+/**
+ * struct tc9564_msigen - Context for MSIGEN IRQ domain
+ * @pdev:	Pointer PCI device this MSIGEN is associated with
+ * @ioaddr:	Pointer to MSIGEN registers
+ * @irq_domain:	IRQ domain for events represented by an MSI interrupt
+ * @irq:	IRQ number for MSIGEN
+ */
+struct tc9564_msigen {
+	struct pci_dev		*pdev;
+	void __iomem		*ioaddr;
+	struct irq_domain	*irq_domain;
+	unsigned int		irq;
+};
+
+#ifdef CONFIG_SMP
+/* Mask the IRQ before redirection; it will be unmasked once handled */
+static void tc9564_irq_pre_redirect(struct irq_data *data)
+{
+	irq_gc_mask_clr_bit(data);
+}
+#endif
+
+static int tc9564_msigen_irq_chip_init(struct irq_chip_generic *gc)
+{
+	struct tc9564_msigen *msigen =3D gc->domain->host_data;
+
+	gc->reg_base =3D msigen->ioaddr;
+	gc->chip_types[0].regs.mask =3D MSIGEN_MSI_OUT_EN_OFFSET;
+	gc->chip_types[0].chip.irq_mask =3D irq_gc_mask_clr_bit;
+	gc->chip_types[0].chip.irq_unmask =3D irq_gc_mask_set_bit;
+#ifdef CONFIG_SMP
+	gc->chip_types[0].chip.irq_pre_redirect =3D tc9564_irq_pre_redirect;
+#endif
+	/* Disable all interrupts */
+	irq_reg_writel(gc, 0, MSIGEN_MSI_OUT_EN_OFFSET);
+
+	return 0;
+}
+
+static void tc9564_msigen_irq_chip_exit(struct irq_chip_generic *gc)
+{
+	irq_reg_writel(gc, 0, MSIGEN_MSI_OUT_EN_OFFSET);
+}
+
+static irqreturn_t tc9564_msigen_irq_handler(int irq, void *dev_id)
+{
+	struct tc9564_msigen *msigen =3D dev_id;
+	void __iomem *ioaddr =3D msigen->ioaddr;
+	struct irq_domain *irq_domain;
+	unsigned long status;
+	unsigned long hwirq;
+
+	irq_domain =3D msigen->irq_domain;
+
+	status =3D readl(ioaddr + MSIGEN_INT_STS_OFFSET);
+	for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
+		generic_handle_demux_domain_irq(irq_domain, hwirq);
+
+	/*
+	 * Signal EOI to MSIGEN.  If any interrupts are still asserted
+	 * then this will cause the MSI to be regenerated.  This needs
+	 * to be done even if no bits were set in the INT_STS register.
+	 */
+	writel(MSI_MASK_VALUE, ioaddr + MSIGEN_MSI_MASK_CLR_OFFSET);
+
+	return status ? IRQ_HANDLED : IRQ_NONE;
+}
+
+static int tc9564_msigen_irq_domain_init(struct irq_domain *irq_domain)
+{
+	struct tc9564_msigen *msigen =3D irq_domain->host_data;
+	struct pci_dev *pdev =3D msigen->pdev;
+	char *name;
+	int ret;
+
+	name =3D devm_kasprintf(&pdev->dev, GFP_KERNEL, "msigen-%s", pci_name(pdev)=
);
+	if (!name)
+		return -ENOMEM;
+
+	ret =3D pci_alloc_irq_vectors(pdev, 1, 1, PCI_IRQ_MSI);
+	if (ret < 0)
+		return ret;
+
+	/* The handler needs the irq_domain pointer, so initialize that now */
+	msigen->irq_domain =3D irq_domain;
+	msigen->irq =3D pci_irq_vector(pdev, 0);
+
+	ret =3D request_irq(msigen->irq, tc9564_msigen_irq_handler, IRQF_NO_THREAD,=
 name, msigen);
+	if (ret)
+		pci_free_irq_vectors(pdev);
+
+	return ret;
+}
+
+static void tc9564_msigen_irq_domain_exit(struct irq_domain *irq_domain)
+{
+	struct tc9564_msigen *msigen =3D irq_domain->host_data;
+
+	free_irq(msigen->irq, msigen);
+	pci_free_irq_vectors(msigen->pdev);
+}
+
+/*
+ * This device sits on a PCI endpoint bus.  We know the device is a
+ * descendent of a PCI function, but it is not one of its direct
+ * children.  Follow parent links up until we find the PCI device
+ * ancestor.
+ */
+static struct pci_dev *tc9564_msigen_find_pci_dev(struct device *dev)
+{
+	struct device *ancestor;
+
+	for (ancestor =3D dev->parent; ancestor; ancestor =3D ancestor->parent) {
+		if (dev_is_pci(ancestor)) {
+			/* We currently only support physical functions */
+			if (!dev_is_pf(ancestor))
+				return ERR_PTR(-EINVAL);
+
+			return to_pci_dev(ancestor);
+		}
+	}
+
+	return ERR_PTR(-ENXIO);
+}
+
+static int tc9564_msigen_probe(struct platform_device *pdev)
+{
+	struct irq_domain_chip_generic_info dgc_info =3D {
+		.name		=3D "tc9564-msigen",
+		.handler	=3D handle_level_irq,
+		.irqs_per_chip	=3D MSIGEN_HWIRQ_COUNT,
+		.num_ct		=3D 1,
+		.init		=3D tc9564_msigen_irq_chip_init,
+		.exit		=3D tc9564_msigen_irq_chip_exit,
+	};
+	struct irq_domain_info info =3D {
+		.fwnode		=3D of_fwnode_handle(pdev->dev.of_node),
+		.domain_flags	=3D IRQ_DOMAIN_FLAG_DESTROY_GC,
+		.size		=3D MSIGEN_HWIRQ_COUNT,
+		.hwirq_max	=3D MSIGEN_HWIRQ_COUNT,
+		.ops		=3D &irq_generic_chip_ops,
+		.dgc_info	=3D &dgc_info,
+		.init		=3D tc9564_msigen_irq_domain_init,
+		.exit		=3D tc9564_msigen_irq_domain_exit,
+	};
+	struct device *dev =3D &pdev->dev;
+	struct irq_domain *irq_domain;
+	struct tc9564_msigen *msigen;
+	struct reset_control *reset;
+	struct clk *clk;
+
+	msigen =3D devm_kzalloc(dev, sizeof(*msigen), GFP_KERNEL);
+	if (!msigen)
+		return -ENOMEM;
+
+	msigen->pdev =3D tc9564_msigen_find_pci_dev(dev);
+	if (IS_ERR(msigen->pdev))
+		return dev_err_probe(dev, PTR_ERR(msigen->pdev), "failed to find PCI devic=
e\n");
+
+	msigen->ioaddr =3D devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(msigen->ioaddr))
+		return dev_err_probe(dev, PTR_ERR(msigen->ioaddr), "failed to map register=
s\n");
+
+	clk =3D devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "failed to get/enable clock\n");
+
+	reset =3D devm_reset_control_get_shared_deasserted(dev, NULL);
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset), "failed to get/deassert reset\n"=
);
+
+	info.host_data =3D msigen;
+	irq_domain =3D devm_irq_domain_instantiate(dev, &info);
+	if (IS_ERR(irq_domain))
+		return dev_err_probe(dev, PTR_ERR(irq_domain), "failed to instantiate IRQ =
domain\n");
+
+	return 0;
+}
+
+static const struct of_device_id tc9564_msigen_of_match[] =3D {
+	{ .compatible	=3D "toshiba,tc9564-msigen" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, tc9564_msigen_of_match);
+
+static struct platform_driver tc9564_msigen_driver =3D {
+	.probe	=3D tc9564_msigen_probe,
+	.driver	=3D {
+		.name		=3D KBUILD_MODNAME,
+		.of_match_table	=3D tc9564_msigen_of_match,
+	},
+};
+module_platform_driver(tc9564_msigen_driver);
+
+MODULE_AUTHOR("Daniel Thompson <danielt@kernel.org>");
+MODULE_DESCRIPTION("TC9564 MSIGEN IRQ Controller Driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/irqchip/irq-ti-sci-inta.c b/drivers/irqchip/irq-ti-sci-i=
nta.c
index f1eb2f92f0ca..0deda283d966 100644
--- a/drivers/irqchip/irq-ti-sci-inta.c
+++ b/drivers/irqchip/irq-ti-sci-inta.c
@@ -154,15 +154,13 @@ static void ti_sci_inta_irq_handler(struct irq_desc *de=
sc)
 	domain =3D vint_desc->domain;
 	inta =3D domain->host_data;
=20
-	chained_irq_enter(irq_desc_get_chip(desc), desc);
+	guard_chained_irq(irq_desc_get_chip(desc), desc);
=20
 	val =3D readq_relaxed(inta->base + vint_desc->vint_id * 0x1000 +
 			    VINT_STATUS_MASKED_OFFSET);
=20
 	for_each_set_bit(bit, &val, MAX_EVENTS_PER_VINT)
 		generic_handle_domain_irq(domain, vint_desc->events[bit].hwirq);
-
-	chained_irq_exit(irq_desc_get_chip(desc), desc);
 }
=20
 /**
diff --git a/drivers/irqchip/irq-ts4800.c b/drivers/irqchip/irq-ts4800.c
index c7c0b155e353..af4b40feb5e6 100644
--- a/drivers/irqchip/irq-ts4800.c
+++ b/drivers/irqchip/irq-ts4800.c
@@ -85,11 +85,11 @@ static void ts4800_ic_chained_handle_irq(struct irq_desc =
*desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	u16 status =3D readw(data->base + IRQ_STATUS);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	if (unlikely(status =3D=3D 0)) {
 		handle_bad_irq(desc);
-		goto out;
+		return;
 	}
=20
 	do {
@@ -98,9 +98,6 @@ static void ts4800_ic_chained_handle_irq(struct irq_desc *d=
esc)
 		generic_handle_domain_irq(data->domain, bit);
 		status &=3D ~(1 << bit);
 	} while (status);
-
-out:
-	chained_irq_exit(chip, desc);
 }
=20
 static int ts4800_ic_probe(struct platform_device *pdev)
diff --git a/drivers/irqchip/irq-versatile-fpga.c b/drivers/irqchip/irq-versa=
tile-fpga.c
index 6eaad836d9ff..e78ac0fc602b 100644
--- a/drivers/irqchip/irq-versatile-fpga.c
+++ b/drivers/irqchip/irq-versatile-fpga.c
@@ -85,12 +85,12 @@ static void fpga_irq_handle(struct irq_desc *desc)
 	struct fpga_irq_data *f =3D irq_desc_get_handler_data(desc);
 	u32 status;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	status =3D readl(f->base + IRQ_STATUS);
 	if (status =3D=3D 0) {
 		handle_bad_irq(desc);
-		goto out;
+		return;
 	}
=20
 	do {
@@ -99,9 +99,6 @@ static void fpga_irq_handle(struct irq_desc *desc)
 		status &=3D ~(1 << irq);
 		generic_handle_domain_irq(f->domain, irq);
 	} while (status);
-
-out:
-	chained_irq_exit(chip, desc);
 }
=20
 /*
diff --git a/drivers/irqchip/irq-vic.c b/drivers/irqchip/irq-vic.c
index 607e3284f700..78779b302050 100644
--- a/drivers/irqchip/irq-vic.c
+++ b/drivers/irqchip/irq-vic.c
@@ -224,14 +224,12 @@ static void vic_handle_irq_cascaded(struct irq_desc *de=
sc)
 	struct irq_chip *host_chip =3D irq_desc_get_chip(desc);
 	struct vic_device *vic =3D irq_desc_get_handler_data(desc);
=20
-	chained_irq_enter(host_chip, desc);
+	guard_chained_irq(host_chip, desc);
=20
 	while ((stat =3D readl_relaxed(vic->base + VIC_IRQ_STATUS))) {
 		hwirq =3D ffs(stat) - 1;
 		generic_handle_domain_irq(vic->domain, hwirq);
 	}
-
-	chained_irq_exit(host_chip, desc);
 }
=20
 /*
diff --git a/drivers/irqchip/irq-vt8500.c b/drivers/irqchip/irq-vt8500.c
index b159e17ed1df..ca548a3fdb7e 100644
--- a/drivers/irqchip/irq-vt8500.c
+++ b/drivers/irqchip/irq-vt8500.c
@@ -192,9 +192,8 @@ static void vt8500_handle_irq_chained(struct irq_desc *de=
sc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	struct vt8500_irq_data *intc =3D d->host_data;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	vt8500_handle_irq_common(intc);
-	chained_irq_exit(chip, desc);
 }
=20
 static int __init vt8500_irq_init(struct device_node *node,
diff --git a/drivers/irqchip/irq-xilinx-intc.c b/drivers/irqchip/irq-xilinx-i=
ntc.c
index bba6f6dc405e..96ed056bdbaa 100644
--- a/drivers/irqchip/irq-xilinx-intc.c
+++ b/drivers/irqchip/irq-xilinx-intc.c
@@ -140,7 +140,7 @@ static void xil_intc_irq_handler(struct irq_desc *desc)
 	struct xintc_irq_chip *irqc;
=20
 	irqc =3D irq_data_get_irq_handler_data(&desc->irq_data);
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	do {
 		u32 hwirq =3D xintc_read(irqc, IVR);
=20
@@ -149,7 +149,6 @@ static void xil_intc_irq_handler(struct irq_desc *desc)
=20
 		generic_handle_domain_irq(irqc->root_domain, hwirq);
 	} while (true);
-	chained_irq_exit(chip, desc);
 }
=20
 static void xil_intc_handle_irq(struct pt_regs *regs)
@@ -229,7 +228,7 @@ static int __init xilinx_intc_of_init(struct device_node =
*intc,
 		} else {
 			pr_err("irq-xilinx: interrupts property not in DT\n");
 			ret =3D -EINVAL;
-			goto error;
+			goto remove_domain;
 		}
 	} else {
 		primary_intc =3D irqc;
@@ -239,6 +238,8 @@ static int __init xilinx_intc_of_init(struct device_node =
*intc,
=20
 	return 0;
=20
+remove_domain:
+	irq_domain_remove(irqc->root_domain);
 error:
 	iounmap(irqc->base);
 	kfree(irqc);
diff --git a/drivers/irqchip/irq-xilinx-smmu-csr.c b/drivers/irqchip/irq-xili=
nx-smmu-csr.c
index 9bb625598107..cc6303a4b365 100644
--- a/drivers/irqchip/irq-xilinx-smmu-csr.c
+++ b/drivers/irqchip/irq-xilinx-smmu-csr.c
@@ -115,7 +115,7 @@ static void xilinx_smmu_csr_irq_handler(struct irq_desc *=
desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	u32 status, mask, active, pending, spurious;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	/*
 	 * SMMU_CSR_ISR latches raw, pre-mask status, so gate it with the mask
@@ -152,8 +152,6 @@ static void xilinx_smmu_csr_irq_handler(struct irq_desc *=
desc)
=20
 		pending &=3D ~BIT(hwirq);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int xilinx_smmu_csr_domain_map(struct irq_domain *d, unsigned int vir=
q,
diff --git a/drivers/irqchip/qcom-irq-combiner.c b/drivers/irqchip/qcom-irq-c=
ombiner.c
index 6d83e1e4a7ea..0da47f5eee44 100644
--- a/drivers/irqchip/qcom-irq-combiner.c
+++ b/drivers/irqchip/qcom-irq-combiner.c
@@ -50,7 +50,7 @@ static void combiner_handle_irq(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	u32 reg;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (reg =3D 0; reg < combiner->nregs; reg++) {
 		int hwirq;
@@ -72,8 +72,6 @@ static void combiner_handle_irq(struct irq_desc *desc)
 			generic_handle_domain_irq(combiner->domain, hwirq);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void combiner_irq_chip_mask_irq(struct irq_data *data)
diff --git a/drivers/irqchip/qcom-pdc.c b/drivers/irqchip/qcom-pdc.c
index 29025a212ece..6c2a2d13629c 100644
--- a/drivers/irqchip/qcom-pdc.c
+++ b/drivers/irqchip/qcom-pdc.c
@@ -21,6 +21,7 @@
 #include <linux/slab.h>
 #include <linux/types.h>
 #include <linux/firmware/qcom/qcom_scm.h>
+#include <dt-bindings/interrupt-controller/arm-gic.h>
=20
 #define PDC_MAX_IRQS			256
 #define IRQ_ENABLE_BANK_MAX		BITS_TO_BYTES(PDC_MAX_IRQS)
@@ -597,8 +598,14 @@ static int qcom_pdc_alloc(struct irq_domain *domain, uns=
igned int virq,
=20
 	parent_fwspec.fwnode      =3D domain->parent->fwnode;
 	parent_fwspec.param_count =3D 3;
-	parent_fwspec.param[0]    =3D 0;
-	parent_fwspec.param[1]    =3D pin_to_hwirq(region, hwirq);
+	/* GIC ESPIs start at 4096 */
+	if (pin_to_hwirq(region, hwirq) >=3D 4096) {
+		parent_fwspec.param[0] =3D GIC_ESPI;
+		parent_fwspec.param[1] =3D pin_to_hwirq(region, hwirq) - 4096;
+	} else {
+		parent_fwspec.param[0] =3D GIC_SPI;
+		parent_fwspec.param[1] =3D pin_to_hwirq(region, hwirq);
+	}
 	parent_fwspec.param[2]    =3D type;
=20
 	return irq_domain_alloc_irqs_parent(domain, virq, nr_irqs, &parent_fwspec);
diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index c40e89cc5724..61eeca556c0f 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -574,6 +574,7 @@ config TC9564_PCI
 	tristate "Toshiba TC9564 PCI function support"
 	depends on PCI_DYNAMIC_OF_NODES
 	depends on PCI_QUIRKS
+	imply TC9564_MSIGEN
 	default m
 	help
 	  This enables support for two PCI functions implemented by the
diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-g=
ic-v5.h
index 299e75bc9525..d673ac5e7b23 100644
--- a/include/linux/irqchip/arm-gic-v5.h
+++ b/include/linux/irqchip/arm-gic-v5.h
@@ -251,6 +251,11 @@
 #define GICV5_IRS_IST_CFGR_ISTSZ_4	0b00
 #define GICV5_IRS_IST_CFGR_ISTSZ_8	0b01
 #define GICV5_IRS_IST_CFGR_ISTSZ_16	0b10
+#define GICV5_IRS_IST_CFGR_ISTSZ_MAX	GICV5_IRS_IST_CFGR_ISTSZ_16
+
+#define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
+#define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
+	(BIT(id_bits) * GICV5_ISTE_SIZE(istsz))
=20
 #define GICV5_IRS_IST_CFGR_L2SZ_4K	0b00
 #define GICV5_IRS_IST_CFGR_L2SZ_16K	0b01
@@ -532,6 +537,7 @@ struct gicv5_chip_data {
 	u8			cpuif_id_bits;
 	u8			irs_pri_bits;
 	bool			virt_capable;
+	bool			one_of_n;
 	struct {
 		__le64 *l1ist_addr;
 		u32 l2_size;
diff --git a/include/linux/irqchip/chained_irq.h b/include/linux/irqchip/chai=
ned_irq.h
index dd8b3c476666..6a1a8e88c940 100644
--- a/include/linux/irqchip/chained_irq.h
+++ b/include/linux/irqchip/chained_irq.h
@@ -7,6 +7,7 @@
 #ifndef __IRQCHIP_CHAINED_IRQ_H
 #define __IRQCHIP_CHAINED_IRQ_H
=20
+#include <linux/cleanup.h>
 #include <linux/irq.h>
=20
 /*
@@ -38,4 +39,39 @@ static inline void chained_irq_exit(struct irq_chip *chip,
 		chip->irq_unmask(&desc->irq_data);
 }
=20
+/*
+ * Scope-based variant of the chained_irq_enter()/chained_irq_exit() pair.
+ *
+ * guard_chained_irq() invokes chained_irq_enter() immediately and arranges
+ * for the matching chained_irq_exit() to run automatically when the
+ * enclosing function (or compound statement) scope ends, no matter which
+ * return path is taken. This removes the need to spell out chained_irq_exit=
()
+ * on every exit path of a chained handler.
+ *
+ * Usage:
+ *
+ *	static void foo_irq_handler(struct irq_desc *desc)
+ *	{
+ *		struct irq_chip *chip =3D irq_desc_get_chip(desc);
+ *
+ *		guard_chained_irq(chip, desc);
+ *		... handle the interrupt, return freely ...
+ *	}
+ */
+
+/* Internal context for guard_chained_irq(); not for driver use. */
+struct __chained_irq_guard_ctx {
+	struct irq_chip *chip;
+	struct irq_desc *desc;
+};
+
+DEFINE_CLASS(chained_irq, struct __chained_irq_guard_ctx,
+	     chained_irq_exit(_T.chip, _T.desc),
+	     ({ struct __chained_irq_guard_ctx _T =3D { .chip =3D chip, .desc =3D d=
esc };
+		chained_irq_enter(_T.chip, _T.desc); _T; }),
+	     struct irq_chip *chip, struct irq_desc *desc)
+
+#define guard_chained_irq(chip, desc) \
+	guard(chained_irq)(chip, desc)
+
 #endif /* __IRQCHIP_CHAINED_IRQ_H */
diff --git a/include/linux/irqchip/riscv-imsic.h b/include/linux/irqchip/risc=
v-imsic.h
index b7be1aad7774..886f82e52546 100644
--- a/include/linux/irqchip/riscv-imsic.h
+++ b/include/linux/irqchip/riscv-imsic.h
@@ -96,7 +96,13 @@ static inline const struct imsic_global_config *imsic_get_=
global_config(void)
=20
 #if IS_ENABLED(CONFIG_ACPI) && IS_ENABLED(CONFIG_RISCV_IMSIC)
 int imsic_platform_acpi_probe(struct fwnode_handle *fwnode);
-struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev);
+
+static inline struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev)
+{
+	const struct imsic_global_config *global =3D imsic_get_global_config();
+
+	return global ? global->fwnode : NULL;
+}
 #else
 static inline struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev=
) { return NULL; }
 #endif
diff --git a/include/linux/irqdomain.h b/include/linux/irqdomain.h
index 3ba75a4ed3da..2c5b9a2fe786 100644
--- a/include/linux/irqdomain.h
+++ b/include/linux/irqdomain.h
@@ -149,6 +149,9 @@ struct irq_domain_chip_generic;
  * @gc:		Pointer to a list of generic chips. There is a helper function for
  *		setting up one or more generic chips for interrupt controllers
  *		drivers using the generic chip library which uses this pointer.
+ * @init_data:	Temporary private data for the domain and generic chip init
+ *		callbacks. It may point to stack memory and is cleared before
+ *		the domain is published. Callbacks must not retain this pointer.
  * @dev:	Pointer to the device which instantiated the irqdomain
  *		With per device irq domains this is not necessarily the same
  *		as @pm_dev.
@@ -188,6 +191,7 @@ struct irq_domain {
 	const struct msi_parent_ops	*msi_parent_ops;
 #endif
 	void				(*exit)(struct irq_domain *d);
+	void				*init_data;
=20
 	/* reverse map data. The linear map gets appended to the irq_domain */
 	irq_hw_number_t			hwirq_max;
@@ -325,6 +329,8 @@ struct irq_domain_chip_generic_info;
  *			domains are added using same fwnode
  * @ops:		Domain operation callbacks
  * @host_data:		Controller private data pointer
+ * @init_data:		Temporary data for the domain and generic chip init
+ *			callbacks. It may point to stack memory.
  * @dev:		Device which creates the domain
  * @dgc_info:		Geneneric chip information structure pointer used to
  *			create generic chips for the domain if not NULL.
@@ -345,6 +351,7 @@ struct irq_domain_info {
 	const char				*name_suffix;
 	const struct irq_domain_ops		*ops;
 	void					*host_data;
+	void					*init_data;
 	struct device				*dev;
 #ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
 	/**
@@ -457,6 +464,36 @@ static inline struct irq_domain *irq_domain_create_linea=
r(struct fwnode_handle *
 	return IS_ERR(d) ? NULL : d;
 }
=20
+/**
+ * devm_irq_domain_create_linear - Allocate and register a linear revmap
+ *				   irq_domain tied to the device lifetime.
+ * @dev:	Device that owns the domain. The domain is removed via devres
+ *		when the device is unbound.
+ * @fwnode:	pointer to interrupt controller's FW node.
+ * @size:	Number of interrupts in the domain.
+ * @ops:	map/unmap domain callbacks
+ * @host_data:	Controller private data pointer
+ *
+ * Returns: Newly created irq_domain, or NULL on failure.
+ */
+static inline struct irq_domain *devm_irq_domain_create_linear(struct device=
 *dev,
+							       struct fwnode_handle *fwnode,
+							       unsigned int size,
+							       const struct irq_domain_ops *ops,
+							       void *host_data)
+{
+	const struct irq_domain_info info =3D {
+		.fwnode		=3D fwnode,
+		.size		=3D size,
+		.hwirq_max	=3D size,
+		.ops		=3D ops,
+		.host_data	=3D host_data,
+	};
+	struct irq_domain *d =3D devm_irq_domain_instantiate(dev, &info);
+
+	return IS_ERR(d) ? NULL : d;
+}
+
 static inline struct irq_domain *irq_domain_create_tree(struct fwnode_handle=
 *fwnode,
 							const struct irq_domain_ops *ops,
 							void *host_data)
diff --git a/kernel/irq/irqdomain.c b/kernel/irq/irqdomain.c
index 4fdcb6df5306..daa7894c0592 100644
--- a/kernel/irq/irqdomain.c
+++ b/kernel/irq/irqdomain.c
@@ -332,6 +332,7 @@ static struct irq_domain *__irq_domain_instantiate(const =
struct irq_domain_info
 	domain->flags |=3D info->domain_flags;
 	domain->exit =3D info->exit;
 	domain->dev =3D info->dev;
+	domain->init_data =3D info->init_data;
=20
 #ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
 	if (info->parent) {
@@ -353,6 +354,8 @@ static struct irq_domain *__irq_domain_instantiate(const =
struct irq_domain_info
 			goto err_domain_gc_remove;
 	}
=20
+	/* The temporary data may live on the caller's stack. */
+	domain->init_data =3D NULL;
 	__irq_domain_publish(domain);
=20
 	if (cond_alloc_descs && info->virq_base > 0)

