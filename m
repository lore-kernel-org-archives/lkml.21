Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397063;
	b=1qRq/3xO9uYIItNXa8BPK4XfLYibQc4s0dq3t1nWK8/7zLZlSBpz0wvVKoqysSzUiRVG
	 MslS8xYUu4M2N6RgpOE67wWeCrzfmB4qQ0uFAHT//iPhahUwAg3zT9e/tGIsqmNlhQnOc
	 uXR9iLjWe8tk59Y8sb3v4GDOpagMngWE8wNwlFsVsXcsgj6GJ+8j30KdLVdW/GD12+9eK
	 qYP7BC1NLywjDCVGeASSZbQw/1uh4inL7+97fD+wVdXRPBF5M0jzam2+RpxpHhUaBBJFa
	 n/EP43iPOYnJuWBjNOqAEf+LPcSLl0rlg8g/eXt0IeZj5tsTRtxgTtU+vcyo/QhVQjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0HKIR1++fRLrJZHqFTPZoiBJ4/l87mN22/zh+wSycaQ=;
	b=fLL8gW9O72gQBIdxWTAs1dejGSXEit+O/xVlcKZrGcRJXXW6df/IDP/BSOeDcmqpHbkS
	 f4kw6mQvnN/iSg6C6ZpKQFLkHOJFaVtOdLw2QvbYPTTTM2b3IDLKgJBOPEkPq/tKFgWzc
	 YQASrh7WS66pLcf/BkTj0t7vrDFHiovz0neQjtDyAXfEaFweiu+JTGXZ4N0FCIIfMsvLB
	 PdxUd4aRtSiqpXZLVbo3ZLcDZBcQzwtN1wwVNEJb8iVobS+1Bz9/eFHAWH8QER/igSz15
	 9fg6s60b6UTt/91Iin6D/05o7rCKymwbD4xXbKukpFd/DmoFzBDm0wCh9kNigU3KV9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YpyRbja5;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1D0606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC1D0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YpyRbja5
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5198302d38so176637566b.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397061; x=1797001861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HKIR1++fRLrJZHqFTPZoiBJ4/l87mN22/zh+wSycaQ=;
        b=YpyRbja5fRqyV5JeKDVhkVXNIl6HexynszYHQBCI5/2KAjVtzKXspyuUAV0p/Xez/Y
         I/jStY3N9IMgnBiCZSbDAfMUPk++8MNAinu6zaQn2G/VxaQ+/a7dRSvBVUNIXZ9VovSy
         Ti9/c67ZmZxs1mTeYWjsjEmP5b4HGaPgAXmMmaFhCR/gROB/dSKPYHyfEt/hX/2T8EJB
         S/5JDb8eOSFAV6GPOor450Vi78eWdgyvYiDEgoaDlFJ5GGj35gVbbeK8/gm+txIb7h5V
         5HRlDi45qBjOFC5c0obue6/B3T0Rkb/BD1Adi/kgAxN2LstKkuuZC7b84VHckFCXFLmY
         UlAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397061; x=1797001861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HKIR1++fRLrJZHqFTPZoiBJ4/l87mN22/zh+wSycaQ=;
        b=e/DblBU6ush0QxEDIM+T9DubYSf2WAS3K/4xp3ODQb0Qgitw2Xu73lBd72L2PQCaSk
         mEu83iI+jQRWsbya8UNr0YeJV9ECkjAth+lFy9gfvmvqUrbL1PexkHhh2K9JpqBUTwf5
         TnOv8MkoPl9gSU2Dqef1OqAGtos4OpXh2RVD3IgKpxEEfoP7jNWaIqeOVW5Drf9Zj0T9
         CxlUWzAjPAWQzfM9K+LuApIuVRfuGw7+ImFZwnbyfllrFb07498AqkmL4OKQPfRikZqE
         BEnJAF7IIDPwWvOfB3ry2j/+j3tbNTDDFpp57AKzq+TU6rSVc+b5AQ9zKnNEf5YQGFmb
         QcxA==
X-Forwarded-Encrypted: i=1; AL+hErHmJP+iZxP5f4iL3f7Nnn6leuWGdd9XapaP4u7uJl/Imbh3Q4qrvfGUtolwW9RVFMFDaJL0TqjcRbN2r3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9hJWp3KN0ih0Ki7Ti/ktIbwrY5ByW8Dwzm99uQ5LvvfXjBlM6
	AxE187O27uztYvI1kg3t1UIFo00LYirMCNAFpdDgZ4lzaji1Y2hS6KbU
X-Gm-Gg: AZFdTZdzWe68JkZ4+C8N1OQ//CPL7R9QHN7l71P3/XNbStRoW7pYhvL9S3XTMWoaxB9
	47HZ1Nu6T051ix2AVQ325U1wo1UYTb9pvMIYP1eHXZQUPnJn+bHyUXnnyAic7o4bUX5vHILDaBB
	YclhABFl/bE04ytQ/1BQXhYIAEHdFW5uJZrixAtSFXoAn9xt/tIYIO777viR7tb/pOskee5uDH3
	fYUGQDpKhVV2GWtPcjUK7Vi+CVTGGJ4NaEb/8JpvgMkN56dP9ccvCSQKMN4e5E2yWqckRW6N7Di
	Z2JzmhcbvuTVhsS1Mk3dILl7a7HNO1xtioWIJ4QbOl2UZ2fflqUk/fkti7aC6WQO7ibCs8XYZhB
	nC4VCA86hRt8nmntgQp9c/+nmukSoqHirsC11R0VLuVDfP2xZAB23oGYMFy+/iI9vTIsG1GHjPY
	J4M85inLLurazF+KQ08tK/TrAUkvha8TgZo+fYaIWoj4vyif9GvDjJMh8BlGpdzNw+W1wf0E5Sl
	bKBw9TMjGma1ENfmqbQRNpkcbUCvbigKFzSajxvkQLdCWWL57TgIsOYxOx8OWJ/pp8naVYq8sgl
	ACgfNM9Vv/myb0R8NiDXYq66p9Zs
X-Received: by 2002:a17:907:60c9:b0:c50:62ca:6f7 with SMTP id a640c23a62f3a-c5262571017mr151997466b.25.1796397060927;
        Fri, 04 Dec 2026 07:11:00 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa20cfsm961640a12.13.2026.12.04.07.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:00 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
Date: Fri,  4 Dec 2026 16:10:48 +0100
Message-ID: <20261204151052.393800-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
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

CFE without secure firmware does not provide PSCI. It keeps the
secondary cores in WFI and on wakeup they jump to the address in the
GPIO GeneralPurpose register (0xff800568).

All cores wake up together, so use a holding pen like mach-versatile.

Tested on BCM6755 (ASUS RT-AX56U).

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/mach-bcm/Makefile         |  1 +
 arch/arm/mach-bcm/headsmp-bcmbca.S | 36 ++++++++++++++
 arch/arm/mach-bcm/platsmp-bcmbca.c | 79 ++++++++++++++++++++++++++++++
 3 files changed, 116 insertions(+)
 create mode 100644 arch/arm/mach-bcm/headsmp-bcmbca.S
 create mode 100644 arch/arm/mach-bcm/platsmp-bcmbca.c

diff --git a/arch/arm/mach-bcm/Makefile b/arch/arm/mach-bcm/Makefile
index 6baedf4c6..d13011a8d 100644
--- a/arch/arm/mach-bcm/Makefile
+++ b/arch/arm/mach-bcm/Makefile
@@ -60,4 +60,5 @@ endif
 ifeq ($(CONFIG_ARCH_BCMBCA),y)
 obj-$(CONFIG_DEBUG_BCMBCA)	+= board_bcmbca.o
 obj-$(CONFIG_SMP)		+= bcm63xx_smp.o bcm63xx_pmb.o
+obj-$(CONFIG_ARCH_BCMBCA_CORTEXA7)	+= platsmp-bcmbca.o headsmp-bcmbca.o
 endif
diff --git a/arch/arm/mach-bcm/headsmp-bcmbca.S b/arch/arm/mach-bcm/headsmp-bcmbca.S
new file mode 100644
index 000000000..9e7d462e8
--- /dev/null
+++ b/arch/arm/mach-bcm/headsmp-bcmbca.S
@@ -0,0 +1,36 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ *  Copyright (c) 2003 ARM Limited (holding pen from mach-versatile)
+ *  All Rights Reserved
+ */
+#include <linux/linkage.h>
+#include <linux/init.h>
+#include <asm/assembler.h>
+
+/*
+ * Entry point for secondary CPUs on BCMBCA (CFE, no PSCI).
+ * This provides a "holding pen" into which all secondary cores are held
+ * until we're ready for them to initialise.
+ */
+ENTRY(bca_secondary_startup)
+ ARM_BE8(setend	be)
+	mrc	p15, 0, r0, c0, c0, 5
+	bic	r0, #0xff000000
+	adr	r4, 1f
+	ldmia	r4, {r5, r6}
+	sub	r4, r4, r5
+	add	r6, r6, r4
+pen:	ldr	r7, [r6]
+	cmp	r7, r0
+	bne	pen
+
+	/*
+	 * we've been released from the holding pen: secondary_stack
+	 * should now contain the SVC stack for this core
+	 */
+	b	secondary_startup
+
+	.align
+1:	.long	.
+	.long	bca_cpu_release
+ENDPROC(bca_secondary_startup)
diff --git a/arch/arm/mach-bcm/platsmp-bcmbca.c b/arch/arm/mach-bcm/platsmp-bcmbca.c
new file mode 100644
index 000000000..e888a2a37
--- /dev/null
+++ b/arch/arm/mach-bcm/platsmp-bcmbca.c
@@ -0,0 +1,79 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SMP for BCMBCA Cortex-A7 SoCs booted by CFE without PSCI.
+ *
+ * CFE keeps the secondary cores in WFI. On wakeup all of them jump to the
+ * address in GPIO GeneralPurpose register, so we hold them in a pen.
+ */
+
+#include <linux/cacheflush.h>
+#include <linux/delay.h>
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/jiffies.h>
+#include <linux/smp.h>
+
+#include <asm/smp_plat.h>
+
+#define BCA_SMP_BOOT_ADDR	0xff800568	/* GPIO->GeneralPurpose */
+
+asmlinkage void bca_secondary_startup(void);
+int bca_cpu_release = -1;
+static DEFINE_RAW_SPINLOCK(bca_lock);
+
+/* pen runs with caches off */
+static void bca_write_cpu_release(int val)
+{
+	WRITE_ONCE(bca_cpu_release, val);
+	smp_wmb();	/* before cache clean */
+	sync_cache_w(&bca_cpu_release);
+}
+
+static void bca_secondary_init(unsigned int cpu)
+{
+	bca_write_cpu_release(-1);
+
+	raw_spin_lock(&bca_lock);
+	raw_spin_unlock(&bca_lock);
+}
+
+static int bca_boot_secondary(unsigned int cpu, struct task_struct *idle)
+{
+	unsigned long timeout;
+	int released;
+
+	raw_spin_lock(&bca_lock);
+
+	bca_write_cpu_release(cpu_logical_map(cpu));
+	arch_send_wakeup_ipi_mask(cpumask_of(cpu));
+
+	timeout = jiffies + HZ;
+	do {
+		smp_rmb();	/* pairs with bca_write_cpu_release() */
+		released = READ_ONCE(bca_cpu_release) == -1;
+		if (released)
+			break;
+		udelay(10);
+	} while (time_before(jiffies, timeout));
+
+	raw_spin_unlock(&bca_lock);
+
+	return released ? 0 : -ETIMEDOUT;
+}
+
+static void __init bca_smp_prepare_cpus(unsigned int max_cpus)
+{
+	void __iomem *reg = ioremap(BCA_SMP_BOOT_ADDR, 4);
+
+	if (WARN_ON(!reg))
+		return;
+	writel(__pa_symbol(bca_secondary_startup), reg);
+	iounmap(reg);
+}
+
+static const struct smp_operations bca_smp_ops __initconst = {
+	.smp_prepare_cpus	= bca_smp_prepare_cpus,
+	.smp_secondary_init	= bca_secondary_init,
+	.smp_boot_secondary	= bca_boot_secondary,
+};
+CPU_METHOD_OF_DECLARE(bca_smp, "brcm,bca-smp", &bca_smp_ops);
-- 
2.56.1

