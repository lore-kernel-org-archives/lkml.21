Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317818;
	b=rPhk7HI5vn2K+yKzhhgMEXjrvuN1Uo4Vn7M76oCB4WfZAaSUyPma3Z+51joD2DAwqfgl
	 MWou16A+fuIAhNqxKOKP49La5QZH7D40azYyDr+HTd/2JNZ+WC4RFXDKuOjNQz7K2qoor
	 w5n8ZpQQOJ4ACBQJFUEuc/ntm3UvaYkDD8405b9yW4b4R75ufcRNaDMRK/pNT8eNo7pYr
	 dbGD13zHMuNKDZ9zzoapac3asFFY4ZAmUqYaZjvPB6Fs+voGiyXjZQ0jy9O+NpzRaXNn+
	 tbckiqjP8wVR3U+UJKS6M5Clj1ByWr5KzpNA7FdlH2Z2wSyBztJDtaz4JICUe+1Tzqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317818;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1Bj16xb1cFACCrZSB8l3qRJQ4v/ZekTcTJj0QAijPLg=;
	b=isxlg1J1U1B7xbsB4wfLiRmi47avze8IkDh2UoXA/waFkBpAnpVAATpAJdIvx/Bxg92A
	 56OEKRJekiodJdLgqnaxyebjSDFm1WEO96GAs3lIjEZjtO3HKfTcRF3oUovN21vmCAA6H
	 K2dx6Xi1Rf41kDGSrCd9DaauSfqKoyStZ6SXXq7Zyf5SXyzrgM6MpXSn+aBE5t5eHHBvF
	 vvJTcW/IWhATr0fDittMOAevvl7tBYsddu7kYzaosOdzbhaBcIJOkklfHwyMbq9U0fZAs
	 lO43km88urCSQY0zE5LANkx5qQHBm7wWms+RocZlJRiQksHyNTj+nBHgtCQCgvDBb3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Oz7EAgjp;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60BCC606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60BCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Oz7EAgjp
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B53111477;
	Mon, 14 Dec 2026 22:56:54 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9E97B3F86F;
	Mon, 14 Dec 2026 22:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797317817; bh=mAJrTWh+KA6TIZlKJkqeg2Uvqb//ppCfWYcVassMmUA=;
	h=From:To:Cc:Subject:Date:From;
	b=Oz7EAgjp09ua8QMQSH5sgCeoLlTfEp8B9ctvXjM+zLl5Qgy16GBc/mk9qGeepNwwm
	 raFfr9wMsU5CJYtkX11AXGhJJiGw4X9WBvllRTDbvg2TmzvDy7JxQUbXBfGh/r7nXy
	 wKR4YjH96PqCCQbtEs7IyquHyBu9COKN7D0XxYVk=
From: Linu Cherian <linu.cherian@arm.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Zi Yan <ziy@nvidia.com>,
	=?UTF-8?q?Cenk=20Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
	linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 0/2] mm: Fix stale TLB entries during file faults
Date: Tue, 15 Dec 2026 12:26:34 +0530
Message-ID: <20261215065636.3559103-1-linu.cherian@arm.com>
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

  Hi,

  This series addresses two gaps in flushing stale TLB entries before
  installing mappings during file faults.

  The first patch fixes the arm64 CoW fault path. flush_tlb_page() uses
  a level-3 TTL hint, which may leave a stale level-2 block translation
  uninvalidated. Introduce flush_tlb_page_any_level(), using
  flush_tlb_range() on arm64 and retaining flush_tlb_page() elsewhere.

  The second patch extends pending-flush checks to non-CoW file-backed
  PTE and PMD installation. Overlapping invalidations can remove an
  already-unmapped folio from the page cache before the first
  invalidation's TLB flush completes. A subsequent fault can then
  install a different folio while stale translations remain.

  Testing on arm64 found no additional MM self-test failures and no
  performance regressions detected by our Fastpath performance system
  relative to the reference kernel.

Linu Cherian (2):
  mm/memory: Use a level-agnostic TLB flush for arm64 CoW faults
  mm/memory: Flush stale TLB entries before installing file folios

 arch/arm64/include/asm/tlbflush.h |  3 +++
 include/linux/pgtable.h           |  4 ++++
 mm/memory.c                       | 11 ++++++++++-
 3 files changed, 17 insertions(+), 1 deletion(-)

-- 
2.43.0

