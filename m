Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266569;
	b=BtAy3cMiBKkVKgC/eVmTKK9A0VYOvedjp49a5YJui4ViLGysa9obHC+hzKXbw1qLRXFw
	 PtE8WQWK1Br9EupKsg3ZGINW69oi3JQJg7AznhtWAKgxWTQf6V2c2xSMU06QLRWekFJMd
	 qqsuilmUMWDxOOz7OWlt+2dJEaa38ueNhJEOtB7Hby7Wz6sgdKevCrfQelhdh5IqzAazy
	 S4vZ4CR6ii28y9Swf+fGxjDe9uaA/xuCTjLrUvCvRKNNCYf8Sjl9UfoapEnBvQe6JVh1L
	 TL14XkD5rywEj5bQNndm8dEkPpUIKxVe0M0IF6HvexGsMV6Zf1F4patxRUJlYsNIVxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266569;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p4hI9ITDnSWdYctlJTNURO8mgtHYy68kWmoZjQ59Djo=;
	b=5FV8OnWc1xx8HTdOv8UeA47/RZPZZ8Bk6WPc8FkHfSpZL+wdF+edJ4yPku1NTmrfLnc4
	 QpBruVMNKMCvT3s4cIuamJJb9rSOgjDD0/3Vpq0SL6cCdxPiTF1ntZcwdaOCOo2jz3plX
	 2LdEV8uP9hAHYA5te/ZlAMfQIjoA7aC0jY6snqa3632F0dPxyL6+B6jiMIjqWXLdWNmAw
	 jEJF4GjQuMreIYkhoGcBorjtXrcctR8093OIDiTQhE0C20RYnaHOS363IEWZz6y9Mov49
	 JBC9R7nsMfdSSMI3fa++JG966mXoE67PtOYDvGinXOEF5Sp4rs3/GKOff0EbXHkoaiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=blsysGHn;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9BC060A2626
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9BC060A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=blsysGHn
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C1FCE1476;
	Mon, 14 Dec 2026 08:42:45 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0F5113F628;
	Mon, 14 Dec 2026 08:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266568; bh=i2cltmateJWSW0NaoNqPzlOOtq3O8T/JzYtR8BfXnDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=blsysGHnP8vJrz0PSXqcC1t6RUQxeoohdnTMVypprb26Vy2hAaZMHydXhzag36FGE
	 g6mOWIR+2UuzniR2zSaGHBzl5JptmW0ZXtsQnN0FHdY9yPvH0DmpbWwyB4Nf8xEB/J
	 MFzzZrzfFf5YXGWxMT2G6bZE3r8ZjQXYo8Q0bcTw=
From: Ryan Roberts <ryan.roberts@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org
Subject: [PATCH v1 13/14] mm: Document the TLB invalidation requirement for set_ptes()
Date: Mon, 14 Dec 2026 16:41:53 +0000
Message-ID: <20261214164156.176202-14-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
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

Non-present entries can still have cached translations. Document the
caller's responsibility to complete the required TLB invalidation before
installing a replacement on architectures that require
break-before-make.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/arm64/mm/contpte.c | 5 ++---
 include/linux/pgtable.h | 4 +++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/mm/contpte.c b/arch/arm64/mm/contpte.c
index fc5ee8c0dd04..bf31c5a03b85 100644
--- a/arch/arm64/mm/contpte.c
+++ b/arch/arm64/mm/contpte.c
@@ -453,9 +453,8 @@ void contpte_set_ptes(struct mm_struct *mm, unsigned long addr,
 	pgprot_t prot;
 
 	/*
-	 * The set_ptes() spec guarantees that when nr > 1, the initial state of
-	 * all ptes is not-present. Therefore we never need to unfold or
-	 * otherwise invalidate a range before we set the new ptes.
+	 * The destination PTEs must be non-present. The caller handles any
+	 * TLB invalidation required before installing the new layout.
 	 *
 	 * For present-invalid PTEs, preserve PTE_CONT for whole blocks so later
 	 * updates can invalidate any stale contiguous TLB entries. Create new
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 231567806650..7193790f4362 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -450,7 +450,9 @@ static inline pte_t pte_advance_pfn(pte_t pte, unsigned long nr)
  *
  * When nr==1, initial state of pte may be present or not present, and new state
  * may be present or not present. When nr>1, initial state of all ptes must be
- * not present, and new state must be present.
+ * not present, and new state must be present. On architectures that require
+ * break-before-make, the caller must ensure that any TLB invalidation required
+ * for the replacement has completed before calling set_ptes().
  *
  * May be overridden by the architecture, or the architecture can define
  * set_pte() and PFN_PTE_SHIFT.
-- 
2.43.0

