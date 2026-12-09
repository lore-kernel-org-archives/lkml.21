Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826722;
	b=VtgDlvP6HkBvHTdZvoGM37aauXsvQpWWDkxuAMFrpt0TNjTcGZRupN0DHHZq3Snu0iW5
	 cicvDvHAAbv/wLDF32QGV0zcPk6qZQtuHPGnG6rC3ZmSaY2qLoVsD8KkjZkI/JHJ3NRXh
	 76fyWurrlWk9YPHRtmsP4eVag99GYF94sSVPXd2Hwh0eZ4OJnGuepAVhEUxaEEux+XICW
	 CrbqPLaAHm3GeW4pPPZwWC08J/YhcqO24iVvjem59fVvV06ATQ280eHVEBLla1caYNNJ1
	 vlYUOAysg9JIKPvEeOCkGle08Bp1xDn98h54btBtPQu3jj2bpxf/IVmDg/FJWc7ld0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826722;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:To:Mime-Version:
	 Content-Type:Cc:Subject:Message-Id:X-Lms-Return-Path:From:Date:
	 X-Mailer:Content-Transfer-Encoding;
	bh=s9EbPz7rUwxOnZV9MtEEDOvxNPyclYg5z+aNRGoiB6I=;
	b=XQpSLGxvdW2c1+8NUStLxzZrGBtb8jfMnwIIgokyMspTXxDJGiVBjsbEb9FQFWQbt0Xs
	 wE4Vw2pHUQ7H7IHX1tFRPzTVpqXb5z4WazL139QFPA0sPeYIz8xq4s8zFST96+WBKW575
	 e466WlpIY2jTyZfpkK4Zqekz0hZkgeC8Lle1wGjouAkjZcPeJ7rIJ0uRK8tH15IxREQBD
	 XmRrnLq5QFkF2qXVZn3nCdNk+LcEapb4hdfq5C6XehZNaVAK9Y783fIoJ+zhAObtg9Nnt
	 w9aLB8zpt0Uv7DninmRXGYITaF6Q48wkkJkZnevVnmgGLXhzl4ghEytpKjG3o/Ebu4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=TbuAnmOP;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE32E606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE32E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=TbuAnmOP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796826716; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=s9EbPz7rUwxOnZV9MtEEDOvxNPyclYg5z+aNRGoiB6I=;
 b=TbuAnmOP5e8UyKZ1ZF8hl3RS2e65MOMA8+iPuQ+ljV3UJl2PrHLDj7Pj/lMlVP4yzlbMib
 YI78/jzFyX7Bl7km5twkBARBRJFHKZxevQ/aWlJkWynlYIBBxrrSmGAu0t3DY6ELmc8+FZ
 oK+P45PzXTq8i6armhUN7fjkegeK2/mu9wzDijijReH7f+u+RccZzGTBhccuiwBzJoh34N
 CbGxYImjT4pzEMgtdKhrTfSFN3hKCl88KyCt/GUznHXX3t+HcWDJjBwLmfGeAJRv9JquRE
 eCTuKFOrGp86R+HHM2eYwF4ZQV+bZIAcoRHjxGo7Ufq7gNgYAnv8F8XrNo+X1Q==
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 0/3] mm/mglru: fix premature OOM under min_ttl_ms
Message-Id: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
X-Lms-Return-Path: <lba+26b19665a+cd3f22+vger.kernel.org+liuxiang.277@bytedance.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Date: Wed,  9 Dec 2026 22:31:30 +0800
X-Mailer: git-send-email 2.20.1
Content-Transfer-Encoding: 7bit

This series fixes premature OOM kills in lru_gen_age_node() when
min_ttl_ms is enabled, following the discussion with Barry Song and
Bo Zhang [1].

Overview:

- Patch 1 skips lru_gen_age_node() during boosted reclaim
  (!sc->may_writepage || !sc->may_unmap), mirroring
  lru_gen_shrink_node().  Otherwise, because sc->may_swap is cleared
  during boosted reclaim, anon-heavy workloads with few file folios can
  hit a false OOM even while the node is balanced above WMARK_HIGH.
- Patch 2 decouples the min_ttl OOM check from per-memcg
  lruvec_is_sizable() (total >> sc->priority).  Instead, it sums
  evictable folios across unprotected, expired memcgs and triggers OOM
  only when the node-wide total is below the priority-independent
  MIN_LRU_BATCH threshold.  This avoids premature OOM across many small
  memcgs while still preventing empty or tiny expired memcgs from
  suppressing OOM during thrashing.
- Patch 3 removes the now-redundant set_initial_priority() call in
  lru_gen_age_node() (which was already a no-op on the first pass since
  sc->nr_to_reclaim is still 0) and drops the redundant max_zone
  parameter from lruvec_is_sizable().

Out of scope: per-memcg min_ttl enforcement during reclaim (the first
issue noted in commit "mm/mglru: restrict eviction accounting to
eligible zones") will be discussed separately, and high-order
(sc->order != 0) OOM handling is being addressed separately.

Testing (512 MiB QEMU VM, MGLRU enabled, plus W=1 builds with
CONFIG_MEMCG=y/n and CONFIG_LRU_GEN=y/n):

- Many small memcgs (72->176 memcgs, <= 4 MiB clean ext4 file cache
  each, min_ttl_ms=1000, boost=0):
    baseline: OOM-killed reader at group 110 (oom_kill=1)
    patched:  completed all 176 groups, reclaimed 63,671 pages
              (oom_kill=0)
- Protected memcg (one memcg holding 160 MiB of expired file cache below
  memory.min=220M, alongside an unprotected young pressure memcg,
  min_ttl_ms=20000):
    baseline & patched: kswapd OOM-killed the unprotected memcg while
    the 160 MiB protected cache remained intact byte-for-byte
- Boosted reclaim (512 MiB swap, ~270 MiB of expired anon pages,
  < 64 file pages, ~174 MiB free well above the ~10 MiB high watermark,
  ~6 MiB watermark boost, min_ttl_ms=10000):
    with only patch 2: kswapd OOM-killed the anon workload during boost
    with this series:  14 boosted rounds returned early without memcg
                       walk or OOM
- Empty/tiny expired memcgs (20 expired memcgs totaling 11 file pages,
  alongside a young pressure memcg allocating anon memory,
  min_ttl_ms=10000):
    patched: kswapd still triggered OOM on the young pressure memcg

[1] https://lore.kernel.org/linux-mm/20261203160122.1562883-1-liuxiang.277@bytedance.com/

Xiang Liu (3):
  mm/mglru: skip lru_gen_age_node() during boosted reclaim
  mm/mglru: decouple min_ttl OOM check from per-memcg size threshold
  mm/mglru: clean up redundant set_initial_priority() and max_zone

 mm/vmscan.c | 42 ++++++++++++++++++++++++------------------
 1 file changed, 24 insertions(+), 18 deletions(-)


base-commit: edb1ba61d5cb8543fbb3f23d745a5a87c0530ba3
-- 
2.20.1
