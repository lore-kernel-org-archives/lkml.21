Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482559;
	b=ud5P9spU1VMiFHlgA2qnZjo6xdF0FDgBmzLqcNE2GQRayPgOvVeQWlBSdBdSL58Kc3Uq
	 6f/S/KqZZNMQ7ipsNJxthdHEwsMpoSebp8KYxoLnapMSZualpOTJR8J0SdaLGImWzfIJ0
	 55ORi1A4DE2dLy5vXoVDvoq7meEZxQKm56s0jvNJgELFkU7deMWt54daeACjarOU3XwHv
	 r1XYsuD1RGE+e0NM7EzhYnKUVI91wxvLaPAZN1wUHht8uzNgAl0SMYs/xcpScvlwIhgF6
	 A9AraS2gga041bhmup6byXMrNMUyEz85zUq9Dsky5KcU6so9WaXtk+U8fi0UIshtLWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482559;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=W2lmNDUVB47NSm6WhU/Bmfia8hOsGmw6dANMO87T8m8=;
	b=CSdqqwYfdeRfaGv+PcBk5Vy4E5o0a4hbxyIhvhPw5TNNJamru9/iWgJojzzi42l6TbDw
	 vXcpNmptLr7mAx0maSS3e6f0W530zAO1SmSl6497jtB1tLTLD0Y+asVz/mo3+Foo/+a0r
	 E+InAP7GM1LIsfNCKLeGAHzAWQi+ljACRDsClgOJLmB8Dkgo9JuOK4vsV5r96/eEbyGPU
	 umicLqsRwddDE79/ui/g8Tr/X1s+rAwnHHPUGJqlTbJ7L2YFn+PF/RxI9SinTVuFuHxEr
	 litg9CLVDVXVEDiGk2Z1eKaud6KZwLz5QOXAW9YZk3z4B4JLBcH3O5Il576TtwwCQDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gGpkF2me;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fDTW6jk8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC14606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC14606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gGpkF2me;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fDTW6jk8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482557;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=W2lmNDUVB47NSm6WhU/Bmfia8hOsGmw6dANMO87T8m8=;
	b=gGpkF2me/50/hyK2k/esWNWRM9Gg4vWzRzvDPCFuDZmpVc+lN+LfbMl6FymmBFZTBXL1cE
	XnHWngqbq3+2mlhq48seR9Nz8+l97+FZbBPkc7X5zLUB88Sp1a39nR6OWWunmwXoOveYFe
	/z1zc9YBnvGjpA7i8x6c9Pqqmt1xmko=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-99-XLk4HXeDPSu3xXbHArWNPg-1; Thu, 17 Dec 2026 04:42:34 +0000
X-MC-Unique: XLk4HXeDPSu3xXbHArWNPg-1
X-Mimecast-MFC-AGG-ID: XLk4HXeDPSu3xXbHArWNPg_1797482553
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5be4b14ffd6so458925e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797482553; x=1798087353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2lmNDUVB47NSm6WhU/Bmfia8hOsGmw6dANMO87T8m8=;
        b=fDTW6jk8V45j0aG+rNvaT0la+TNxUO2qAPO5JUNnqMwoQF7lFnxKuj0QbgMvW+h1kQ
         P5iSGDCLp8767yfefZ/kpf6KPT0+0XfZQK73JMYinkTaiSAlJYmvhIVvoC4nmGNyaSrD
         dhikMm5bWQKbC8Yqs69TIcKlfJIVUl2zoIZEGH5Hi4goeX+vdw/SfBzCRMDdO9Egi7jJ
         xkcGHATx2CSKGcdvJP6dBhwMjsTNrXjBwpE6I/X1jnJTklAoPzxrNBFmWDREqfn+HsTF
         iSuDTm04sGP0WMWnE69yb+IaiE3I3hg/RAFiA0FHIi91yhxfOC9KuWj03qXuEaZyRWWu
         LW5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482553; x=1798087353;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W2lmNDUVB47NSm6WhU/Bmfia8hOsGmw6dANMO87T8m8=;
        b=K2Q9IieAuOeabHMRB8fkH+PDKVtp3ZR1zeeS+jx9n+TrMwXscZq1Z3bhkAlJ+8zgTl
         EAJ537VE9/waO7QzU24sMdOzdgBmV2MNVtRAnVoc85KsPTwqZ3QmKgHg5pIcVxAYNTNy
         7TJOgFo2qqmGA1wtP9wA00AZ1IZxq0Lmyjt+PGS8fr/IDjl4zqnUpyH3L3XSCeUkrkGg
         qeQ9q2sONxXHBAir5db8ByXafcRUuv+VBeaeFxCd6XOSPOG/uuhtQG+7e5nPDf6VW6tA
         YsKF9F4Ppfvctn2qcLKgR1gIndDAm76DtsPe/D6MnsDqIJYixPUPedZAjUYkXxJQIGrh
         Y/rQ==
X-Forwarded-Encrypted: i=1; AL+hErFA2GS9Xunfz+KKMjQBhz9mWs4dVSTGJ8JS8xXlZoHI/X8y9CGwtmGKYnPpGaaws5nvAWBlr/VnygEolyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHL4Me8k6l0IrGEqRxsSBDr2MZJxDZcJO9zhOZsDKNBx1YU5x1
	CCbe9oCBrkfHzfRx7jZ+5l3NUZh3Uyy1ignyNFmCHStE40RPEutpsZoWUfcRAksTJtktt1+Grpi
	yjeFAcJn8ukFbaZvzCeSsgrBWknem12YVI9qtoqvFivndhh85R/TCpgFY44a/8Z4b
X-Gm-Gg: AZFdTZck52qqJpuyyKbwzIj0KPJgRikpk9jGP/7Uo+via4AB1LEC8hD8iJx4JktrWAj
	9MqP3yxuDSUPD18mACDbdKEuEnN95QRISPdELBk3UbLObkpgb4ykice9ZP4HQNX3jbSEkVDIcCa
	WuYyLzCJ2W5ETdEtAA6nkpXK6Dz8T3Izqebiz4ESZEleVPnvMS2BdbPBuWKpTs5DN8qxbTSe5MQ
	R0uuZOdw4JYhnlnoHRclWUnCgFhUnj2nUPrZrpeJ68n6TUBJZPmUNA+V5UyA9gCvWOX8p8UGXiF
	KP0bgzq7ynq0THYWsLPX7RjGOQPEQk5XO9bZsC56fP/YIsteSbGeh2gfeX4DE9ZFTGFIdL20qMH
	XwvyMRa0784Mh+JGTW5USaZF1cZESf0XHEkPPRO9+hNEGBKzhfGoS3yr/Hj743GF6EXrko7gEJu
	9PIaO7
X-Received: by 2002:a05:6512:1089:b0:5c3:9795:cc8f with SMTP id 2adb3069b0e04-5c555586b42mr437917e87.18.1797482552588;
        Wed, 16 Dec 2026 20:42:32 -0800 (PST)
X-Received: by 2002:a05:6512:1089:b0:5c3:9795:cc8f with SMTP id 2adb3069b0e04-5c555586b42mr437896e87.18.1797482551939;
        Wed, 16 Dec 2026 20:42:31 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:42:30 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 00/19] migrate on fault for device pages
Date: Thu, 17 Dec 2026 06:41:49 +0200
Message-ID: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Mika Penttilä <mpenttil@redhat.com>

Currently, the way device page faulting and migration works is not
optimal, if you want to do both fault handling and migration at once.

Being able to migrate not present pages (or pages mapped with incorrect
permissions, eg. COW) to the GPU requires doing either of the following
sequences:

1. hmm_range_fault() - fault in non-present pages with correct
   permissions, etc.
2. migrate_vma_*() - migrate the pages

Or:

1. migrate_vma_*() - migrate present pages
2. If non-present pages detected by migrate_vma_*():
   a) call hmm_range_fault() to fault pages in
   b) call migrate_vma_*() again to migrate now present pages

The problem with the first sequence is that you always have to do two
page walks even when most of the time the pages are present or zero page
mappings so the common case takes a performance hit.

The second sequence is better for the common case, but far worse if
pages aren't present because now you have to walk the page tables three
times (once to find the page is not present, once so hmm_range_fault()
can find a non-present page to fault in and once again to setup
the migration).

It is also tricky to code correctly. Today, drivers such as Xe implement
migrate-on-fault through multiple HMM page-table walks and migrate_vma
calls. This requires additional presence checks, range-size adjustments,
and retries to handle non-present pages, partial migration collection,
and concurrent page-table changes. The resulting complexity and repeated
walks are consequences of the missing MM primitive. This series allows
faults to be resolved and pages collected for migration in a single
walk, simplifying the implementation and reducing the race windows
between separate operations. One page table walk could cost over 1000
cpu cycles on x86-64, which is a significant hit.

We should be able to walk the page table once, faulting pages in as
required and replacing them with migration entries if requested. The
current collector can't fault in, so add an HMM based collector that
collects as the current one does, and additionally faults in if asked.

Add a new flag to HMM APIs, HMM_PFN_REQ_MIGRATE, which asks
hmm_range_fault() to prepare the pages for migration during fault
handling (migrate on fault, MOF below). migrate_vma_setup() collects
through the same walk, without faulting. An extra benefit is that
migrate_vma.vma gets populated by the walk, so it doesn't need to be
looked up separately.

Collecting into the address-indexed hmm_pfns array, with stale entries
rolled back when a range is walked again, also removes a class of
problems in the current collector, where a racing MADV_DONTNEED can make
the append-style collecting arrays overrun. Errors don't leave anything
collected: hmm_range_fault() releases what it collected before
returning one.

Without faulting: migrate_vma_setup()
-------------------------------------

migrate_vma_setup() collects through the new walk without faulting, and
collects the same pages as the current collector, except where
collecting is unsafe, can't work or can't reach device memory:

  - only anonymous folios are collected: file folios, which could only
    move to system memory, are not, and a shared vma or a file vma
    without an anon_vma is walked without collecting
  - KSM folios are not collected
  - device coherent large folios are neither split nor migrated
  - holes of userfaultfd missing-mode vmas are not collected, and a
    uffd-wp protected zero page is kept
  - a large folio that is busy (trylock fails) is skipped instead of
    split

So cpages can be lower than before in those cases. It can also be
higher: a large folio that can't be split no longer ends the walk of its
pmd range, the rest of the range is still collected.

With faulting: hmm_range_fault() and HMM_PFN_REQ_MIGRATE
-------------------------------------------------------

A migrating hmm_range_fault() call faults what the requested access
needs and collects in the same walk: before collecting anything in a pte
table, it faults what that table needs in one pass. It doesn't fault
where that is unsafe or unneeded:

  - not while it holds collected folios: the fault could wait for a lock
    held by a task that is itself waiting for those folios (e.g. another
    driver's migrate_to_ram()); the entries are left for the caller to
    retry
  - not the caller's own device private pages, which are reported or
    collected as they are
  - not empty entries or the zero page of an anonymous vma, which are
    collected as holes

and a write-faulting migration never collects a read-only page (e.g.
COW shared): it is faulted for write first. REQ_FAULT | REQ_WRITE on a
vma without VM_WRITE fails with -EPERM. A vma where nothing can be
collected (shared, or file backed without an anon_vma) is walked as by a
plain hmm_range_fault().

Some cases take more than one call:

  - splitting a THP with an mmu interval notifier makes the walk stale:
    it splits what it finds, faulting and collecting nothing more, and
    returns -EBUSY once; the caller retries
  - a fault that invalidates the range (e.g. breaking COW) makes the
    call return -EBUSY; the retry collects
  - a page that needs a fault past entries collected in an earlier pte
    table is left for the next call; a device fault handler retries
    until the range is writable, as the selftest does

Performance
-----------

Measured with a test_hmm benchmark (not part of this series, at
https://github.com/mjp111/kernel/commit/v19-mof-bench) in an
x86-64 VM: a write migration of 16-256 MB in 64-page chunks, each chunk
redone until all of it is on the device and writable, checked the way a
driver can (from the walks and one notifier sequence, not by looking
into the device). Median of 15 runs, without data copy, to isolate what
the series changes: walks, collection and retries (real copies are DMA).
The two sequences at the start of this letter, sequence 1
(hmm_range_fault() then migrate_vma_*()) and sequence 2
(migrate_vma_*(), then hmm_range_fault() and migrate_vma_*() again),
each under one mmap lock hold, against MOF; how much less time MOF
takes:

  case                                     sequence 1   sequence 2
  present, writable pages                  1.5%         ~0
  unpopulated memory (never written)       61%          ~0
  COW shared after fork(), child running   ~0           39%
  another thread keeps forking             ~0           22-27%
  busy: fork + MADV_DONTNEED + writes      10-34%       26-50%
  threads MADV_DONTNEED and write pages    ~0           ~0

Each sequence loses in a common case: sequence 1 faults in and zeroes
every page of unpopulated memory, then migrates it (on a real device
also copying the zeroes over the bus); sequence 2 collects read-only
pages it can't use and needs another round. Which case a range is in
isn't known before walking it, and one range can hold both; MOF
handles each entry as it finds it. Drivers also usually look up the
pages to map with another hmm_range_fault() after migrating (e.g. Xe's
drm_gpusvm_get_pages()); MOF already returns them.

With hmm-tests' benchmark_thp_migration, migrate_vma_setup() through the
new walk is on par with the old collector to device memory, and 1.5x
faster back to system memory with THPs (same test_hmm invalidation
rules).

Testing
-------

Tested in an x86-64 VM with the HMM test device, passing the selftests,
which now also cover migrate on fault with COW shared pages and a second
mirror of the same device. Checked for regressions with the existing
migrate_vma_setup() tests.

For nouveau migrate on fault the test harness was: Fedora 44, Mesa
Rusticl, and a fine-grained-system-SVM OpenCL program, on a Pascal
GP102 (GTX 1080 Ti). The program passes a plain malloc pointer (64
pages, array of integers) to the GPU, increments each element on the
GPU, and verifies the result on the CPU, so it drives both directions
of migration. It was run repeatedly with and without SVM_BIND
migration, the latter with svm_migrate_on_fault=1 (over 50 runs).

The series was also checked locally with AI review (sashiko), for both
the existing non-faulting flows and the new faulting ones.

nouveau
-------

Patches 15-19 add a real user of HMM_PFN_REQ_MIGRATE: migrate on fault
for nouveau SVM, which is experimental (DRM_NOUVEAU_SVM). It is opt-in
with the svm_migrate_on_fault module parameter, default off, latched per
process when it sets up SVM. Migrate on fault makes pages land in VRAM,
and get copied back, much more often, which exposed pre-existing
problems in the nouveau SVM code that these patches fix:

  - 15 serializes the users of the shared TTM copy channel
  - 16 keeps the channel's pushbuffer clamped when a GPFIFO wait times
    out, so later pushes aren't silently dropped (an nvif fix)
  - 17 makes migrate_to_ram() commit only a confirmed copy, queuing the
    copy and its fence under one hold of the channel lock
  - 18 stops a second SVM address space on the same mm from keeping
    GPU mappings of pages migrated away

Known limits are documented where they apply: faults are replayed once
per migrated page, and the replay is global, so waiting warps fault
again (3.6 times the fault buffer entries in testing, collapsing into
about the same handled faults; one replay per batch is left for later);
a copy that can't be confirmed leaks its destination rather than freeing
a page the engine may still write (a GPU in that state needs a reset);
and two nvkm limits shared with nouveau_range_fault() are left for
separate fixes (an address space with migrate on fault maps 4 KiB GPU
pages only, so it doesn't hit the small-unmap one).

Changes in v19:
  - collector: no faulting while collected folios are held, so what a
    pte table needs is faulted in one pass before collecting in it;
    empty entries and the zero page collected as holes; a write-faulting
    migration doesn't collect read-only pages; TLB flushes batched over
    the cleared range; busy large folios skipped under the PTL; a folio
    that fails to split left as reported, the walk going on; KSM folios
    not collected; device coherent large folios never split or migrated;
    a uffd protected zero page kept also when protected after collection
    (06, 07)
  - once the walk is stale (a split with a notifier) only splitting
    continues, without faults, and the walk returns -EBUSY once (06, 07)
  - a migrating fault that doesn't start past the previous one ends the
    call with -EBUSY, the caller retrying with the mmap lock dropped
    (03, 06)
  - a shared vma, or a file vma without an anon_vma, is walked as
    without migration: no invalidation, nothing collected (06)
  - pmd lock only for huge or non-present pmds; pfn entries of a huge
    pmd written after the lock is dropped (04, 07)
  - on error nothing stays collected, released after the invalidation
    ends; the release comes with collection (06)
  - -EPERM for a faulting write migration on a read-only vma (03)
  - dropped MIGRATE_VMA_FAULT and MIGRATE_VMA_WRITE, which had no
    in-tree users (09)
  - Documentation/mm/hmm.rst: the driver's notifier must skip its own
    MIGRATE invalidation; a change found before mapping means the
    migration is committed but not mapped (14)
  - lib/test_hmm: fixed invalidating one page past the range (10), and
    a dmirror now skips only its own MIGRATE invalidations (11); new
    selftests for a second mirror (12) and for COW shared pages (13)
  - nouveau: copy channel users serialized (15), the pushbuffer kept
    clamped on a GPFIFO wait timeout (16), migrate_to_ram() commits only
    a confirmed copy, with the copy and its fence under one hold of the
    channel lock (17), per address space MIGRATE skip (18); migrate on
    fault reworked: VRAM pool grown asynchronously (no chunk allocation
    under the mmap lock), the copy channel only tried from the fault
    path, ring space for the copies and fence reserved before queuing (a
    ring still full after the channel's timeout turns migrate on fault
    off), GPU mapping cleared before the copy, 4 KiB GPU pages in
    address spaces with migrate on fault, the source mapped
    DMA_TO_DEVICE, pool growth stopped before the fault worker on
    teardown and suspend, fallback to nouveau_range_fault() only when it
    can help, the policy latched per address space, documented in
    Documentation/gpu/nouveau.rst (19)

Answers to sashiko's concerns on v18:
https://sashiko.dev/#/patchset/20261201045531.3622535-1-mpenttil%40redhat.com

patch 09
  Q "are MIGRATE_VMA_FAULT and MIGRATE_VMA_WRITE needed when they have
  no in-tree users?"
  A Dropped in v19.

patch 14 (now 19)
  Q "Can nouveau_dmem_migrate_fault() race with TTM buffer moves on the
  shared copy channel?"
  A TTM moves and the dmem copies now serialize on drm->ttm.chan_lock
  (patch 15).
  Q "When fret is non-zero, does aborting the migration leave the
  DMA-mapped source system RAM folio unpinned while the copy engine may
  still be reading from it?"
  A On abort the copied source folios are kept as well.
  Q "This adds the nouveau.svm_migrate_on_fault module parameter without
  an entry in Documentation/admin-guide/kernel-parameters.txt (or
  Documentation/gpu/nouveau.rst)"
  A Documented in Documentation/gpu/nouveau.rst.
  Q "Does a migrate-on-fault walk that splits a PTE-mapped large folio
  self-invalidate its own mmu_interval_notifier?"
  A The walk now returns -EBUSY once it is stale, before anything is
  copied, and the fault is retried.

Link to v18:
https://lore.kernel.org/linux-mm/20261201045531.3622535-1-mpenttil@redhat.com/

Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: Leon Romanovsky <leonro@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Lyude Paul <lyude@redhat.com>
Cc: Danilo Krummrich <dakr@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>

Mika Penttilä (19):
  mm/Kconfig: changes for migrate on fault for device pages
  mm: add helper to convert HMM pfn to migrate pfn
  mm/hmm: preparations for HMM to participate in migration
  mm/hmm: do the plumbing for HMM to participate in migration
  mm/hmm: implement rollback for device page migration in HMM pagewalk
  mm/hmm: migrate collection in HMM pagewalk - pte level
  mm/hmm: migrate collection in HMM pagewalk - pmd level
  mm/hmm: add lazy MMU mode support for migration in HMM pagewalk
  mm: enable device page migration from HMM pagewalk
  lib/test_hmm: don't invalidate the page past the end of the range
  lib/test_hmm: skip only a dmirror's own MIGRATE invalidations
  selftests/mm: hmm-tests: read through a second mirror after fault back
  lib/test_hmm: add a new testcase for the migrate on fault
  Documentation/mm/hmm: document migration through hmm_range_fault()
  drm/nouveau: serialize the copy channel users
  drm/nouveau/nvif: keep the pushbuffer clamped on a GPFIFO wait timeout
  drm/nouveau/dmem: commit migrate_to_ram() only after the copy is
    confirmed
  drm/nouveau/svm: skip only the migrating svmm's own MIGRATE
    invalidations
  drm/nouveau/svm: add support for migrate on fault

 Documentation/gpu/nouveau.rst                |   13 +
 Documentation/mm/hmm.rst                     |  136 +-
 arch/powerpc/include/asm/book3s/64/pgtable.h |    2 +-
 drivers/gpu/drm/drm_pagemap.c                |    2 +-
 drivers/gpu/drm/nouveau/nouveau_bo.c         |   36 +-
 drivers/gpu/drm/nouveau/nouveau_dmem.c       |  777 ++++++-
 drivers/gpu/drm/nouveau/nouveau_dmem.h       |   19 +
 drivers/gpu/drm/nouveau/nouveau_drm.c        |   12 +-
 drivers/gpu/drm/nouveau/nouveau_drv.h        |    9 +
 drivers/gpu/drm/nouveau/nouveau_fence.c      |    7 +
 drivers/gpu/drm/nouveau/nouveau_svm.c        |  204 +-
 drivers/gpu/drm/nouveau/nouveau_svm.h        |   22 +
 drivers/gpu/drm/nouveau/nouveau_ttm.c        |    1 +
 drivers/gpu/drm/nouveau/nvif/chan.c          |    8 +-
 include/linux/hmm.h                          |   42 +-
 include/linux/migrate.h                      |   88 +-
 include/linux/mmu_notifier.h                 |    7 +-
 lib/test_hmm.c                               |  291 ++-
 lib/test_hmm_uapi.h                          |   22 +-
 mm/Kconfig                                   |    1 +
 mm/hmm.c                                     | 2008 ++++++++++++++++--
 mm/migrate_device.c                          |  622 +-----
 tools/testing/selftests/mm/hmm-tests.c       |  318 +++
 23 files changed, 3774 insertions(+), 873 deletions(-)

drm-tip
base-commit: 7bc395bf8abeb9ec31bb60b5c7767c6d40523b11
-- 
2.55.0

