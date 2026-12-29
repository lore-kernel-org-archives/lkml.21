Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536786;
	b=bNRxyR+797XSfKgFs6IYd8vznS5mZVsrz6cMTb//UeprzQ3mWJR/PMK4A7jokVD2eU2l
	 s0XSXQ4XhelfuZCsX4vZQIy9sy/RTOssry+/Ksg3SGlVlXkpVFS/tk033gp7rt5lAEgRe
	 Mz6W2K/WClFjX5cM7Z9WInxF9kpcW6ijrBAXNsoDpNqvp9Wz3GxRGW6/xGfpbhDBYgmcH
	 et8R4ucmVUK+8uREf+M8LddwDFHqaAYSCvMkFA8Q75C681piC+mThiq35pR0/WlJbushD
	 cUgowEHROhqn5uixe4yAWZLAf1VoLctFUx4Me4S1QameKe1eO39MmLUk+fds/PA+NxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536786;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PKxqoeF4BKmWRsc84l2KPoDiiFcA/f9rV4yO/vne8ug=;
	b=vVWHNoaXwZYmwd2l4jBNrKrXFqxW7m8YyVp+ZM+R1OfJWw+hZsa1frU5X49TC0wErirl
	 tV3DHyjWpdybFUMwvYQ/k258aN62ZjXDY4a20eDCSCSPf1PjOMrgEtctmOTzSxAUKc3G9
	 Ql8XuR2igGT6G+fWnY1drGhtf21UDGfnkhWZDZzA8q6TeRovpzw6399l6wff2R7g9+7Mu
	 CFf96l3CS7UQXQD7KUvDVHoTjFwBLMWKdjbUedhtdh/VkC/TAvhnI2tjRlNyPUjr189gW
	 kWJQs/vakupfGNu/d2Y5/w7ia5gd77OxYDRTL21RoyUszDDazw99vVTmahvrlfoiHPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VfpAc4nn;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA2F606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA2F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VfpAc4nn
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798536778; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=PKxqoeF4BKmWRsc84l2KPoDiiFcA/f9rV4yO/vne8ug=;
	b=VfpAc4nndENr/UQ29z/dc6rW8cJGMT9GhFumU06RwpneQ2WMCWtML0Ayr3GzGUDcvXTvWuYz3yNz4o2vhiyke43mHv/dzdJtJLT3CcY411/EreJSuU/38jnOOwZRUvgKmGZLm7WLP/3T7zenmY9GeOyU5Uq93l9xWNy7T7mlj9I=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R511e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XJ28Fjv_1798536776;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XJ28Fjv_1798536776 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 17:32:57 +0800
From: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	anup@brainfault.org
Cc: david@kernel.org,
	muchun.song@linux.dev,
	jszhang@kernel.org,
	akpm@linux-foundation.org,
	rppt@kernel.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Subject: [RFC PATCH 3/3] riscv: mm: Mark the PMD table pointer for the kernel image global
Date: Tue, 29 Dec 2026 17:32:49 +0800
Message-Id: <20261229093249.78801-4-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
References: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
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

The final RV64 kernel image mapping uses global 2 MiB leaves.
Allow a page walker to reuse the pointer to their PMD table across
ASIDs. This can help a guest with 4 KiB G-stage mappings even when
its VS-stage text mapping uses large pages.

Limit G to the 1 GiB slot containing the image in the final page
table. All address spaces share this slot, including any module or
BPF JIT mappings that KASLR places there. Its pointer is a PGD on
Sv39 and a PUD on Sv48 and Sv57. Larger ancestors can also cover
the KASAN shadow. Leave them and the early page tables unchanged.

Signed-off-by: Fangyu Yu (XuanTie) <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/mm/init.c             | 9 ++++-----
 arch/riscv/mm/pgtable-internal.h | 9 +++++++++
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index 836c49d31252..cf449fa08cce 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -952,11 +952,10 @@ static void __init create_kernel_page_table(pgd_t *pgdir, bool early)
 
 	end_va = kernel_map.virt_addr + kernel_map.size;
 	for (va = kernel_map.virt_addr; va < end_va; va += PMD_SIZE)
-		create_pgd_mapping(pgdir, va,
-				   kernel_map.phys_addr + (va - kernel_map.virt_addr),
-				   PMD_SIZE,
-				   early ?
-					PAGE_KERNEL_EXEC : pgprot_from_va(va));
+		__create_pgd_mapping(pgdir, va,
+				     kernel_map.phys_addr + (va - kernel_map.virt_addr),
+				     PMD_SIZE, early ? PAGE_KERNEL_EXEC : pgprot_from_va(va),
+				     early ? KERNEL_MAP_DEFAULT : KERNEL_MAP_IMAGE);
 }
 
 /*
diff --git a/arch/riscv/mm/pgtable-internal.h b/arch/riscv/mm/pgtable-internal.h
index 3742dc048ad5..a493c58fe94c 100644
--- a/arch/riscv/mm/pgtable-internal.h
+++ b/arch/riscv/mm/pgtable-internal.h
@@ -9,6 +9,7 @@
 enum kernel_map_type {
 	KERNEL_MAP_DEFAULT,
 	KERNEL_MAP_LINEAR,
+	KERNEL_MAP_IMAGE,
 };
 
 static inline pgprot_t kernel_table_prot(enum kernel_map_type type,
@@ -24,6 +25,14 @@ static inline pgprot_t kernel_table_prot(enum kernel_map_type type,
 	    !(flags & _PAGE_LEAF) || (flags & _PAGE_USER))
 		return PAGE_TABLE;
 
+	/*
+	 * Only the 1 GiB slot containing the final kernel image is
+	 * eligible. Larger entries can also cover the KASAN shadow.
+	 */
+	if (type == KERNEL_MAP_IMAGE && size == PUD_SIZE &&
+	    start == (kernel_map.virt_addr & PUD_MASK))
+		return __pgprot(_PAGE_TABLE | _PAGE_GLOBAL);
+
 	/*
 	 * G applies to all descendants. Require the entire entry to lie
 	 * within the linear map and below the KASAN shadow, which can
-- 
2.50.1

