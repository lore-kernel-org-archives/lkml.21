Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751086;
	b=XoFKZfCod06LK0VrEyulAqMiPqyw4Ltbwj1vYEF0LVMvy8o2pxvAtg5xOqYIHy0wb0tx
	 Um5Zine+XSfAlZ2D4evYHEiRZDnF9m02RHAVAi4KHUePnLe+LyCmEuPO6kz0lYDijIcuN
	 5Xo19vTDq0b7rLEoCQu3QjH0Zv0XHVf8rvTZSenU5mV4mhXBJS+heZ3e74u/f+zbySKH2
	 WBSJ5W+l2T8ySyi9tGfgrY+le+qFCEN3+cw7pxdn4Bhu7Oa45DiGfw6fhyZTQn1TzLlyz
	 2pXphgRwz7bm42b5vPxG5nYVbP1l8wfQDwwr1WtDh6PGA7zcB4oDJ9o41EE1iZxIoNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uXsvoAcY4yldEfIHpOfdEXXAjKbPeOsBpouwhMIZMKk=;
	b=XqXI1xY4FCRFBWjpPsK2VW8wbEqhxfa/j41E7E9Ou/zMiQUB4T0UUctE57i3U6pWgHzk
	 FmFh8ADQE6jchQAtIYuiB2TuafnmZbMKhg9JZxFoPJcu/tXrR2uydtZzqC6k8+UIzuh5k
	 i0b0FWP+rzQt9R26ek8e/iZiDR+GXm/EgJRm/gikd8ku6Y+VZ6OaaBG46z/rPrYjB8sjp
	 Ccn4+lWJ24GubYlTdtsWdihip8CNMVUFcPYEe/bvAnmPigadnGtxNp3SxIJfqNzES67sn
	 pIROZCZ0buhM+sf0+tHGAV0Z1E9RgFQDuWJMIuFtkuHG+v5Xw2NAMQVb9gF1le9F4AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=md5gNhc2;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314F8606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 314F8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=md5gNhc2
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0621eec70so791215ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796751084; x=1797355884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uXsvoAcY4yldEfIHpOfdEXXAjKbPeOsBpouwhMIZMKk=;
        b=md5gNhc24u2czvbpoklw40PXADDTXRVeu4yUmOppWFhvcBBe27H4COOpE+IOlTOOv/
         U1tdpaa7+aUGtcOf5v/gVuPLdQnWYtdwz0DeVIcrhzNu7DtSw0cx7zCNJeo2M3cVAzi7
         xL61WIFXMe2tU3e13tDdSeiodH3zApUzWhbaDfl5uNq2B+DPgeFLPKFN7LNsiZjOiTq7
         vNtnnrIVb92XeWIEbewma+gb6hxKj3BWoWhlAmPGpGLhZQpXAChTDcZLo3+SenuySZRC
         wCBsB/XbPY4FYrb2ijfzOG/HUXfimby82y6JpyQxKdKl5dmzzvp8iv374WETJKCF3QfZ
         me3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751084; x=1797355884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uXsvoAcY4yldEfIHpOfdEXXAjKbPeOsBpouwhMIZMKk=;
        b=w502uLLTIauVFxQKYzHQrg2Py7DJ7+t0P22QZEirrjOw9EkNd4YzcocHfnebPEQC5c
         SbQhyJoiYwGC7uqGgrFThYT+/bbzKnZopW62HsiX9K+Yb5YI3x+ErcQxxpglgzHgBOf5
         d3qncjMjxs1vfH4vIon5G5eew80/JWtaeFdvqhJxcIAQIjnrPjLmTpfq8jgETq4BX01w
         TeNLtisBYTZYy2luaJLC3aoQt7mIt03dEL2tRcS7GA7YLHIKyln2prWrX5b99zw5siAq
         P+Qv88ZDwki60cnq0GEOED8mQSIkCLM6gs+3+sJRA/yZupYftxUS99sgZ27C5YQrzpvk
         ZGCQ==
X-Forwarded-Encrypted: i=1; AL+hErGj6m7xh+UNkETUu+CMQj/qGbax4+iK17Jocz13qWOiBUnHlY7uaOJ1WPMfLy/c8MrMpECOdQafwG6qqmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9wRv70e8cvT667iZI04h2IqGCiyoVAW+bH09qC9v+NQlVb1gp
	QDDZYor7BkV3I8pGnbCsJwkQRryiwgsqv8z3ONq4Zxr4P5bpXehcVq/kh3ARAlRI6No=
X-Gm-Gg: AZFdTZeGhH6vjdp6yTsUB/nYblo4CDST6v7OGuGxuVJk69oE2SeI2hOxtprPTFfJBPf
	PcLD8aFWQzBDvMmJJNYGnk5bDlcGgRUC3TQaDwZ5BQEGYl7ADl83Ex2HIq/8iQjuhZPxoy+h/Ku
	9vBBvek4/EqjIOjSVJWGZipRTqUAnWaSZhcMdcwR4eBWkjDkwA8P/Ap+oLBTbiTl2n8o5ErJ4T9
	UGXFhqmRw+Hj1BddVIG0gMn+FzTBqpr5PZR8fFUzZlg607B6YRah0gNr85JAafN/gEZF//SI0S4
	joeiMYGpvJ/+mvSftm5+KqQARUyfuh9EQcoXPS4SVhrjVWPkukOhmH7GIq1+rY2T7ZGHHuevYvw
	yxFOlZH+J1f9kWVgp/6MTAJHjOWVZxdu+g1KX9hKGWaYK1KHylErRcrvJ1N796u5b/Boh722zjF
	XjC1rsxc27XZM0EAIJUG3EGYnAUaNc3i+AUm0iyPbJjy8UUmEJdq1IcDi212uOgMFqhK7cTlykZ
	bFddMaZL9SLdvf/GxloyAN7CN/Jg+Yp1wwb+aVO7pM5JbZn3Berz8H7DeXR2fvelZs7wi4j1YCk
	tULByZ4bvz6cZVek5iIsmfYuTYMYFMNcMTHNj2QXQPo16d1frLQWsTPdQLMIzYpzst1837QNR7T
	vRF0zhoRCsrQGbw==
X-Received: by 2002:a17:90b:4fc5:b0:3ad:aa1a:312e with SMTP id 98e67ed59e1d1-3b86f17bb27mr406411a91.3.1796751083879;
        Tue, 08 Dec 2026 09:31:23 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bbd4009sm5530546a91.0.2026.12.08.09.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:31:23 -0800 (PST)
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
Subject: [PATCH v4] ARM: npcm: Add CPU hotplug callbacks for kexec support
Date: Tue,  8 Dec 2026 17:31:21 +0000
Message-ID: <20261208173121.3432396-1-william@wkennington.com>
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
