Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925148;
	b=xKT/wipYd5VIiPMjX1yPccxxBoaqZuiSbWam6IJby/935B7qk15gypXYTPPgk5/Jo4oQ
	 wXcmaZvcdBti0vN1WhLX82m+mos4u3RHx/1QNOkteE5aw7LP7/+XQk/f1Sorlf6I8BVoK
	 ffxb7va9LVdw66uADyXNqDWTN9wL+uNw5CFBu6EJdDKZK5KRqqJGQjE1XfBvPtilYZyyL
	 7S8LFbpw+NqQUmTSGzyrAJd6Fe8iJKwTnMYbiwk26onpJaqgaz07DldGV+HHlcM1IXrpo
	 hJ8m1VebBZXCQHHBWeYx4CHFWmWZIcR15pPSB4D3dr65difDCzNskUG0HOHi3QK0jig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cSpsiyLrWAD0ZkqaV3cN0JRFdtx3zD+VgX5t3HrZKBw=;
	b=HHjq+nCOWC3gvA986jdNpKY6Jli2Kzv+clSuJHeId0ihKNpQXchI+9uQyCtiiDvG0eaZ
	 UbU3VQ2KGVOm6bb4NojGNqzT1rH29a3A+CYcAYzkA64341REXR+XHR19x8QbdkIIWu+nr
	 aQpss7xL44uG+fBph+xq/tDloonP3qkK4hYM1tO95HZ07Hc5dn2x5jV2NSndSSkYPVgUT
	 +Qk1K4ltu2AZ0SLUmtjl6iaq2Djeqif0+DFZE4jgBT9VAGtFWE+BrBGjtR8rmG9fOVNpJ
	 s/vRjl975qVTgmKctmpBDG8ZvxV7uAAW7Sa1oVmGLp35KmXXw1uYMVi2WKZ/1RejIiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VRrDvMTU;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FF1606A686
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FF1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VRrDvMTU
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4915ba023d4so18964f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925146; x=1797529946; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSpsiyLrWAD0ZkqaV3cN0JRFdtx3zD+VgX5t3HrZKBw=;
        b=VRrDvMTUxrbGbAaKo8MLSwO/ApnaJU8izqtzE161lD/MwYIsphsqZjusJW3Wu9KOWo
         j9/wNSPy32n/ctOCMrz49DCkxYZwBdsBy8knisMGSyYH8+aOgqm/4yjZGUrqaDhs5q00
         RpbsjT8gIpJ/tCD5tdRf+SX1vh0aDK4BrcThhCrk1tAkDiOto71bIDmYGXAqV/FdvsiU
         oGHDkndzDARmvOJfYvHlqQO3lit8ifQPC2T+JAz/c/IC6y8dcvF952tAMx7pcin25heC
         MhKRgCOTnkgJZwvctrYtmcGLd+xsk4HhPHsnkfxX8IlCoFBfQ721RX8Kjdu9WDWveuoP
         2TaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925146; x=1797529946;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSpsiyLrWAD0ZkqaV3cN0JRFdtx3zD+VgX5t3HrZKBw=;
        b=v2e0kjAHevMlcgsAWZM9R1GDY5txRvMBjeHncajNod8TSpiE4eySjNU0eCiDWefmW1
         AHB7/gYkOCsWcXLBCNrpP4nClNpCQvGIH4zD87D6phfZ6B1WULUDc3uroD2vJPCoQz9d
         Q2nxJl64gwEEX96aFwR+r4nkwBFcXhwOTNBgEZg0EvZWJbTsvkJRa20CY6stwpd/q3hC
         lpIeJZhaemW5PheKU+Olp7QUnfzFWfmJx58/S1O5XdVfqV2p1FM2gZb/TPGcPNiOZtI+
         fiZ5w5L47O15rjf2Kp9cNA+77ChI6jOsCDbx9SPZTHamSc2IIKiNHjyYMY1tT12G5sNb
         HaUA==
X-Forwarded-Encrypted: i=1; AL+hErEK/ypZuQAq6EN6Ru5d0lFXgmO8AsQPsQflNduy7Pw1Q/G0KOrK3/VpzzGiV+MMcm0hLGK5VJx8w98Ihz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG34Fiu4LRod8c4RFZ9+6JB9pOZw6uU9Ne6+YSaWvpHjEzCvBTq
	J7erqnVEfHTp5+KYn4gSY3RRsm4JRzEzwDzlfsPIfFZiGosjsLMUEEJxvW/Sp2PFWbPomh/e49S
	BXBl/NSohPZmOcVVfaIddaw==
X-Received: from wrfa15.prod.google.com ([2002:a05:6000:50f:b0:4db:dde9:b914])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4504:b0:4b4:510c:51da with SMTP id ffacd0b85a97d-4e04879959dmr8821689f8f.11.1796925145356;
 Thu, 10 Dec 2026 09:52:25 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:02 +0000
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
Message-ID: <20261210175209.224169-3-vdonnefort@google.com>
Subject: [PATCH v4 2/9] arm64: Add support for MEMBLOCK_PTEMAP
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

Force a PTE-level mapping for memblock regions with the MEMBLOCK_PTEMAP
flag set. This also disables contiguous PTEs to make sure any page from
the memblock region can be safely unmapped from the linear map.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/mm/mmu.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index 19459a4a870a..f90138dcfcc2 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -1184,9 +1184,8 @@ static void __init map_mem(void)
 	phys_addr_t init_begin = __pa_symbol(__init_begin);
 	phys_addr_t init_end = __pa_symbol(__init_end);
 	phys_addr_t kernel_end = __pa_symbol(__bss_stop);
-	phys_addr_t start, end;
 	int flags = NO_EXEC_MAPPINGS;
-	u64 i;
+	struct memblock_region *r;
 
 	/*
 	 * Setting hierarchical PXNTable attributes on table entries covering
@@ -1226,9 +1225,14 @@ static void __init map_mem(void)
 		       flags);
 
 	/* map all the memory banks */
-	for_each_mem_range(i, &start, &end) {
+	for_each_mem_region(r) {
+		phys_addr_t start, end;
+		int rflags = flags;
+
+		if (memblock_is_nomap(r))
+			continue;
 		/*
-		 * for_each_mem_range may return sub-page-aligned boundaries
+		 * for_each_mem_region may return sub-page-aligned boundaries
 		 * after memblock_mark_nomap() splits regions at byte precision.
 		 * __create_pgd_mapping_locked aligns phys down to PAGE_MASK,
 		 * which could accidentally map no-map memory on the boundary.
@@ -1237,17 +1241,21 @@ static void __init map_mem(void)
 		 * regions. The cost is at most one page of unmapped gap at
 		 * each boundary.
 		 */
-		start = PAGE_ALIGN(start);
-		end = end & PAGE_MASK;
+		start = PAGE_ALIGN(r->base);
+		end = PAGE_ALIGN_DOWN(r->base + r->size);
 		if (start >= end)
 			continue;
+
+		if (memblock_is_ptemap(r))
+			rflags |= NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS;
+
 		/*
 		 * The linear map must allow allocation tags reading/writing
 		 * if MTE is present. Otherwise, it has the same attributes as
 		 * PAGE_KERNEL.
 		 */
 		__map_memblock(start, end, pgprot_tagged(PAGE_KERNEL),
-			       flags);
+			       rflags);
 	}
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

