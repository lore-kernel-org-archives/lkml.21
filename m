Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309524;
	b=1qLDweXHR/SBud0G2vpygUZ2/x4d9SVbdiTSps4hmf3MLMqW6mxQ8tt35sqg9XBUXb6N
	 sx89HiXN7aWf/NlPcbe3C5hmen0enw8JolJ6C8AwITqWqun+GR52aufk3kg0ZGJzgfYgH
	 DVAtwnmdBE0M5n8/d+lNVVnT4xUtcnMLTsbqi7d2/pjvTXW6ibmX6gAxIofydGSMVTcqD
	 wqoBONIFNHODk9sqYPCL82h6aU1taz/9NYyOfoa+pJN7s4P5cnrUYWfZOBxa2VEapvSug
	 566qY2QPoHcjYfeFBzFMwJFvsW2Ikx7xWbYUI/8gqXOkXZEskUvl1HZ/ehhwxTVhOqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nfZrPORdu/Cvi2NAboMfaHG6oR35+h/OXD2MBUSV548=;
	b=xHsyXQ21AhA2aDioo9J6kFGhdOjFoX/e2mhfmABz7DrUlqfJozgOJGLn9SGiE4zFVrMB
	 4ekaZo67kuNRu1Khe1DNDOWr4q14B2ujeHNdTas2syNbuNLgs7CJ6x8ntJneTkQlHUc3T
	 Sni0hgtaAITzJj+wd3YhTyNmkNXeikfS1BBzwsfNSFsiJTSRzQ9Qd+IG/O0kdbRJC6QU9
	 9/lh3W0w2jkZ5TVxV8fagjaMKYehWeofMek6ZBQpSRHk9tqamcJqc6LPlOVGTXrUVsiln
	 PF64faSzhh6sJqU6+8ij8qztjLkH0Qc1RUjBoklosxjTRKL+rjoxeTDaoL78fVpLR1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTwp8Ji4;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C92606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C92606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTwp8Ji4
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so27722435e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 10:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309522; x=1798914322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nfZrPORdu/Cvi2NAboMfaHG6oR35+h/OXD2MBUSV548=;
        b=fTwp8Ji42gUmsD0lpb3DYXFOTD2BDncT+FX8JYdPWjUkt5Yo+2NkWS1NAiHJYIgFhS
         +6L1qT4FHMkG8RB6M2hj4/t4DRpknzNcA+kB0+szv00/ihfEVKRLLs0YMjGkksPZLCYt
         TgzIaGynWatMXcWuHUF4jJqDG5BDUGSjkbf+REmEYDijrKh3tNeCOJRy77UD8LTweq1t
         kd3AJabj6zZ3hR57b0bETbdGM2i5Up4Eq+T7G9Nx6IfT7nymLWjsks4KY3ns38bZBmyP
         MZ4Hj75W3016EwNn62ULQJe2rZUMys3zDilTaeCsNkXCZn1gseaBZaS6A7kaiDMnTG2s
         O/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309522; x=1798914322;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfZrPORdu/Cvi2NAboMfaHG6oR35+h/OXD2MBUSV548=;
        b=YacwP7ttNK4O7gEV7H/ZjvwpY4tAY/8lPl85Dbl0Dx2BZsQidLiZM41aOTJLx/LU6w
         kzdabmnFo3HZKvtzUcF6B1kY+5dolxYgzP7h/KRWhc10RVuvhSGRu4B2svh3YK3MR3Zm
         1K+OnpozQ8WJ8rdF+uy6M21zepLx/IgFE4DESMzecuUAwQODM3I5GbYvXb2tahchpZGM
         JvOuMPkS2GYAZDBRAPJ3uS76g9uBaya5GAGYtoeNleqfkJy3nE+5gEQAfSJ1s6sA6qFg
         WjK9ez6UDCVXzje7EtHEBsg/5U/eV5rqRQ+NpFWhFOWQsfvLtjur8kQfHk3CGpPVREQM
         onwA==
X-Forwarded-Encrypted: i=1; AL+hErFKDsKDt4VpuyGPEZra5P8rGcPL1qrT7zKnBZKEjwjDPC9OhrGf5y11a1nY2AhetvNhiAePVVeOglfokL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo0Laig9/zWmgJwWfnxZ9n/iN4y6ipTHIxNuZwzdCEOXtcPYYO
	TKoLBxmcXHesnzPdBtcq5EwOUX2TIB4Tmwz6GAY5F7RdKR4VIlI36v70
X-Gm-Gg: AZFdTZcuUpIbodH7JnZDvmaBbZ7fMRi/Q3Ys3lEHGG0tZGP5rKSiWQxbJMTLXu0tc5B
	DhtnLKCaQewFkU+b/qz0i2cTC6O5KR3HupoeZ1ougLxr1IvAjQc6pj/TB7Jsb2VoY+wL1iYJDhV
	GlBSXUQUrYi0OHhN6bZhVL/oBo1GVl4mB9RUqDkbmrA23vcUskr8qmlNKNsKar7Sz7otFU1jUTM
	fihew56xMWH0ou1PyNVcdigtZVNQ0xTG+WyPJqplj3jDupITN90S6H5d0K+2GQAZlP4Zc5frxlO
	OP2Smy9wHuWxhtsKE8tegv+s+rOURgsgPKYHzibwBYdm2Aex2njxN/KRj+z+s3sbG4S+neUp82m
	SvkbVi+ZbVozY7XuVpIAvLeM0rRKMqKa3yEnIM3KktxST3TE9yAD7V9WKnIz3IfAQ1oSwl+sKgS
	Y6mLAvgU/EfYzonFF6qWlu4KGZw5NTjylY8Z4hJ7yM7g/0YsuH9UGFAw0x7TRh1WR5PV2HqWXFv
	a7JD1Auc+k27YZPbxvCVjMCV2AuNkk86OZanUe/b3pQxJ7MC4TLQ2egycDk28VnKEWeLBdNTVHF
	78wpAXVmTuH0EK/mzicbJCDNpOadna64URslcO26VoojztHkVA==
X-Received: by 2002:a05:600c:8b17:b0:4bd:a1a5:d500 with SMTP id 5b1f17b1804b1-4bdcf8b02camr250861445e9.21.1798309522247;
        Sat, 26 Dec 2026 10:25:22 -0800 (PST)
Received: from TPE16G3.. ([37.142.158.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm570192595e9.4.2026.12.26.10.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:25:21 -0800 (PST)
From: Vladislav Perepelichnyi <9884070144v@gmail.com>
To: Stafford Horne <shorne@gmail.com>
Cc: Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-openrisc@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladislav Perepelichnyi <9884070144v@gmail.com>
Subject: [PATCH] openrisc: Enable HAVE_IOREMAP_PROT
Date: Sat, 26 Dec 2026 20:25:15 +0200
Message-ID: <20261226182515.239162-1-9884070144v@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When a process maps device MMIO into its address space, for example
through /dev/mem, that mapping cannot be accessed with ptrace() or
/proc/<pid>/mem on OpenRISC. The access fails with EIO, because
generic_access_phys() is only available with HAVE_IOREMAP_PROT.

Add pte_pgprot() and ioremap_prot(), and select HAVE_IOREMAP_PROT.

ioremap_prot() gets the protection bits of the user mapping. Reject
mappings that the kernel cannot read, such as PROT_NONE, and clear the
user access bits, so that user space cannot access the kernel mapping.

This depends on pgprot_noncached() for OpenRISC: without it, the user
MMIO mapping is cached, and the kernel MMIO mapping would be cached as
well.

Tested on the QEMU virt machine: reads and writes through
/proc/self/mem and reads through ptrace() of memory mapped from
/dev/mem failed before and work now.

Signed-off-by: Vladislav Perepelichnyi <9884070144v@gmail.com>
---
Depends on: https://lore.kernel.org/openrisc/20261225193711.278470-1-9884070144v@gmail.com/

 .../features/vm/ioremap_prot/arch-support.txt     |  2 +-
 arch/openrisc/Kconfig                             |  1 +
 arch/openrisc/include/asm/io.h                    |  1 +
 arch/openrisc/include/asm/pgtable.h               |  9 +++++++++
 arch/openrisc/mm/ioremap.c                        | 15 +++++++++++++++
 5 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/Documentation/features/vm/ioremap_prot/arch-support.txt b/Documentation/features/vm/ioremap_prot/arch-support.txt
index c0a2d8f56046..a857fcfbb794 100644
--- a/Documentation/features/vm/ioremap_prot/arch-support.txt
+++ b/Documentation/features/vm/ioremap_prot/arch-support.txt
@@ -17,7 +17,7 @@
     |  microblaze: | TODO |
     |        mips: |  ok  |
     |       nios2: | TODO |
-    |    openrisc: | TODO |
+    |    openrisc: |  ok  |
     |      parisc: | TODO |
     |     powerpc: |  ok  |
     |       riscv: |  ok  |
diff --git a/arch/openrisc/Kconfig b/arch/openrisc/Kconfig
index 3a2fce6ffee3..30db9d11308a 100644
--- a/arch/openrisc/Kconfig
+++ b/arch/openrisc/Kconfig
@@ -37,6 +37,7 @@ config OPENRISC
 	select GENERIC_CPU_DEVICES
 	select HAVE_ARCH_JUMP_LABEL
 	select HAVE_ARCH_JUMP_LABEL_RELATIVE
+	select HAVE_IOREMAP_PROT
 	select HAVE_PCI
 	select HAVE_UID16
 	select HAVE_PAGE_SIZE_8KB
diff --git a/arch/openrisc/include/asm/io.h b/arch/openrisc/include/asm/io.h
index 5a6f0f16a5ce..ad26f83ed3fd 100644
--- a/arch/openrisc/include/asm/io.h
+++ b/arch/openrisc/include/asm/io.h
@@ -29,6 +29,7 @@
 #define PIO_OFFSET		0
 #define PIO_MASK		0
 
+#define ioremap_prot ioremap_prot
 /*
  * I/O memory mapping functions.
  */
diff --git a/arch/openrisc/include/asm/pgtable.h b/arch/openrisc/include/asm/pgtable.h
index e862310c3e57..e6b65aec94e9 100644
--- a/arch/openrisc/include/asm/pgtable.h
+++ b/arch/openrisc/include/asm/pgtable.h
@@ -346,6 +346,15 @@ static inline pgprot_t pgprot_noncached(pgprot_t _prot)
 
 #define pgprot_noncached pgprot_noncached
 
+static inline pgprot_t pte_pgprot(pte_t pte)
+{
+	unsigned long pfn = pte_pfn(pte);
+
+	return __pgprot(pte_val(pfn_pte(pfn, __pgprot(0))) ^ pte_val(pte));
+}
+
+#define pte_pgprot pte_pgprot
+
 extern pgd_t swapper_pg_dir[PTRS_PER_PGD]; /* defined in head.S */
 
 struct vm_area_struct;
diff --git a/arch/openrisc/mm/ioremap.c b/arch/openrisc/mm/ioremap.c
index 3b352f97fecb..12c97297bf75 100644
--- a/arch/openrisc/mm/ioremap.c
+++ b/arch/openrisc/mm/ioremap.c
@@ -43,3 +43,18 @@ pte_t __ref *pte_alloc_one_kernel(struct mm_struct *mm)
 
 	return pte;
 }
+
+void __iomem *ioremap_prot(phys_addr_t addr, size_t size, pgprot_t prot)
+{
+	unsigned long val = pgprot_val(prot);
+
+	/* Reject non-accessible mappings, such as PROT_NONE */
+	if (!(val & _PAGE_SRE))
+		return NULL;
+
+	/* Never expose kernel ioremap mappings to userspace */
+	val &= ~(_PAGE_URE | _PAGE_UWE);
+
+	return generic_ioremap_prot(addr, size, __pgprot(val));
+}
+EXPORT_SYMBOL(ioremap_prot);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
prerequisite-patch-id: 3fe35f8d8bd0849bb2a3a0d1b2a1db0f12e9fd94
-- 
2.43.0

