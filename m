Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951664;
	b=o5bFqcIhGgXQx8gqtiiZBzxEdRbrG5BhvUGFwEPQKuFXo739hMF89QPsWdan1z1hKpAw
	 CQkGm2/+IL/6v2awepZbUhisoXzZIvBeY9cDFkmCYLXDv3ibB1eRPGpaZ+7JIN/900bFj
	 DDrvY4E0rXH6jn+vfeIrPLkTJleVIx26Szmz0k1Z7IULPAnQlWlDJX0fBbJf1OUXg349C
	 4N80HNlJ8h6kNiB0+hM3yCsaS2fzOIeejXnL4B/G7x3PN3diDR2nleKTKaKqosn5bbd8x
	 SQjJk4ysQADIOzJNie7KKxwFZT1s4T7DjhEpxstW8NfabnyljrIlmVbi7SX9eCFm83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ZUeHkVN/u3FWRm/OPh4Ft6vcMOs5uEauwUyzmeEzx64=;
	b=RXmm2I+dnn8J/SCo4QdA0HtqfqBc5cNVKjenQHLT5CPjjEr7dpxf9flC4yChLpy028fj
	 FMjBdmAVuNXOeX2kA3cJiWZOZ4jK00RqKPkMZ/8PXk+zvDtSBjwLcylUEAs2btRt2KE5y
	 Q8ePPy3BlJfu9c+HTwDQkuJR5BdOmgQCmC/v/qaMqgtwiISeZ/sJaNRRUwsxDYxoLA/xv
	 X6jFHqDL26ydvauSpDJAhcUlkzJXwPuXy33QTeHXbBm4s5zSbt118O43HVbw+C14F0fMO
	 qfD1eqixnpVCZpD5qhSTp49ES1Gsofq4GuH5L9+8OWjIVaFQVd7sHSv3/FdGlEDFqyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuzhao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mPDH6YAu;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F53606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuzhao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mPDH6YAu
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso407252eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796951663; x=1797556463; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZUeHkVN/u3FWRm/OPh4Ft6vcMOs5uEauwUyzmeEzx64=;
        b=mPDH6YAu4e4mkzd0nMpEPIeBs5Zk+vYqoJhdjiZqD4tV2ttbEY9FwfC0+c7CFbnzCG
         k1iEihjjnyoHfTcUGEUW1NUmExJuwlyh2+qqPLQRIhbwhsl4Sf/grYqqDq7x2pZwMkFy
         DRvUzNr/7jmv6KOaCvkZgs/lB4ITbJ9/dAv9kKzUJT2iWIk4jr/gsmJFyXbA2ff/H+oq
         znflZS6zrwW7/MFzt+xwTMjDZhkGfeuZRTLrjnxyrHgbPnWAMAi4SQSwXv4aZzblUCai
         wvME5XBm46lTMAEg1zqKGIDFat2TvxVv8XYY5UcPCzu0fdnrE9eoG7POVTflsFgqIb9W
         QqFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951663; x=1797556463;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZUeHkVN/u3FWRm/OPh4Ft6vcMOs5uEauwUyzmeEzx64=;
        b=JxXf66/vD/NrqCxu8gBgyEIOG7Glq29gd3JEGWRf9O7VvH1mm9/QEBJuCMVks4XDnU
         0JkFelY6K2V3GvtBLXSwOFqnZ//RgikWV8McFJKZbhNdNjb+ofb8vQyhPaauRy+W5drk
         k2WYURQ0zYqH+XmkkTtrACUBGUcPcahW3vNjxIs6O5Rqljsts8h32TSC6cKwRhFoqx4j
         zHzJuEpRhSK2sUf1pmOV4igPG87y0RVnmhwWAwl8saa2Ke83gm4kWmGEyUIRu5iRUPxB
         jcOXHql5MugaRMBFibQ6yyvlWCBetGaQbmZkqR+yBiT9aoe+a5pr4qYNCd3uiCa8b7Ub
         GCfQ==
X-Forwarded-Encrypted: i=1; AL+hErGuISDMC3PhdpiuV9EEhGil5dwhMdsLBrwK9+885hZdEhNpElAfh7N4Wm1xc6b+RrK6QXgwRhnOzyR/F4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHh1+jc2HAsdKxjcWhGclP8B3LzeB+jA8aiNbqOkqOXT5NZDMh9
	EvRPOGLDVcQe1AF/aHsdAQaVObh9sFlxLnD5jNRFgHJE70IWCONLRQbtFOD6Y2xYnHAt8WiAA0R
	3ceIUsQ==
X-Received: from dycag18.prod.google.com ([2002:a05:7300:fa12:b0:389:e648:bde3])
 (user=yuzhao job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:4587:b0:386:95e7:8497
 with SMTP id 5a478bee46e88-389e368c3d0mr903039eec.28.1796951662453; Thu, 10
 Dec 2026 17:14:22 -0800 (PST)
Date: Thu, 10 Dec 2026 18:14:19 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211011419.3785272-1-yuzhao@google.com>
Subject: [PATCH] arm64: mm: Reserve unmapped sub-page gaps in map_mem()
From: Yu Zhao <yuzhao@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ard Biesheuvel <ardb@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, liulhong617 <liulhong617@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Yu Zhao <yuzhao@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map
reserved memory") rounds each memblock range inward to page boundaries
in map_mem(), so that a no-map reserved-memory region that isn't page
aligned doesn't end up in the linear map.

However, the sub-page fragments that this leaves unmapped at either end
of a range are still free in memblock. An early memblock allocation can
then return memory that isn't in the linear map, and the kernel faults
on the first access to it. For example, a 128-byte no-map region at
0xffb87000 on a MediaTek MT8189 board leaves [0xffb87080, 0xffb88000)
unmapped but free, and the kernel crashed early in boot when it zeroed
memory that alloc_reserved_mem_array() got from there. The page
allocator isn't affected, as memblock_free_all() only frees whole pages.

Reserve the unmapped fragments in map_mem(), so that memblock doesn't
allocate from them.

Fixes: 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map reserved memory")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Yu Zhao <yuzhao@google.com>
---
 arch/arm64/mm/mmu.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index 19459a4a870a..bb00859bafcd 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -1227,6 +1227,8 @@ static void __init map_mem(void)
 
 	/* map all the memory banks */
 	for_each_mem_range(i, &start, &end) {
+		phys_addr_t orig_start = start, orig_end = end;
+
 		/*
 		 * for_each_mem_range may return sub-page-aligned boundaries
 		 * after memblock_mark_nomap() splits regions at byte precision.
@@ -1234,13 +1236,19 @@ static void __init map_mem(void)
 		 * which could accidentally map no-map memory on the boundary.
 		 * Round the mappable range inward: start UP, end DOWN, so
 		 * that the mapped area never overlaps with adjacent no-map
-		 * regions. The cost is at most one page of unmapped gap at
-		 * each boundary.
+		 * regions, and reserve any unmapped sub-page gaps so memblock
+		 * does not allocate unmapped memory from them.
 		 */
 		start = PAGE_ALIGN(start);
 		end = end & PAGE_MASK;
-		if (start >= end)
+		if (start >= end) {
+			memblock_reserve(orig_start, orig_end - orig_start);
 			continue;
+		}
+		if (orig_start < start)
+			memblock_reserve(orig_start, start - orig_start);
+		if (end < orig_end)
+			memblock_reserve(end, orig_end - end);
 		/*
 		 * The linear map must allow allocation tags reading/writing
 		 * if MTE is present. Otherwise, it has the same attributes as

base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

