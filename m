Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410863;
	b=MAHeB1MxVmqcCApCvqrS4LwtzuMxaw7grpy0Wy2fsnSPzDJm2gte/EghLGbsp8+LGyo1
	 ZmuXTKve1M5IbfbKkvBryFNhtHYlX/PxYJdggBdkDxymWg0TYCHYdclo7BboG88UUfgb7
	 xlpVrxvqvnl3qa20ROU15E7VLlsX+SWCozYzKhlrjHcF576yW8uUsWuMrOhOzA6XCbLAK
	 Afxjv7EKJK+RdXeIG67lXxOx6ZN43uKNYxMm6XW4IJHj1VX9bDsfiC5ihWxQIKOkqg5vK
	 69SiJnNOLcVEuGJSXsAdfuQUpPuzsYJmeWFRdVK/UlkrqEp2t0lH9CsiQz4NcItybhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410863;
	h=DMARC-Filter:DKIM-Signature:X-Mailer:Cc:Message-Id:X-Lms-Return-Path:
	 Content-Type:To:From:Mime-Version:Content-Transfer-Encoding:Subject:
	 Date:X-Original-From;
	bh=0QIj6EId/HrY+hS2B3uF/HqcZJyNNxvNIVpMB0EuVkY=;
	b=zgLDiboxt0qNSbLgIZsQkhhePE3XzPOjCd+oAjXlgi7FxAl45LEeudcV+P4wEcFJxBGH
	 gMC7s+lrJXMgrHjxejCR0ScO5l2ufJ70iGp4qk8BTcEck6WI9i7q7Fsl8b2Y3lOarz/h2
	 LUUhl1uF/wSViwtd/ttKggCUlNhyJEiNvp08/IlhzonA7q9tYf3f1ia2Wl42GNawjFZHB
	 SZyTlXMau9uKl2/z3AWivPHdWaHgTdeaJGUtEjiBX8dRc2KSfurF5LxWeZRVmM2XipltC
	 gb2EeT56u1pnp8Q7jYAQ8fKlJBljITExMTULoir5L3LgVjYNOR89h+3Y2agRmQr8XFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=MDhMq6Df;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E25606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E25606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=MDhMq6Df
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797410852; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=0QIj6EId/HrY+hS2B3uF/HqcZJyNNxvNIVpMB0EuVkY=;
 b=MDhMq6DfOjP98Z/o+K/3a3+fXCSdBdost/NLhHk11dB2gSsrJ2P+278TATPx7B4JarfBHn
 m7Gu/Rn8AsoiUsGtfTM6a2j5kNedHYljjM7vMEnL0yjWeuoIz/P1XHUn14BCuqC//qxpiN
 ExQK4JWte/dCtHG8ZXkGLwg4qDPkZEmlh0YYUrpFbb6GZv3yEsNwIHYYmb4xo11ew9uejk
 5hqtZdvxFM8p7bWZQODno25iQi02/aqnJ0Cov+MdT5Lbxgo0SD+0xbPZtES+HVXfYDAupu
 BA4zdFQctFEBMoHOiSOYMb5CRDv8eulKqhRa0gDEsGLdsI3imfAK9sLmkDycOA==
X-Mailer: git-send-email 2.20.1
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, "wang lian" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Message-Id: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
X-Lms-Return-Path: <lba+26b225022+3d65c1+vger.kernel.org+liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: [PATCH v3 0/2] mm/mglru: fix premature OOM under min_ttl_ms
Date: Wed, 16 Dec 2026 16:47:11 +0800
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>

This series fixes premature OOM kills in lru_gen_age_node() when
min_ttl_ms is enabled, following the discussion with Barry Song and
Bo Zhang [1] and review feedback on v1 [2] and v2 [3].

Overview:

- Patch 1 skips lru_gen_age_node() during boosted reclaim
  (!sc->may_writepage || !sc->may_unmap), mirroring
  lru_gen_shrink_node().  Otherwise, because sc->may_swap is cleared
  during boosted reclaim, anon-heavy workloads with few file folios can
  hit a false OOM even while the node is balanced above WMARK_HIGH.
- Patch 2 caps the priority passed to lruvec_is_sizable() inside
  lruvec_is_reclaimable() at min(sc->priority, DEF_PRIORITY / 2) and
  drops the now-redundant set_initial_priority() call from
  lru_gen_age_node().  This lowers the first-pass per-memcg floor from
  16 MiB (1 << 12) to 256 KiB (1 << 6) to avoid premature OOM across
  many small memcgs, while naturally avoiding Sashiko's 1-page residual
  issue and preventing tiny idle cgroups from aggregating to suppress
  min_ttl OOM.

Changes since v2 [3]:
- Squashed v2 patch 2/3 (drop set_initial_priority() from
  lru_gen_age_node()) into patch 2/2 (cap priority in
  lruvec_is_reclaimable()) per Barry Song and Sashiko to preserve
  bisectability on pass 2+.
- Kept the existing 2-tab indentation on lruvec_is_sizable()'s second
  parameter line per Barry Song's nit.
- Added Acked-by from Barry Song to patch 2/2.

Changes since v1 [2]:
- Patch 1: carried Reviewed-by from Barry Song, added Sashiko
  Reported-by/Closes tags, and quoted the relevant Sashiko bug report.
- Patch 2: switched from node-level summing to capping priority at
  min(sc->priority, DEF_PRIORITY / 2) per Barry Song, and added Sashiko
  Reported-by/Closes tags.

Out of scope: per-memcg min_ttl enforcement during reclaim (the first
issue noted in commit "mm/mglru: restrict eviction accounting to
eligible zones") and high-order (sc->order != 0) OOM handling.

Testing (512 MiB QEMU VM, MGLRU enabled, plus W=1 builds with
CONFIG_MEMCG=y/n and CONFIG_LRU_GEN=y/n):

- Many small memcgs (72->176 memcgs, <= 4 MiB clean ext4 file cache
  each, min_ttl_ms=1000, boost=0):
    baseline: OOM-killed reader at group 110 (oom_kill=1)
    patched:  completed all 176 groups, reclaimed 62,150 pages
              (oom_kill=0)
- Protected memcg (one memcg holding 160 MiB of expired file cache below
  memory.min=220M, alongside an unprotected young pressure memcg,
  min_ttl_ms=20000):
    patched: kswapd OOM-killed the unprotected memcg while the 160 MiB
    protected cache remained intact byte-for-byte
- Boosted reclaim (512 MiB swap, ~270 MiB of expired anon pages,
  < 64 file pages, ~172 MiB free well above the ~10 MiB high watermark,
  ~6 MiB watermark boost, min_ttl_ms=10000):
    without patch 1 (patch 2 only): kswapd OOM-killed the anon workload
    during boost
    with this series: 11 boosted rounds returned early without memcg
    walk or OOM
- 70 x 1-page expired memcgs (70 expired memcgs holding 1 file page
  each -- 70 pages total >= MIN_LRU_BATCH, each below 64 pages --
  alongside a young pressure memcg allocating anon memory,
  min_ttl_ms=10000):
    patched: kswapd still triggered OOM on the young pressure memcg
- Empty/tiny expired memcgs (20 expired memcgs totaling 11 file pages,
  or 20 empty expired memcgs, alongside a young pressure memcg,
  min_ttl_ms=10000):
    patched: kswapd triggered OOM as expected

[1] https://lore.kernel.org/linux-mm/20261203160122.1562883-1-liuxiang.277@bytedance.com/
[2] https://lore.kernel.org/linux-mm/20261209143133.4163015-1-liuxiang.277@bytedance.com/
[3] https://lore.kernel.org/linux-mm/20261215131554.799168-1-liuxiang.277@bytedance.com/

Xiang Liu (2):
  mm/mglru: skip lru_gen_age_node() during boosted reclaim
  mm/mglru: cap priority in lruvec_is_reclaimable()

 mm/vmscan.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)


base-commit: edb1ba61d5cb8543fbb3f23d745a5a87c0530ba3
-- 
2.20.1
