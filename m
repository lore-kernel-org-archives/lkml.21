Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006901;
	b=2ksCBuFVqHMkAVGCXPTdVh2Qo3nMwi7ZUBZAyke+SZXEA5RYXkWFcW0MVPsFHFTm3bUu
	 K/nFTeiLIo0RDeSUdtD5ylECDUMFzoSAngRedRFaFEz1euZd00bEbe0deD+z7mK0EYW5y
	 Sc3TPhX6VSLUFgGqTVLZUCnMfMJrkqBNuZ7QEG3egzNR7zhHY3kW2zgFsngH83RXlWL9/
	 syNM+xiCQFfxF+GyiTLT+eTe497FWM8E1uyPvzOi6FagPykyDLX+5+T84j5zh5jnquPON
	 fAXE6QIHRtBOb6HUfXjntbs8dOep2CXsnXAX93/oHwwwDxgFg8kGidEdmd0WTJIzaPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cp0Fl+MQS4dPhC31QRSh4zLTyhxpoKSUPfhU7jmn1cI=;
	b=xbJte6PRoXdJKKSQV6UkkqiMX+prywEWWD9+cfqatL8MBIP9isTXkVChWtwbZas61yKj
	 zKgKmdugR+p738YkVhMGPYOHatDDNLZQxrOLEsY0zDtVRQgzLmTks9MF3RqpoJJW4pKUj
	 3zwYWn2Pg7a3Evoo4kEfwUCcZ6D3r8TgtVSv/EPy646OD2jCAZuENqMHGd8oY8iWVwuoS
	 d4i/XW+3L3HQOPGJxWg4zy6xWAhEWTlRlcBc4anSDHWHpNmAvyVzUPErSPI0EQhf7KQJX
	 QyWLVmPoFj4jdt+SpNCwCgLd37QaX714hUYDWDxEwnEz5FCxpOngPQI+51Ow36J8Ncw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h3ZkVu/H";
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CB3606A69E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CB3606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3ZkVu/H
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-57148b8ec14so344689b6e.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006900; x=1797611700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cp0Fl+MQS4dPhC31QRSh4zLTyhxpoKSUPfhU7jmn1cI=;
        b=h3ZkVu/HDqmYEqGRMsuN6hQsdU9UNdYcMU3U/gwAIUaszeOkG5vBz9PrkNpvi+wWbW
         TbZSisUX7Cp4Aw7i0UUJKq4LbOS4IbOgZVZIvY7qNXBGxMbf/ivMKYP8jTI2U896zIvt
         HNh5/klxtFUTyQtJfCp8k+3tza13dhRq9lbmOS+mBwmTAqDn0VeVqXKo5Gy8cAXJ4pLh
         MT8W4+9EFtlfbebrOVYi4MztYAUpPoEFE3PG8zl4n1qJp/HuPR1n00v+3c2BIT5oof6d
         aBJZTAC1oVeDrvgedv56vUewqtE173Rs6AkangGMuLNeHz7z6QmUAhhslQk/7LoCyMDl
         jGOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006900; x=1797611700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cp0Fl+MQS4dPhC31QRSh4zLTyhxpoKSUPfhU7jmn1cI=;
        b=y1JWTu1wWcjvFVxJj2vEZKE8p0S6wJPbYkxaWf883ciXQ+1H17kHYKCHkXRgWoqGYF
         qLAwpJ4g5/kYsCLOMGQ9+ZPAeagtgXTzVHp2JlmnedxBYdTu741UpAQ1kC8FEqX6rt3Y
         Mg0gHmFrADPxHKC0ESU0EZ3RV4bQFtSLJ3RuGp/lTtXNOf4vn4Hpw0Zr8klw0qeSJs+u
         VUoVyd6lLC6C+qYe5Nr2WWr0Bq6dUyKNxaKt045nNktH2bJX/LDUxbM1gBp2/GsdE4M0
         18oQEAoivm7GvY4BFbo1MDkU4NaaXXk3VWZeFgg0l+O0myBHAv+WqDQLVWRkPKDgnm5W
         IO6Q==
X-Forwarded-Encrypted: i=1; AL+hErFVECW5tTpsIW3Iavym3FcDN2AqwRTP/fwlCUI1pBMHhaAjmLg67J/R0Q70mss8LzZ78mgHxyF/vW8f2u4=@vger.kernel.org
X-Gm-Message-State: APuU4Z83RCj2dMHT8omZKL5++FO8VZ7L4mynPkbjxx0rVAEs/AsT57fw
	gG2D+kpG2UAkX8pBEbRH2o0Z/JQxJCN4k/FsO/xMwZ1Q+3DEPnVaqpet3ovzWNmo
X-Gm-Gg: AZFdTZeaSa5nWJjB6Uy6n1ws+No4vEq5grsHU0sKJAn1a9621z+rbXsB6Z51Cwbbo5v
	5oTHsoGVq85P+jdAkqHghM0YrD1Jf6Nn/aiaEjTJ/Tf5ELqnoVu/iK+wedk0KCTurE3hnqe3TJZ
	JSoCx3m9IaenKuuXCEnSQSP5+iOzEpxpjQljoVU4SR4gg9nZcFL63TalexrQjcHTWVUbhnJAJqF
	iV0dRdoW7/wagFQfaw2FVs9vWJof3a9t7RJ6AKFdLkVPFiJVrM/Z/VZS7ZB4KNTAB4MBLGCj7rV
	SPKXnywAWBMGCBrNa4XRo7C+8RhIj1qymb6c2XDFZDgBiZcoDF4w1ugHX0gIPYWWe6K5u93DElQ
	aVL4FmyVtF0KFLz8hTapIGNYhGZh/RzV9uNLaxrkEnxS4izoGk6iBiHtMGlZFZTOPnDOwqCJX/D
	Nr94Mb73vNRATEgVa1av+mjD3kjQHH8MVVchkkK93wl0cgh85NLDFYpn8HUHKvDRkfOG0dTLFHg
	ioTjRFb9KwfpOC1c+yKbWve4StvVIAWuKy6YqZ0JREP05JScUDgqkXwKlMtbICPpEz0hHpWsEq0
	IhEYB8DBQEcpAnz1RfOcfYrEcNUR/EpgcQw4Iu6btIlABdxovc056/iWwGXH
X-Received: by 2002:a05:6808:1583:b0:571:c073:74a1 with SMTP id 5614622812f47-57fc5e791b8mr3329273b6e.6.1797006899827;
        Fri, 11 Dec 2026 08:34:59 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4f::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm2244828fac.0.2026.12.11.08.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:34:59 -0800 (PST)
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
	Chris Down <chris@chrisdown.name>,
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
Subject: [PATCH v10 3/7] mm/page_counter: make page_counter_try_charge() stock-aware
Date: Fri, 11 Dec 2026 08:34:50 -0800
Message-ID: <20261211163455.2088401-4-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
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

Make page_counter_try_charge() consume stock transparently to callers
while preserving the same semantics as try_charge_memcg's greedy
charge attempt, refill, and !allow_spinning special case.

page_counter_try_charge gets two new parameters, may_batch and
nr_charged.

may_batch is intended to preserve the behavior of !allow_spinning
scenarios in try_charge_memcg, where the goal is to charge as quickly
as possible, without evicting other stock slots or making a greedy
charge to refill the stock.

nr_charged is used to reflect the size of the successful hierarchy
charge, preserving the existing batch-based memory.high accounting
for current->memcg_nr_pages_over_high. As with refill_stock() today,
the full charge is reported even if the excess is later uncharged
because the stock could not accept it. This only affects memory.high
throttling heuristics and never fails a charge.

So this preserves the existing accounting heuristic. Accounting for
credits returned by refill would be a separate behavioral change which
may be addressed in a future follow-up.

As of this patch, no page_counter has stock yet, so there are no
functional changes intended.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 include/linux/page_counter.h |  4 +-
 kernel/cgroup/dmem.c         |  2 +-
 mm/hugetlb_cgroup.c          |  2 +-
 mm/memcontrol-v1.c           |  3 +-
 mm/memcontrol.c              |  8 ++--
 mm/page_counter.c            | 85 +++++++++++++++++++++++++++++++-----
 6 files changed, 86 insertions(+), 18 deletions(-)

diff --git a/include/linux/page_counter.h b/include/linux/page_counter.h
index 9cec5b3aa3842..3be67bee4ceb7 100644
--- a/include/linux/page_counter.h
+++ b/include/linux/page_counter.h
@@ -105,8 +105,8 @@ long page_counter_margin(const struct page_counter *counter);
 void page_counter_cancel(struct page_counter *counter, unsigned long nr_pages);
 void page_counter_charge(struct page_counter *counter, unsigned long nr_pages);
 bool page_counter_try_charge(struct page_counter *counter,
-			     unsigned long nr_pages,
-			     struct page_counter **fail);
+			     unsigned long nr_pages, struct page_counter **fail,
+			     bool may_batch, unsigned long *nr_charged);
 void page_counter_refill_stock(struct page_counter *counter,
 			       unsigned long nr_pages);
 void page_counter_drain_stock_fully(struct page_counter_stock_pcp *stock);
diff --git a/kernel/cgroup/dmem.c b/kernel/cgroup/dmem.c
index d49ed5d4a9237..dd325e9413fb5 100644
--- a/kernel/cgroup/dmem.c
+++ b/kernel/cgroup/dmem.c
@@ -736,7 +736,7 @@ int dmem_cgroup_try_charge(struct dmem_cgroup_region *region, u64 size,
 		goto err;
 	}
 
-	if (!page_counter_try_charge(&pool->cnt, size, &fail)) {
+	if (!page_counter_try_charge(&pool->cnt, size, &fail, false, NULL)) {
 		if (ret_limit_pool) {
 			*ret_limit_pool = container_of(fail, struct dmem_cgroup_pool_state, cnt);
 			css_get(&(*ret_limit_pool)->cs->css);
diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
index 67446ad417571..e92bff5e641fc 100644
--- a/mm/hugetlb_cgroup.c
+++ b/mm/hugetlb_cgroup.c
@@ -320,7 +320,7 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
 
 	if (!page_counter_try_charge(
 		    __hugetlb_cgroup_counter_from_cgroup(h_cg, idx, rsvd),
-		    nr_pages, &counter)) {
+		    nr_pages, &counter, false, NULL)) {
 		ret = -ENOMEM;
 		hugetlb_event(h_cg, idx, HUGETLB_MAX);
 		css_put(&h_cg->css);
diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f2868885071..a146e54c6f9f7 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -2193,7 +2193,8 @@ bool memcg1_charge_skmem(struct mem_cgroup *memcg, unsigned int nr_pages,
 {
 	struct page_counter *fail;
 
-	if (page_counter_try_charge(&memcg->tcpmem, nr_pages, &fail)) {
+	if (page_counter_try_charge(&memcg->tcpmem, nr_pages, &fail,
+				    false, NULL)) {
 		memcg->tcpmem_pressure = 0;
 		return true;
 	}
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 926511a664130..cef6cc06d48aa 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2862,13 +2862,14 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 
 	reclaim_options = MEMCG_RECLAIM_MAY_SWAP;
 	if (do_memsw_account() &&
-	    !page_counter_try_charge(&memcg->memsw, batch, &counter)) {
+	    !page_counter_try_charge(&memcg->memsw, batch, &counter, false,
+				     NULL)) {
 		mem_over_limit = mem_cgroup_from_counter(counter, memsw);
 		reclaim_options &= ~MEMCG_RECLAIM_MAY_SWAP;
 		goto reclaim;
 	}
 
-	if (page_counter_try_charge(&memcg->memory, batch, &counter))
+	if (page_counter_try_charge(&memcg->memory, batch, &counter, false, NULL))
 		goto done_restock;
 
 	if (do_memsw_account())
@@ -6093,7 +6094,8 @@ int __mem_cgroup_try_charge_swap(struct folio *folio)
 		private_id = mem_cgroup_private_id_get(memcg, nr_pages);
 
 		if (!mem_cgroup_private_id_is_root(private_id) &&
-		    !page_counter_try_charge(&memcg->swap, nr_pages, &counter)) {
+		    !page_counter_try_charge(&memcg->swap, nr_pages, &counter,
+					     false, NULL)) {
 			memcg_memory_event(memcg, MEMCG_SWAP_MAX);
 			memcg_memory_event(memcg, MEMCG_SWAP_FAIL);
 			mem_cgroup_private_id_put(private_id, nr_pages);
diff --git a/mm/page_counter.c b/mm/page_counter.c
index 4d8c0751a55ad..e1d62f0fc7369 100644
--- a/mm/page_counter.c
+++ b/mm/page_counter.c
@@ -154,23 +154,79 @@ static void page_counter_drain_stock(struct page_counter_stock_pcp *stock,
 	css_put(counter->stock_css);
 }
 
+/*
+ * Consume the cached charge if enough nr_pages are present, otherwise return
+ * failure. Also return failure for charge requests larger than
+ * PAGE_COUNTER_STOCK_BATCH or if the local lock is already taken.
+ */
+static bool page_counter_consume_stock(struct page_counter *counter,
+				       unsigned long nr_pages)
+{
+	struct page_counter_stock_pcp __percpu *stock = READ_ONCE(counter->stock);
+	struct page_counter_stock_pcp *pcp_stock;
+	u8 stock_pages;
+	bool ret = false;
+	int i;
+
+	if (!stock || unlikely(nr_pages > PAGE_COUNTER_STOCK_BATCH ||
+			       !local_trylock(&stock->lock)))
+		return false;
+
+	pcp_stock = this_cpu_ptr(stock);
+	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++) {
+		struct page_counter *cached = pcp_stock->cached[i];
+
+		if (counter != cached)
+			continue;
+
+		stock_pages = pcp_stock->nr_pages[i];
+		if (unlikely(stock_pages < nr_pages))
+			break;
+
+		stock_pages -= nr_pages;
+		WRITE_ONCE(pcp_stock->nr_pages[i], stock_pages);
+		if (unlikely(!stock_pages)) {
+			WRITE_ONCE(pcp_stock->cached[i], NULL);
+			css_put(counter->stock_css);
+		}
+		ret = true;
+		break;
+	}
+	local_unlock(&stock->lock);
+
+	return ret;
+}
+
 /**
- * page_counter_try_charge - try to hierarchically charge pages
+ * page_counter_try_charge - try to hierarchically charge pages using stock
  * @counter: counter
- * @nr_pages: number of pages to charge
- * @fail: points first counter to hit its limit, if any
+ * @nr_pages: number of pages requested
+ * @fail: points to the first counter to hit its limit, if any
+ * @may_batch: whether a stock miss may trigger a batch charge
+ * @nr_charged: optional; set to the hierarchy charge size on success
  *
- * Returns %true on success, or %false and @fail if the counter or one
- * of its ancestors has hit its configured limit.
+ * Return: %true if the request was satisfied. A failed batch charge may update
+ * @fail before an exact retry succeeds.
  */
 bool page_counter_try_charge(struct page_counter *counter,
-			     unsigned long nr_pages,
-			     struct page_counter **fail)
+			     unsigned long nr_pages, struct page_counter **fail,
+			     bool may_batch, unsigned long *nr_charged)
 {
+	unsigned long charge = nr_pages;
 	struct page_counter *c;
 	bool protection = track_protection(counter);
 	bool track_failcnt = counter->track_failcnt;
 
+	if (READ_ONCE(counter->stock) && may_batch)
+		charge = max(nr_pages, PAGE_COUNTER_STOCK_BATCH);
+
+retry:
+	if (page_counter_consume_stock(counter, nr_pages)) {
+		if (nr_charged)
+			*nr_charged = 0;
+		return true;
+	}
+
 	for (c = counter; c; c = c->parent) {
 		long new;
 		/*
@@ -187,9 +243,9 @@ bool page_counter_try_charge(struct page_counter *counter,
 		 * we either see the new limit or the setter sees the
 		 * counter has changed and retries.
 		 */
-		new = atomic_long_add_return(nr_pages, &c->usage);
+		new = atomic_long_add_return(charge, &c->usage);
 		if (new > c->max) {
-			atomic_long_sub(nr_pages, &c->usage);
+			atomic_long_sub(charge, &c->usage);
 			/*
 			 * This is racy, but we can live with some
 			 * inaccuracy in the failcnt which is only used
@@ -210,11 +266,20 @@ bool page_counter_try_charge(struct page_counter *counter,
 				WRITE_ONCE(c->watermark, new);
 		}
 	}
+	if (charge > nr_pages)
+		page_counter_refill_stock(counter, charge - nr_pages);
+	if (nr_charged)
+		*nr_charged = charge;
 	return true;
 
 failed:
 	for (c = counter; c != *fail; c = c->parent)
-		page_counter_cancel(c, nr_pages);
+		page_counter_cancel(c, charge);
+
+	if (charge > nr_pages) {
+		charge = nr_pages;
+		goto retry;
+	}
 
 	return false;
 }
-- 
2.53.1-Meta

