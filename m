Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130756;
	b=3kyup6CjbSGhMfQpQjv8gqVmboYMuFHL43c1TRppsF1vSSi1xyTfnFHQie7DiAI+xUnr
	 Bf3rfno8kO/E3vu2JrpJynrVEkgv37vrVlc1uCWS4mQb2ga4qwOWXccgRvplN5KxDeSGc
	 Y0WSCZHui/NkyJD5IhAo0fYmoDtXZkt363ZdJGIfQmXe5sseZnevVwHa8ZqxCBiRczm5M
	 j3JFojD2xn7veggdfANzXjVNIC41yvGc6GVvQ/YhN56wIU00gVewpOrMossjf27KXrCuV
	 5B8Jd/HYSz1wY1fP6U7Hy5HS5nbR4p0y6SAlYP3GjDZqXE4IgoSuJm0NOF3YMOnhh+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J2yp0X1pujzo2Tf3ui83Lp1irJ6CQoaqvITejxDMpsg=;
	b=jQDJZQdz9hhSlGElvtg+pdgfIwIHrawFYVh+0YNlrC0GnLLvuySgFrRHD6mCkkXyJOhz
	 F1chIYOYUfN2O9XQX/vPFo5B4MPc05dPRCeB8o2e93tUNd8yLH+SlD/oI2CwnSOMu7YWz
	 EeP450GyfxPY2TYpiWcm9fZTzhVteMXL6A9iL6fV4/J8puRoTAXQ+KJJNLaE/JgD9nMsl
	 Vatm7uBHEXd1Do5BbCgxc46SSX6+j9ov6L3X9/ZHTXiP3rXqjmR61yKoB+eZtJhxKP5NY
	 88SUgvr1Istq9dUl3VnpACRQIPfP0Lo0PAmjjjXbkrT/T616Wgl7g636ljroj+mu91A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kp51DDhy;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FAF606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17FAF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kp51DDhy
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0d23553b1so8304805ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796130755; x=1796735555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J2yp0X1pujzo2Tf3ui83Lp1irJ6CQoaqvITejxDMpsg=;
        b=Kp51DDhyfE2OpzIeW2lcZ98qpA3MnKnQjNBynEeob4/hZNBLsRPVnV+v62ulBUfq41
         beMah0z/ep3KUagj+SgGCud6ljwAI1rFD0Q20cPx0Oc+stb+qRS5KNQfb+8QTGUPE7Qn
         9jIrmmoVtaFnB88H1piOxu/ZkuTlsw6eY76qK3H05hn/9o100zATk2WRb5QOy6pT8qAx
         sIdAr4nHtCaeqUZwdnHVSroOCg1jy0bycMrpl1hbvTZzzIog9oqJXyIaeVUviKjhxzv4
         GWf4wuVNOEwdMwK91R4zbw+IrHAOahqJZukaKWXD7QJNwa4hXDtifJfjqnrYbwy6nUa0
         s4MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130755; x=1796735555;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J2yp0X1pujzo2Tf3ui83Lp1irJ6CQoaqvITejxDMpsg=;
        b=YDaq9Xp9fP6cKlh5t4dmQ5mgHfPGmbU4Cm5twsg9tTyLo4d0R2kqH2PWte8WpGlAqJ
         WM0JATwlChd1MnGe5ntGU8/gZrnVztV3dn/JTke0NbJDuBuZbTYSx5gTFZAOixM7gWK7
         6WwCHJg1woZGdUxznyJKducBRlnjWIJtLe0qIKRo7LLcXOuMs6/nEm05BeHE60ZYMi2j
         w3hHkR9HDZHpCIk/Rioew75kHJ1y0opMysVKrMxKIJ25tS9mRZoyDe9C0v23rRvhKUVX
         fQkRaQ0EhD0lm0nDg8cVoZs07JwvJRhAjZ08+m/lHr2DpK+ikYovVElibE/pq/IdVFuX
         S6Jg==
X-Forwarded-Encrypted: i=1; AL+hErGn1yE3N5xEbHZD4rXbY9UOj8db13X0Ji0giRKwlXYvzQBErx6RNnquwk4oJbBpBCcvfKqsjNYdwk/GTm8=@vger.kernel.org
X-Gm-Message-State: APuU4Z83huYhiaXVxcSk9hS0kiwHbp+25RRIp/OroTZP7PvQAYb7G808
	5eX60J9W3XUDlA76iym7Vn/0WuJrvAIeoDc2aFRgpXHJdNyqbpEr8pga
X-Gm-Gg: AZFdTZdTgl743vbjPWwFq0CNQCakD9BecTr1UyZ8/rdTXSuLqo3fLtKgxSRamGWbLDw
	HOsN7miksPQZ4sXlgUI/e1VvBynezIV9E1RLYEo+Mhh8xI6bopFFLC9GR2knij2bK9Ce3EyFYez
	5+vlN/ejfKPkCsBqyn/VAXCMU/pdRpmSPyEWeJ2eCSylEnh4RE+fU72zD4COrKDRHd0hKPkILQb
	9fjeaZPbwy56YK4BhFQbhyzIUB1QtmqheWOQPXKAAd9OUEb7Gtz7McNwQWrrKotbGt7TwbGOgTX
	qsB+clzuxnL1qNZDDW6eaHM6CJBJmMIspWlv4TxJvMJ7RJ0UKr2U+t9bjjYZIXq3O6PWkD4c8y7
	bFCRqwQb9QSAL58awL0JxL1JuSWaCeBCWOCAgLLyQKKbyQUUaaeTu4AGRrR64SXPFgj3d6RXCu4
	QPgclkBdE1qvLTaW9vM2Wd87CYA6JM7tlQEcosz/jYh+Ut6WhOPOA508CF00ehmlIHGQVAULJRM
	uZM7wHOaWpzUv8/Mrdz91WZeNjhVI0cjt11LYAtDoHOQcNEXQ3fraeKc5Uq6ePjDKF3A9njRD27
	6sLwqRL1yiyONAOtfmCYriFS1fiXfzCS0mcW+hLZJNoy/Dc=
X-Received: by 2002:a17:902:d2cf:b0:2ef:da10:beaa with SMTP id d9443c01a7336-2f03ef6f937mr567044945ad.1.1796130754871;
        Tue, 01 Dec 2026 05:12:34 -0800 (PST)
Received: from localhost.localdomain ([129.126.148.243])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm84313995ad.54.2026.12.01.05.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:34 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
X-Google-Original-From: Chuanhua Han <hanchuanhua@xiaomi.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	Michal Hocko <mhocko@kernel.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	linux-kernel@vger.kernel.org,
	Chuanhua Han <hanchuanhua802@gmail.com>,
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
Date: Tue,  1 Dec 2026 21:11:30 +0800
Message-Id: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
X-Mailer: git-send-email 2.34.1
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

The MGLRU aging walk holds mmap_lock for read while it walks the page
tables of an mm. A writer to that mm, such as mmap() or mprotect(),
waits for the walk, and page faults that fall back to mmap_lock queue
behind the writer. When mmap_read_trylock() fails, the walk skips the
whole mm. The admin guide already warns that the page table walk "can
theoretically worsen lock contention (mmap_lock)".

This series walks the page tables under per-VMA read locks instead. A
writer then waits only while the walk holds the lock of the VMA it
modifies, and a VMA that cannot be locked is skipped on its own rather
than with the rest of the mm.

On Android, these waits make the foreground app drop frames. kswapd
often ages the mm of the foreground app, because the walk visits only
the mms whose tasks have run since the last walk, and the app keeps
running and mapping memory while it scrolls. On a Pixel 6 running a
daily-use script, the main thread or render thread of the foreground
app waited 9-30 ms for the walk in frames that missed their deadline.
With this series, the walk takes no mmap_lock, and in a
microbenchmark, mprotect() drops from 41.2 ms to 0.14 ms on average.

How the walk works
==================

Before this series, walk_mm() holds mmap_lock from the start of a
round until a PUD boundary where need_resched() is true or the batch
is full, or until the end of the mm. Within a PTE, PMD or PUD table,
get_next_vma() moves to the next VMA without walking down from the
PGD again. A writer waits until the round ends.

With this series, each round finds the next VMA under RCU, skips it if
its flags rule it out, tries to read-lock it, and walks it with
walk_page_range_vma(). No lock is held between rounds. Within a table,
the walk hands the VMA lock off to the next VMA in the same table: it
locks the next one, then unlocks the current one:

  walk        |---- VMA A ----|---- VMA B ----|---- VMA C ----|
  A locked    [===============]
  B locked                 [===================]
  C locked                                  [==================]
  writer to C                                     ^ waits for C
  writer to A                         ^ no wait

Design
======

 - Page table lifetime. As long as a locked VMA maps part of a PUD or
   PMD table, free_pgtables() keeps that table, so the handoff locks
   the next VMA before releasing the current one, and looks for it
   only within the current table. Patch 3 shows the race with munmap()
   this prevents. PTE tables can be freed without a VMA write lock, so
   patch 3 maps them again and revalidates them after a handoff, and
   patch 4 keeps the PTE lock across it instead.

 - mm lifetime. exit_mmap() frees the VMA tree without waiting for RCU,
   so the walk pins mm_users with mmget_not_zero() and drops it with
   mmput_async(). It stops before the next PTE table once it holds the
   last reference. See question 4.

Alternatives considered
=======================

 1. Turning off the page table walk, LRU_GEN_MM_WALK in
    /sys/kernel/mm/lru_gen/enabled. Aging then finds young PTEs only
    through the rmap, which commit bd74fdaea146 ("mm: multi-gen LRU:
    support page table walks") found more costly.

 2. Yielding mmap_lock when it is contended. A writer would still wait
    until the walk reaches its next check, the walk would compete with
    writers for mmap_lock again, and an mm whose trylock fails would
    still be skipped whole.

 3. Falling back to mmap_lock for a VMA that cannot be locked, as
    /proc/PID/maps does. Aging does not need to scan every VMA in every
    walk, and it would make reclaim wait for writers again, which this
    series avoids.

Series layout
=============

 1-2. Preparation, no functional change. Patch 1 adds
      vma_start_read_rcu(), which, unlike vma_start_read(), stays in
      the RCU read side critical section and does not mmdrop() when it
      fails. Patch 2 splits out the VMA flag checks that can be done
      before the VMA is locked.

 3.   Walk each mm under per-VMA locks instead of mmap_lock.

 4.   Keep the PTE lock across a handoff at the PTE level. This is an
      optimization: patches 1-3 are complete without it.

 5.   Update the MGLRU design doc and admin guide.

Questions for reviewers
=======================

 1. Skipping VMAs that cannot be locked. A VMA that is modified often
    may be skipped by several consecutive walks, while the base kernel
    skips the whole mm only when mmap_read_trylock() fails. The walk
    could retry the skipped VMAs once at its end. Is skipping acceptable
    for aging?

 2. Patch 4 searches the VMA tree and tries to lock the next VMA while
    holding the PTE lock. Is its gain worth the extra locking
    complexity, or should the series keep the handoff of patch 3?

 3. vma_start_read_rcu() returns the mm of a recycled VMA through
    @drop_mm, for the caller to mmdrop() outside RCU. Is an out
    parameter acceptable?

 4. Pinning mm_users. Commit d14514c66cb9 ("mm/vmscan: prevent MGLRU
    reclaim from pinning address space") stopped the walk from pinning
    mm_users, so that reclaim would not delay the freeing of an exiting
    process's memory. This series pins it again for the whole walk of
    each mm, across the cond_resched() between rounds, and stops before
    the next PTE table once the process exits. Until that walk ends, the
    OOM reaper and process_mrelease() still see the elevated mm_users
    and skip the mm. Two alternatives avoid the pin:

     a. Take mmap_read_trylock() around each lookup of the next VMA,
        and drop it once the VMA is locked.

     b. Keep one VMA locked from the end of one round to the start of
        the next, so that only the first lookup in each mm needs
        mmap_read_trylock() or a pin.

Testing
=======

Unless noted otherwise, all tests ran on a Pixel 6 (Google Tensor,
arm64, 39-bit VA, 8 CPUs, 8 GB of memory, 90 Hz display) with an
Android mainline kernel based on v7.2, comparing it with and without
this series backported.

 - Daily-use script: 30 apps launched cold and scrolled, the camera
   every 5 apps, and 2 games, about 10 minutes per run. Lock waits
   were traced with the mmap_lock tracepoints in 18 runs on the base
   kernel.

   The app must finish each frame within 16.6 ms of its start, longer
   than the 11.1 ms refresh period at 90 Hz because frames are
   pipelined. A frame finished later is shown late, and the user sees
   a stutter. In 5 of the 18 runs, 6 frames, all during scrolling,
   were late mainly because the main thread or render thread of the
   foreground app waited for the walk, for at least half of the time by
   which the frame was late:

     thread  lock   wait   missed by   missed by      walk held
                    (ms)   (ms)        without wait   (ms)
     main    read   14.0   13.3        on time        14.8
     main    read   20.7   12.0        on time        32.6
     main    read   21.5   14.2        on time        34.3
     render  write  29.9   35.3        5.4 ms         36.5
     render  write   8.9   10.6        1.7 ms         26.9
     main    write  17.1   34.0        16.9 ms        33.9

   The render threads waited in mmap() while drawing. Each main thread
   that waited for the read lock queued behind a writer in the same
   process. These frames normally took 5-11 ms, so a wait first used
   up the slack, which is why a wait can be longer than the miss.

   Preemption makes the waits longer: on the loaded phone, kswapd spent
   about as much time waiting for a CPU as running, and it keeps
   holding mmap_lock while it waits. In one case it held mmap_lock for
   39.1 ms, 22.9 ms of it runnable but not running.

   With this series, the walk takes no mmap_lock, so none of these
   waits remain, and a preempted walk holds the lock of one VMA only.

 - Lock contention microbenchmark, with the CPU governor at
   performance. The benchmark maps two adjacent 512 MB anonymous VMAs
   that fill one PUD-aligned 1 GB range, and a separate 10 MB VMA, C.
   In each of 100 iterations, it reads every page of the three VMAs,
   then one thread ages the memcg, and 1 ms later another thread calls
   mprotect() on C:

                              base       patched
     mprotect() avg (ms)      41.2       0.14
     mprotect() max (ms)      50.8       0.18

   On the base kernel, the walk drops mmap_lock only at a PUD
   boundary, after it has walked both 512 MB VMAs. The aging time is
   about the same on both kernels.

 - Aging cost, with the CPU governor at performance. Each case maps a
   fixed VMA layout in its own memcg, reads all of its pages, and times
   one write of "+ memcg 0 max_seq" to /sys/kernel/debug/lru_gen.
   Each kernel was booted 3 times, alternating, with 4 sets of 30
   agings per case on each boot.

   Some sets ran slower, on both kernels and also with the memory
   controller frequency pinned.

     mean of 12 sets                    base  patched
     Typical layouts:
     5000 VMAs, mixed, app-like      16.9 ms  18.2 ms
     one 512 MB VMA                  18.7 ms  20.4 ms
     Worst case, one PTE walked per VMA boundary:
     512 x 4 KB VMAs, one PTE table   137 us   151 us
     512 x 4 KB VMAs, one per PMD     249 us   297 us

   For the typical layouts, the change is within the run-to-run
   variation, which the slow sets make large: the 90% confidence
   intervals of the difference include zero. The single 512 MB VMA has
   no VMA boundary, so the page table walk itself is not measurably
   slower.

   The worst cases consist of single-page VMAs, so the walk does
   little but hand off, and they bound the cost of the per-VMA lock:
   about 25 ns per VMA boundary at the PTE level and 90 ns at the PMD
   level. The PTE level costs less because its handoff continues the
   VMA iterator, instead of searching the tree from the root for each
   boundary as the base kernel does. On x86_64 (i7-14700, v7.4-rc3),
   the PTE level shows no measurable cost, the PMD level about 70 ns,
   and the PUD level, which is folded on the Pixel 6, about 80 ns. With
   5000 app-like VMAs, this would add at most 0.5 ms to a 16.9 ms walk.

Chuanhua Han (5):
  mm/mmap_lock: add vma_start_read_rcu() helper
  mm/mglru: split the VMA flag checks out of should_skip_vma()
  mm/mglru: walk page tables under per-VMA locks
  mm/mglru: hand off VMA locks without dropping the PTE lock
  mm/mglru: update the docs for the per-VMA lock walk

 Documentation/admin-guide/mm/multigen_lru.rst |   3 +-
 Documentation/mm/multigen_lru.rst             |  22 +-
 include/linux/mmap_lock.h                     |   3 +
 include/linux/mmzone.h                        |   3 +
 mm/mmap_lock.c                                |  75 +++-
 mm/vmscan.c                                   | 373 +++++++++++++++---
 6 files changed, 405 insertions(+), 74 deletions(-)


base-commit: 7d1a16abe4cc5dccd21e3d6262e44433a5885d27
-- 
2.34.1

