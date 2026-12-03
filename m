Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317140;
	b=LYa3mXdPzxyL/rOpFmYmA64NfmfbwCfGOXWCm5zl/BRSh3chAQ8IIZ8t0Iit4yxZBWlJ
	 2aHTPhCUBlSgr47+4dMPsYfIymemMPc6y0xscMwmZQ2/h0cr3dkEfDB6R8emrJITS/xqi
	 EKdFEKGo24XmaF1Eg5zLeKGUz5FG6nNdUIBUNWSZzPKnyR5PtiVBcDGeev0rUTPBCaLGn
	 AwPIF2i5K8jUsJeyV3VST7UY1sczE95EQF2essD60oOKYzNQZFrpBD79tDN3yfOCWQlR3
	 ZgLP9LtNVMv5zce/ZpQUXqQc4kpb4qXkyUzvmNQIzfSbX10GVUlq4skgkTdl/0SQbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JyDtCcToVqDYEpXzZaCd8g2rHKe9WyEKqtBz+USfQpg=;
	b=Fu+CO3dce71k9v0zKs4iOCEsrf9lbcQ/h4YrhxAml9eB/lw79DIbHg7T2pGjgJCMIWdu
	 A4iT8LVcWLe2h1negpWwB2RBAOO0feeN7zSXgE50RUdkOFZ/yFbQuQiimS8KEOd9CIMvD
	 MNkgjM6fr5ZbsxXbdbL9jdWIRq/spvU7StLeTnOMB8q15x085hW7UFPUMDi4kSHps7IqF
	 7AavkURPDgDYpQhG3NQikCuorUqpHBb6vqPgLtglVKm+x1kZhfvvX/1HIEbI5WmIScZYa
	 8zBQG7Dxl7eFVi9eOqH/aPqUnA2Y7fvY5uYAzjZnsqAnJdjI1FC1doJlGhtrplwsjCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t991um1X;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6EB606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE6EB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t991um1X
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so74904695e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317138; x=1796921938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JyDtCcToVqDYEpXzZaCd8g2rHKe9WyEKqtBz+USfQpg=;
        b=t991um1XpL4pFN0GLs0gRKoilfRb/1Z2rS+GK7IX0TNgh4/fIBc6mSBV5GRIveDIlo
         WpzBJN5HKl/yQ0x8crwk72oJyERBtZgrA69oxvD0TCq2DkKSK3Weprxh6FDWereeOKPZ
         SetIOtMVmBQOdJ8Mx0KWP33D8wMimfsRS98XZv2A2WvgyPgt1elKSMxvZ/F03ujGtmu7
         3q14YujjUkR0fZH/F2i87NijZkPcHkssDf6DGp8yWdt9lKRzwU0v6wdSA+iToFjS6cTn
         2oDpBeeVPdm/ZY75gD8fA9qO8Gsdm9zFeqJ4Zk2dMSStXD1+mZc8lgkk4VoQkKjzGceR
         ZviQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317138; x=1796921938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JyDtCcToVqDYEpXzZaCd8g2rHKe9WyEKqtBz+USfQpg=;
        b=WxbYfAiamVcre0v91JKDHr2m0CvgL7hVtzdnmiberO3dEyk75DHz0R0CSYgHNUrU6E
         32uFwaxIPGZkV70X3NkGnYguduDe0hmHPZXrZDoyl4T39i71bA+X31fopQdfUzc5LjnJ
         l5T66VFONU86nd3jQwZMCukS1UTSxK/6JecQts22FMstqWF7r0vdv1Z/n/7RfSXgvMQ1
         eGcuFzMmkErh5j+EwF7EObSXedgEheSW9nKOU/5aruWK0vpxnQXS0SLDymGT1lp74Y7c
         6zlLBQu4ujtI1VKXGdZKbXMFftN1DnGAAdlen7wj+mifNZzFXSIEwpY+Atm6b7UvfoY7
         siWQ==
X-Forwarded-Encrypted: i=1; AL+hErGGN4iw15cRQD+4ZFnJNlPHpNgPemQnOi9U9cuBKLrNSN5BDg0nc0ypTJpDkDiUVlljVR4X//uMMesZtL0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9ErQpDFIqR8pyUCRYMrvA198G1N0wFSbfWLaWOVzup6fkUCZQ
	QN6rWQhcIvVrkvDaWYEmnbqj4xnKFqK1u+wGpTSbpmDBzEWQKPRpjqE4
X-Gm-Gg: AZFdTZfpB9x5AFmRIT+jsYZ3aF4BLmV8eZd+Yq/jN2oM8D50csMwHsfk71dQCH857MD
	1Ijhn3yOl7ILF3OKQoC34HculIw/4vEopEMPbTtuTwe5AyfcmEBz3QiygwrWT3pqh/9AESITl8p
	eQx/n9wb/0HzKlJbdNSs0Su1znqtVaVbGosENfGn2TFjySgX6L9N9HfnpI7Cc8FbTpQsjlfMjNe
	APUiTL8pBOsk+c4IQHmn7ezEIGh5bBsl71fTj0UVOL9ZdwEpHFgVmTMxP/zRPQAFsWy8Gqwra4b
	WkpEBrlunjwZ5MUhnMUxEvBEfqV36FvtSbvauoAIm2QD/U0DjDGKkZA8l3MaCAMQ9A5fH35kQZO
	8njMr9PeLhm2j8ZBMeHUO1CSY/5qSgFOVGWNAsM5fXElH8nMqDgdnHcq1j9v274qyYxNwTIZgtI
	6f2ZEsZ48DiCWxaIhLRv7LZyZTT4INGDQoypZ2llEfAz4lGHiMqqmTMR6MEKbfQpceIslwnN7tt
	mZurFseKfKcCi+AW/ZWSQYa8QdfFAbWM9mH4aBXXK6vVKdHjvc63Fn2KlrcorM54TN9nqcl/B1S
	vyVxaZDU43upD1Q0dem0HGkgP4y6v955Y3tDkxTnKs/ufPSuzwK0ZaG+Z+hHCH64Abwqdwhdfcm
	sS5Vbiq7FDYkNnSZADg==
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr864646995e9.33.1796317138071;
        Thu, 03 Dec 2026 08:58:58 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005fa80sm86180685e9.8.2026.12.03.08.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:58:57 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: richard.henderson@linaro.org,
	linmag7@gmail.com
Cc: qi.zheng@linux.dev,
	akpm@linux-foundation.org,
	viro@zeniv.linux.org.uk,
	geert@linux-m68k.org,
	catalin.marinas@arm.com,
	rppt@kernel.org,
	joao@joaoff.com,
	linux-alpha@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH v2] alpha: cleanup dead ALPHA_LARGE_VMALLOC
Date: Thu,  3 Dec 2026 16:58:51 +0000
Message-ID: <20261203165851.2505535-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Currently, the ALPHA_LARGE_VMALLOC config option can never be enabled,
meaning that all references to it are dead code.

As Al explained [1], the code for a larger vmalloc area set up only the
first PGD slot at boot. It added PGD entries on demand and relied on the
page fault handler to copy a missing entry into the faulting address
space. That synchronization was racy.

The 8 GiB vmalloc area fits in one PGD slot. callback_init() sets up that
entry at boot, and pgd_alloc() copies it into each new address space.
Later vmalloc updates use the lower-level page tables that all address
spaces share.

Let's remove this dead option and its associated code.

This dead code was found by kconfirm, a static analysis tool for Kconfig.

Link: https://lore.kernel.org/all/20251130030146.GN3538@ZenIV/ [1]
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
Changes since v1:
- add Al's rationale and link to RFC (Magnus)
- clarify comment in callback_init() (Magnus)

Link to v1:
https://lore.kernel.org/all/20260816143835.1068971-1-julianbraha@gmail.com/
---
 arch/alpha/Kconfig               | 15 ---------------
 arch/alpha/include/asm/pgtable.h |  4 ----
 arch/alpha/mm/fault.c            | 24 ------------------------
 arch/alpha/mm/init.c             | 10 ++--------
 4 files changed, 2 insertions(+), 51 deletions(-)

diff --git a/arch/alpha/Kconfig b/arch/alpha/Kconfig
index 79700e350603..e78174c8d990 100644
--- a/arch/alpha/Kconfig
+++ b/arch/alpha/Kconfig
@@ -520,21 +520,6 @@ config ALPHA_WTINT
 
 	  If unsure, say N.
 
-# LARGE_VMALLOC is racy, if you *really* need it then fix it first
-config ALPHA_LARGE_VMALLOC
-	bool
-	help
-	  Process creation and other aspects of virtual memory management can
-	  be streamlined if we restrict the kernel to one PGD for all vmalloc
-	  allocations.  This equates to about 8GB.
-
-	  Under normal circumstances, this is so far and above what is needed
-	  as to be laughable.  However, there are certain applications (such
-	  as benchmark-grade in-kernel web serving) that can make use of as
-	  much vmalloc space as is available.
-
-	  Say N unless you know you need gobs and gobs of vmalloc space.
-
 config VERBOSE_MCHECK
 	bool "Verbose Machine Checks"
 
diff --git a/arch/alpha/include/asm/pgtable.h b/arch/alpha/include/asm/pgtable.h
index e96fcafc3f00..afedfda13543 100644
--- a/arch/alpha/include/asm/pgtable.h
+++ b/arch/alpha/include/asm/pgtable.h
@@ -50,11 +50,7 @@ struct vm_area_struct;
 /* Number of pointers that fit on a page:  this will go away. */
 #define PTRS_PER_PAGE	(1UL << (PAGE_SHIFT-3))
 
-#ifdef CONFIG_ALPHA_LARGE_VMALLOC
-#define VMALLOC_START		0xfffffe0000000000
-#else
 #define VMALLOC_START		(-2*PGDIR_SIZE)
-#endif
 #define VMALLOC_END		(-PGDIR_SIZE)
 
 /*
diff --git a/arch/alpha/mm/fault.c b/arch/alpha/mm/fault.c
index a46553b5e7d9..1d49776333d6 100644
--- a/arch/alpha/mm/fault.c
+++ b/arch/alpha/mm/fault.c
@@ -153,10 +153,6 @@ handle_page_fault(unsigned long address, unsigned long mmcsr,
 	if (!mm || faulthandler_disabled())
 		goto no_context;
 
-#ifdef CONFIG_ALPHA_LARGE_VMALLOC
-	if (address >= TASK_SIZE)
-		goto vmalloc_fault;
-#endif
 	if (user_mode(regs))
 		flags |= FAULT_FLAG_USER;
 	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
@@ -289,26 +285,6 @@ handle_page_fault(unsigned long address, unsigned long mmcsr,
 					       : "access violation");
 	force_sig_fault(SIGSEGV, si_code, (void __user *) address);
 	return;
-
-#ifdef CONFIG_ALPHA_LARGE_VMALLOC
- vmalloc_fault:
-	if (user_mode(regs))
-		goto do_sigsegv;
-	else {
-		/* Synchronize this task's top level page-table
-		   with the "reference" page table from init.  */
-		long index = pgd_index(address);
-		pgd_t *pgd, *pgd_k;
-
-		pgd = current->active_mm->pgd + index;
-		pgd_k = swapper_pg_dir + index;
-		if (!pgd_present(*pgd) && pgd_present(*pgd_k)) {
-			pgd_val(*pgd) = pgd_val(*pgd_k);
-			return;
-		}
-		goto no_context;
-	}
-#endif
 }
 
 asmlinkage noinstr void
diff --git a/arch/alpha/mm/init.c b/arch/alpha/mm/init.c
index 6c28947d6e2d..d6b9b8418543 100644
--- a/arch/alpha/mm/init.c
+++ b/arch/alpha/mm/init.c
@@ -45,12 +45,7 @@ pgd_alloc(struct mm_struct *mm)
 	ret = __pgd_alloc(mm, 0);
 	init = pgd_offset(&init_mm, 0UL);
 	if (ret) {
-#ifdef CONFIG_ALPHA_LARGE_VMALLOC
-		memcpy (ret + USER_PTRS_PER_PGD, init + USER_PTRS_PER_PGD,
-			(PTRS_PER_PGD - USER_PTRS_PER_PGD - 1)*sizeof(pgd_t));
-#else
 		pgd_val(ret[PTRS_PER_PGD-2]) = pgd_val(init[PTRS_PER_PGD-2]);
-#endif
 
 		/* The last PGD entry is the VPTB self-map.  */
 		pgd_val(ret[PTRS_PER_PGD-1])
@@ -147,9 +142,8 @@ callback_init(void * kernel_end)
 	   On systems with larger consoles, additional pages will be
 	   allocated as needed during the mapping process.
 
-	   In the case of not SRM, but not CONFIG_ALPHA_LARGE_VMALLOC,
-	   we need to allocate the PGD we use for vmalloc before we start
-	   forking other tasks.  */
+	   With or without SRM, the vmalloc PGD entry must be set up early
+	   so pgd_alloc() can copy it into each new address space.  */
 
 	two_pages = (void *)
 	  (((unsigned long)kernel_end + ~PAGE_MASK) & PAGE_MASK);
-- 
2.56.0

