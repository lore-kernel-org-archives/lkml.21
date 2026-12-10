Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925151;
	b=BG5/vUnIWtSFE+oQzzbG7N0m9hGYYTLO9Le1aD+o67zVfab5Z63NTXTEHqNhljS1lnxm
	 wAKx0B0x++6h/i7xp5k4Bk+U6Mwb3YYs9Ephjd+DNzK6PChontBqTVjpFfvsmoqcuPG79
	 qQmHun3Mj1y03wzuEp0/te97CWXQGBtBhOPrp3+ke5QZtNxbOuHfoV8Sbqv/Xz28XssF6
	 HfD+afSO032YCpTohj4aVquKWCogN7/axSwRzkZD5oOB54hm//vcmuSembQ4MQFUuH2/J
	 5nFzmtkQ9xo87+VSQlLseMRxDyW9QAi9+xKbb+R5wkV7ALnl8wvIHrKoUq6UaaOUONQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=g+YsAu1r25YKMqocjwtoUdKEUfQ3YEMr+mzb3zpQaMs=;
	b=HFcvNWhsEcPrzJGfROtG/3QmSKjtmsasIoM05UVyeO0U7G+WyJASHuIhKEpisdgFVqDi
	 h/MhPfxOtmWfaWoGezAK5RL0j8J7GYdINMZNBHC9ffnZgI1wUIAwVyYV6qxVGLvye5WeP
	 tscxBBSyixDf+i8nPBrzfKZquu6MOkI6Ocii4kDylos6fpQyhjMf742cnhJw0XNEv4+ug
	 YuA1pe+9RR14BNTxoticD1Lc0IpYRqB4GwJ52PSmgbWpIsb8SX7siTeiqT346Jf3zKOBI
	 q/CBSnJDxD2Y/wDtEa+AvpTmTcFPk5fHrLBMcDIJT5Gm/alGiklBAuJV0jBXg5Ex1Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ha3pcK7q;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCD9606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CCD9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ha3pcK7q
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a4654add56so414275e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925150; x=1797529950; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+YsAu1r25YKMqocjwtoUdKEUfQ3YEMr+mzb3zpQaMs=;
        b=Ha3pcK7qflYyw4lBhIS6M9dXlrkdJFEbGpPjQTDrNj92MwgDt6UCYKgi7OpIJX9tB/
         Hb0wguMLN36IQ6PaSZbn8SBjinrhzll3n4V7SkCPcGiC9Xqmk7YtnGCExLUr7xhADsHA
         AZ4KEWCsH8h/wWysyiQjdd/YU2wqgmivag2XOMrkpbT6bPH3oopaZMK4FkbFOmWmEbbF
         LRz+i0pOm2z/qtquapk62oZLtANBcQZVzxvXAmQ3SuQmJKWQNW9xRHeA6XHU4KRozUyM
         IVtwB2YXqJO0Z32t4ze/aFMHeutDENWKgH/Bo9MkPfnWUegLo/LiBfjN+hUcdSliOra0
         7oEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925150; x=1797529950;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+YsAu1r25YKMqocjwtoUdKEUfQ3YEMr+mzb3zpQaMs=;
        b=fkDt+9ETCWFfnuMjZKq+7T/xDzmVZdluDDaTvurwrXZ5pzs24C13+24+MxhOKYGK6P
         HT+L12jGGIzFM1TsN7TIGlOFuVTruHD0zhqiNzCL0l5kuWWJ6F7q/LyeXyRU6Ka9xFjT
         91fiHWK+S6I7rvTD0jo6iFBMd4p7UdFU8jwyhwP+y+YCT7AGYFYpZSRAY2UACEINTBj4
         A57ir6Kah1DtcCwd7djkRi6+ERWjayk3DKHC6PSwjt/Hz3+yPXWwjyumJ4lXvsMs8qh1
         8gmq7BhGLQZsaupXAxfujbf1z+/TDl6/X2DZXdckf4JC4k2jZxgHDEGXKHvkwzslZiLM
         W5ww==
X-Forwarded-Encrypted: i=1; AL+hErFfW3mzzdd3EHnvoZEW5Dnj3AbAZvJqYnLTwXvUg3mKA6UrTJgEZ49pP/8SzDsfKKnxJeyHtFOVwxZypT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zHUJKGzEk9v4DHhhuRXbaYBNxpV77dTw4HOBb/XPWkY1CgFwV
	XR4icC43RtszS8G7bENPJaUDXG2p6Njk+QFHwOswpYeVMDCFgoIq/S63tb25qnZ7eZE3CalDzmU
	KMDz+wxsAiGXaV4W8B9td6g==
X-Received: from wmbz15.prod.google.com ([2002:a05:600c:c08f:b0:4ae:362d:4d6c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e47:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bc27a0d510mr1891225e9.12.1796925149957;
 Thu, 10 Dec 2026 09:52:29 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:07 +0000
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
Message-ID: <20261210175209.224169-8-vdonnefort@google.com>
Subject: [PATCH v4 7/9] arm64: Extract non-splitting direct map helpers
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

The direct map API set_direct_map_invalid_noflush() and
set_direct_map_default_noflush() are gated with can_set_direct_map().
While can_set_direct_map() is globally false, it is still possible to
set the direct map without the need to split any block mapping for
specific regions marked with MEMBLOCK_PTEMAP.

Add the unchecked __set_direct_map_default_noflush() and
__set_direct_map_invalid_noflush() helpers so it is possible to set the
direct map on MEMBLOCK_PTEMAP regions.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/mm/pageattr.c | 58 +++++++++++++++++++++++++++++++---------
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index 7e476caafd5e..07d3dd932459 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -167,8 +167,8 @@ bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages)
 						      NULL, NULL);
 }
 
-static int update_range_prot(unsigned long start, unsigned long size,
-			     pgprot_t set_mask, pgprot_t clear_mask)
+static int __update_range_prot(unsigned long start, unsigned long size,
+			       pgprot_t set_mask, pgprot_t clear_mask)
 {
 	struct page_change_data data;
 	int ret;
@@ -176,10 +176,6 @@ static int update_range_prot(unsigned long start, unsigned long size,
 	data.set_mask = set_mask;
 	data.clear_mask = clear_mask;
 
-	ret = split_kernel_leaf_mapping(start, start + size);
-	if (WARN_ON_ONCE(ret))
-		return ret;
-
 	lazy_mmu_mode_enable();
 
 	/*
@@ -194,6 +190,18 @@ static int update_range_prot(unsigned long start, unsigned long size,
 	return ret;
 }
 
+static int update_range_prot(unsigned long start, unsigned long size,
+			     pgprot_t set_mask, pgprot_t clear_mask)
+{
+	int ret;
+
+	ret = split_kernel_leaf_mapping(start, start + size);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __update_range_prot(start, size, set_mask, clear_mask);
+}
+
 static int __change_memory_common(unsigned long start, unsigned long size,
 				  pgprot_t set_mask, pgprot_t clear_mask)
 {
@@ -316,28 +324,54 @@ int set_memory_valid(unsigned long addr, int numpages, int enable)
 					__pgprot(PTE_PRESENT_VALID_KERNEL));
 }
 
-int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages)
+static int __set_direct_map_invalid_noflush(struct page *page,
+					    unsigned int numpages)
 {
 	pgprot_t clear_mask = __pgprot(PTE_PRESENT_VALID_KERNEL);
 	pgprot_t set_mask = __pgprot(PTE_PRESENT_INVALID);
 
+	return __update_range_prot((unsigned long)page_address(page),
+				   PAGE_SIZE * numpages, set_mask, clear_mask);
+}
+
+int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages)
+{
+	unsigned long start = (unsigned long)page_address(page);
+	int ret;
+
 	if (!can_set_direct_map())
 		return 0;
 
-	return update_range_prot((unsigned long)page_address(page),
-				 PAGE_SIZE * numpages, set_mask, clear_mask);
+	ret = split_kernel_leaf_mapping(start, start + PAGE_SIZE * numpages);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __set_direct_map_invalid_noflush(page, numpages);
 }
 
-int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
+static int __set_direct_map_default_noflush(struct page *page,
+					    unsigned int numpages)
 {
 	pgprot_t set_mask = __pgprot(PTE_PRESENT_VALID_KERNEL | PTE_WRITE);
 	pgprot_t clear_mask = __pgprot(PTE_PRESENT_INVALID | PTE_RDONLY);
 
+	return __update_range_prot((unsigned long)page_address(page),
+				   PAGE_SIZE * numpages, set_mask, clear_mask);
+}
+
+int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
+{
+	unsigned long start = (unsigned long)page_address(page);
+	int ret;
+
 	if (!can_set_direct_map())
 		return 0;
 
-	return update_range_prot((unsigned long)page_address(page),
-				 PAGE_SIZE * numpages, set_mask, clear_mask);
+	ret = split_kernel_leaf_mapping(start, start + PAGE_SIZE * numpages);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __set_direct_map_default_noflush(page, numpages);
 }
 
 int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
-- 
2.56.1.987.g2ec0ab4260-goog

