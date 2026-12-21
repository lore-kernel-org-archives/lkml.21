Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852537;
	b=w36Czps7+rrlEfM/mR6t4Z2L/KvpzxHueF9vb/oXCfCH/s7S95BxviJb6AI8m9EFzDgx
	 FJmqZRiULMVmsRjqU4SIDYYi6Pt4uwu3d06+BwAl24TZrsGC3cRVq6ksBV0xRx8gCf6RA
	 F5jzvgeg76vrwIW96UftYQmHNUQqxDoyMHd1YTeX8mPYUzgC43pjbLgAdkktWhhlO474E
	 tl1cs8J+zzI65Mth3Wq2LwSpAh5ubaEJx0nogQcWSUXGDTN/isGYvzzdeqIs3syj3AFTi
	 98hizID6X8McbiE22keFF2d2tKWifa3BZAQ1s8TPqkVknAN16HXFe2VyMcu8DV4+OFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5VSFpZoGmumsJxgmVnPsoT1c1hP9yr9f9BuqJTtYjgU=;
	b=CD9ttNalav5ykoxBOWKJ0C7zMuebG9KrHN1zYvDKgW4cYCo+ykjuPdDASoWGCNS2cTad
	 GlDSoYzBcVZsAAay2kHD13vaOkxU6kzFkrlvtmqpSHxasNc/U0/oAUoFuO0GE0xiZBPxQ
	 ZsMG8mFBTqwY7lK4R0liWeHNh7tu2LYIRA4ntfbl3Q2W1fFfF34Ider1VgI3j+0C99mM6
	 rKyqjwZoPGclf0my2HixCs3zqaRpk08T+semjByUjQLQb8/XohsK40x8LCeo3V/Pjx/PP
	 uWE4iKdJVpommOdkk3QfmBehw2Jb1iFCELPu6vrDWX2cS7kz4uvSjPHOtRQXz2NEA5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMc5W6s6;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F617606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F617606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMc5W6s6
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso1534501a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797852537; x=1798457337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5VSFpZoGmumsJxgmVnPsoT1c1hP9yr9f9BuqJTtYjgU=;
        b=gMc5W6s6wPKXedypPkEkpVgoR49mh/mTJXp+iSrkV4i2C3cjZuSas8scgZcWljh2Eb
         Qg7ObVtN6W1bVrQd1WKo1XblWW2Jw/RkTWrEUdMEZrignXzm+y08NtPGlfovWtv/dcOw
         7wYbBCg+Vra2B//EfpBfAFJFkz+KtC2zxby9u/tLi8yU3u3p0TF+x5LupvKNtFWLWg/n
         i8jm9tXoL4OMuFJIxGDqdLdtXxFTk25O1OcEgGs0vEQ2vv3hXuP58d/Qwz6uk7ihn8ON
         wxYhSfO+xRRYBIuFwbrTeJEdewVKEAfZ/uV0yGL/bEBghKlXJ1E8a4Qrj5kV8q/TvbOI
         L8AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852537; x=1798457337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5VSFpZoGmumsJxgmVnPsoT1c1hP9yr9f9BuqJTtYjgU=;
        b=JLtFeiCUaqLOJ66JPN8ZUVpWk3BSaWQlH421gOWlf8lYDQ9HA4Gi2iDbrFaFlCUCJb
         EWYo50Nxujf2BBfVLq18zun7xCF6eznf1VS7V6ZZlVynplkVoPfBc2e+TnYXjJqavHTP
         aMDZVv3aXZhJP4skJO4mTBgZRM/3vE0QJmcleisKW2zAPGvHYo+o9MMUjoQNQAbzBD03
         Ym4JtivxVYUJw88e/nP8ZLQgEi4RlL0784ktDbECQMIgiYiyWIaRGr1dVbhfqQ8i5sZZ
         udgYCIx5gyFwRZLvm4we6od19NNFGKed9fFgMBmvkBqkky8u72WYYCzbe64lJxGw6NDF
         wCAQ==
X-Forwarded-Encrypted: i=1; AL+hErHl/LoS8pm3WUkRzZ6RkwKoPZ4FNTWi31c+/PI0bNI3lwwpdkA68I0SVd2DpWKlYCN4V+kS1fQKVuxFrBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGlgBJXXH7TW9VzJyhHS02DsSZjM9JqAc5B4/X4HquoyHTsqoh
	KC5XXxoQt7DMLO3eDlSRhSkpM9N4R/r1yy9hHUkur2cICrmzitZJC5FdukWabA==
X-Gm-Gg: AZFdTZdDkU0ZQDn3TGBRzWdkkgXYhEyLO1xvWmgDm10c5Y22RsGc7iIIasaIYPYORnQ
	+TcWSsBSHMasQ8qhZPV9ZF6sKPZgFB6fQ4EGjdrjkca9ylQ9kJHDL1WK87krjqfN/8DmFB9um+F
	jJeeA126ZBESk1RlQlwjOqgURd/yB3JxoikUM0450r3xBqYDyZtvR0DYv35jTfzZ/OcOTAUttAG
	H6voxSZ86T/oBjF3O7mLCi5HoE+OLkkTiMi1PVYCvccWGMJpEZw3LtOFDNEmMT3GkCz4zw7MIbt
	SfJulhCWwXyMCwmhTvOjV4ez7ivFePi70SjMnjvZZ3kf+H0557YC0sPh/9l+1Ut0HOvu6LrAkdQ
	/MUHRPAF56x4wF5Bxio/3RqyJuLk2p3F9JswB9ZYrhrxJdiTINhujKyyj9OHCIdhu689B3j7jVS
	1y5tD89TjykcnXfCIqoL6HOfHRTqjJ2VMdMGUfrOOyfl3EStBmHojyRWIsKbs5c5ubQ7u+ntpMt
	SVdrDuebhbU2S8apPn4tErhoE2mlQD4s1XhemT6jaMVw1sRzVugsysxHOsqjEPSmkxCHegC64kq
	8znavziRWqh2zTpYRwFpEucPxgFiiejnP/Hz0WXD40xBkLtlCrVtkcGgwtDwam9V3Aolh9HSbQ9
	yzyRJgg==
X-Received: by 2002:a05:6a20:244c:b0:42f:d44d:dd21 with SMTP id adf61e73a8af0-42fd44ddf9dmr1063049637.28.1797852536400;
        Mon, 21 Dec 2026 03:28:56 -0800 (PST)
Received: from localhost.localdomain ([147.46.174.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm5597348a12.1.2026.12.21.03.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:28:55 -0800 (PST)
From: Junseo Lim <zirajs7@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] mm/slub: cap the number of sheaves in each barn
Date: Mon, 21 Dec 2026 20:28:46 +0900
Message-ID: <20261221112846.17064-1-zirajs7@gmail.com>
X-Mailer: git-send-email 2.56.1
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

During __pcs_replace_empty_main(), the per-CPU sheaf lock is released
while an empty sheaf is refilled. Other tasks can enter the same path
and obtain or allocate more sheaves before the first task returns.
The recovery paths then put those sheaves into the barn without
enforcing an overall limit. Although this recovery path is uncommon,
a userspace workload can trigger it repeatedly, causing the barn
to grow well beyond its intended limits.

Enforce a hard limit of 20 sheaves per barn, counting its full, empty,
and partial sheaves. Once the limit is reached, free the returned sheaf
instead, flushing its objects first if it is full.

Fixes: 2d517aa09bbc ("slab: add opt-in caching layer of percpu sheaves")
Signed-off-by: Junseo Lim <zirajs7@gmail.com>
---
changelog
v1 -> v2:
- Drop the eviction of an empty sheaf in barn_put_full_sheaf() (Harry Yoo)

v1: https://lore.kernel.org/linux-mm/20261208140254.6380-1-zirajs7@gmail.com/

I tried limiting each list to 2*MAX_{FULL,EMPTY}_SHEAVES in
barn_put_{full,empty}_sheaf() respectively, but this still allowed some
overshooting in the adversarial workload. In 20 runs, all of them got up
to a total of 40, and two even exceeded that bound, by 7 and 20. So
while this limits the overshooting to some extent, there are still
interleavings like the one Hao pointed out, where
barn_replace_empty_sheaf() turns a full sheaf into an empty one without
checking the limit.

To ensure the hard limit, checking the total of full, empty and partial
sheaves under barn->lock is reliable, and it has little overhead from
what I've tested. In the regular alloc/free paths, the total stays
within 10 unless there is a race, since a new sheaf is only added when
the barn has no empty sheaf and nr_full is below its limit. So a cap of
20 still leaves some room for rare races. It is also the most that
rcu_free_sheaf() would normally leave in the barn (10 full and 10
empty).

With this patch, the total stayed at or below 20 in 20 runs of the same
workload.

hackbench -T -g 16 -l 30000, 15 runs after one warm-up run:

                         mean (s)   stddev (s)
  unpatched                6.2067       0.0242
  patched                  6.1984       0.0363

One thing I left as is: at the cap, a sheaf can be flushed and freed with
cpu_sheaves->lock held, as Sashiko pointed out. It only happens at the
cap and keeps the callers simple, but I can defer it if you prefer.

If there is a better benchmark for this, please let me know.

 mm/slub.c | 78 ++++++++++++++++++++++++++++++++++++-------------------
 1 file changed, 51 insertions(+), 27 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 45e077c7526c..3e9561906c21 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -448,6 +448,7 @@ void stat_add(const struct kmem_cache *s, enum stat_item si, int v)
 
 #define MAX_FULL_SHEAVES	10
 #define MAX_EMPTY_SHEAVES	10
+#define MAX_BARN_SHEAVES	(MAX_FULL_SHEAVES + MAX_EMPTY_SHEAVES)
 
 struct node_barn {
 	spinlock_t lock;
@@ -3198,8 +3199,8 @@ static struct slab_sheaf *barn_get_empty_sheaf(struct node_barn *barn,
 
 /*
  * The following two functions are used mainly in cases where we have to undo an
- * intended action due to a race or cpu migration. Thus they do not check the
- * empty or full sheaf limits for simplicity.
+ * intended action due to a race or cpu migration. The put helpers limit
+ * the total number of sheaves in the barn.
  */
 
 static void barn_put_empty_sheaf(struct node_barn *barn, struct slab_sheaf *sheaf)
@@ -3208,22 +3209,38 @@ static void barn_put_empty_sheaf(struct node_barn *barn, struct slab_sheaf *shea
 
 	spin_lock_irqsave(&barn->lock, flags);
 
-	list_add(&sheaf->barn_list, &barn->sheaves_empty);
-	barn->nr_empty++;
+	if (barn->nr_empty + barn->nr_full +
+	    !!barn->sheaf_partial < MAX_BARN_SHEAVES) {
+		list_add(&sheaf->barn_list, &barn->sheaves_empty);
+		barn->nr_empty++;
+		spin_unlock_irqrestore(&barn->lock, flags);
+		return;
+	}
 
 	spin_unlock_irqrestore(&barn->lock, flags);
+	free_empty_sheaf(sheaf->cache, sheaf);
 }
 
-static void barn_put_full_sheaf(struct node_barn *barn, struct slab_sheaf *sheaf)
+static bool barn_put_full_sheaf(struct node_barn *barn, struct slab_sheaf *sheaf)
 {
 	unsigned long flags;
 
 	spin_lock_irqsave(&barn->lock, flags);
 
-	list_add(&sheaf->barn_list, &barn->sheaves_full);
-	barn->nr_full++;
+	if (barn->nr_empty + barn->nr_full +
+	    !!barn->sheaf_partial < MAX_BARN_SHEAVES) {
+		list_add(&sheaf->barn_list, &barn->sheaves_full);
+		barn->nr_full++;
+		spin_unlock_irqrestore(&barn->lock, flags);
+		return true;
+	}
 
 	spin_unlock_irqrestore(&barn->lock, flags);
+
+	sheaf_flush_unused(sheaf->cache, sheaf);
+	free_empty_sheaf(sheaf->cache, sheaf);
+
+	return false;
 }
 
 static struct slab_sheaf *barn_get_full_or_empty_sheaf(struct node_barn *barn)
@@ -4828,9 +4845,8 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
 
 	/*
 	 * If we put any empty or full sheaf to the barn below, it's due to
-	 * racing or being migrated to a different cpu. Breaching the barn's
-	 * sheaf limits should be thus rare enough so just ignore them to
-	 * simplify the recovery.
+	 * racing or being migrated to a different cpu. The put helpers
+	 * discard excess sheaves to keep the barn within its total limit.
 	 */
 
 	if (pcs->main->size == 0) {
@@ -4854,8 +4870,10 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
 	}
 
 barn_put:
-	barn_put_full_sheaf(barn, full);
-	stat(s, BARN_PUT);
+	if (barn_put_full_sheaf(barn, full))
+		stat(s, BARN_PUT);
+	else
+		stat(s, BARN_PUT_FAIL);
 
 	return pcs;
 }
@@ -5344,8 +5362,10 @@ void kmem_cache_return_sheaf(struct kmem_cache *s, gfp_t gfp,
 		return;
 	}
 
-	barn_put_full_sheaf(barn, sheaf);
-	stat(s, BARN_PUT);
+	if (barn_put_full_sheaf(barn, sheaf))
+		stat(s, BARN_PUT);
+	else
+		stat(s, BARN_PUT_FAIL);
 }
 
 /*
@@ -5953,14 +5973,14 @@ static void __slab_free(struct kmem_cache *s, struct slab *slab,
  * the empty sheaf, we need to handle some unlikely but possible cases.
  *
  * If we put any sheaf to barn here, it's because we were interrupted or have
- * been migrated to a different cpu, which should be rare enough so just ignore
- * the barn's limits to simplify the handling.
+ * been migrated to a different cpu. The put helpers discard excess sheaves
+ * to keep the barn within its total limit.
  *
  * An alternative scenario that gets us here is when we fail
  * barn_replace_full_sheaf(), because there's no empty sheaf available in the
- * barn, so we had to allocate it by alloc_empty_sheaf(). But because we saw the
- * limit on full sheaves was not exceeded, we assume it didn't change and just
- * put the full sheaf there.
+ * barn, so we had to allocate it by alloc_empty_sheaf(). If the barn is full
+ * when we return the displaced full sheaf, barn_put_full_sheaf() flushes and
+ * frees it.
  */
 static void __pcs_install_empty_sheaf(struct kmem_cache *s,
 		struct slub_percpu_sheaves *pcs, struct slab_sheaf *empty,
@@ -5995,9 +6015,11 @@ static void __pcs_install_empty_sheaf(struct kmem_cache *s,
 	 * We probably failed barn_replace_full_sheaf() due to no empty sheaf
 	 * available there, but we allocated one, so finish the job.
 	 */
-	barn_put_full_sheaf(barn, pcs->main);
-	stat(s, BARN_PUT);
-	pcs->main = empty;
+	swap(pcs->main, empty);
+	if (barn_put_full_sheaf(barn, empty))
+		stat(s, BARN_PUT);
+	else
+		stat(s, BARN_PUT_FAIL);
 }
 
 /*
@@ -6191,14 +6213,16 @@ static void rcu_free_sheaf(struct rcu_head *head)
 		goto empty;
 
 	/*
-	 * Checking nr_full/nr_empty outside lock avoids contention in case the
-	 * barn is at the respective limit. Due to the race we might go over the
-	 * limit but that should be rare and harmless.
+	 * Checking nr_full outside the lock avoids contention when the full
+	 * list is at its limit. The put helper enforces the total limit
+	 * under the lock.
 	 */
 
 	if (data_race(barn->nr_full) < MAX_FULL_SHEAVES) {
-		stat(s, BARN_PUT);
-		barn_put_full_sheaf(barn, sheaf);
+		if (barn_put_full_sheaf(barn, sheaf))
+			stat(s, BARN_PUT);
+		else
+			stat(s, BARN_PUT_FAIL);
 		return;
 	}
 
-- 
2.56.1

