Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769405;
	b=CCogvHqOD0cmvsKVwd1RsJjyZizkkJJowf38zLR3y/zbQAnl07CpaiO5QbgxsuG3C6Mr
	 dDmwQVdE3swlVY0HDs9HU7WAoJ1y1VvOfLYGRygFZ0daBr5oIX2FVh551x3BfsBsS85cC
	 anwo/L4yfWaZmXawILcm5RW5bIEdk0Z3kq1PDyL4VPYAQtkTByW3QSoAj/yTOhvhB0U+o
	 rWzatz51n58yg/yMEHiH/UiSMWYjV4/sV4JMTRfYJSghU/VESjlHu2Gz5LE1EbYVh4B2f
	 40il34zYjCmWGk76dxFsl7ZM9KJRD7SUzv8TVWsjKuoCpfhBLWwUxTJ4t8nJHl6uUCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769405;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=yCtXb3FkLLMmf1F6KE2BmbroXBTkUEm6T+NMnB1yAdg=;
	b=W5XtNNvHS1uGiUFMP66C/wzYZO479PyqQXAl/bM47Ej54y+BMjeN42zI+4OcgrQdry7k
	 VBNA1g5ZKxWqCnA8UhUsMakVc1YK0fC4upuQdLYhT+Yr938DJ3gHWEsibc/kl0szdZC/r
	 o/CyhyW6ATEt9Wn8pcfQYAkNUTNiLmeKSPVBH3ccv5HwxH+EXZOjH8wCE37rg0S7bQyua
	 AvPeKKh2CbBJtf5sCDAWG2hQWlq6R3reinFek8k2u8P9ySYVuwOHH0/2R8IHSyyTZldnv
	 4o6xExL+JoTxNoYSho7U7N6LxpBHcBXRwULI64a6esgIvP4xmSAe5aFzFa0tkS0GXwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naTZGg92;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D66606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naTZGg92
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B98C01F0092B;
	Tue,  8 Dec 2026 22:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769405;
	bh=yCtXb3FkLLMmf1F6KE2BmbroXBTkUEm6T+NMnB1yAdg=;
	h=From:Date:Subject:To:Cc;
	b=naTZGg92vEmK5x+ykxmTAEOkQnLIvXuvGCRtnApBMnrWN7IX5YM1/FETcKK+aP3ZZ
	 lA+isAbDw0X5QLse3nLaP1iMfWvZ4tUf4QsZOLUKfucIfdmbLbawy43MibKSQ1mSp+
	 dReWqSHo2zTefXdRsViu8A3Dsc3ND2/aXRaxq6Rv84y0LHKXIMh5T40hlf7/zId08Q
	 KxU7EAr17snz5InYHX5hZnrYvorCsSvftnXkzoKBUhvps9Pi4Pnszfs9UV4O9KAsGm
	 /j4LqI8zylk73JRb/i7UmI/zspwVIwQWsQW24kAmNkHorsFDU0Mf7DDKjikF/6ZciT
	 GWQ065D2zFoMA==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Tue, 08 Dec 2026 22:36:35 +0000
Subject: [PATCH] mm/slab: do not check the cpuset if !allow_spin in
 get_from_any_partial()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
X-B4-Tracking: v=1; b=H4sIAHKGGGsC/yXMQQqDMBCF4avIrDsQA1btVaSLOB3t1JJIRkUQ7
 27U5ffg/RsoR2GFV7ZB5EVUgk/IHxnQ1/meUT7JYI195tZUSOOsPKEP/0ADdrKi4aqsCyJyroP
 0GyOn+Wo279s6tz+m6QzBvh+VGZ5CdQAAAA==
X-Change-ID: 20261208-cpuset-nolock-fix-0e8795cccaaf
To: Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Alexei Starovoitov <ast@kernel.org>
Cc: kernel-team@meta.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, "Harry Yoo (Meta)" <harry@kernel.org>
X-Mailer: b4 0.16.0

kmalloc_nolock() allocations may acquire a spinlock (callback_lock)
when checking whether a NUMA node is allowed in the cpuset:

  kmalloc_nolock()
  -> ___slab_alloc()
  -> get_from_any_partial()
  -> cpuset_zone_allowed()
  -> cpuset_current_node_allowed()
  -> spin_lock_irqsave(&callback_lock, flags)

Calling kmalloc_nolock() in the critical section protected by
callback_lock produces a lockdep warning:

  WARNING: possible recursive locking detected
  bash/125 is trying to acquire lock:
  (callback_lock){....}-{3:3}, at: cpuset_current_node_allowed+0x8b/0x1c0

  but task is already holding lock:
  (callback_lock){....}-{3:3}, at: arch_rethook_trampoline+0x0/0x60
  [...]
  Call Trace:
   _raw_spin_lock_irqsave+0x3f/0x70
   cpuset_current_node_allowed+0x8b/0x1c0
   ___slab_alloc+0x334/0x750

Fix this by not calling cpuset_zone_allowed() in get_from_any_partial()
when spinning is not allowed. kmalloc_nolock() is mostly called by BPF
and it does not have much to do with the task like interrupt handlers.

While at it, restructure the loop to avoid complicating the if
condition further.

kmalloc_nolock() can now take partial slabs from nodes outside the
cpuset of the current task.

Link: https://lore.kernel.org/linux-mm/aw7BfOwVJ0ghUIHT@minisforum
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-8c5a158f-912b-470d-aec0-8abe8a5d329d
Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
 mm/slub.c | 37 ++++++++++++++++++++-----------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index c0068a7e4739..300c5053241a 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -4075,26 +4075,29 @@ static void *get_from_any_partial(struct kmem_cache *s, gfp_t gfp_flags,
 		zonelist = node_zonelist(mempolicy_slab_node(), gfp_flags);
 		for_each_zone_zonelist(zone, z, zonelist, highest_zoneidx) {
 			struct kmem_cache_node *n;
+			void *object;
 
 			n = get_node(s, zone_to_nid(zone));
+			if (!n)
+				continue;
 
-			if (n && cpuset_zone_allowed(zone, gfp_flags) &&
-					n->nr_partial > s->min_partial) {
-
-				void *object = get_from_partial_node(s, n,
-								gfp_flags, ac);
-
-				if (object) {
-					/*
-					 * Don't check read_mems_allowed_retry()
-					 * here - if mems_allowed was updated in
-					 * parallel, that was a harmless race
-					 * between allocation and the cpuset
-					 * update
-					 */
-					return object;
-				}
-			}
+			/* Avoid acquiring callback_lock in kmalloc_nolock() */
+			if (allow_spin && !cpuset_zone_allowed(zone, gfp_flags))
+				continue;
+
+			if (n->nr_partial <= s->min_partial)
+				continue;
+
+			object = get_from_partial_node(s, n, gfp_flags, ac);
+			if (object)
+				/*
+				 * Don't check read_mems_allowed_retry()
+				 * here - if mems_allowed was updated in
+				 * parallel, that was a harmless race
+				 * between allocation and the cpuset
+				 * update.
+				 */
+				return object;
 		}
 	} while (allow_spin && read_mems_allowed_retry(cpuset_mems_cookie));
 #endif	/* CONFIG_NUMA */

---
base-commit: 57b34986b6968a1c8b76361e83f4586dbe586b18
change-id: 20261208-cpuset-nolock-fix-0e8795cccaaf

Best regards,
--  
Cheers,
Harry / Hyeonggon

