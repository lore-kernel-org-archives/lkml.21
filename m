Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089994;
	b=Kuq5W1TdyBPPIAS6ZC3RACRHANeWPn59U+CK2KnIriHYM2SEN4ijm0y2SeXe23fLDX3J
	 K//mlkh+XwSWfQ8sUlG1DZO8zRsOxb/nDjRzLphE1lqmOF39kzC/ajfx1ukrjcHrAZ8ij
	 s56fdUmBvgDeahlpSf+8DT5YHyShOE7ZoDtvb7TphroC3bzWd7D4MvFLMUvRP7ksAIK7m
	 LKaA8pE51wxXBlc83LI304yVviHmegTefwP5GxkSQf7fef56YuJOCZn6mkFqeaIW6gRQj
	 qh5qjr/A9p5YFuLBmW13ms68+rziR7S5qwHeBADl/p8iRE/ecHdis/UR2lfjiNBa6cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xJITRuqcR9zI2LF6FwyQoYOxV2rvq3E4ady+tbXhOhw=;
	b=FJ99vxffWmT+37DeiI33hXJ9GBjGhWTxXhHedVtQCS/8aRGef7HVYhLdeXHJ6EWbCcAr
	 1SWz+2fbOXxGYmBixjJkLVvaeht/wMjxE16varT9CtIiZwDsXpV6Q62UBeY058jw+8lH/
	 8SZQm22YU+fAW7bIX93DsoKvnExQEasLrV4smcpgrUDkhdeRy+Odto2uRGAFbUwOctDjj
	 BxiHRue69ppKy31rSS/ueOe0yNTTQs3N1yUVD67zIHhhBl9dCu95svzgDssIlSJb5rU6u
	 VG9o1anxXC9nl/1AEnhb1l7MhZiLaCGcrX39XaaRXGCPO/zShmb7V64ZFhneOi7uSVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDlfkE07;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14396606A330
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14396606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDlfkE07
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so118106205e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089992; x=1796694792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJITRuqcR9zI2LF6FwyQoYOxV2rvq3E4ady+tbXhOhw=;
        b=cDlfkE078AizL4jVRDTwqtEznhJVyLEVZZ8PV92UP7DTTmwwGiGt+FnPk3DyN6e1ql
         pUDeTWAtfXyFui4E352Fh9fs3tdMr7i/znsg753HOglHLwSROAesCeyjROAs2xKeN08Y
         Q90WeUf4oSbQgRWXGuRsnvXpw2mqFTk58iff6TkvwlGqkM+oMVFDNdFaCjDOmGA/Ck5x
         mSoUiAFsVr/4uOvhr2tXAy6MsbnF8puViwpTojOSjNbLtVqwRpNVMJPkGzwRRWpPG24N
         PG+vXbJvWF51GOE8HzxCRjGBT2wfFVEKctkSV+0jR2JMHQGUmo/m28CSFsV1n5z1WlLQ
         uDSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089992; x=1796694792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJITRuqcR9zI2LF6FwyQoYOxV2rvq3E4ady+tbXhOhw=;
        b=2NG19lTPGtGxzqt+7loK5VIr86cn0COxU4NUGzpVwvKeKOrTgONekDNGrUPetCo4Yn
         fzDV9RzyHIRwg86udr2K6/aDes5qTge1wkVNdV1/wWlXRl5Pqjp8TceIeBhsBndLnyjR
         kuj4dtsJ9/pCeZ06nKF4t18jLc/mWV1iMYISSFqa8BnPl2jez75telX/tehplhfa6spo
         +P0aax2xrWaQOm+Aali9h4fDuKJrS0I41v0aD4jePzwRGD9NJg8nF42csemkJF+bTjDf
         b1qNIhAucaWS5xc+hzh5NzrbpxQCZWL48mRsQ4dmLPTX+meyJzg09xEek2rc/aOO6inf
         /sqQ==
X-Forwarded-Encrypted: i=1; AL+hErH3K5ufXZYNabz6jNeJO4dtFZNG4FL7WD0ww2eYJeLGRx0QrTPHH3zdUbC1KKuG6NgI7BPN/GzP4UnpHF8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dvJ+D3S4OM3sMvWtOXPzlBaRUPj0PzD5O4s0jdbxIOX1aNBXq
	u8sFqllVI15erar1In4GpTOqM6OBoXdrPTeLkVJTz3/TJuVCdncwfAYblwsj7aNQtrBhG4Uk
X-Gm-Gg: AZFdTZdTB5XEAucygTgyrtWjBHfhRmsPGNfC3IjpdENvmEaokwke1a6Wpqof2yDKmcS
	3hsgNBDv5q1M50q2sXuaHeeCMPjbPDS5QMalGFT4+u+ZtTp6uvfM+6Qpgv8b2j7L10u8KFa95hj
	kWtgXn6Y1lXIrimkwLVablvDMOo7CjKp763E1YgAsTbz5qIbEZ7V99tOXkGh8WYKpzchM2915gx
	4QoQJuGAHzJ/HIJGmNP672OJTBuNddJTYmSZ90VAF+jI6cIhwMo5uB2PVr18nVIypuK98QmJRPB
	8zKYUDuYiJT+tNxKLQr8iiCfX7/yjG7eZhIBqkqDvlWugdZ9mJDCLMi4q79TFjZvHRfo50iSGx6
	0YRmp8SMCRN6/bqX5F0GlosJjKhzdgfaOtZkYJOV7L0chybu1gqpFrsmhcVgVfsJvihEerxBvUM
	KNeQrBtDGpzr7K4OIH/oDF9GTGbgh6DBcCKMMLhggsbcgjy+uxUCQt9q+gnBLPVslZ7nhV49lCB
	M0+hMdYnEiniu/fKQqVJ2y78q1XJWJl9GJFr/eSwNc5A0zrc5PrARzn+MTT9AFD8M3yraC4Xfqv
	KaD0iLJTPfNA56kaHUvEyesQBWss4KGErRAG0EvMjuLDMQ6vFb1zBP5Z2EY=
X-Received: by 2002:a05:600c:638f:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bb8881a2bbmr658069855e9.17.1796089992390;
        Mon, 30 Nov 2026 17:53:12 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:11 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 16/43] arm64: Introduce macros required for boot-time page size selection
Date: Tue,  1 Dec 2026 01:51:48 +0000
Message-ID: <20261201015240.1017259-17-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

Supporting a page size that is chosen at boot time needs the page and
page table geometry to be expressed in terms of values that can later
become variables, along with compile-time limits for code that needs a
constant.

Add asm/pgtable-geometry.h, which defines PAGE_SHIFT_MIN/MAX,
PAGE_SIZE_MIN/MAX and PAGE_MASK_MIN/MAX, together with ptg_*
definitions for the page, PMD, PUD, P4D and PGD shifts, the contiguous
PTE/PMD shifts and the number of page table levels. PAGE_SHIFT,
PMD_SHIFT, PUD_SHIFT, P4D_SHIFT, PGDIR_SHIFT, CONT_PTE_SHIFT and
CONT_PMD_SHIFT are now defined through them. Add MAX_PTRS_PER_PTE/PMD/
PUD/P4D for code that needs the largest possible table size as a
constant.

For now every ptg_* value is derived from the compile-time page size
configuration and both limits equal CONFIG_PAGE_SHIFT, so there is no
functional change. Later patches turn them into runtime values.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 9c901bc468652489bb381b43d47fa122b9faa392)
---
 arch/arm64/include/asm/page-def.h         |  9 +++++++-
 arch/arm64/include/asm/pgtable-geometry.h | 28 +++++++++++++++++++++++
 arch/arm64/include/asm/pgtable-hwdef.h    | 16 ++++++++-----
 3 files changed, 46 insertions(+), 7 deletions(-)
 create mode 100644 arch/arm64/include/asm/pgtable-geometry.h

diff --git a/arch/arm64/include/asm/page-def.h b/arch/arm64/include/asm/page-def.h
index e0ef167519e6..dd9e164e1978 100644
--- a/arch/arm64/include/asm/page-def.h
+++ b/arch/arm64/include/asm/page-def.h
@@ -9,9 +9,16 @@
 #define __ASM_PAGE_DEF_H
 
 #include <linux/const.h>
+#include <asm/pgtable-geometry.h>
 
 #include <vdso/page.h>
 
-#include <asm-generic/pgtable-geometry.h>
+/* PAGE_SHIFT determines the page size */
+#undef PAGE_SHIFT
+#undef PAGE_SIZE
+#undef PAGE_MASK
+#define PAGE_SHIFT		ptg_page_shift
+#define PAGE_SIZE		(_AC(1, UL) << PAGE_SHIFT)
+#define PAGE_MASK		(~(PAGE_SIZE-1))
 
 #endif /* __ASM_PAGE_DEF_H */
diff --git a/arch/arm64/include/asm/pgtable-geometry.h b/arch/arm64/include/asm/pgtable-geometry.h
new file mode 100644
index 000000000000..62fe125909c0
--- /dev/null
+++ b/arch/arm64/include/asm/pgtable-geometry.h
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef ASM_PGTABLE_GEOMETRY_H
+#define ASM_PGTABLE_GEOMETRY_H
+
+#define ARM64_PAGE_SHIFT_4K	12
+#define ARM64_PAGE_SHIFT_16K	14
+#define ARM64_PAGE_SHIFT_64K	16
+
+#define PAGE_SHIFT_MIN		CONFIG_PAGE_SHIFT
+#define PAGE_SIZE_MIN		(_AC(1, UL) << PAGE_SHIFT_MIN)
+#define PAGE_MASK_MIN		(~(PAGE_SIZE_MIN-1))
+
+#define PAGE_SHIFT_MAX		CONFIG_PAGE_SHIFT
+#define PAGE_SIZE_MAX		(_AC(1, UL) << PAGE_SHIFT_MAX)
+#define PAGE_MASK_MAX		(~(PAGE_SIZE_MAX-1))
+
+#include <asm-generic/pgtable-geometry.h>
+
+#define ptg_page_shift		CONFIG_PAGE_SHIFT
+#define ptg_pmd_shift		ARM64_HW_PGTABLE_LEVEL_SHIFT(2)
+#define ptg_pud_shift		ARM64_HW_PGTABLE_LEVEL_SHIFT(1)
+#define ptg_p4d_shift		ARM64_HW_PGTABLE_LEVEL_SHIFT(0)
+#define ptg_pgdir_shift		ARM64_HW_PGTABLE_LEVEL_SHIFT(4 - CONFIG_PGTABLE_LEVELS)
+#define ptg_cont_pte_shift	(CONFIG_ARM64_CONT_PTE_SHIFT + PAGE_SHIFT)
+#define ptg_cont_pmd_shift	(CONFIG_ARM64_CONT_PMD_SHIFT + PMD_SHIFT)
+#define ptg_pgtable_levels	CONFIG_PGTABLE_LEVELS
+
+#endif /* ASM_PGTABLE_GEOMETRY_H */
diff --git a/arch/arm64/include/asm/pgtable-hwdef.h b/arch/arm64/include/asm/pgtable-hwdef.h
index 72f31800c703..60e34018d5fa 100644
--- a/arch/arm64/include/asm/pgtable-hwdef.h
+++ b/arch/arm64/include/asm/pgtable-hwdef.h
@@ -47,39 +47,43 @@
 #define ARM64_HW_PGTABLE_LEVEL_SHIFT(n)	(PTDESC_TABLE_SHIFT * (4 - (n)) + PTDESC_ORDER)
 
 #define PTRS_PER_PTE		(1 << PTDESC_TABLE_SHIFT)
+#define MAX_PTRS_PER_PTE	(1 << (PAGE_SHIFT_MAX - PTDESC_ORDER))
 
 /*
  * PMD_SHIFT determines the size a level 2 page table entry can map.
  */
 #if CONFIG_PGTABLE_LEVELS > 2
-#define PMD_SHIFT		ARM64_HW_PGTABLE_LEVEL_SHIFT(2)
+#define PMD_SHIFT		ptg_pmd_shift
 #define PMD_SIZE		(_AC(1, UL) << PMD_SHIFT)
 #define PMD_MASK		(~(PMD_SIZE-1))
 #define PTRS_PER_PMD		(1 << PTDESC_TABLE_SHIFT)
+#define MAX_PTRS_PER_PMD	(1 << (PAGE_SHIFT_MAX - PTDESC_ORDER))
 #endif
 
 /*
  * PUD_SHIFT determines the size a level 1 page table entry can map.
  */
 #if CONFIG_PGTABLE_LEVELS > 3
-#define PUD_SHIFT		ARM64_HW_PGTABLE_LEVEL_SHIFT(1)
+#define PUD_SHIFT		ptg_pud_shift
 #define PUD_SIZE		(_AC(1, UL) << PUD_SHIFT)
 #define PUD_MASK		(~(PUD_SIZE-1))
 #define PTRS_PER_PUD		(1 << PTDESC_TABLE_SHIFT)
+#define MAX_PTRS_PER_PUD	(1 << (PAGE_SHIFT_MAX - PTDESC_ORDER))
 #endif
 
 #if CONFIG_PGTABLE_LEVELS > 4
-#define P4D_SHIFT		ARM64_HW_PGTABLE_LEVEL_SHIFT(0)
+#define P4D_SHIFT		ptg_p4d_shift
 #define P4D_SIZE		(_AC(1, UL) << P4D_SHIFT)
 #define P4D_MASK		(~(P4D_SIZE-1))
 #define PTRS_PER_P4D		(1 << PTDESC_TABLE_SHIFT)
+#define MAX_PTRS_PER_P4D	(1 << (PAGE_SHIFT_MAX - PTDESC_ORDER))
 #endif
 
 /*
  * PGDIR_SHIFT determines the size a top-level page table entry can map
  * (depending on the configuration, this level can be -1, 0, 1 or 2).
  */
-#define PGDIR_SHIFT		ARM64_HW_PGTABLE_LEVEL_SHIFT(4 - CONFIG_PGTABLE_LEVELS)
+#define PGDIR_SHIFT		ptg_pgdir_shift
 #define PGDIR_SIZE		(_AC(1, UL) << PGDIR_SHIFT)
 #define PGDIR_MASK		(~(PGDIR_SIZE-1))
 #define PTRS_PER_PGD		(1 << (VA_BITS - PGDIR_SHIFT))
@@ -87,12 +91,12 @@
 /*
  * Contiguous page definitions.
  */
-#define CONT_PTE_SHIFT		(CONFIG_ARM64_CONT_PTE_SHIFT + PAGE_SHIFT)
+#define CONT_PTE_SHIFT		ptg_cont_pte_shift
 #define CONT_PTES		(1 << (CONT_PTE_SHIFT - PAGE_SHIFT))
 #define CONT_PTE_SIZE		(CONT_PTES * PAGE_SIZE)
 #define CONT_PTE_MASK		(~(CONT_PTE_SIZE - 1))
 
-#define CONT_PMD_SHIFT		(CONFIG_ARM64_CONT_PMD_SHIFT + PMD_SHIFT)
+#define CONT_PMD_SHIFT		ptg_cont_pmd_shift
 #define CONT_PMDS		(1 << (CONT_PMD_SHIFT - PMD_SHIFT))
 #define CONT_PMD_SIZE		(CONT_PMDS * PMD_SIZE)
 #define CONT_PMD_MASK		(~(CONT_PMD_SIZE - 1))
