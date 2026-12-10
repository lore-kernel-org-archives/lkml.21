Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873074;
	b=1WCara8ozz54Y616SMrETGOGyKX/FzQIXUzagailikSP0GQV7O8USx1j/KQcNqk2xuHS
	 qqg93/5XzPZoa4tj7XtfvsFMQzq5NjIDdB0cEyBSutdBLmmL2yQk+GQHXnNJjrHO6/6ki
	 ReWpvT2nzFVAxTDRKm0NmX7NZd8uW+CqNDL8Rx3AZly7+EOGj88y9PDkkIz9XEUcQKF1B
	 Cm9GKbCTjSE/ipK5h+VsbFDjh+Q4JMcs4MBniRELoK/7y2DsJb/toMCnah6cE5+KiZIZ+
	 3/qj0vgnerI1rB/hc4gqOrM4IxKE12YHUXBFsmFfvTAGCjQtAjrkUmEjU3u9hyGDOYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=vfb6gUMxKpsPw3O3FIWZkRWokyOhNbiQwGLuzFJ6MPo=;
	b=1zAxbCbMsExXg1QqrSQ6ON+sCRfpKZz39LYPLotCwVIp3GzaoFKdRC9nfLJMs8GXyfQY
	 sMTIlwyCr7uz7DfGDKCg9RNNcCI625s6edFKUrIGfsauUqOy4xVvpjlT4vwCSXCKaZNxr
	 w3WpRUUjEvKG9mnzZd2RN53viizNTqqEzTXDV+xAP4yE3jbt9UOtn/Y1xzohpp3xk9TnA
	 ZtUxuGir98Z7DrgBrQWgZwzao0pHhJ0zJhVC7SrqFUhyNgyivCVHO9iKt8ePMPXpYSJeX
	 YZYtI4Oa8tPNiolj1xz+onvTa6xe0AQTROdWYL+49YU6+WNCA6brW/1b6i0mo/xFFJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dWl3Zl0g;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833CF606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 833CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dWl3Zl0g
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso184748a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873073; x=1797477873; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vfb6gUMxKpsPw3O3FIWZkRWokyOhNbiQwGLuzFJ6MPo=;
        b=dWl3Zl0gARjYhZjtZXVFxLpZwo3ppF9TJwgvdBkLfOFArrP8wA712fWnNyfWbkv51X
         b9ApA7Sv77xRUDPjyBUBRu4G0wFKDjC0gbn/nFdpzr4jp8oDu3RzKJwlB/ekabLKyAl9
         MifMSs1YwKl2PZnQA4Y6sxkgFXGpJ+sB84BnK8VJOUT3qr/GkSu8Q8VPm/dtydq98/WG
         7vpn8+PchzAqswFTlD6JvWujgIa6zoQ+R2zLXJtj4HR8L452s9s9dOGWVdx+hfi4uu8d
         SWpKvNsuu42Zw9roK1+YQZ2D7BxrWSDO2uzaWgz01YgqJvoGzxZ2eVztVNiSc+njQ9s9
         d6hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873073; x=1797477873;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vfb6gUMxKpsPw3O3FIWZkRWokyOhNbiQwGLuzFJ6MPo=;
        b=VwPleaJqvZpdo8JmM3Z4SKkVftVUsetkBNbjCYvgr3emfZyQvQCZkR65qUjvRAdeIa
         lNfPIVRVtgnOAgSA+AZaFysPt2GQaFuq0G6uquwNjrzQY67jJb7bhLniziEyKZ0vyAdZ
         /1AdW9sg8PUQKEMLuWWKymAP3yrtQtekDUgF+CSu6wbuyHXaFSYsnQnEpxOV5mRweS6Z
         XHDI5YOkZsIy5zTIM5l73BA+mPU1b0YZnKwnGCaH0dlkh4fJu5qj1w/ZlyA9hmT1m5in
         2xOZfmGsYD6PwP99G6aG0wRmpa/TNn1Gc6J7wz8ekDP/NiVVJqX1y8viw1MwamyLYSJ2
         O6lA==
X-Forwarded-Encrypted: i=1; AL+hErHX4wicYh5jm3u67s3MM/BGA+58rBcxyurAKPxclrj0goaGvVez1UoZxYIzJWdgA5MBy9iPETb5C2O5O9Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uE38wUci9UCBJCBl7rD3N27hHXHg6BmxAxtD86rSzLIf7Xu2P7U
	47pcRNC6xong1jyijFF/2c+AiZOlmkpPMIHmHWiTF44qZUDYFYN+g90nQ88lEpWRXq59HSd5Dkc
	7k23sZhZB9y6K7oUroRpLCg==
X-Received: from pjzb5.prod.google.com ([2002:a17:90a:e385:b0:3b5:8d70:10ea])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:58ed:b0:3b4:fcba:8c53 with SMTP id 98e67ed59e1d1-3b86f6ce7dbmr4945848a91.21.1796873072581;
 Wed, 09 Dec 2026 19:24:32 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:08 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-1-jthoughton@google.com>
Subject: [PATCH v5 00/18] Another attempt at HVO support on arm64
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

Hi everyone,

This is v5 of the series to enable HVO on arm64.

This version of the series is based on mm-new (fb7215802075), which now
includes Muchun's "mm: Simplify HugeTLB vmemmap optimization code" v2.

I've uploaded the series here as well:
  http://github.com/48ca/linux hvo-v5

As with last time, the last 5 patches are optional, and I've tagged
them as RFC, as it's unclear if using the AF trick to do BBM-less block
-> table transitions is architecturally sound without BBML3. The patches
should be mergeable if it is in fact sound.

Changes since v4:

- Rebased onto Muchun's "mm: Simplify HugeTLB vmemmap optimization
  code" v2:

  - Patch 5: hugetlb_vmemmap_optimizable_size() is gone, so
    arch_supports_vmemmap_remap() is now checked in
    hugetlb_vmemmap_optimizable(), and also in
    hugetlb_vmemmap_optimize_folio(), which no longer checks the hstate.

  - Patch 6: hugetlb_vmemmap_optimize_folios() no longer skips
    already-optimized folios, so this patch now skips pre-HVOed bootmem
    folios in both passes itself. It also checks for an empty list
    before checking the hstate, which is NULL for nodes without bootmem
    folios. (Thanks Kefeng!) The checks before taking
    vmemmap_remap_rwsem that Sashiko asked for on v4 are now part of
    mm-new.

- Patches 2 and 4: flush the remapped range on error in
  vmemmap_remap_range() even when VMEMMAP_DEFER_TLB_FLUSH is set,
  instead of flushing in hugetlb_vmemmap_restore_folios() on any error.
  This avoids spurious flush_tlb_all() broadcasts when restore fails
  with -ENOMEM before modifying any PTEs. (internal Sashiko review)

- Patch 3: restoring a partially optimized folio no longer splits
  vmemmap PMDs that are still block mappings, as they cannot map the
  shared tail page. (internal Sashiko review)

- Patches 4 and 14: documented the return value and calling context of
  vmemmap_update_pte() and vmemmap_update_pmd(). (internal Sashiko
  review)

- Patch 11: HVO is not supported with 36-bit VAs, where the 16G
  memstart alignment needed for vmemmap optimization would waste half
  of the linear region. (internal Sashiko review)

- Patch 13 (selftest): enable HVO through the sysctl if it is disabled
  and writable instead of skipping, don't start workers whose /proc
  files are missing, avoid spinning in the hotplug worker when there
  are no removable memory blocks, fall back to full dmesg if the marker
  is missing, and add the fault injection and HVO default-on options to
  the mm selftest config. (internal Sashiko review)

- Patch 14 [RFC]: the generic vmemmap_update_pmd() is now only defined
  with CONFIG_MMU, fixing the build for CONFIG_MMU=n. (Sashiko)

I have not changed vmemmap_update_pte() to return void, as Muchun
suggested; please see my reply from v2[2]. I'd appreciate any thoughts
from the arm64 folks on this.

v4: https://lore.kernel.org/linux-mm/20261201150801.2239894-1-jthoughton@google.com/
v3: https://lore.kernel.org/linux-mm/20261122184453.2668189-1-jthoughton@google.com/
v2: https://lore.kernel.org/linux-mm/20261003002123.505555-1-jthoughton@google.com/
v1: https://lore.kernel.org/linux-mm/20260708031129.3503195-1-jthoughton@google.com/

Claude Opus 5.5 was used while drafting this version of the series.
Like the last versions, it was used to draft the selftests, and in this
version, it helped address review feedback.

Thanks!

And now for the rest of the background of these patches, updated from
v4's cover letter:

-- Background and Structure --

This patch series uses a trick with the Access Flag on CPUs that support
hardware update of the AF to update vmemmap page table entries without
introducing a time window where CPUs accessing the vmemmap might fault.

By avoiding faults, the HugeTLB vmemmap optimization (HVO) can be
implemented correctly on arm64 in a much more straightforward way than
previously attempted, most recently here[1] (please see [1] for a
breakdown of the other approaches attempted before).

For large-memory systems that allocate most of their available memory to
HugeTLB, HVO saves a huge amount of memory (1.5% of system memory).

This series has a few parts:
  1. Use LDCLR to clear the AF for PTEs (patch 1).
  2. Some preliminary HVO changes to support HVO on Arm (patches 2-7).
  3. arm64 changes to enable HVO (patches 8-11).
  4. Fault injection and a stress test (patches 12-13).
  5. Drop the BBML3 requirement for HVO (patches 14-18).

Part 5 is optional, and whether or not the claims it makes about the Arm
memory model are accurate is not 100% clear.

-- The AF trick --

The trick is that translations with the AF unset cannot be cached in the
TLB (see Rule R_DWZCQ in the Arm ARM), so they can be atomically updated
without needing a full break-before-make sequence.

So the PTE update sequence becomes:
  1. Atomically clear the AF on the existing PTE.
  2. Invalidate the TLB.
  3. cmpxchg the AF=0 PTE with the new PTE. If this fails, goto 1.

If there is a CPU on the system that does not support hardware access
flag updates, clearing the AF is problematic, as those CPUs might fault
on the vmemmap usage. Therefore, HVO compatibility checks all CPUs for
HW AF updates.

-- Application to HVO --

HVO relies on the following page table transitions:
  - When enabling HVO for a page, PMD block entries in the vmemmap are
    shattered into PMD table entries. The first vmemmap page of the
    folio is copied to a newly allocated page and remapped to it, and
    the remaining PTEs are remapped to a shared page of tail struct
    pages (that is, there is an OA change for every PTE).
  - When disabling HVO for a page, the PTEs that map the shared tail
    page are remapped to newly reallocated pages of struct pages. The
    PMD block -> table transition is not undone.

In part 3 of this series, I use the Access Flag trick to do the PTE
updates. We rely on BBML3 for the PMD block -> table transition.

In part 5, I re-use the Access Flag trick to do the PMD block -> table
transition without needing BBML3. For systems that support BBML3, the
logic is unchanged.

Because the in-place updates can fail (if the cmpxchg keeps losing the
race with hardware AF updates), HVO now handles failures at any point:
a failed optimization is rolled back, and if the rollback or a later
restore fails, the folio is left partially optimized (and remains marked
as such) rather than being freed with a broken vmemmap.

-- Late-onlining of CPUs that do not support HW AF --

HVO support is modeled as an early local CPU feature (called "BBM
through AF"). It is checked on every early CPU. If not all early CPUs
support the feature, attempts to HVO pages will fail, and the HVO sysctl
will be hidden. If it is enabled, late CPUs that do not support it are
rejected.

To avoid penalizing systems that have asymmetric support for
BBM-through-AF (i.e., HW AF, as BBML3 cannot be mismatched),
BBM-through-AF will check that HVO is in fact enabled.

Because BBM-through-AF needs to know if HVO will be enabled when CPU
features are detected, HVO cannot be dynamically enabled, hence the
patches that do this. (There are other ways to solve this, please see
v1).

-- Litmus test --

The following Herd litmus test demonstrates the PTE update routine:

  AArch64 TTDFaultlessUpdate
  Variant=vmsa
  TTHM=HA
  {
   uint64_t x=1;
   uint64_t y=2;
   [PTE(x)]=(oa:PA(x), af:1);
   0:X0=PTE(x); 1:X0=PTE(x);
   0:X1=x; 1:X1=x;
   pteval_t 0:X2=(oa:PA(x), af:0);
   pteval_t 0:X3=(oa:PA(y), af:1);
  }
   P0                | P1             ;
   LDR X4,[X0]       | L0:            ;
   MOV X5,X4         | LDR X2,[X1]    ;
   CAS X4,X2,[X0]    |                ;
   DSB ISHST         |                ;
   LSR X9,X1,#12     |                ;
   TLBI VAALE1IS,X9  |                ;
   DSB ISH           |                ;
   ISB               |                ;
   CAS X2,X3,[X0]    |                ;
  exists
    0:X5=0:X4 /\ (* First CAS must succeed *)
    (fault(P1:L0) \/ ~(1:X2=2 \/ 1:X2=1))

  (* This test should not contain "Warning-BBM-expected". *)

-- Testing --

I've tested this series with the included selftest, which stresses
the optimization, unoptimizing, and failure cases.

[1] https://lore.kernel.org/linux-arm-kernel/20241107202033.2721681-1-yuzhao@google.com/
[2] https://lore.kernel.org/linux-mm/CADrL8HWNaurYHGnpvC9qwr6bVU74YhhucCuhoVYcvqmSX+R6+Q@mail.gmail.com/

James Houghton (18):
  arm64/pgtable: Clear AF with LDCLR on supported systems
  hugetlb_vmemmap: Always flush TLB if needed upon PTE remapping
  hugetlb_vmemmap: Leave pages partially HVOed upon restore failure
  hugetlb_vmemmap: Use vmemmap_update_pte to update in-use PTEs
  hugetlb_vmemmap: Allow architectures to dynamically disallow HVO
  hugetlb: Optimize bootmem folios that were not pre-HVOed
  hugetlb_vmemmap: Allow architectures to make HVO enablement boot-time
    only
  arm64: Add bbm_through_af capability
  arm64: Implement vmemmap_update_pte using the AF trick
  arm64/mm: Align vmemmap to maximal folio size
  arm64: Support hugetlb vmemmap optimization
  hugetlb_vmemmap: Add fault injection for in-place vmemmap PTE updates
  selftests/mm: Add HugeTLB vmemmap optimization stress test
  hugetlb_vmemmap: Use vmemmap_update_pmd for replacing in-use PMDs
  arm64: Implement vmemmap_update_pmd using AF trick
  arm64: Drop BBML3 requirement for HVO
  hugetlb_vmemmap: Add fault injection for in-place vmemmap PMD splits
  selftests/mm: Add HVO pmd-split fault injection tests

 .../admin-guide/kernel-parameters.txt         |   2 +
 Documentation/admin-guide/sysctl/vm.rst       |   3 +
 .../fault-injection/fault-injection.rst       |   8 +
 arch/arm64/Kconfig                            |   2 +
 arch/arm64/include/asm/cpufeature.h           |   5 +
 arch/arm64/include/asm/pgalloc.h              |  61 +++
 arch/arm64/include/asm/pgtable.h              |  74 +++-
 arch/arm64/kernel/cpufeature.c                |  48 ++
 arch/arm64/mm/init.c                          |  18 +-
 arch/arm64/mm/mmu.c                           |   9 +
 arch/arm64/tools/cpucaps                      |   1 +
 fs/Kconfig                                    |   3 +-
 include/linux/pgalloc.h                       |  27 ++
 include/linux/pgtable.h                       |  43 ++
 lib/Kconfig.debug                             |   9 +
 mm/Kconfig                                    |   7 +
 mm/hugetlb.c                                  |   7 +
 mm/hugetlb_vmemmap.c                          | 191 ++++++--
 mm/hugetlb_vmemmap.h                          |   3 +
 tools/testing/selftests/mm/Makefile           |   2 +
 tools/testing/selftests/mm/config             |   4 +
 .../selftests/mm/hugetlb_vmemmap_stress.sh    | 412 ++++++++++++++++++
 .../selftests/mm/ksft_hugetlb_vmemmap.sh      |   4 +
 tools/testing/selftests/mm/run_vmtests.sh     |   4 +
 24 files changed, 906 insertions(+), 41 deletions(-)
 create mode 100755 tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
 create mode 100755 tools/testing/selftests/mm/ksft_hugetlb_vmemmap.sh


base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
-- 
2.56.1.987.g2ec0ab4260-goog

