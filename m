Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713235;
	b=adNJb41WcduvFZJJ6RYpcfhtIV9cpq8CO5fVYfBHXzCC06Sn1RToP57xIoUzXGJr/wzA
	 sbt5XplRbbdJskfQT95iaYd/KnWJmGO1CGprSMsd8I4MFV63hIgSYknDeuTobrSUWTZvD
	 xBagVdBdbyDJ17ssUQRlurE1RqMKO1OSbIJp+4Vd5v9QfiMVZHL4G+EyB3pbMHVe/AnZA
	 ze7AJX3G2LBSSCvRDO5f+oOib/FgmDTE+D8J4uXMDTK7gnr/L58S+/dD0vnM4yrfoib58
	 /F5f8BoKb6Gby8yrIWWToCRa9OZc/nnjO+BE3czCb8bgwQxERqhCL3PfbdhVdocv9Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713235;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KYqgK6SZTz+Pe6w4d2zfw/Ox1mrO2pRrt+uveydmrLs=;
	b=I6UYIaBwuyPQW5TZfLwDtGD/yHuY3N4IDrvzbzF+eWqPZz9y0yF/YTJFcBhU7fC7UyFE
	 FDoUCoAg5LczGRtQiDaIvJJUfYyDg9mrFLEVN6+v/47EGlNCnnTFuCmv4eSv//i5OP3gx
	 zXLtToLGYp14SPV025LTZSYrxfNCpr4sP2DUYC/5w/cZpSG+O9emEVCmxDXlnb65Pahk8
	 csVHygPSvHp6PeT2sdcw6oTiLhfQlosEJmci2L6lHRDlFRGuaYAATuJRqZvPbzilqzHO5
	 6N7gAnkovrGnPRxxgsJS40Bw3G/VtU2JLtGYQ4NZ87Frp8bXSIBwRmf+4XRByjxFq0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ddi1bviD;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC39606A692
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC39606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ddi1bviD
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so2565961a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:00:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713234; x=1797318034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KYqgK6SZTz+Pe6w4d2zfw/Ox1mrO2pRrt+uveydmrLs=;
        b=tHcVitVJB6bQqeDCMgEJoeGAVmNSJ3aVcoO7DEGt/dReXae3rP3090Z9yQ8C9L0QiQ
         QD4QO7Crp5YAPbB/Wf/1pKKNSAHCiRS1pL0sU2MVTkBKmOMfiXj3lLPxBRyCs3kuep4M
         jEoMRB8ZCrFcOTaqgUyiMhLvjeqlWgZcPYBGiKbpKZjLb23F+NSMqwZT3Zi2ZQ6uaSWe
         4luoBEpctU2k5E56ENv5/lfrf2rsQ7cJ1A1ji5JfzNjP3HPEdNl/RZ3I33kKqSica3U6
         HAhwrwLEwzK63GL5Zw8Ju9ZFxUxXbLZIYSMTQUSgTVWNDWizPEDM/eRhpJLby6ZoEtDC
         jV5Q==
X-Forwarded-Encrypted: i=1; AL+hErEMp7w3iR7sAGUBkv5ll2uIDzRCFAhZlCBISESln3E6bizU4IodT70/YleqivP91PE58S6kFTA7zxs4b5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAtf2SAVOrizOifsRcRWagUy8GxpzbbTcLZ1n3Y3tX0174tydN
	QuALkmCv4rMJuHDSOphF2sCsZcUbZuWXK1OFDg64LpperdejT1Z3w68g62hBgzNg9KRnaHgW209
	0Fq83AFPBcCA8mGJGr5o60cgg24qwwuAAqaroQq7B8ATR/ol5azzDd0fiY3rzxNv9MWQjuJFcND
	6/cZFzfuV39+GDT3ceuJD4XZmVF8vuBNh/4W3cGqHmXh0zEsWkCYj0kq+VtZek5auH9wLvYwBO5
	YrUAZLZZbPp/yHjhO+dcgD1z+D6
X-Gm-Gg: AZFdTZcKXi8yxog2DP+Bgi9JCK5r2uppJO693AAkvxA/wMVYxs00DdBnd4Vg+mrpxkO
	FpnIDbNhS4MWZqkfYZ+5p9z88bXdD4Mz2IqJ7A9HY5HH2bMJS/c0uf8yL8OVjzdcjBXXjmXX72j
	cMqULFyJWxHISmGaVpqVvQUUPvB8PIREfjJUu3x2LmxFk3gHulqVNch+FxOS/ltrPzJ0mgOjiZl
	kcWJx1hSoE1/u8Q4Bo6I95uUyYWVoSNbUpbpPecrDB5Jbh5sbrMRXbdFd1sMn5phaisJzFT+w3T
	L4HoAet10VKA3pBk8mwXvL1seNDRMZ7SSDGQVpe1MwKSEtW1wrD7U80p386jVIUatBazFqZAkeK
	rPedPZn8u3p54QCEdd7TWw2QDFpHksR4qgbmuj/LiC18DV52O+PGaNRy4m2bK5jz4hxe9J3DuUl
	6uKlwKaxzM1BWiz2v9JG92aF/yR7qeh3KFdYIDdfwO72ny1zM=
X-Received: by 2002:a17:90b:2b8b:b0:3b4:625:3d2f with SMTP id 98e67ed59e1d1-3b5e06a45f8mr11782480a91.55.1796713233722;
        Mon, 07 Dec 2026 23:00:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bbd3686sm1195660a91.0.2026.12.07.23.00.32
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:00:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so1110843185a.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796713232; x=1797318032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYqgK6SZTz+Pe6w4d2zfw/Ox1mrO2pRrt+uveydmrLs=;
        b=ddi1bviD15yYcYG/nMOklSHI5SZpH9em2B64lAL4eALQC4MoAxrAZtMHebu5F4dRwH
         q05iBMdC6zoWr8L+bed6RmBeZDJVaRwHMqis3Aty6Y00vJPtba+vA2+FfvIKEVjqYNzs
         HFPA/lq+hK3e00R10Z7LR9RHjsKhi/fJ31RuY=
X-Forwarded-Encrypted: i=1; AL+hErFyQYJN2Cik5sJeRhSQGlnqxjYsIRQVpvDQmLqMZyeiJO/o7GfPyRqdOuVvoANpqdEz8CudwszDlr4NKQA=@vger.kernel.org
X-Received: by 2002:a05:620a:2610:b0:949:402b:f1b3 with SMTP id af79cd13be357-94a82f18f2amr1827188985a.70.1796713231390;
        Mon, 07 Dec 2026 23:00:31 -0800 (PST)
X-Received: by 2002:a05:620a:2610:b0:949:402b:f1b3 with SMTP id af79cd13be357-94a82f18f2amr1827182385a.70.1796713230734;
        Mon, 07 Dec 2026 23:00:30 -0800 (PST)
Received: from vmware (c-73-71-201-56.hsd1.ca.comcast.net. [73.71.201.56])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm108428446d6.6.2026.12.07.23.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:00:29 -0800 (PST)
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
To: gregkh@linuxfoundation.org,
	arnd@arndb.de,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Cyprien Laplace <cyprien.laplace@broadcom.com>,
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>,
	Jerrin Shaji George <jerrin.shaji-george@broadcom.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	x86@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 1/2] arm64: Add VMware hypervisor detection and I/O port helpers
Date: Tue,  8 Dec 2026 07:00:12 +0000
Message-ID: <20261208070013.24933-2-jerrin.shaji-george@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
References: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

VMware's hypervisor lets arm64 guests use x86 I/O port interfaces by
executing HVC #0x86. The guest places the x86 registers AX through BP
in x0-x6 and describes the instruction to emulate in w7. This is not
an SMCCC call: SMCCC uses HVC #0, and the hypervisor handles the two
separately.

Add arch/arm64/include/asm/vmware.h with:

 - the definitions needed to build the w7 value,
 - vmware_x86_inl(), which asks the hypervisor to emulate a 32-bit IN
   with the port number in DX,
 - vmware_hypervisor_detected(), which checks the ACPI FADT Hypervisor
   Vendor Identity field (ACPI 6.0+). VMware's arm64 firmware sets it
   to "VMware", the same way arm64 Hyper-V identifies itself.

These will be used by the VMware balloon driver.

Based on the VMware Photon OS arm64 patches by Cyprien Laplace and
Keerthana K.

Link: https://github.com/vmware/photon/blob/5.0/SPECS/92/linux/aarch64/0004-arm64-kmsg-dumper-for-VMware-hypervisor.patch
Co-developed-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
---
 MAINTAINERS                     |  1 +
 arch/arm64/include/asm/vmware.h | 82 +++++++++++++++++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 arch/arm64/include/asm/vmware.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b8..055ac1a3229d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29966,6 +29966,7 @@ L:	virtualization@lists.linux.dev
 L:	x86@kernel.org
 S:	Supported
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86/vmware
+F:	arch/arm64/include/asm/vmware.h
 F:	arch/x86/include/asm/vmware.h
 F:	arch/x86/kernel/cpu/vmware.c
 
diff --git a/arch/arm64/include/asm/vmware.h b/arch/arm64/include/asm/vmware.h
new file mode 100644
index 000000000000..202f822c1b4a
--- /dev/null
+++ b/arch/arm64/include/asm/vmware.h
@@ -0,0 +1,82 @@
+/* SPDX-License-Identifier: GPL-2.0 OR MIT */
+/*
+ * Copyright (C) 2021, VMware, Inc.
+ */
+#ifndef _ASM_ARM64_VMWARE_H
+#define _ASM_ARM64_VMWARE_H
+
+#include <linux/acpi.h>
+#include <linux/bits.h>
+#include <linux/string.h>
+#include <linux/types.h>
+
+/*
+ * VMware virtualizes x86 I/O port instructions on arm64 using HVC #0x86.
+ * Registers x0 through x6 correspond to x86 AX, BX, CX, DX, SI, DI and BP.
+ * Register w7 describes the I/O instruction to emulate.
+ */
+#define X86_IO_MAGIC		0x86
+
+/* Transfer size in w7[1:0]: 0 = byte, 1 = word, 2 = doubleword. */
+#define X86_IO_W7_SIZE_SHIFT	0
+
+/* Read from the port (IN), rather than write to it (OUT). */
+#define X86_IO_W7_DIR		BIT(2)
+
+/* Use the port number in DX (w3), rather than an immediate port number. */
+#define X86_IO_W7_WITH		BIT(3)
+
+/* x86 general purpose registers passed to and returned by the hypervisor. */
+struct vmware_x86_regs {
+	u64 ax, bx, cx, dx, si, di, bp;
+};
+
+/*
+ * Ask the hypervisor to emulate "inl (%dx), %eax". The port number is in
+ * regs->dx. All registers are passed in and updated with the values
+ * returned by the hypervisor.
+ */
+static inline void vmware_x86_inl(struct vmware_x86_regs *regs)
+{
+	register u64 x0 asm("x0") = regs->ax;
+	register u64 x1 asm("x1") = regs->bx;
+	register u64 x2 asm("x2") = regs->cx;
+	register u64 x3 asm("x3") = regs->dx;
+	register u64 x4 asm("x4") = regs->si;
+	register u64 x5 asm("x5") = regs->di;
+	register u64 x6 asm("x6") = regs->bp;
+	register u32 w7 asm("w7") = X86_IO_W7_WITH | X86_IO_W7_DIR |
+				  (2 << X86_IO_W7_SIZE_SHIFT);
+
+	asm volatile ("hvc %[magic]"
+		: "+r" (x0), "+r" (x1), "+r" (x2), "+r" (x3),
+		  "+r" (x4), "+r" (x5), "+r" (x6)
+		: "r" (w7), [magic] "i" (X86_IO_MAGIC)
+		: "cc", "memory");
+
+	regs->ax = x0;
+	regs->bx = x1;
+	regs->cx = x2;
+	regs->dx = x3;
+	regs->si = x4;
+	regs->di = x5;
+	regs->bp = x6;
+}
+
+/*
+ * VMware's arm64 firmware identifies the hypervisor in the ACPI FADT
+ * Hypervisor Vendor Identity field (ACPI 6.0+) as "VMware".
+ */
+static inline bool vmware_hypervisor_detected(void)
+{
+#ifdef CONFIG_ACPI
+	if (acpi_disabled || acpi_gbl_FADT.header.revision < 6)
+		return false;
+
+	return !strncmp((char *)&acpi_gbl_FADT.hypervisor_id, "VMware", 8);
+#else
+	return false;
+#endif
+}
+
+#endif /* _ASM_ARM64_VMWARE_H */
-- 
2.52.0

