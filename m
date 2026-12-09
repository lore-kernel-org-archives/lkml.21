Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843922;
	b=zitWjlnry4B/72OEHHtKsj9FqR8E2I1ufRE25PBAJG3hSvKgZMm80Q7MCpg2KznR1YcE
	 ySLYcbbMscnUnWdhWi3fboAdTLFK47R694puRctTo1mIkr7I6jtSjknLSknVenu5yf3TO
	 C+8iJqT6Gwb+isc6Y4Tl89xokaIxGXUylIozkVrudO7/e9ESjq/dEhSJ+DgOtk2S6x5Ik
	 l6Btf/k31fl6/KAzw6zqgnedZlC6/YSFsA6xBuVfLKKtpzCrwN0Be7AJan1Sr28tpoSYi
	 2tYk0r5MyIzQ4Np7Hse6MFHx+fQiVpHhrxdCXSOCZhmLkXhS3trQuyhl7jeUce3ZJag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=dUCcxtTnVrHfJzgvyKTBUOQ6V8tIBlbDVhCqwR/96+U=;
	b=QTrQEdrpkmkZfm49+6DQTMlZyI/sPmkQ+4X3R1mvNnjC9xIswEo8CL9xqmg5XpklPJZm
	 lYEJiyUMZAXgKFEbOck6rrfqnkPAOIE5Dulfat86aWF9bWE31e9UQXdABr3+ECxnc795u
	 UJAWtdtVxWpeDC+CzA3pylc0RFp8y1Wn5hbyzHV2ljOQpBMql7QrZAdyjIi3Q/9GJU2t9
	 Fudr7/B5m6Pud7Yu2MjuyX1ixS1+c/mR01e+pxEFyfwnUlO9JNIMiGyviG5j/4gSpFmrs
	 h61H259DZY21foBtCnbZ/DkVSc9tCtJBO4qEhaZliyhVlw86v8syUFMwgiEzwqNpWDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJFLXvVv;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE35606A693
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE35606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJFLXvVv
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so797222e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843920; x=1797448720; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dUCcxtTnVrHfJzgvyKTBUOQ6V8tIBlbDVhCqwR/96+U=;
        b=MJFLXvVvBa8BHvNksij3B4XskwwTCnPUxF7TZUvSX+ydJJEv9niWYj9a/h69wCl+U2
         1T+NmVNMf0MLy4oODGfCs0yOSaH8rF/sjPe59yKDuJg6fKCxu/9lXIsL3rsvaF9sZ2vm
         PrKDefMYp+bWAZGR1LYt6VnOoXp5GsBavYHL+MNhOJ7BGgx+uw5OyWLsXdc3t05PgWTG
         5UDZiDBUPiZt5MH0OMRSNAq9UVcWCJEwmC3uQfP6sB+XUlSlKSXWQKVQZ4XIT8ut9VM9
         LI3HCceCql9WB9YgV8GBVzqM3J93cQUUoCDRpCH6kA/JB7jF/OlQTn/Xe4FSXpRIpoul
         Rl4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843920; x=1797448720;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dUCcxtTnVrHfJzgvyKTBUOQ6V8tIBlbDVhCqwR/96+U=;
        b=mkeQfWjmPHMTvD8xLGrrvxl7rKggt47cdhyrWKzUxPZfjlg8gTEpZdJ8NsT3YOWXql
         Y3DIg03nHiU14ktxQHxfaXA4sbvChRVhc3rs8NGgxyq9JEDD/09geqAukhqZ+j8ja1D8
         /3vBmHH1tHB2tAKRRVjVxPyxXbSo0sDOaroYZevKMV7RyBgHF7EYOQ5Eb5JZ5rXN0T+s
         fPnkhYFu7idcEDLLH8LvKRFEN0uxalAKDEEVQoeEqMxEfUTY2NPEo0dmP9McZYyZtlFo
         Sifnrt0EcJ8Bwn+vNf3MiJlmR9QpAnj0kgxE0lv6wsRcWEdEkK9GnPkCcpsZBq5+udzB
         ngiw==
X-Forwarded-Encrypted: i=1; AL+hErExnxfyKbp7VjPCTi5tGMzpfQDycWWa+7J0UV2nBjVKDNEvupndELOx5SAyA/yzcPbXlDJcO6URCzed1V0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi2nAvenqJM9elG3PKHqnvvhNu5vKAXwjZnjvV941q5I0ON6Vg
	G6wW/zcE7hv76DD6Af8DhSJdIpEjbrggM5J1aFr/zjmssMMlMniYUixG
X-Gm-Gg: AZFdTZfA//FPeII3W+z23IPo2lJVFnuXgqhwb1bWH9qxtr6Pm0lCcXYp0av5f7auC2b
	93XZaBI0ae1L8jArZJYN4aJ1smVNq0Kzs2aKPADlMFmVELoNoXWwhEcVGcmsdVxMBZLln2MR34p
	fVbW27+aEiP501gLjY82zY7lzQ+W1LGLUnYPUeE9qNnDUx/E9QfBYX+iU8NCKsvfENU9L1E0H5P
	K0Mrzgfya3F0TJ04WVCQr9rYoRP9YwsRy9+U3H7laG17F6d37TTv2+piqzfLVYn5+HWE20PQwr7
	byyd/nhI1BncS1jxqIMwMMLSjs6iPCB54qc9M76SbH0Wus/iRMvhP/2KzQTHjANHuq6zqm8zTp7
	34IA8yHqgjmIAnqHv9Xb3m1g7P8j9sJMLkaiX5WmOLc2CCY1Mm2DjkbgjEBWCSpMevs0m39VKVZ
	w2pQEP61bUJ+d5RzktA95YzKJyuR6YajcoY9kTM5xDAsuJXtRO6KzQ085KXIIN5/QKulXrOZ1bL
	J+f+T1ANhk6Hvxs5nmAvRIyBaU92qaeyIu2oQPkwpPhxqqIyK9YWBddrzWEUlooNun6+GRee+XN
	VsdoF2j0elOIKoNHHVyh3O5LSwF8yjZbPaoTSYa+Cbv8UB/L+xsKeSA=
X-Received: by 2002:a05:6512:3a86:b0:5c0:bcb:bcf9 with SMTP id 2adb3069b0e04-5c3b4bf9650mr854274e87.50.1796843920023;
        Wed, 09 Dec 2026 11:18:40 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4468e4esm736164e87.6.2026.12.09.11.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:39 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject:
 [PATCH v10 04/10] ARM: goldengate: Add support for the CS75xx SoC family
Message-ID: <20261209-cs75xx-platform-v10-4-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The Cortina Systems CS75xx ("Goldengate G2") are network processors
with two Cortex-A9 cores, an SCU, GIC, the Cortex-A9 global and private
timers and a PL310 L2 cache controller. The family includes at least
the CS7522 and the CS7542; the CS7542 is used, among others, in the
Securifi Almond+ router.

Apart from the vendor this has little in common with the Cortina
Systems Gemini (SL3516/CS3516) supported by mach-gemini: Gemini is a
single ARMv4 FA526 with Faraday peripherals (FTINTC010, FTTMR010,
FTGPIO010, a 16550 UART) built for ARCH_MULTI_V4, while the CS75xx is
an ARMv7 MPCore whose UART, GPIO, interrupt controller and NAND
controller are different blocks. It therefore gets its own directory,
named after the Goldengate codename like in the vendor kernel. The
Kconfig symbol, ARCH_CORTINA_ACCESS, covers the whole family and is
named after Cortina Access, which last sold these chips and also makes
the newer 64-bit parts.

The generic DT machine is sufficient for the platform, so only the SMP
bring-up needs code: the bootloader parks the secondary core in a WFI
loop that polls a global software register, so boot it by writing the
physical address of secondary_startup to the register named by the
cpu-release-addr property and sending it a wakeup IPI.

The CPU is a Cortex-A9 r2p1, so select the errata workarounds that apply
to that revision and can be enabled on a multiplatform kernel. The PL310
is r3p1-50rel0 (CACHE_ID 0x410000c7), select the workaround for its
erratum 769419 as well.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 arch/arm/Kconfig                   |  2 +
 arch/arm/Makefile                  |  1 +
 arch/arm/mach-goldengate/Kconfig   | 19 ++++++++
 arch/arm/mach-goldengate/Makefile  |  2 +
 arch/arm/mach-goldengate/platsmp.c | 72 ++++++++++++++++++++++++++++++
 5 files changed, 96 insertions(+)
 create mode 100644 arch/arm/mach-goldengate/Kconfig
 create mode 100644 arch/arm/mach-goldengate/Makefile
 create mode 100644 arch/arm/mach-goldengate/platsmp.c

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 0cc289a7184a..87ff65256481 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -391,6 +391,8 @@ source "arch/arm/mach-footbridge/Kconfig"
 
 source "arch/arm/mach-gemini/Kconfig"
 
+source "arch/arm/mach-goldengate/Kconfig"
+
 source "arch/arm/mach-highbank/Kconfig"
 
 source "arch/arm/mach-hisi/Kconfig"
diff --git a/arch/arm/Makefile b/arch/arm/Makefile
index 573813ef5e77..21d7a443cf7a 100644
--- a/arch/arm/Makefile
+++ b/arch/arm/Makefile
@@ -187,6 +187,7 @@ machine-$(CONFIG_ARCH_DOVE)		+= dove
 machine-$(CONFIG_ARCH_EXYNOS)		+= exynos
 machine-$(CONFIG_ARCH_FOOTBRIDGE)	+= footbridge
 machine-$(CONFIG_ARCH_GEMINI)		+= gemini
+machine-$(CONFIG_ARCH_CORTINA_ACCESS)	+= goldengate
 machine-$(CONFIG_ARCH_HIGHBANK)		+= highbank
 machine-$(CONFIG_ARCH_HISI)		+= hisi
 machine-$(CONFIG_ARCH_IXP4XX)		+= ixp4xx
diff --git a/arch/arm/mach-goldengate/Kconfig b/arch/arm/mach-goldengate/Kconfig
new file mode 100644
index 000000000000..302e248419f6
--- /dev/null
+++ b/arch/arm/mach-goldengate/Kconfig
@@ -0,0 +1,19 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config ARCH_CORTINA_ACCESS
+	bool "Cortina Systems CS75xx (Goldengate G2)"
+	depends on ARCH_MULTI_V7
+	select ARM_ERRATA_754322
+	select ARM_ERRATA_764369 if SMP
+	select ARM_GIC
+	select ARM_GLOBAL_TIMER
+	select CACHE_L2X0
+	select CLKSRC_ARM_GLOBAL_TIMER_SCHED_CLOCK
+	select HAVE_ARM_SCU if SMP
+	select HAVE_ARM_TWD if SMP
+	select PL310_ERRATA_769419
+	help
+	  Support for the Cortina Systems CS75xx (Goldengate G2) family of
+	  network processors, such as the CS7542 used in the Securifi
+	  Almond+ router. These SoCs have two Cortex-A9 cores with a PL310
+	  L2 cache controller, a packet processing engine, PCIe, NAND and
+	  the usual low speed peripherals.
diff --git a/arch/arm/mach-goldengate/Makefile b/arch/arm/mach-goldengate/Makefile
new file mode 100644
index 000000000000..b839201c9802
--- /dev/null
+++ b/arch/arm/mach-goldengate/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_SMP)	+= platsmp.o
diff --git a/arch/arm/mach-goldengate/platsmp.c b/arch/arm/mach-goldengate/platsmp.c
new file mode 100644
index 000000000000..d9285297bf67
--- /dev/null
+++ b/arch/arm/mach-goldengate/platsmp.c
@@ -0,0 +1,72 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SMP support for the Cortina Systems CS75xx SoCs
+ *
+ * The bootloader parks the secondary core in a WFI loop that polls a
+ * global software register and jumps to the address found there once it
+ * becomes non-zero. The register is described by the cpu-release-addr
+ * property of the secondary CPU node.
+ */
+
+#include <linux/io.h>
+#include <linux/of.h>
+#include <linux/of_address.h>
+#include <linux/smp.h>
+#include <asm/smp_plat.h>
+#include <asm/smp_scu.h>
+
+static int cs75xx_boot_secondary(unsigned int cpu, struct task_struct *idle)
+{
+	struct device_node *np;
+	void __iomem *release;
+	u64 addr;
+	int ret;
+
+	np = of_get_cpu_node(cpu, NULL);
+	if (!np)
+		return -ENODEV;
+
+	ret = of_property_read_u64(np, "cpu-release-addr", &addr);
+	of_node_put(np);
+	if (ret) {
+		pr_err("CPU%u: missing cpu-release-addr\n", cpu);
+		return ret;
+	}
+
+	release = ioremap(addr, sizeof(u32));
+	if (!release)
+		return -ENOMEM;
+
+	writel(__pa_symbol(secondary_startup), release);
+	iounmap(release);
+
+	/* The secondary core waits in WFI, wake it up */
+	dsb_sev();
+	arch_send_wakeup_ipi_mask(cpumask_of(cpu));
+
+	return 0;
+}
+
+static void __init cs75xx_smp_prepare_cpus(unsigned int max_cpus)
+{
+	struct device_node *np;
+	void __iomem *scu_base;
+
+	np = of_find_compatible_node(NULL, NULL, "arm,cortex-a9-scu");
+	scu_base = of_iomap(np, 0);
+	of_node_put(np);
+	if (!scu_base) {
+		pr_err("failed to map SCU\n");
+		return;
+	}
+
+	scu_enable(scu_base);
+	iounmap(scu_base);
+}
+
+static const struct smp_operations cs75xx_smp_ops __initconst = {
+	.smp_prepare_cpus	= cs75xx_smp_prepare_cpus,
+	.smp_boot_secondary	= cs75xx_boot_secondary,
+};
+
+CPU_METHOD_OF_DECLARE(cs7542_smp, "cortina,cs7542-smp", &cs75xx_smp_ops);
