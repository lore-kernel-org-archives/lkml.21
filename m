Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.147.51.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217212;
	b=BznvwEZHL8ugAU82D1yVd0WJ0bKwXJaI105Ht0RQGCSwMwZ1EoNj277YZesx4XUplQGA
	 o/joSS+bcks9vj0q2oJpHI3uuBv/VitCyRD1inW5fMXQeZI5SnbaIM7yOJBgJY7J40yUG
	 IcTUpCT0pwVVc4W+zWoTHt/EL88t9G82eLZMBY+vyamy/x3HENk6Bmv2u1oS9xQd92cwL
	 lVTYwaDUbOp4jPMlBF0FUs1n5L3fD57aJjouQLxEj2dOC7ysa8SWBM4sRtOus+94fZtzz
	 XwzHH0YcGqrMj3wFWUxcQGgn7Y7uQZ9Sbgw+2Pr2Z8JWVDbO8RMDeLncY7t3tQZCQEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217212;
	h=DMARC-Filter:Received:X-Original-SENDERIP:X-Original-MAILFROM:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ONadrH24MekFR7De+3ttETVWw5DmakvQX3l25CYU1/o=;
	b=lwy5A6b5XKJA7XAWXNvPDdBwE5C6F6xL6NbuBCFDrxD7aPNISVZoCr9VTlwYWfMqdjLF
	 DRroa+9P8v6ttd5QQwzgZqqze3IFzzE73JLFuK4TTHbgO85K31WnwwRrCsTI/Aw4L0NIS
	 aOU5j8WgOq5afuzOBUrTm6p2fAd2N28iPsXSrkhUn0Q6fQG9NGQDkaeF0ine3BYFYO23X
	 EVOeTVFJagnJjifFNr3mlMfeCy3h2pwbnygLZh/XMWSEbqHWNHB4nIHUXmjhiC8oVP0E8
	 DpM6jEMmWJHASy3ZnpbwA1BZ/TIvthMpMZP0Eal7tafg8LTmNx2jPNPKIZcEv48fWpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lge.com;
	spf=pass smtp.mailfrom=lge.com;
	arc=none smtp.remote-ip=156.147.51.102
Received: from lgeamrelo03.lge.com (lgeamrelo03.lge.com [156.147.51.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2524F606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2524F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330.lge.net) (10.177.112.156)
	by 156.147.51.102 with ESMTP; 14 Dec 2026 12:00:01 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
From: Youngjun Park <youngjun.park@lge.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>,
	Lian Wang <lianux.mm@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v13 0/2] mm/swap: per-cgroup max swap priority via debugfs
Date: Mon, 14 Dec 2026 11:59:54 +0900
Message-Id: <20261214025956.3098618-1-youngjun.park@lge.com>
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

This is v13 of the series [1] that introduces swap tiers together with
per-cgroup swap device selection. Following Barry's review [2], the tier
part is dropped for now, and only the per-cgroup part, the actual use
case, remains: a max swap priority per memory cgroup, set through
debugfs.

Motivation
==========

After the v10 discussion [3][4], I would like to first land the parts
that do not affect users, before anything touches memcg, with two goals
in mind.

- Make per-cgroup swap device selection possible.
- Serve as a bridge that causes no trouble when the tier interface and
  memcg support are introduced later.

Swap priority already gives us a tier-like structure.

- Devices with different priorities are used in priority order.
- Devices with the same priority are used round-robin.

So each distinct priority is one tier. v12 added this as a swap tier in
the code, but v13 drops it following Barry's review [2]; it is
introduced later, with the interface that needs it. This series only
adds the per-cgroup max swap priority.

Use case
========

Interactive groups should get the fast devices, and batch groups should
be kept off them. A top-down priority limit is all this needs.

Per-cgroup max swap priority in debugfs
=======================================

Johannes suggested [5] a per-cgroup swap priority limit. Based on that:

- Patch 1 skips devices above a memcg limit in the allocation path.
- Patch 2 sets the limit per cgroup through debugfs, by memcg ID as in
  /sys/kernel/debug/lru_gen [6].

The effective limit is the lowest one among the cgroup and its
ancestors (parent 50, child 100 gives 50).

  # swapon -p 100 /dev/nvme0n1p2
  # swapon -p 50 /dev/sdb2
  # id=$(stat -c %i /sys/fs/cgroup/batch)
  # echo "$id 50" > /sys/kernel/debug/swap/memcg_prio_max

/batch now uses only sdb2. "max" (or 32767) removes the limit. A removed
cgroup is shown as [removed] until deleted by ID.

Known limitations
=================

- Per-CPU cluster is shared by all memcgs, so an unlimited memcg on the
  same CPU can use a lower priority cluster left by a limited one.
  Lian's series [7] fixes this.
- Limits are in a list walked on each allocation; slow only with many
  entries. The memcg interface makes it a field check.
- Reclaim and folio split ignore the limit (mem_cgroup_get_nr_swap_pages()
  and mem_cgroup_get_folio_swap_margin()). folio_alloc_swap() checks the
  devices itself for the split; both go to the memcg interface.
- Only a max priority can be set, no min. So a cgroup cannot use the
  middle tier while skipping others. will add it if a concrete use case appears.

Future direction
================

- Introduce the swap tier concept, when a concrete need appears.
- Move the debugfs limit to the memcg interface, as
  memory.swap.prio.max.

Testing
=======

QEMU (KASAN, lockdep, PROVE_RCU) with zram swap devices at priorities
30, 20 and 10, and memcgs running anonymous memory hogs:

- No limit: swap goes to priority 30 as before; 64K mTHP swap out whole.
- With a limit: swap goes only to devices within it, falling to lower
  ones when full. A limit below all devices stops swap-out without
  hanging. A 64K mTHP with no space within the limit is not split.
- Parent and child limits: the lowest one applies.
- debugfs: set, update and remove a limit; bad input is rejected; a
  removed cgroup is shown as [removed].
- Stress: swapon/swapoff, swap-out, mkdir/rmdir and limit updates at the
  same time.

No WARNING/BUG/KASAN/lockdep/RCU reports.

Tool-generated content
======================

Following Documentation/process/generated-content.rst: I used Claude
Code (Claude Opus 5.5) and GitHub Copilot CLI (Claude Sonnet 5.5) to
help write the code, the commit logs and this cover letter, and to run
the QEMU tests. The design is mine, and I reviewed and tested the
result.

Change log
==========

v13
- Dropped the swap tier abstraction; priorities are used directly [2].
- debugfs takes a memcg ID like lru_gen, and is renamed to
  memcg_prio_max, as Barry suggested [6]. Added his Suggested-by to
  patch 2.
- Fast path uses the per-CPU cluster if its device is within the limit
  [8].
- Sync discard stays within the limit, and a large folio fails with
  -ENOMEM instead of -E2BIG when no device within the limit has space
  [8].
- A cgroup without its own memcg is rejected [9].
- Writing "max" or 32767 (the highest priority, so no restriction)
  removes the limit; removing a limit that is not set no longer returns
  an error [9].
- Rebased on mm-new 2a1bf643e45a.

Changes up to v12 are in the v12 cover letter [1].

[1] https://lore.kernel.org/linux-mm/20261202084826.2131931-1-youngjun.park@lge.com/
[2] https://lore.kernel.org/linux-mm/CAGsJ_4x_2NZd84G2ymDmVunM-w0O4bTWNvFzTYonDGpcU937dg@mail.gmail.com/
[3] https://lore.kernel.org/linux-mm/amDCIl51NoNPL7Op@cmpxchg.org/
[4] https://lore.kernel.org/linux-mm/amIlqHQ40baRoz3O@cmpxchg.org/
[5] https://lore.kernel.org/linux-mm/20260916200434.GA5784@cmpxchg.org/
[6] https://lore.kernel.org/linux-mm/CAGsJ_4wp5Eiz57WOx1kLKTV7ba=mn8Xp0KVpbaH20NooUH1Dxw@mail.gmail.com/
[7] https://lore.kernel.org/linux-mm/cover.1795439990.git.lianux.mm@gmail.com/
[8] https://lore.kernel.org/linux-mm/sashiko-outbox-247384@kernel.org/
[9] https://lore.kernel.org/linux-mm/sashiko-outbox-247385@kernel.org/

Youngjun Park (2):
  mm: swap: skip swap devices above the memcg max swap priority
  mm: swap: add debugfs to set memcg max swap priority

 mm/swapfile.c | 219 ++++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 211 insertions(+), 8 deletions(-)


base-commit: 2a1bf643e45aca29e09262f0dcf2bad226ecc664
-- 
2.48.1

