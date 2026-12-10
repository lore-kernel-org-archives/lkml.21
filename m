Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882062;
	b=SsRZdNeUTI2D/+xNFnLlCwRAxQfmJoB/uX1MIFdBOMSpw1GWJLULcGnzOqMBSl5zHZU3
	 COgyE10+cF0IU220c1rGNCoygK/JbeNNYjTIbYDDpM9y/fPIE0W2atLs1X7qlMXq65xRX
	 4SQVixQDRBkFt+VU5XqTtPNw8AXJeFu/tZo1xGDDp/We6edQc9c/ZpBcMpp1jQ+GANaC2
	 z1NvfwF0g4KCTDOBsnBc0DQBSKcAAw56TjXuJZYFpsc2fRUo8knvCeUfV0drOtx3/dkY0
	 qXzhJX/Srq1SFkVWfWAtw3yZ9en/AvQZ/PHYDTPJv+/l/wyGIDiE7df0xl6/yIb2ZvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k7YgV4Fd3Jw1uh4B2uBBTQulVryupWXIEkfnLkVbyVQ=;
	b=xBwHVT86dL2wBSBDj154e5KzLAiChw8FXMBASK6MBa+6+kp/nOkam/QdQrVDjj/LjCUY
	 L+SSxt7cZpyy8Z+9iwCM449IqVE1jg71rZS7+1v9aDcUUIKAfj2CpkIiFpsXgauTN0g/D
	 ubSqTu93j4zU34AWQ1sgSSVgw8+B8Is/+l4phuGxMlX0cgKsZQFCjP4s9bAhVUWpvSD0D
	 LKs4qpn30YwvbH1omgUuWe0lcRDH0wSFdIWymK8x+lgEFVv6OR+SOjNKnDTuX5Mx6CwFU
	 2eGgKhPD677EQitptse+icbbx5p6Qcxgeb4dzZBRM+J29BroLB6Jznf0tCLjyE881yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bl01S08D;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B11E606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B11E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bl01S08D
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so681280eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796882061; x=1797486861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7YgV4Fd3Jw1uh4B2uBBTQulVryupWXIEkfnLkVbyVQ=;
        b=bl01S08DCUV3Wb4k637+b9ihE6NmqKU1cG30K6Tk0OBSji9AvI3Ol3oW7TFeXI8OFg
         2BTeYzw2TATRRRwXkzBd+eehjVJQyIXAEfqkriIEL1p+XaXiXEC7SecnFUBiyFGLG062
         fzAHoQdhrakIuVJ/N4jSF4Hv1qmllNRz2Q+sQnq9wLFZ76Hx2QIh6eCOGRKB6PJVeHTG
         NgrjFaHgZUk/Qwcv0Ys6Rrcm8nQrOya8ilT8ALkdwEuDx+yzT4PUzTl0lc3U2/uAdPdm
         NQQEUm0xkBj4sEAu2CPBBqsSB1DaHS2t+U2MUSrTj6NQSwU8mLwcL3cKZYnbzKNaGtct
         XZ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882061; x=1797486861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k7YgV4Fd3Jw1uh4B2uBBTQulVryupWXIEkfnLkVbyVQ=;
        b=rI+CliHQkP7zKk3rwBxGxG0gHokOakPr8B0bX9yUqZgEz9fgtzs87GO/rm10U2Mi8m
         kPFElIpXNtOAcmb3TLO8tCsGIWYGlx2/1bhCmz0YwFD8P6RUIFJWMjIvaxL0NvPwcr4G
         IZxL9tsWLCQH3rCxb77is8r6cL33rSeS6MQfqZU29Zq9s4AgA9JGFJtIrhn9LgQ21nFF
         UEuACUF36KCuZdEjtaISpisGp+DfjZmKgXtA74gM/r4hxGoTL/aYkRk1pSst0Nvja2cY
         Pw5es5UBuT3Ph7tOPvVQ0IrEYyyC84R+XV83yR4/8FWqXEf/MiFw/Ezp49SOcPxARho6
         5RLw==
X-Forwarded-Encrypted: i=1; AL+hErG2evZFIu9Ur0QUnnJy174mbiAOL+XWckmDb3NewWmkfZp0U+Ppb0DE7xb5ui9eQqDcXOgXe+uijV79vC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUsrPF9PxOkBRUgbIONY+q5SPozpN4vNTSkTXg4LZXG+kJWfc8
	SI0NTV6bJnwKHxBeMQuksUrskcbi3RUpypFMy1xa2pyOd7b+6SJXHmSGziqKw3bdP7M=
X-Gm-Gg: AZFdTZcb5yyLC1HBMwv61WM5yQ7iYZPcPHyNzXoEt73WGDugOGAdOhGpS94EPdRY094
	0qQYSm8/UN4my/74WtY4m6dAb/wgpuFxT9SvFuDaXRCYUDmhI24L4MlQO9AaC9ydNx/WnnJ5gM/
	39mIRMfQQ5tiDxhDGB7eD4X+9pmfRJ1MynaSFsh3Bb0DGMuDItnzdnPnj8sMRrLPWsOUYlIjak3
	OW7NeX0bjd18LW3SNyQk97F+Ka0jpWcPqxbHPqGwyXjzshiuii9NDi4xCJM1VvNNprNAzfhNwYL
	SnNEWlRUwmwMmhEEZeCOTzkGa5EE18y2UkaQmZhDIvuPhhu9uvYmIEOgJdjm3mgS3EjCGa7A0AA
	o/Y5lh3FK/AvXYpkk3QiXcDJb4GlZsgXsUFvQVAjJ2vEsSw5waVYGW5+Jwckc98MDDS4BWOdm4r
	/Y/4xV9BdA7rz51fHgDo7eyH2kcQCfU9s+9/e+4whO0lsf4ay7Tm6XM+3jQ/gYSdv7H8eAF5Mn+
	ZbgMaKfCF7C4zplJWFrOmHMNtP8O2rCHQuHNx8a56OwgWY4l9jb8HzjOuDc9eE0Yi6h/gL+gLxa
	Uc7pm9lRKhNzV1DLCMqmx4G9ZHyiIybUUlDeln63wMJzgsUE5DM+CXLKsT7mkgCm+68=
X-Received: by 2002:a05:693c:42c1:b0:387:2030:3894 with SMTP id 5a478bee46e88-389bc3aaba2mr5296220eec.35.1796882060695;
        Wed, 09 Dec 2026 21:54:20 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm13965136eec.23.2026.12.09.21.54.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:54:20 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] mm: make page-table allocation orders generally available
Date: Thu, 10 Dec 2026 13:54:06 +0800
Message-ID: <20261210055409.21985-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210055409.21985-1-songmuchun@bytedance.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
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

PMD_TABLE_ORDER and PUD_TABLE_ORDER describe the allocation that
backs a page-table level, but their defaults live in
asm-generic/pgalloc.h. Generic page-table users outside that header
therefore cannot rely on them.

Move the defaults to linux/pgtable.h, add the corresponding P4D order
and initialization hook, and make the generic P4D allocator honor both.
Architectures that need multi-page tables can now override the orders
and initialize the complete allocation, while the default remains
order zero.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 include/asm-generic/pgalloc.h | 11 ++---------
 include/linux/pgtable.h       | 24 ++++++++++++++++++++++++
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/include/asm-generic/pgalloc.h b/include/asm-generic/pgalloc.h
index 58847ebcb9dc..69d34f26dbb5 100644
--- a/include/asm-generic/pgalloc.h
+++ b/include/asm-generic/pgalloc.h
@@ -125,10 +125,6 @@ static inline void pte_free(struct mm_struct *mm, struct page *pte_page)
 
 #if CONFIG_PGTABLE_LEVELS > 2
 
-#ifndef PMD_TABLE_ORDER
-#define PMD_TABLE_ORDER	0
-#endif
-
 #ifndef __HAVE_ARCH_PMD_ALLOC_ONE
 /**
  * pmd_alloc_one - allocate memory for a PMD-level page table
@@ -182,10 +178,6 @@ static inline void pmd_free(struct mm_struct *mm, pmd_t *pmd)
 
 #if CONFIG_PGTABLE_LEVELS > 3
 
-#ifndef PUD_TABLE_ORDER
-#define PUD_TABLE_ORDER	0
-#endif
-
 static inline pud_t *__pud_alloc_one_noprof(struct mm_struct *mm, unsigned long addr)
 {
 	gfp_t gfp = GFP_PGTABLE_USER;
@@ -254,11 +246,12 @@ static inline p4d_t *__p4d_alloc_one_noprof(struct mm_struct *mm, unsigned long
 	if (mm == &init_mm)
 		gfp = GFP_PGTABLE_KERNEL;
 
-	ptdesc = pagetable_alloc_noprof(gfp, 0);
+	ptdesc = pagetable_alloc_noprof(gfp, P4D_TABLE_ORDER);
 	if (!ptdesc)
 		return NULL;
 
 	pagetable_p4d_ctor(ptdesc);
+	p4d_init(ptdesc_address(ptdesc));
 
 	if (mm == &init_mm)
 		ptdesc_set_kernel(ptdesc);
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index bc1353f03b08..c3d17046c51f 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -72,6 +72,23 @@ static inline unsigned long pud_index(unsigned long address)
 #define pgd_index(a)  (((a) >> PGDIR_SHIFT) & (PTRS_PER_PGD - 1))
 #endif
 
+/*
+ * Order of the allocation that holds a page table of the given level.
+ * Architectures whose page tables need more than one page must override
+ * these and fill the whole allocation in their pXd_init().
+ */
+#ifndef PMD_TABLE_ORDER
+#define PMD_TABLE_ORDER	0
+#endif
+
+#ifndef PUD_TABLE_ORDER
+#define PUD_TABLE_ORDER	0
+#endif
+
+#ifndef P4D_TABLE_ORDER
+#define P4D_TABLE_ORDER	0
+#endif
+
 #ifndef kernel_pte_init
 static inline void kernel_pte_init(void *addr)
 {
@@ -93,6 +110,13 @@ static inline void pud_init(void *addr)
 #define pud_init pud_init
 #endif
 
+#ifndef p4d_init
+static inline void p4d_init(void *addr)
+{
+}
+#define p4d_init p4d_init
+#endif
+
 #ifndef pte_offset_kernel
 static inline pte_t *pte_offset_kernel(pmd_t *pmd, unsigned long address)
 {
-- 
2.54.0

