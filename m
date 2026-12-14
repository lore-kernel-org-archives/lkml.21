Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266533;
	b=C0exKhzcgIive3sMzGGKghJQYOAeqGFiNxGXUoAF8LKly++U9OrI0IuILPhiU9nod+kD
	 QrUVV1IckIzH+YRgDSMNdzddc4Ev5e1cuOOfYsFgJ2z9qbEZiEkVp4KliILuuy/SIrHcP
	 8TzRLs4KEYpIzNPM+49OYxxg3a/jGO8XeicMTgp1tNRKto7RPvPAzqWyEZ+F7Xg0771Xj
	 gwL+ag4Safa0qPCeDpgMLcGBZLHDyRpTlKvIEw6Hn2VN0agoh7cy/14WgFmCqvxczgeEy
	 YtEgNnOsW0aDXZNjOwrIB6GPYHxGb2ve2kw8LUy1MNAlVD+3sSiozQMDx9CblaPUsvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266533;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5Pg71PXyOuBv6TDJlTwIe1GhI+NYLJtCPC4EY902Je0=;
	b=TKW4zX5NzVS+C9jRKOo16jGNzFriOXRHcPNGfvGzBhKa381DeOYVOqBqk+ZG1B0n15vK
	 1TLO1BStExFjOVHAVRzfkdFFl8TyiyXGTdzDaKyeg4tzJ4AMj2JdccgE4CVL6YvR6bnVt
	 z6yPLTqFheTciNMgiMe3Gj3K3MIK0oz2oHfPGmlT4pzAEST4ZE+SZ2jFdTNE46IaooJ8O
	 8QW1k0VvJ+KE/DzXwas7faytNDXbpMoVAjMEVrSerEZhXss+riQoc6d8XTB/SMHqcwhe+
	 LLMXKerWmisx7fjZ7V2tHrOyhFtOfSWmrwVwCru1rjPBOEEcbqj0/AH29bs6LtxBGfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fIpciO7Z;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8A0C606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8A0C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fIpciO7Z
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 23AA51476;
	Mon, 14 Dec 2026 08:42:09 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 649B83F628;
	Mon, 14 Dec 2026 08:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266531; bh=kSqs0Mf2uJQzHnSx6nrecdxev56AJOS7rzfTzT/fyM0=;
	h=From:To:Cc:Subject:Date:From;
	b=fIpciO7Z5Fqyf1RIsOsihJnPgQsDhQvrvBCWMg5tzKr3nqZ908YtZlhwhcdazEYwR
	 OYJNUc9Yq6rtxuYk51FB4fsWeQko9mJPLXCkEA1ouyoUVoQa1lmeSpiwAOZEF8eT4s
	 wYw4SJ3K3u1d4Y0Z7hDZ7FgTPtG4miKtnJPpx3K4=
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
Subject: [PATCH v1 00/14] arm64 BBM Violation Fixes
Date: Mon, 14 Dec 2026 16:41:40 +0000
Message-ID: <20261214164156.176202-1-ryan.roberts@arm.com>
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

Hi All,

This series fixes some races where arm64 break-before-make requirements could be
violated. The first 2 patches are also relevant for other architectures.

Patches 1-2:
  Fix races that could lead to different CPUs concurrently having a translation
  for a VA to different PAs for a transient period. This could cause writes to
  "get lost" if an older write in program order goes to the new address, and a
  newer write goes to the old address. I expect all arches are affected.

Patches 3-9:
  Due to mmu_gather, a TLB invalidation may be deferred until after the
  corresponding PTL has been released. This enables various races where a PTE
  can be repopulated before the old translation was invalidated. But arm64
  requires break-before-make (BBM) if the OA of the old and new mappings differ
  - even when the old and new mappings are the same size. (see R_WHZWS, Arm ARM
  DDI 0487 M.c, D8.17.1). These patches defeat these various races by
  synchronizing against pending flushes at opportune points, if the architecture
  requires it.

  I initially tried burying this in arm64's set_ptes(), but it introduces
  circular dependencies since there are a number of cases where set_ptes() is
  called while inside a mmu_gather section. I tried working around that but
  didn't manage to resolve all the performance regressions.

  So I ended up introducing sync_tlb_flush_for_bbm[_range](). The upside is that
  it removes the circular dependencies, we only do the check (and conditional
  flush) on paths where it really is needed, and since it takes a vma, we can
  optimize by tracking pending flushes per-vma. The downside is that the calls
  need to be sprinkled through the core-mm.

Patches 10-14:
  Fix races that could lead to both a page translation and a contpte translation
  being present in the TLB at the same time, which is not allowed for HW that
  does not support BBML3.

I've tried to make the actual fixes as small as I could to ease backporting,
then I'm introducing extra patches for upstream only, to reduce performance
impact.

mm kselftests all run and pass. I've run it through our Fastpath performance
system and I don't see any regressions.

Applies on top of today's MM integration tree's for-next branch.

Thanks,
Ryan


Ryan Roberts (14):
  mm/migrate_device: flush the TLB before dropping the PTL to split a
    folio
  mm/userfaultfd: flush pending reclaim batch before filling private
    shmem PTEs
  mm: synchronize pending TLB flushes before installing page tables
  mm: synchronize pending TLB flushes before installing fault mappings
  mm/hugetlb: synchronize pending TLB flushes before filling huge PTEs
  mm/userfaultfd: synchronize pending TLB flushes at fill and move
    destinations
  mm/migrate_device: synchronize pending TLB flushes before filling an
    empty entry
  arm64: enable TLB flush synchronization for break-before-make
  mm: Track pending mmu_gather flushes per-VMA for break-before-make
  mm: Introduce restore_ptes() for reclaim rollback
  arm64/mm: Preserve contiguous PTE layout on reclaim rollback
  arm64/mm: Preserve contiguous PTE layout across protection changes
  mm: Document the TLB invalidation requirement for set_ptes()
  arm64: Skip redundant BBM flushes for full-range protection commits

 arch/Kconfig                      | 11 ++++++
 arch/arm64/Kconfig                |  1 +
 arch/arm64/include/asm/pgtable.h  | 38 +++++++++++++++-----
 arch/arm64/mm/contpte.c           | 34 +++++++++++++-----
 arch/arm64/mm/mmu.c               | 40 +++++++++++++++++++--
 include/asm-generic/tlb.h         | 25 +++++++++++++
 include/linux/mm_inline.h         | 60 +++++++++++++++++++++++++++++++
 include/linux/mm_types.h          |  3 ++
 include/linux/pgtable.h           | 34 ++++++++++++++++--
 mm/huge_memory.c                  |  5 +++
 mm/hugetlb.c                      |  4 ++-
 mm/internal.h                     |  5 +--
 mm/memory.c                       | 19 ++++++----
 mm/migrate_device.c               | 31 ++++++++--------
 mm/mmu_gather.c                   | 11 ++++++
 mm/mprotect.c                     | 18 ++++++----
 mm/rmap.c                         | 13 +++++--
 mm/userfaultfd.c                  | 25 +++++++++++--
 mm/vma_exec.c                     |  2 +-
 mm/vma_init.c                     |  3 ++
 tools/testing/vma/include/stubs.h |  4 +++
 21 files changed, 325 insertions(+), 61 deletions(-)

--
2.43.0

