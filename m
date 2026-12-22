Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904399;
	b=VHNWaQKq7PyOigAzDlMDUjwhDMRyLkJPcggJPcjBV+pp0toNbrYzOsCSmtFkuYjGjm/x
	 nmLQDK8kBDWWI44oUbbDrNz1vByqytKiT//35vDbb2D9NhgepbDKuPjgUcjev3QZswYyj
	 /kHNjadDWfw3JBb8Esc4mPqNrUYaLP7WTSOR8f/FYFeWIYuii3pk1trUCjUox4Tk5FCmb
	 n5KIsJDZcXhrGMs/YS96NJImNh0BLHof03MWmBQ1VMhPPldUiOcuFftZf0+bjhg15OZmV
	 oHHt/MJxlSmVFUBNj97I8KDNbfC5/p/PjIwL5843m/imTZLDSzV28iaJiRXr4oSbFKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6H002jG6158FN5H2iZPx1BRl0PznyKbiUKFTnJpteac=;
	b=dVTOUuf+Fkhb8jZWg+2wldXTwU86asJZxiL+aWHTd49vwz6NkibeXLcejAP0DbrQTSea
	 2mItd+dW/EwkraCfrFdlT8lPwse+FzumP/xEHx9BM/EMWKA1iFYR3BcVoIGs3S/qDVscH
	 RS3ZT5RIIK1ZrqKKZWNaXVFrV0bB7owqb0kQHdVLBudfz+qm1CUyNuyB7E4b0/ElrkiPO
	 XQBJSuR4/5pbqX13gVls+7K08Ea8/HJjaU9IkbV7PukPaIHdQg612TXA8BjG9euItem0o
	 09QTjU9X1sT37NiQ8//416KvAmlAFT/gZwySJUwwk8fPoFXkdAHntXxeuDktFlsf1aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Aud5X5s1;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E5C606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E5C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Aud5X5s1
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f47a86637fso1985515ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797904399; x=1798509199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6H002jG6158FN5H2iZPx1BRl0PznyKbiUKFTnJpteac=;
        b=Aud5X5s1lOOIBqtfJ58JdkBIFLb+ZCS5ennzbXC31KttbM4ML1iKAUlePrF1JDpmwf
         oN3y+n6pN4c3Aj9SmJ2jIIxKaCpX9yYyOlXyxufN5s95YmMtjC5XwuYipraBUkchw2wP
         pxb64wevwGWKzxE3eedgRq/vTn0YFNjFc4L4YNrE4hethZHM52lk3a+xffFqLbSaFMUj
         dToMbl2HgJg28Aje5/cbr7laKjdhgTdC6AWHMuVU3qp0TNpukijdXL7d079upBLoD1xi
         0yC7LO+x5G0R0aqOBsY8LhIdLiGWIs75rF22nsALSiSg/Y6F6aaecI99XfJB/LcLOzne
         zJtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904399; x=1798509199;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6H002jG6158FN5H2iZPx1BRl0PznyKbiUKFTnJpteac=;
        b=el277bCnBDoNnvr9izijUiAGfyTxI/xYkYPsTst860f4ZaQPbALY0BldwJ0jKF6fNa
         14VHKb0z8frNowe2vouDE1txyROGU1qhQ81rcjR7zr1D7pUIc3ZwyuQkvjgrAOniZVm2
         R8iydh+A5mU8n+bF3o6C/UTJO6k6aTKXXj/iB4BiMb2xvl3Dqniutohpuz91Oh+rMxPT
         BXVlDt8c7m/+D7zWaa5kGmyrMRrVMDgeza5wlO7CgS0unTh36G/3faF8FkDTyTAsaCuG
         gx4tgx3Rn0zyBEjxtIFhlh3jURqruw2lAjotua8w38DnfUIhkYc2wzWoxJmRySNb5qeB
         mI6g==
X-Forwarded-Encrypted: i=1; AL+hErHEwWWE9DykpNWBoJ3JIPz49ovK+xEIkmo2XwZdVdAI7ck4zRV/QgBljmlBm9vo6LNo/QREWqCkDzID2GA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeZwDNuIyNZxh7f6vHuYfa9DIfFHHPbZLjEVj8XW6cc7ucoONh
	lf5xwOxpJBo0es1Fk/r6dZ6DC77QQs4xczLPXPadxoQyISuwjJcIzNWMQU2Shjmq73M=
X-Gm-Gg: AZFdTZfBTasuf0WgN8AKA1NjNTp9WrEACDxmNvgi0Br3wEgs/sbu5gi6jCtOu43kXpm
	ruWq0ZtcTFMWrsyeMhSlktHzMiAqh4B27giRYAdRMhvUoaudJhm9KGUAwN+Xn0Ectv90wL8AYxN
	gLN9JXk5xsykoWTdK4isggEinGO48gqbj08R5tda2kua2LT3aj8HkVRhlU2pu4IeB/B9j2xlYjM
	D8VRrqxEVsD4V1f4Pc1nCVjdWLwOrlzVNVsYRtnOc8MhFBIR2hR9wa69gE49eKRFac7FY8OIkKl
	PkG3pHfZ3/Y1diW1j0bYWIbZjj4J6rwK3EGG5GNdzpEcvjY/PvKbfDFT3mlw0wAqYqe/80/2enx
	nVNipPzADygHpsr4b6Pn8vc1H9/7qA9V/vUuOKbvr0f+u+F4ZAvL+xZFo1WUkNZsfQQ0jQKImM1
	b2/KF9pJeG/2vpERGjgEsScdeqsr0DJb+yvLRwpXZVqsXquTDRXn6WXjyTqPh+3fseEDfNXAxDa
	5O49/L5XmEB3u/+BmH8ZKhU3dhEPOdjNGTJ3UFTNtnHWkiNo2XFoWjFvAnioI6GhOUaaKgKPDFJ
	64sXzf3iUkV1wjjem6ihxGx+X5TkScaTJgWiWodsHjAp4ZOV/3CGZkPvZ+uNj1FKj5u2WniGLyN
	UygpjskmpjYrReU9+0Tn5+K/o3iuz6frBBGI=
X-Received: by 2002:a17:902:c950:b0:2f7:3a18:284c with SMTP id d9443c01a7336-2f77236e32cmr3731795ad.37.1797904398653;
        Mon, 21 Dec 2026 17:53:18 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f66asm56603135ad.45.2026.12.21.17.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:53:18 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RESEND v4] ARM: npcm: Add CPU hotplug callbacks for kexec support
Date: Tue, 22 Dec 2026 01:53:16 +0000
Message-ID: <20261222015316.1546428-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

kexec_load() fails with -EINVAL on NPCM7xx because the platform does not
provide the CPU hotplug callbacks that machine_kexec_prepare() requires
on SMP systems. Even crash dumps (kexec -p for kdump) go through
machine_kexec_prepare(), and a normal reboot loses the crashed kernel's
memory state instead of letting a crash kernel save a vmcore. Add the
CPU hotplug callbacks so kdump and kexec work on NPCM7xx.

The NPCM7xx cannot reset or power down a single core, so hand an offlined
core back to the boot ROM instead of leaving it in a WFI loop in kernel
text. The dying core switches to a static stack, takes the identity
mapping, disables caches and branch prediction, flushes L1, leaves
coherency, turns the MMU off and jumps to the reset vector in the ROM.
The ROM then parks it as it does after a real reset, overwriting SCRPAD
and waiting in WFE for npcm7xx_smp_boot_secondary(). The core can
therefore be brought back online, and it no longer executes from RAM that
a kexec'd kernel is free to overwrite.

cpu_kill() waits for the ROM to overwrite the kernel entry point left in
SCRPAD before reporting the core dead.

Map the GCR once in smp_prepare_cpus() since it is now also needed after
init.

Tested on an NPCM730 board running Linux 7.3.6:
- CPU1 offline/online: 20 cycles before kexec and 50 cycles after kexec
  with 0 failures (SCRPAD transitioned to the boot ROM parking address
  0xffff0218 on each offline).
- SMP kexec: kexec -l / kexec -e into the same 7.3.6 kernel booted with
  both CPUs online and passed 50 subsequent CPU1 offline/online cycles.
- kdump: kexec -p followed by a sysrq panic booted the crash kernel and
  captured a vmcore cleanly.

Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Resending v4 unchanged: the original Dec 8 mail was sent before
SPF/DKIM/DMARC records were published for wkennington.com, causing
DMARC/SPF delivery failures to Gmail recipients.
Link to original v4: https://lore.kernel.org/r/20261208173121.3432396-1-william@wkennington.com

Changes in v4:
- Document the kdump motivation and NPCM730 test results in the commit message.
- Pick up Tomer's Reviewed-by.
- Link to v3: https://lore.kernel.org/r/20261128095254.358131-1-william@wkennington.com

Changes in v3:
- Park offlined secondary cores back in the boot ROM reset vector instead of a
  WFI loop in kernel text so cores can be re-onlined and do not execute from
  RAM across kexec.
- Poll GCR SCRPAD in cpu_kill() until the ROM overwrites the kernel entry
  point, and map GCR once in smp_prepare_cpus().
- Drop Tomer's Reviewed-by due to the implementation rewrite.
- Link to v2: https://lore.kernel.org/r/20231102101009.15104-1-william@wkennington.com

Changes in v2:
- Fix NPCM7xx/NPCN8xx typo in the commit message.

 arch/arm/mach-npcm/headsmp.S |  38 ++++++++++++
 arch/arm/mach-npcm/platsmp.c | 109 ++++++++++++++++++++++++++++-------
 2 files changed, 127 insertions(+), 20 deletions(-)

diff --git a/arch/arm/mach-npcm/headsmp.S b/arch/arm/mach-npcm/headsmp.S
index 84d2b6daaf0b7..1718b70b7e1d2 100644
--- a/arch/arm/mach-npcm/headsmp.S
+++ b/arch/arm/mach-npcm/headsmp.S
@@ -5,6 +5,7 @@
 #include <linux/linkage.h>
 #include <linux/init.h>
 #include <asm/assembler.h>
+#include <asm/cp15.h>
 
 .arch armv7-a
 
@@ -17,3 +18,40 @@ ENTRY(npcm7xx_secondary_startup)
 
 	b	secondary_startup
 ENDPROC(npcm7xx_secondary_startup)
+
+#ifdef CONFIG_HOTPLUG_CPU
+/*
+ * void npcm7xx_cpu_park(unsigned long phys_reset, unsigned long rom_addr)
+ *
+ * Exit cache coherency and jump back to the boot ROM reset vector via
+ * cpu_reset() in the identity mapping.  Must be called after
+ * setup_mm_for_reboot() with IRQs and FIQs disabled, and must not access
+ * memory or the stack once SCTLR.C is cleared.
+ */
+ENTRY(npcm7xx_cpu_park)
+	mov	r7, r0
+	mov	r8, r1
+
+	mrc	p15, 0, r0, c1, c0, 0
+	bic	r0, r0, #(CR_I | CR_Z)
+	bic	r0, r0, #(CR_C | CR_A)
+	mcr	p15, 0, r0, c1, c0, 0
+	isb
+
+	bl	v7_flush_dcache_louis
+
+	mrc	p15, 0, r0, c1, c0, 1
+	bic	r0, r0, #(1 << 6)		@ clear ACTLR.SMP
+	mcr	p15, 0, r0, c1, c0, 1
+
+	mov	r0, #0
+	mcr	p15, 0, r0, c7, c5, 0		@ ICIALLU
+	mcr	p15, 0, r0, c7, c5, 6		@ BPIALL
+	dsb
+	isb
+
+	mov	r0, r8
+	mov	r1, #0
+	bx	r7
+ENDPROC(npcm7xx_cpu_park)
+#endif
diff --git a/arch/arm/mach-npcm/platsmp.c b/arch/arm/mach-npcm/platsmp.c
index 4c1fc9983746c..6055d44075acd 100644
--- a/arch/arm/mach-npcm/platsmp.c
+++ b/arch/arm/mach-npcm/platsmp.c
@@ -7,37 +7,35 @@
 #include <linux/delay.h>
 #include <linux/smp.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <asm/cacheflush.h>
+#include <asm/idmap.h>
+#include <asm/irqflags.h>
+#include <asm/proc-fns.h>
 #include <asm/smp.h>
 #include <asm/smp_plat.h>
 #include <asm/smp_scu.h>
 
 #define NPCM7XX_SCRPAD_REG 0x13c
 
+/* The boot ROM is mapped at the high vectors and holds the reset vector. */
+#define NPCM7XX_ROM_RESET_VECTOR 0xffff0000
+
 extern void npcm7xx_secondary_startup(void);
+#ifdef CONFIG_HOTPLUG_CPU
+extern void __noreturn npcm7xx_cpu_park(unsigned long phys_reset,
+					unsigned long rom_addr);
+#endif
+
+static void __iomem *gcr_base;
 
 static int npcm7xx_smp_boot_secondary(unsigned int cpu,
 				      struct task_struct *idle)
 {
-	struct device_node *gcr_np;
-	void __iomem *gcr_base;
-	int ret = 0;
-
-	gcr_np = of_find_compatible_node(NULL, NULL, "nuvoton,npcm750-gcr");
-	if (!gcr_np) {
-		pr_err("no gcr device node\n");
-		ret = -ENODEV;
-		goto out;
-	}
-	gcr_base = of_iomap(gcr_np, 0);
-	of_node_put(gcr_np);
-	if (!gcr_base) {
-		pr_err("could not iomap gcr");
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (!gcr_base)
+		return -ENODEV;
 
 	/* give boot ROM kernel start address. */
 	iowrite32(__pa_symbol(npcm7xx_secondary_startup), gcr_base +
@@ -45,13 +43,12 @@ static int npcm7xx_smp_boot_secondary(unsigned int cpu,
 	/* make sure the previous write is seen by all observers. */
 	dsb_sev();
 
-	iounmap(gcr_base);
-out:
-	return ret;
+	return 0;
 }
 
 static void __init npcm7xx_smp_prepare_cpus(unsigned int max_cpus)
 {
+	struct device_node *gcr_np;
 	struct device_node *scu_np;
 	void __iomem *scu_base;
 
@@ -70,11 +67,83 @@ static void __init npcm7xx_smp_prepare_cpus(unsigned int max_cpus)
 	scu_enable(scu_base);
 
 	iounmap(scu_base);
+
+	gcr_np = of_find_compatible_node(NULL, NULL, "nuvoton,npcm750-gcr");
+	if (!gcr_np) {
+		pr_err("no gcr device node\n");
+		return;
+	}
+	gcr_base = of_iomap(gcr_np, 0);
+	of_node_put(gcr_np);
+	if (!gcr_base)
+		pr_err("could not iomap gcr\n");
+}
+
+#ifdef CONFIG_HOTPLUG_CPU
+/*
+ * The dying CPU moves to this stack before it takes the identity mapping,
+ * because its vmapped idle stack is not guaranteed to be mapped there. One
+ * stack is enough: CPU hotplug is serialised and npcm7xx_cpu_kill() waits
+ * for the CPU to leave the kernel.
+ */
+static u64 npcm7xx_cpu_die_stack[64];
+
+/*
+ * The SoC cannot reset or power down a single core, so hand the core back
+ * to the boot ROM instead. Entered through the reset vector with the MMU
+ * and caches off, the ROM parks a secondary core the same way it does
+ * after a real reset: it overwrites SCRPAD and waits in WFE for
+ * npcm7xx_smp_boot_secondary(). The core no longer executes from RAM.
+ */
+static void __noreturn npcm7xx_cpu_reset(void)
+{
+	unsigned long phys_reset = virt_to_idmap(cpu_reset);
+
+	setup_mm_for_reboot();
+	npcm7xx_cpu_park(phys_reset, NPCM7XX_ROM_RESET_VECTOR);
+}
+
+static void npcm7xx_cpu_die(unsigned int cpu)
+{
+	u64 *stack = npcm7xx_cpu_die_stack +
+		     ARRAY_SIZE(npcm7xx_cpu_die_stack);
+
+	local_fiq_disable();
+
+	asm volatile("mov\tsp, %0\n\t"
+		     "mov\tfp, #0\n\t"
+		     "bx\t%1"
+		     :
+		     : "r" (stack), "r" (npcm7xx_cpu_reset)
+		     : "memory");
+
+	unreachable();
+}
+
+static int npcm7xx_cpu_kill(unsigned int cpu)
+{
+	u32 val;
+
+	if (!gcr_base)
+		return 0;
+
+	/*
+	 * The boot ROM overwrites the kernel entry point left in SCRPAD once
+	 * the core is parked, so wait for that before declaring it dead.
+	 */
+	return !readl_poll_timeout(gcr_base + NPCM7XX_SCRPAD_REG, val,
+				   val != __pa_symbol(npcm7xx_secondary_startup),
+				   100, 100 * USEC_PER_MSEC);
 }
+#endif
 
 static struct smp_operations npcm7xx_smp_ops __initdata = {
 	.smp_prepare_cpus = npcm7xx_smp_prepare_cpus,
 	.smp_boot_secondary = npcm7xx_smp_boot_secondary,
+#ifdef CONFIG_HOTPLUG_CPU
+	.cpu_die = npcm7xx_cpu_die,
+	.cpu_kill = npcm7xx_cpu_kill,
+#endif
 };
 
 CPU_METHOD_OF_DECLARE(npcm7xx_smp, "nuvoton,npcm750-smp", &npcm7xx_smp_ops);
