Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021857;
	b=N0+ukjicDIWe2Se2rLRu0FxBM1FRvIuL+IhT2LwaLevi5kWqdzn+/pLa+GTHHEL1cjjw
	 phgorXXLOz7StZbmRkanuCqPlG24C2Hzw53jwzyWzFRaujbRZ+OfxnXr2PvYLHyQ0gm08
	 586nVYWEnzrDP1eV5gfL0JBHaFG7u9sGcp9h5mEJR9qAm3BohAxJ/njwOFxShGxCahGn9
	 f7zMfMV5qNf/qYYI/57Wk0+Iu1kUL9ZQU1vj8B6+x23Qo7Sf5AAD2//hC0VgR06PUnswP
	 TV6WqPd6h+D6sCQSaBiUQOwxo99p3xqhS5SwLYJXEHNZ+RYSfK1bgjTrRg3YBIaOmXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ygI2Trh9jD1U2uTg6ywpqXuKgXOH/sbwauTYTAEKUPU=;
	b=lHCgdt5gI7Axpz4ZcYll2ZrPEt1DXmygYmRv2fVnfHMYg/hM2uVGWtHF4e3ITRNQyjrQ
	 ACVINgjRcXazubtEiGJw1a9Ky3GGl/hDFmKQ05MWmDkAMJodhCfs+wx1ugfZh0n5A3sI3
	 2iaVRaWdO/4/eH5rTwlHY9fAkd2tgNg0mLJ1WeZ5gIrIc2i1yjLdAFW+MO6vtFdN2KcT3
	 yRIXTIXMCl2IxToTglNbXA2EEyyfKHAbzoEj+Xi+GSbBg83nPdwvFrYA/Gla8HPdlzuZB
	 lIJj349sBijtWvbiSUx5VZQwvNLZtrfJNXhHZt7S+cXAQv4IHJs76TKTUghnEhvbKjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNG2BxlW;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FD7606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5FD7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNG2BxlW
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso7154466a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796021856; x=1796626656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ygI2Trh9jD1U2uTg6ywpqXuKgXOH/sbwauTYTAEKUPU=;
        b=tNG2BxlWNzH4cuPAPq92yEbJbtknZxZ8QkF0XL8w9VcoU/RyIFmUhuRRs5jVBPy3Cp
         XtQbzi1EHiNFa/J8hCOs1dIyGC0BmvAefwIOhwSuvo3dqLxtWDbKN6jGsc67C5HlOpkM
         9JbsFASyDijygaFCXNpt6boO3tEVQX6oi73LhYp58nm/L89o6+Aw2EWq7qhgN71N7TqZ
         FsV+AwKd09auPOmk5tuyFzVyUoVPqiTVwt+RFb6wibLQNEiPfvoFBomSEm3M9/g9N45O
         qAK3QPqBN79Un/8rF+3RubAxnk16T74dSJt3F4eQzI8M8FkYgDPLNT3XZ+D+QbThUxaB
         HPsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021856; x=1796626656;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygI2Trh9jD1U2uTg6ywpqXuKgXOH/sbwauTYTAEKUPU=;
        b=al/b7cfbmLgL8181Mzo1bumDz/SheaY0izm23bQOJWYhBKSFLPrYvrxMP0HdB0yD/M
         h1/m3ejiXwhttJo+Exq9CxrZ76wSZbbOOQikxzmMZC3+1Q/HCLlQpWYajBjYFh2zcjmk
         2IlEcEy51Tz3udOcGlxA/2Le1wzdCPHplEOhMrIiDgGU/62/PXLrj8qcSVbvmg2pxYGh
         FGPXLjvctxqABymDdaUejXcjuhCAO50zek8AFPNBkVlQH71/7DBLLCqsYOiFfMh+vSs2
         cmfZfkac8su4GE486Gsayg9ohWP7/GBaUEMMjU3L6NV6mfQT9pWKH3I3kfRmMGh97FAS
         wlig==
X-Forwarded-Encrypted: i=1; AL+hErFcbF16ap4Vw2vyI0E9vA6ONdTrhRtiBfZUdomcz0TYAEDqW+D2yC8xx8pocZdfJdnu0L0GokNf4btLyZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eYI2+L0kIRCJTA64fdW8zNhQNTEP7MbNdJOmuOymxg41RkpBf
	mIL0xku4vmdJyxHjYePzJHBTetCmyWc+TvdiSdDxx2NuxtqHiPYLQu/L
X-Gm-Gg: AZFdTZeVNVSeJbqHw9lTbvkluqoGbJHtpAvDVPb+kGlyePLhDJ9pErNl5MABHfiTO8O
	1hNxH29fZZIxl/kv0I2RYL6LIpVbsQuGWGitCwV0rFT0Ci5/M5ncUbAnGAm6EfuYkHY3M/4qDvx
	vonYgqNvBlnWdbnsH/SqjHhgzaxv/QQ33PWoosO42D+StUdr0Zbl/7YkqoukH5Fyol5z93EL6sK
	+kP/WcrJyAmx2zz/m3S5Hh5CO1hIC5spdEKAQyPfytq3dz2Wl/og+rstCsu3xfJyoMCsmP2yJOd
	hyB1IkoFLNzS9k/fkvEFayZRU9fAuC9LgW6D9EP/kVjtVzCZq8BUkrzqg/YIlTVsu8vwVAwhoBy
	o1CZhudneotSOm0xb8v/uGWmQx4nmGPuI6dITJddANkVgFqITl66lSg4u9vEKHcpHX5GEA0X8IQ
	6qny73k7UbQxeHkraDSm+4CYNLkojl95aiAS3dXYA9GfD5aekcfGfMTPIfx5heYoi1KJBqZuhnz
	QpDR98EBNiwVcqWHh8xOY9jxN23xe/CDyJUC+MkaVAn74FVyKJD9MdzSvKw9KPAahKR2XYjDpkN
	V/Wm7FSP+Qb8MyVFLImwRaGmv3q59I3qTXR9wu3E+Q==
X-Received: by 2002:a17:90b:2f8f:b0:3ac:9f24:44be with SMTP id 98e67ed59e1d1-3b41c92a3dbmr34343462a91.29.1796021855934;
        Sun, 29 Nov 2026 22:57:35 -0800 (PST)
Received: from tiger.hygon.cn ([220.248.78.34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b82e624sm23141865a91.4.2026.11.29.22.57.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:57:35 -0800 (PST)
From: Yang Wencheng <east.moutain.yang@gmail.com>
To: x86@kernel.org
Cc: Yang Wencheng <east.moutain.yang@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Vishal Moola <vishal.moola@gmail.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Coiby Xu <coiby.xu@gmail.com>,
	Arjan van de Ven <arjan@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] x86/mm: Allow clflush_cache_range() to flush large ranges
Date: Mon, 30 Nov 2026 14:57:11 +0800
Message-ID: <20261130065719.174405-1-east.moutain.yang@gmail.com>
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

clflush_cache_range() accepts an unsigned int size even though several
callers naturally pass size_t values. Ranges larger than UINT_MAX are
therefore truncated and only partially flushed.

Use size_t for the public interface and its internal helper so the
complete range is preserved.

Fixes: d7c8f21a8cad ("x86: cpa: move flush to cpa")
Signed-off-by: Yang Wencheng <east.moutain.yang@gmail.com>
---
 arch/x86/include/asm/cacheflush.h | 2 +-
 arch/x86/mm/pat/set_memory.c      | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/x86/include/asm/cacheflush.h b/arch/x86/include/asm/cacheflush.h
index b192d917a6d0..b3a2b5f1bef1 100644
--- a/arch/x86/include/asm/cacheflush.h
+++ b/arch/x86/include/asm/cacheflush.h
@@ -8,6 +8,6 @@
 #include <asm-generic/cacheflush.h>
 #include <asm/special_insns.h>
 
-void clflush_cache_range(void *addr, unsigned int size);
+void clflush_cache_range(void *addr, size_t size);
 
 #endif /* _ASM_X86_CACHEFLUSH_H */
diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
index b1d5c5a0ffb4..d115a9afef47 100644
--- a/arch/x86/mm/pat/set_memory.c
+++ b/arch/x86/mm/pat/set_memory.c
@@ -325,7 +325,7 @@ static unsigned long __cpa_addr(struct cpa_data *cpa, unsigned long idx)
  * Flushing functions
  */
 
-static void clflush_cache_range_opt(void *vaddr, unsigned int size)
+static void clflush_cache_range_opt(void *vaddr, size_t size)
 {
 	const unsigned long clflush_size = boot_cpu_data.x86_clflush_size;
 	void *p = (void *)((unsigned long)vaddr & ~(clflush_size - 1));
@@ -346,7 +346,7 @@ static void clflush_cache_range_opt(void *vaddr, unsigned int size)
  * CLFLUSHOPT is an unordered instruction which needs fencing with MFENCE or
  * SFENCE to avoid ordering issues.
  */
-void clflush_cache_range(void *vaddr, unsigned int size)
+void clflush_cache_range(void *vaddr, size_t size)
 {
 	mb();
 	clflush_cache_range_opt(vaddr, size);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

