Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925151;
	b=AEBC9pzCT9ohBwCIQG2Nq54KYUTNaZwQxO/4bB0+t5uwKTx+c3YUxhex9BEquWRuxMuF
	 EEAyCw2y49IIe5K5CS0dl0qDRn5CbQHYeubEnLOx9Naf+4CvwB1yWuAeFWvD7HszfqXxe
	 IpRZ3XRmCoV6vllkRHeIzzow1tlzcqk9IYQWXCXOq0sYgpy26ZfJn5ctIt+5vaFsDZUNF
	 nJ60IixbHCISsGgVzG0Iipt+XGtYIicAB/DFLhV+ZFsvgUNg1HjbQ5ymKvPL9oVLXNPdY
	 OnHVy4htyyKfsmXLWPebgu2WhRJIjPTQehCCg03YvjEG+7NQK89BoRyftbuuGMGKUWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=k37FiiL2B7WOO0pNXKZVVf+8ZK9hH+O18Fct7wbNRU4=;
	b=5IHhg2vwIOEl6dvjCiGub0ZRtGrNMoE+A7vjGc6LFoGRVAcjTGNpVmGfUzo+c8s1PeTW
	 JwDXDEWmmX1HshnE+kVI3AoPlkn1sJUuVAxOZtLtmv0ieUqRdOg01X3krtCXWsvo0mt6k
	 59q/14snWy92jnwOszcOxe2m57YtS0YZxccQr6fb/Ffj4bN05TyMsd2WTHmbkaGULsy/D
	 HeVCZLDZWXHFSL9hQUxw9nCek7tw3TpLp0IhOokMwtbEuIuiK4SDalAuCiFIFrMgM0S5R
	 FJbnKPYgbYgq5io3UgzEoboRKkyuEOmq0RCjahR1+sdOCgW7GFUlv5Z44wMnS0GYm1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GPF1u19a;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF2C260A2604
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF2C260A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GPF1u19a
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a204ac318aso365685e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925149; x=1797529949; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k37FiiL2B7WOO0pNXKZVVf+8ZK9hH+O18Fct7wbNRU4=;
        b=GPF1u19aAets6lnqE9SBVC6KqLg/LtWHU1xorGiGK6yKGL4oGSB7AVx/2DmPR65a9Q
         hr8K4pYW5v7+hH0GEgZKvY0JWoCQ5s7WWa/GVRw+rpZPt8s5A0t0uu4e4mYUnfvzQ+al
         t+Xmh26ZcN1/M4ooEf+DRe0Lprvp+VhfUxMTPkkc/huT8BdtfjaA1cSzF1TxZj0JVJcs
         nmED0PVz6qGyt6ZpWzohU3f74RJ/b1AhItveGzAY0wRQLZzONhZu5usKOKs6PxaiRL05
         vtFbPQL+34jAJblSLM44nG+db5rD5jLeuIBPvQa0ru3fkv0Zh2F6eY28V3XG01ZZXboG
         Ei4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925149; x=1797529949;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k37FiiL2B7WOO0pNXKZVVf+8ZK9hH+O18Fct7wbNRU4=;
        b=mfonLyJVieJTwpLmahe/x+FWV34Wg4+dJYqtDz5wXHlg1HUlIUMuhZ/KPROIokK0yi
         2DaCRehSPqvCOwFtmcN7OIxZtYCYhUKT/JHWxbn7HeXKeV2nVSGXO0kH97KCI5/HVvLU
         fKI0tfgcAxe3vgbGySEhwamgm6e7Jel5CZglbaghFyNZvEe/1b9jo62KaCr3WX3lV9NG
         z8Kk/jZiAqFEWAMEL1RgFB+G25Pi+5k2vEefeGp8Lq2C8uR0DQoxfuUQScbheSYW5NzM
         PmSIsDgsxsyo0uODpX4Ne2ABWJzPIVjL4TyzgQHlqZWCdXROtbH0KAa0c3AvpbsJR3AW
         TSbw==
X-Forwarded-Encrypted: i=1; AL+hErEBPuFTR8XbqQsr8ngzFor0jpJVghiimYAOR67nNJjvUDva2htarXLQQPTq9FDWRw4i2Iw+R5bPfbKps+g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7JsXua+4ZbwGeVNXqXNnQaTGTAhNFD6+i9B0OVcC4T/NcqcB0
	Z3i7RJZ8yokcOCvsv70UMvDsEbSvpt1kuv4xl1eT83nwNRQBNWCXFICKmv2KRr73u1nrzmN7wcS
	EKy5JwSOkQ5KLmH/Mj56nRw==
X-Received: from wmbh14.prod.google.com ([2002:a05:600c:a10e:b0:4bc:20fd:176e])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a210:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bc27a54411mr933745e9.35.1796925149066;
 Thu, 10 Dec 2026 09:52:29 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:06 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-7-vdonnefort@google.com>
Subject: [PATCH v4 6/9] arm64: Introduce direct_map_is_ptemap()
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Regions marked with MEMBLOCK_PTEMAP are mapped at page granularity so
their direct mapping can be modified without splitting blocks at
runtime. Introduce direct_map_is_ptemap(), which walks the kernel page
tables during init to verify that every page in a range is backed by a
present non-contiguous PTE.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/include/asm/set_memory.h |  4 ++
 arch/arm64/mm/pageattr.c            | 65 +++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/arch/arm64/include/asm/set_memory.h b/arch/arm64/include/asm/set_memory.h
index 0091ba12200e..a8200f9d05c3 100644
--- a/arch/arm64/include/asm/set_memory.h
+++ b/arch/arm64/include/asm/set_memory.h
@@ -3,12 +3,16 @@
 #ifndef _ASM_ARM64_SET_MEMORY_H
 #define _ASM_ARM64_SET_MEMORY_H
 
+#include <linux/init.h>
+
 #include <asm/mem_encrypt.h>
 #include <asm-generic/set_memory.h>
 
 bool can_set_direct_map(void);
 #define can_set_direct_map can_set_direct_map
 
+bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages);
+
 int set_memory_valid(unsigned long addr, int numpages, int enable);
 
 int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages);
diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index de7bf95003ea..7e476caafd5e 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -102,6 +102,71 @@ bool can_set_direct_map(void)
 		arm64_kfence_can_set_direct_map() || is_realm_world();
 }
 
+static int __init direct_map_is_ptemap_pud_entry(pud_t *pud, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	if (pud_leaf(pudp_get(pud)))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pmd_entry(pmd_t *pmd, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	if (pmd_leaf(pmdp_get(pmd)))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pte_entry(pte_t *pte, unsigned long addr,
+						 unsigned long next,
+						 struct mm_walk *walk)
+{
+	pte_t val = __ptep_get(pte);
+
+	if (!pte_present(val) || pte_cont(val))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int __init direct_map_is_ptemap_pte_hole(unsigned long addr,
+						unsigned long next, int depth,
+						struct mm_walk *walk)
+{
+	return -EINVAL;
+}
+
+static const struct mm_walk_ops direct_map_is_ptemap_ops __initconst = {
+	.pud_entry	= direct_map_is_ptemap_pud_entry,
+	.pmd_entry	= direct_map_is_ptemap_pmd_entry,
+	.pte_entry	= direct_map_is_ptemap_pte_entry,
+	.pte_hole	= direct_map_is_ptemap_pte_hole,
+};
+
+bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages)
+{
+	unsigned long addr, end;
+
+	if (!pfn_valid(page_to_pfn(page)) || !numpages)
+		return false;
+
+	addr = (unsigned long)page_address(page);
+	end = addr + PAGE_SIZE * numpages;
+
+	/*
+	 * Called during boot before runtime linear-map splitting, so it is
+	 * safe to walk the page-table lockless.
+	 */
+	return !walk_kernel_page_table_range_lockless(addr, end,
+						      &direct_map_is_ptemap_ops,
+						      NULL, NULL);
+}
+
 static int update_range_prot(unsigned long start, unsigned long size,
 			     pgprot_t set_mask, pgprot_t clear_mask)
 {
-- 
2.56.1.987.g2ec0ab4260-goog

