Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653186;
	b=Auh/10BqiGU4NdXi/swzNKfYnGRN3B9IQsCm01U9EIKMI/NLOXExiIy6+vK4PJaNE8u0
	 ucQPsrw71+bBtoABSDpTIJzgMOxs01uMjf57Jkg/LbVDoUnREbDtJZTJ4nqgSyt4ZV/mN
	 sOmdOeH1I1khJBFkdh3b8mBJI8fEuvQ4GuVCGO4+gTslgdcszHGOuyCZdgIq8WmBsFlJO
	 UbNgLxvyu8yzCEOGbtlmkO+wuD7g7F32DU4xZMJ9NWkn7F06SBtM1HQ68q8qPVwkudB69
	 DIQjarGSafZ/jP91YGuCcKWHPE7O0zpPmmE3ZczNU21GUxHT+SvXxdTIQDntRGEAtog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2nVyG5tcL09C0TGf9TdXgszT8tfG96FwSx7fCyDLrxg=;
	b=dxRu1ANwZBXm9coVWhel1YLSmO7Yf94Fcw89iv3kQ4VMhEnNG+oa6zVJm8AkmvpEqYqx
	 wnXitFBqqtNR8odtfKhhfWPwCdhB4V2v+Dikc8lVQsxcOH/k1E4OZCK6AYDrFt1RxStP6
	 vHAZ2FBQdyK0QEgqkba436Xq4KTs2pMOgyQgxSbSz+MD0zWwbBO6SRQkUVyirhWJDG88B
	 45T1SZw/sUgWpORmz8ig62ztDAFsMbFA5vkLgJOITVlQD61bhVJElz/e54EIQlxnc+pM5
	 n/K/MsfbMCDA2cQ4rq5l8F5eAygfQcafKK9f7mB3Hojc4i4bHAeDSF0RVWpyhUvOnMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e75dq5dF;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BA2606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7BA2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e75dq5dF
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4cde21f3efcso1892404fac.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653185; x=1797257985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2nVyG5tcL09C0TGf9TdXgszT8tfG96FwSx7fCyDLrxg=;
        b=e75dq5dFXvhCOrPO9uU9sYQHomDcHpy1IUmxZlGsNSwiZnGQ6UUerb9xXvsJgVYrf9
         PrtEEVpYu4EBG0atGNXBvnCMWCWoVjwR+ycCogSxCzYm7Iv6Pu01QmrBZKeUnZCmzSKU
         jKvyWLA2sdKu/hx2B5GPrsHH+BLqNtFgzw72fekQr3IUj5j7T6mPGAgQY8K4SU8iWe0q
         74354Jc2TE1RntzvgB63saXm2gRvOqVaPI+ZS0bnxGfB/44whfch/zYYg/x8N4cveiRl
         cWdHizKKCEkq6N166GZ2cnbZ5JiVkkHOr9hyGWvHTqh8FjDF1MtXiqLTu79HcG5KZYwy
         U7zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653185; x=1797257985;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2nVyG5tcL09C0TGf9TdXgszT8tfG96FwSx7fCyDLrxg=;
        b=nZ8hFkmoKWNpAuCDU1Unv4cdxmhvnUOOGUvOXpsR6C8s9hphOH3N7w2HhBNSsrwdh/
         M0P3x/lkzMTlNLkTKVyk6Hmgr7eAyFkvcgqXybIlz5QmG2uYuY/VDu9VRMj5+Fkhi4tA
         FUtq918Uay1gscI4lcKg5wWUVORZQ4dfORkG04mpX5bIZSh7Oz3Ve4s36kM7OizCHQp1
         dAZzdr9JUzioYQufBk5OphIbACkH3WRLe/bCi5NnH2LHwxfaX8rBBFjFizgx5IYcgN1k
         IptsKnkZk0CV8r1g2+N3pdF9gCyYr6Iksd+U4q1+9TmXd7eJ3HMfR/ecos3cW7o7myZm
         vmLw==
X-Forwarded-Encrypted: i=1; AL+hErHxYXNwNoCuPYKlqG3yTX2lmvn7CDk2n6f2yxzcBUoSMctcXh3HNbV/U78vW3CKSRCVV7GN9U5OL9y3mmw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/rRHE0ZSPHumf+wasUMslsmNq8EKQ3kYN1Py+kZiW8YDT1Gab
	AwgnQ/seJgS+ikck94C2KzX1AeMilflye0td9L7nlNr9pRFWDCxloaNr
X-Gm-Gg: AZFdTZeJfmo8BEHT7iYwIcHE8Fnr+yAP8dSlnWA8DaniUDDZmBdXygnKq203umvuxfh
	glRYwtFbcCcdOr8cCoBJDk3d2sEoB1GtItZWGmrw0JPUadQPZ1HgYekVfW3YCiq2zSFHdpC090r
	WjZpbbp1TAnKRVFgxeX36BlUmbs2VxncLX/3D3Xp2QrjQNoupjljGgx4sNsUTErkbqU23IdhGzY
	6zV+Pw/JQymcqk2jVUYTEkzC5NVoxkJycZ3U74pj3BZN2Uh6Q2YdiNic+17j+64rQHZfYXGsxjs
	69bZvWcakHTpDF1u6hbPiR60ExaNRsvAF0rf8Beo3ZGXQSEiBydF3nnxoSAiiw/mWy//r5w+buN
	TexGBVEFyluDuFORQvYC+6eNJIn9bCGYdp4MphLjFZYpfrSu8dcPhfunCdmGtOm4FYw+nkmekV2
	BQOoli5AuRuOWuiAK1ybQXUvm9XOPIRdlup+rqR7W2PQ8XYeeuSJSZ2SVq5jMkzcMXox0UvHkA0
	XXLeK7d5k0ZMJUhjbJUqZmb7IE7aFI4qwaU1gGiVVNUKD6PM6yrGsDOwK6AY5CUkAc4luj7pXDY
	0Xfy88IkU4v/JHjnHdFVOFPnWlBzYzdtQF4z23Q79RB4w8Zno0nasxzUiICp
X-Received: by 2002:a05:6870:610f:b0:4a7:424b:934 with SMTP id 586e51a60fabf-4e3d5a436c6mr8534472fac.12.1796653184684;
        Mon, 07 Dec 2026 06:19:44 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm7343016fac.12.2026.12.07.06.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:44 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v9 RESEND 0/7] mm/page_counter: move stock from mem_cgroup to page_counter
Date: Mon,  7 Dec 2026 06:19:33 -0800
Message-ID: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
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

v8 --> v9
=========
- Rebase onto mm-new as of 12/7/2026
- Fix draining issues raised by Sashiko for 7/7. Drop the lazy drain of
  disabled stock, instead relying on slot reuse, drain_all_stock, or
  CPU hotplug, just like any other stale stock.

INTRODUCTION
============
Memcg keeps a per-CPU stock of precharged pages so that small and
frequent allocations do not walk the page_counter hierarchy every time.
Today, the stock implementation lives in memcontrol code, even though
the operation it caches is a page_counter charge. This makes it
difficult to add new page_counters to a memcg and preserve the fast path
behavior.

This series moves the stock into the page_counter layer.
page_counter_try_charge() consumes the stock, charges a batch to the
hierarchy on a miss, and refills the stock with the surplus. Memcg no
longer manages the stock in try_charge_memcg.

So the stock keeps the existing layout, which is still a per-CPU bank
of 7 slots, each holding a count of precharged pages that it hands out.
It maintains exclusion using local locks on each CPU, and for remote
drains we schedule on the memcg workqueue.

This change gives us the following benefits:
- Separate charge caching (page_counter) from charge policy (memcg).
- Makes it simple to keep stock out of interior cgroups on cgroup v2.
- Prepares for future work for stock improvement, which can now be
  isolated from memcg changes.

With this change, make sure to preserve:
- All locking behavior is unchanged from before.
- Non-leaf cgroups do not hold stock. Specifically, their stock is
  drained when they become a parent, and remaining stock (isolated CPUs,
  concurrent refills, etc.) gets drained just like any stale stock.
- Exact charging for non-spinning callers.
- Stocks only exist for the memory and memsw page_counters as before.
  Other page_counters (swap, v1 kmem, v1 tcpmem, hugetlb_cgroup, dmem)
  don't stock as before.

EFFECT ON CGROUP V2 USERS
=========================
Currently when a cgroup becomes a parent, it doesn't drain the stock.
Rather, it just prevents new charges from accumulating by nature of
parent cgroups not usually having processes. We can do a little better.
When a cgroup becomes a parent, schedule drains right away, in addition
to making sure parents don't accumulate new charges.

Note that it was possible for interior cgroups to use stock before
(reparented objcgs, swapins, etc). We remove those to not strand stock
charge in interior cgroups.

Everything else is preserved. We preserve all draining, refilling,
and (un)charging behavior, including the uncharge path's refills
and direct uncharges.

EFFECT ON CGROUP V1 USERS
=========================
The memory and memsw counters now have separate stocks, which can hit,
evict, and drain independently. Their raw values can therefore drift
apart by the stocked amounts, even though every charge is applied to
both.

To preserve the user-visible property that
memory.usage_in_bytes <= memory.memsw.usage_in_bytes, the memory
value reports the smaller of the two values. Both raw values are already
upper bounds on real usage, so this stays within the fuzz that
usage_in_bytes always had (and this is also already documented, see
section 5.5 usage_in_bytes in Documentation/admin-guide/cgroup-v1/
memory.rst).

TESTING
=======
This series should not have big changes to performance, so I ran some
benchmarks to verify that. I did testing on a 16-CPU, 32G machine VM.
I ran repeated anonymous memory faults and MADV_DONTNEED to measure the
CPU time spent per page. So + number is worse. I ran each experiment
5 times, with 4 workers.

+-----------+-----------+--------------+-------+
|           | base (ns) | patched (ns) | delta |
+-----------+-----------+--------------+-------+
| cgroup v1 |     890.6 |        901.8 | +1.2% |
| cgroup v2 |     893.5 |        902.2 | +1.0% |
+-----------+-----------+--------------+-------+

Joshua Hahn (7):
  mm/memcontrol: flatten try_charge_memcg control flow
  mm/page_counter: introduce per-CPU stock
  mm/page_counter: make page_counter_try_charge() stock-aware
  mm/memcontrol: check PF_MEMALLOC after trying the limits
  mm/memcontrol: move memory stock to page counters
  mm/memcontrol: add stock to the memsw page counter
  mm/memcontrol: restrict memory stock to leaf cgroups on v2

 include/linux/page_counter.h |  35 ++-
 kernel/cgroup/dmem.c         |   2 +-
 mm/hugetlb_cgroup.c          |   2 +-
 mm/memcontrol-v1.c           |  17 +-
 mm/memcontrol.c              | 435 +++++++++++++----------------------
 mm/page_counter.c            | 227 +++++++++++++++++-
 6 files changed, 429 insertions(+), 289 deletions(-)

base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
-- 
2.53.1-Meta
