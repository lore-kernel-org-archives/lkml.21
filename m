Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798705504;
	b=CKxBSrO6yYMzeHJP/N7yxA3tHgUTAi8JhwwzV/7qVOHkJvAdHxuJeJAGYwF+lDY5kyco
	 ZkjUaceX7L6bl1EefTjFdn1kCSreAhtoED8QcCgme3j6mCvVViWEFbRRMEa3R7zWjFTPa
	 afP4sJ0S4Nh1buZsjibTD3IOMHUV2tuUMzvWVJenW13cgO2Uy7dRmFrWUCqWWvHKVGXq6
	 lV9lWk2BmYBOvtq/9tAlWD/EmdJkzcqzwfQZyp2u1A4eLGXciMk9ELkydpp6wPN4Fcr3n
	 6+tmCw/6V701oX9/fKH03zVKnt8gx3PgFuUqP8wsgZ0gGcYgOB9uFXUE6dxODnmQ1dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705504;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OjtcVxxKZzJtOjykRve77dasl4FAu28vGf4I4Jbx2VI=;
	b=WY6W5p1ZMW1P1h5C2XiYWdPbPSzCSOzAezUpzwoUaCgZ+ZRa9w/FgPBv+2SySb0SB3qk
	 /XRievOdXepGMLXFAsXzIRkePBXKYklgKcW7BbamVptaNSiXj3zZp3No366nnlfUiZZ1n
	 ltVvO8DJe1PiGckEs9Sg4nBfiYp2Zt5+B4f/k1H7wC8TJ/M1CfFpBf47tWhC86r8xrIWZ
	 AklsK8NBJaicoUKtSpVehY+xy6TUX77tngin+K3aRf/8lnpFuyH5ZIL2+KsMyBQfsTYIE
	 mx2nKsgJXc2OZ10/BGsjThrV5xShBCgRC8b5acKMx8MEjdx7KmuLCVe5Ow2pyrEfdUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMym4Ipu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528E2606A683;
	Thu, 31 Dec 2026 08:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMym4Ipu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798705504;
	b=LEqc20pyQyFUCPR9sZYMKGEbSyySUNdhOtABgM08Z1X7WXR0t/nFBUTbSWLO4KPUEPfv
	 rWWviZJajn9KjCDY8HfTjL1ImMES9nwFuzlWDNbF6hgTCg5WMqDHykPfWBf1vItjsUIpR
	 PqmPTDDGfcmtlCDEWwMAG+MKmd542BO1fL65i7ZyyogPa5s7SJjJsk9K8lMgVxoHZyHkJ
	 Up3dQxYykreceXuDJrGLrFOEedW0LBUJtYT575NiPt0GkicF6ueLo6gCWAUaG1pDy28xO
	 zm8DaASMKt63psJukfFzSqdzNP/rwFZdtv3EMptrYYAtQ3XunD//U8YI0+lsNwqy1rw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705504;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OjtcVxxKZzJtOjykRve77dasl4FAu28vGf4I4Jbx2VI=;
	b=tL440WkU+BM7beHCtBIJCbWfwvnK39rD4ms+g4RgwQcfW4KXPgcn6T78/z5JnkaEDiY+
	 E+AGp8Tq72mC5W0XbCZUdX0RyrSwqS89ytyRWS/mRTuMS7bD0V0odSC1CXOCofTN/T/Np
	 opScZi+39McdXwYvQ7PGs9OT6Nx9I+FfbHQC6LsW/ps3qK280WeZYz9yKwGUsEQyXyl7P
	 4uFc9/SEnBiZHdwj/t0q3LZztjGvAgFNgnXe87gKWwtLxTIzqs03YUOJllAxuzo5agpw2
	 n5N8BhfVCEJ0lSdi58L9Hq6+zK3jllzDguYLjxjsiXm+FGtB1B/VIKlJr4C3tVvaFZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 459611F000DA;
	Thu, 31 Dec 2026 08:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705504;
	bh=OjtcVxxKZzJtOjykRve77dasl4FAu28vGf4I4Jbx2VI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=FMym4IpuBSSgcC50+p2IXSzRllih6W1Vw9n1M/qZ3i5uqYByBxUbbtkemeaySriBv
	 5gSSJH0TF9+puJLSUoJ7uVu5mYE9gi1Itm3l/eX5mUJDLS+OTOuXlw35imcsC22JrU
	 bJxn2r9gj/obKQNfPLUP76xA+D88OEnQln2xw6QxG8Navh0xoC7CsY3NRnx3KHrfs7
	 QaUmo8Ehzd+jn7hK327P6rUsMx7xyb2/UmKwVApKj/KoQxkzl/MGFlm3H9nWQyR8Ek
	 4+/X5vbQcaugJIE9teoCHUgm2B8pn/3/rtm9+n5ENStzrXy2yv2/t5SOSSW3Q/3fF+
	 8o3kTm9w4chfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9564558DDD;
	Thu, 31 Dec 2026 08:25:02 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Thu, 31 Dec 2026 16:24:54 +0800
Subject: [PATCH] riscv: errata: spacemit: Use WRS.STO instead of WRS.NTO on
 K3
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
Message-Id: <20261231-spacemit-k3-wrs-sto-v1-1-941d69aad992@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIAFURNmsC/x3MQQqAIBBA0avErBtIJaOuEi2kphoiCycqEO+et
 HyL/yMIBSaBrogQ6Gbhw2eosoBxdX4h5CkbdKWt0kahnG6knS/cDD5BUK4DrXFWzXVDU+sgl2e
 gmd//2g8pfUKDkE5lAAAA
X-Change-ID: 20261231-spacemit-k3-wrs-sto-63a61f57ed9a
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Han Gao <rabenda.cn@gmail.com>, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798705501; l=11320;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=FfbAPhVW6pN0Tg0iexYq72O+2iHZN3Dwb7qg2NWUnfk=;
 b=RaHOYP7caaxaX2Anx7lELOugldB5xFs0q/x41sXK4nAM3TAoSg32bPcHyTVuFdgK2VFuzGTlc
 0G3MqS3x9+/Bo20BIQTOBU0nG0qNGQ8zug7bHFeSDUM0jJiJHiSMN8b
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The A100 cores of the SpacemiT K3 SoC sometimes fail to wake up from
WRS.NTO in __cmpwait(). Use WRS.STO, which has a timeout, instead.

K3 can boot on either X100 or A100 cores and all of them share the kernel
text, so match both.

Link: https://github.com/spacemit-com/linux-6.18/commit/9ecd8c29b445b4c1883722551380ea5093562f96
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
The in-tree k3.dtsi does not describe the A100 cores yet, but Linux can
already run on them when it is passed a device tree that does:

- A100 only: OpenSBI is given one X100 and eight A100 cores. It keeps the
  X100 core for itself and passes the eight A100 cores to Linux. This is
  useful for testing very long vectors.
- X100 and A100: Linux runs on all eight X100 and eight A100 cores, with V
  removed from the ISA extensions in the device tree.
---
 arch/riscv/Kconfig.errata                    | 20 ++++++++
 arch/riscv/Kconfig.socs                      |  1 +
 arch/riscv/errata/Makefile                   |  1 +
 arch/riscv/errata/spacemit/Makefile          |  5 ++
 arch/riscv/errata/spacemit/errata.c          | 76 ++++++++++++++++++++++++++++
 arch/riscv/include/asm/alternative.h         |  3 ++
 arch/riscv/include/asm/cmpxchg.h             |  8 +--
 arch/riscv/include/asm/errata_list.h         |  5 ++
 arch/riscv/include/asm/errata_list_vendors.h |  5 ++
 arch/riscv/include/asm/vendorid_list.h       |  1 +
 arch/riscv/kernel/alternative.c              |  5 ++
 11 files changed, 126 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/Kconfig.errata b/arch/riscv/Kconfig.errata
index 4f77b3c6d7fd9d7e8f0923e54104a44caf4c50a7..769c01036fcba5bd4de1a75b3b3dbc5a3245ee7b 100644
--- a/arch/riscv/Kconfig.errata
+++ b/arch/riscv/Kconfig.errata
@@ -121,6 +121,26 @@ config ERRATA_SIFIVE_MAL_9092
 
 	  If you don't know what to do here, say "Y".
 
+config ERRATA_SPACEMIT
+	bool "SpacemiT errata"
+	depends on 64BIT
+	help
+	  All SpacemiT errata Kconfig depend on this Kconfig. Disabling
+	  this Kconfig will disable all SpacemiT errata. Please say "Y"
+	  here if your platform uses SpacemiT CPU cores.
+
+	  Otherwise, please say "N" here to avoid unnecessary overhead.
+
+config ERRATA_SPACEMIT_WRS_NTO
+	bool "Use WRS.STO instead of WRS.NTO on SpacemiT K3"
+	depends on ERRATA_SPACEMIT && RISCV_ISA_ZAWRS
+	default y
+	help
+	  The A100 cores of the SpacemiT K3 SoC sometimes fail to wake up
+	  from WRS.NTO. Use WRS.STO on all K3 cores instead.
+
+	  If you don't know what to do here, say "Y".
+
 config ERRATA_THEAD
 	bool "T-HEAD errata"
 	help
diff --git a/arch/riscv/Kconfig.socs b/arch/riscv/Kconfig.socs
index 574949453e97477d9fa1bb95e512bbc98d7c6f3d..86e11899ee429bfc4b541f7fe1afc9878a1dea46 100644
--- a/arch/riscv/Kconfig.socs
+++ b/arch/riscv/Kconfig.socs
@@ -56,6 +56,7 @@ config ARCH_SOPHGO
 
 config ARCH_SPACEMIT
 	bool "SpacemiT SoCs"
+	select ERRATA_SPACEMIT if 64BIT
 	select PINCTRL
 	help
 	  This enables support for SpacemiT SoC platform hardware.
diff --git a/arch/riscv/errata/Makefile b/arch/riscv/errata/Makefile
index 02a7a3335b1d557933e04cd6d0cf7bf4260b8c40..05cce0e4eaabc104293fa3fe7339394b8c954d2e 100644
--- a/arch/riscv/errata/Makefile
+++ b/arch/riscv/errata/Makefile
@@ -15,4 +15,5 @@ endif
 obj-$(CONFIG_ERRATA_ANDES) += andes/
 obj-$(CONFIG_ERRATA_MIPS) += mips/
 obj-$(CONFIG_ERRATA_SIFIVE) += sifive/
+obj-$(CONFIG_ERRATA_SPACEMIT) += spacemit/
 obj-$(CONFIG_ERRATA_THEAD) += thead/
diff --git a/arch/riscv/errata/spacemit/Makefile b/arch/riscv/errata/spacemit/Makefile
new file mode 100644
index 0000000000000000000000000000000000000000..6278c389b801ee6e54e808c80e6e236c026329c7
--- /dev/null
+++ b/arch/riscv/errata/spacemit/Makefile
@@ -0,0 +1,5 @@
+ifdef CONFIG_RISCV_ALTERNATIVE_EARLY
+CFLAGS_errata.o := -mcmodel=medany
+endif
+
+obj-y += errata.o
diff --git a/arch/riscv/errata/spacemit/errata.c b/arch/riscv/errata/spacemit/errata.c
new file mode 100644
index 0000000000000000000000000000000000000000..9aa9d3759b9c88ca00f5c28a875bb3bc32a85f23
--- /dev/null
+++ b/arch/riscv/errata/spacemit/errata.c
@@ -0,0 +1,76 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Errata workarounds for SpacemiT CPU cores
+ *
+ * Copyright (c) 2026 Han Gao <gaohan@iscas.ac.cn>
+ */
+
+#include <linux/bug.h>
+#include <linux/cache.h>
+#include <linux/cleanup.h>
+#include <linux/kernel.h>
+#include <linux/memory.h>
+#include <linux/mutex.h>
+#include <asm/alternative.h>
+#include <asm/errata_list.h>
+#include <asm/text-patching.h>
+#include <asm/vendor_extensions.h>
+#include <asm/vendorid_list.h>
+
+#define SPACEMIT_K3_A100_ARCHID	0x8000000041000002UL
+#define SPACEMIT_K3_A100_IMPID	0x10000000d5686200UL
+#define SPACEMIT_K3_X100_ARCHID	0x8000000058000002UL
+#define SPACEMIT_K3_X100_IMPID	0x33d8a600UL
+
+static u32 spacemit_errata __ro_after_init;
+
+static bool spacemit_errata_probe_wrs_nto(unsigned long archid, unsigned long impid)
+{
+	if (!IS_ENABLED(CONFIG_ERRATA_SPACEMIT_WRS_NTO))
+		return false;
+
+	/* Only A100 is affected, but K3 may boot on X100 and shares the text. */
+	return (archid == SPACEMIT_K3_A100_ARCHID && impid == SPACEMIT_K3_A100_IMPID) ||
+	       (archid == SPACEMIT_K3_X100_ARCHID && impid == SPACEMIT_K3_X100_IMPID);
+}
+
+static u32 spacemit_errata_probe(unsigned long archid, unsigned long impid)
+{
+	u32 cpu_req_errata = 0;
+
+	if (spacemit_errata_probe_wrs_nto(archid, impid))
+		cpu_req_errata |= BIT(ERRATA_SPACEMIT_WRS_NTO);
+
+	return cpu_req_errata;
+}
+
+void spacemit_errata_patch_func(struct alt_entry *begin, struct alt_entry *end,
+				unsigned long archid, unsigned long impid,
+				unsigned int stage)
+{
+	struct alt_entry *alt;
+	void *oldptr, *altptr;
+
+	BUILD_BUG_ON(ERRATA_SPACEMIT_NUMBER >= RISCV_VENDOR_EXT_ALTERNATIVES_BASE);
+
+	if (stage == RISCV_ALTERNATIVES_EARLY_BOOT)
+		return;
+
+	/* Module loading can migrate between core types while reading the IDs. */
+	if (stage == RISCV_ALTERNATIVES_BOOT)
+		spacemit_errata = spacemit_errata_probe(archid, impid);
+
+	for (alt = begin; alt < end; alt++) {
+		if (alt->vendor_id != SPACEMIT_VENDOR_ID ||
+		    alt->patch_id >= ERRATA_SPACEMIT_NUMBER)
+			continue;
+
+		if (spacemit_errata & BIT(alt->patch_id)) {
+			oldptr = ALT_OLD_PTR(alt);
+			altptr = ALT_ALT_PTR(alt);
+
+			guard(mutex)(&text_mutex);
+			patch_text_nosync(oldptr, altptr, alt->alt_len);
+		}
+	}
+}
diff --git a/arch/riscv/include/asm/alternative.h b/arch/riscv/include/asm/alternative.h
index 6be7b2b6ade9eeeb666ab5356ef6fc45e4b95c0f..e9258f129f913e8d56ccea925037c7108d3656a8 100644
--- a/arch/riscv/include/asm/alternative.h
+++ b/arch/riscv/include/asm/alternative.h
@@ -52,6 +52,9 @@ void mips_errata_patch_func(struct alt_entry *begin, struct alt_entry *end,
 void sifive_errata_patch_func(struct alt_entry *begin, struct alt_entry *end,
 			      unsigned long archid, unsigned long impid,
 			      unsigned int stage);
+void spacemit_errata_patch_func(struct alt_entry *begin, struct alt_entry *end,
+				unsigned long archid, unsigned long impid,
+				unsigned int stage);
 void thead_errata_patch_func(struct alt_entry *begin, struct alt_entry *end,
 			     unsigned long archid, unsigned long impid,
 			     unsigned int stage);
diff --git a/arch/riscv/include/asm/cmpxchg.h b/arch/riscv/include/asm/cmpxchg.h
index 662e160b05229b63c4df2da663e1016fa81d67af..ff83be59c4a2cbc4a1cbc48c5e1fe47353a5ff60 100644
--- a/arch/riscv/include/asm/cmpxchg.h
+++ b/arch/riscv/include/asm/cmpxchg.h
@@ -402,7 +402,7 @@ static __always_inline void __cmpwait(volatile void *ptr,
 		"	and	%0, %0, %3\n"
 		"	xor	%0, %0, %2\n"
 		"	bnez	%0, 1f\n"
-			ZAWRS_WRS_NTO "\n"
+			ALT_WRS_NTO "\n"
 		"1:"
 		: "=&r" (tmp), "+A" (*(__ptr32b))
 		: "r" (__val), "r" (__mask)
@@ -419,7 +419,7 @@ static __always_inline void __cmpwait(volatile void *ptr,
 		"	and	%0, %0, %3\n"
 		"	xor	%0, %0, %2\n"
 		"	bnez	%0, 1f\n"
-			ZAWRS_WRS_NTO "\n"
+			ALT_WRS_NTO "\n"
 		"1:"
 		: "=&r" (tmp), "+A" (*(__ptr32b))
 		: "r" (__val), "r" (__mask)
@@ -430,7 +430,7 @@ static __always_inline void __cmpwait(volatile void *ptr,
 		"	lr.w	%0, %1\n"
 		"	xor	%0, %0, %2\n"
 		"	bnez	%0, 1f\n"
-			ZAWRS_WRS_NTO "\n"
+			ALT_WRS_NTO "\n"
 		"1:"
 		: "=&r" (tmp), "+A" (*(u32 *)ptr)
 		: "r" (val));
@@ -441,7 +441,7 @@ static __always_inline void __cmpwait(volatile void *ptr,
 		"	lr.d	%0, %1\n"
 		"	xor	%0, %0, %2\n"
 		"	bnez	%0, 1f\n"
-			ZAWRS_WRS_NTO "\n"
+			ALT_WRS_NTO "\n"
 		"1:"
 		: "=&r" (tmp), "+A" (*(u64 *)ptr)
 		: "r" (val));
diff --git a/arch/riscv/include/asm/errata_list.h b/arch/riscv/include/asm/errata_list.h
index 6fdb445c0f45430e5bdd9a8e1382c6f63efe6323..57b50d2d8e535ac66d89699cb4c095f2e4777b26 100644
--- a/arch/riscv/include/asm/errata_list.h
+++ b/arch/riscv/include/asm/errata_list.h
@@ -135,6 +135,11 @@ asm volatile(ALTERNATIVE(						\
 #define ALT_THEAD_PMA(_val)
 #endif
 
+/* SpacemiT K3 A100 cores may not wake up from WRS.NTO */
+#define ALT_WRS_NTO							\
+	ALTERNATIVE(ZAWRS_WRS_NTO, ZAWRS_WRS_STO, SPACEMIT_VENDOR_ID,	\
+		    ERRATA_SPACEMIT_WRS_NTO, CONFIG_ERRATA_SPACEMIT_WRS_NTO)
+
 #define ALT_CMO_OP(_op, _start, _size, _cachesize)			\
 asm volatile(ALTERNATIVE(						\
 	__nops(5),							\
diff --git a/arch/riscv/include/asm/errata_list_vendors.h b/arch/riscv/include/asm/errata_list_vendors.h
index 02b5ab0d23a8735bc7289c834b6a5909b272b802..b41da8797fdac1414bf3652fe8afd04bf66a5d5d 100644
--- a/arch/riscv/include/asm/errata_list_vendors.h
+++ b/arch/riscv/include/asm/errata_list_vendors.h
@@ -15,6 +15,11 @@
 #define	ERRATA_SIFIVE_NUMBER 3
 #endif
 
+#ifdef CONFIG_ERRATA_SPACEMIT
+#define	ERRATA_SPACEMIT_WRS_NTO 0
+#define	ERRATA_SPACEMIT_NUMBER 1
+#endif
+
 #ifdef CONFIG_ERRATA_THEAD
 #define	ERRATA_THEAD_MAE 0
 #define	ERRATA_THEAD_PMU 1
diff --git a/arch/riscv/include/asm/vendorid_list.h b/arch/riscv/include/asm/vendorid_list.h
index beaf9236dba7b11363dab286715eae7bb9d980a2..a5c370fa7c093108f0daa4693f6e6537220f9fe6 100644
--- a/arch/riscv/include/asm/vendorid_list.h
+++ b/arch/riscv/include/asm/vendorid_list.h
@@ -9,6 +9,7 @@
 #define MICROCHIP_VENDOR_ID	0x029
 #define MIPS_VENDOR_ID		0x127
 #define SIFIVE_VENDOR_ID	0x489
+#define SPACEMIT_VENDOR_ID	0x710
 #define THEAD_VENDOR_ID		0x5b7
 
 #define QEMU_VIRT_VENDOR_ID		0x000
diff --git a/arch/riscv/kernel/alternative.c b/arch/riscv/kernel/alternative.c
index bbb215349452d2a26a9442623c1d367f2cb003eb..5627a7359e6422d94fd7a54837eed66a3a85b12c 100644
--- a/arch/riscv/kernel/alternative.c
+++ b/arch/riscv/kernel/alternative.c
@@ -57,6 +57,11 @@ static void riscv_fill_cpu_mfr_info(struct cpu_manufacturer_info_t *cpu_mfr_info
 		cpu_mfr_info->patch_func = sifive_errata_patch_func;
 		break;
 #endif
+#ifdef CONFIG_ERRATA_SPACEMIT
+	case SPACEMIT_VENDOR_ID:
+		cpu_mfr_info->patch_func = spacemit_errata_patch_func;
+		break;
+#endif
 #ifdef CONFIG_ERRATA_THEAD
 	case THEAD_VENDOR_ID:
 		cpu_mfr_info->patch_func = thead_errata_patch_func;

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-spacemit-k3-wrs-sto-63a61f57ed9a

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>


