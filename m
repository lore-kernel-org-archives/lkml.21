Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738586;
	b=NOpNqQQbTd8oMbBvazOGj0ZeMUAozpQdJWNv6xlmHxR3+p+gS7Q2dvaQ6+m2xr6iSqPl
	 BY4pEc9nHInybp20wPHSFCXRvsF0fgdR37bfjscb9YWNzlqjFfzatsNB5WAsau++xVp4B
	 gW4Qt0YolwF6TJ+5SeM9foDtDdldLfmQIbiVctV32rWeiIsDuWLrrdI58Z82TTUuOxGTY
	 eOMATe30ZoUGzoK53pELfUeFo8DIL6RjiVVkPJ10HA8Aw7X77n3ffmN6yDnoj91DzvCtn
	 qqjI8vn3b7IfI16PyN0REicXMHKgir6ZMZw1br0oFTT5sEo30fOJR0R+c1Qm73K2Vig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NkAA8UQpID4J1711As0l5QgYJlaX+0Ut/8yFku18hEA=;
	b=tkdGw+Tw5b7IIfSPtP5dGyH6ArM7PGP+0tJiYe7XgQapZZnsQiawV5wolm3U+hvyrQHF
	 EK/E7OB8yupdQYiXSg/Or+S02SEoDVjySXUEx5LAWGvJq5u3YF+VlOTMlLTO/dcj1t1vY
	 tPwQSImQN11LvNpwwFLzmU0h2Kc9jRCk4NAaq4KKlJpt8ERAPmk0iCVewDjwlR9GeS1ji
	 4gjFUCRB/YPgYzO7U7GNdYKR5kBqmg62jGaijw0cjqfrJcwjxLcd8V0UDN1BLqy5vX8i/
	 r9lvz1fapW5vIFdXaXNrgTnc9ga1D1r5b0GApPBTO9RimJERBA9xjABKpHX5+SP19hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USJSW1nh;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B6E606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B6E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USJSW1nh
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdb684859cbso2662388a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738585; x=1797343385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NkAA8UQpID4J1711As0l5QgYJlaX+0Ut/8yFku18hEA=;
        b=USJSW1nh/CXgI0sUJJ7pCv4DteZ5b3NZhROt1y1G4wvrvtxvkRzaN/dw6xhvW+kW9a
         CDjEnh08cG9BduX/uKnYmkFUQtMKlePhT49hylHZICFARnu2GohcG3cXbICV6kc+buNC
         tjBvIVaVY93IQhFKDIxu7PvN0Bpdwa6QPRKmysObxmK40m3dWsCsMKzI/u2bJdlZRpNd
         DeDErZW/r2fu73q/8/7nay58D5yrL0GGLHTGPZWqPqcvEPba97UZV1eCAmzGenw2odPR
         Yknb256zMDfALOjAit5b8ktZwVwI8FhWZOzdiDfkVy4paVXHUaYeGmKm0fHTKbXZy+9j
         3/RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738585; x=1797343385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkAA8UQpID4J1711As0l5QgYJlaX+0Ut/8yFku18hEA=;
        b=AmJUmsny3PdCiUT7OEkE/nlpTejAM80u3KTmriMshbVi3er085UdTRdMN0eRLgDWeN
         Mqy8Rtpi2E9nJ4x8FnMvLAi2D+/90bpmxQCS2sTBap6ThAKdxv6zwsneSa6GwyjYg3nP
         PNrV+bnKczVog5g43ax7hEtw4jm75zOsJhEEc3T6JH3YnV4W45d/A8GY++H87Rlt/nlt
         QGUmO4DUyqbGLFLDHORfn5bgCwhUb4QibUNVH1m3QHivjxWYM30uBKbEbUietx1kk2CB
         oeROJhTagrm6LyoDg/WXeN0qLj5fF04iy3bH6hffhnUNhVtM9BIN5eZYDXBWkKf8KOA3
         oN6Q==
X-Forwarded-Encrypted: i=1; AL+hErEj/u1hSK2zT0DTBjSeFWDJDgMQuaD9E0TixpA9YSBOBqc0RIooi3Dw8onbjAbpoFZkf37pDXqDO9dDtWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLaTABFghz4zpvij0vFcEhFnki+D+bHDkWXKx76t/deWuRPFSM
	PHwG12POHQ4rVwt50gztdSBeIHp2WzbPhTAD/purNJ+aKw1kyh78ol1j
X-Gm-Gg: AZFdTZcDhlNX0WMxhnVRBaOvGEtH0BqaEmT0zb1nkshTLpgPXGmkyyY7+LxK6PZZ5u2
	JlXCj4hN2s6vIRMSmhZHMoIvkIpsBHso6+f9G9Icq1odwjf62cnGY34Agfr8WIkdtxWhFWwuENg
	WKS7ycACZFOzaB0X4XnJ5KKiFeVoxcSV8iLuavecBjz5339QzohRIk6dz1aQghKR5R76eDnmwjU
	S3CfHJQ9ZLt1i9RqzwiYzTXGzxRP1UCUVHX9eqBMb76dNt8QziDLvXqOLssPutrsHkKexNffasQ
	kOek/jzqk8QjinroKpK74OtagGghjL4SHgs3bNGocVW/X9ijZ5Ng/p0s/FJRcqQNSpYLaBmaoHV
	tM5/pcnFv+InIQnVzCNCvY+HXQmxPlhQ3YLrQuUUN5qOaG/Rqe02fI8OWBI/rUOYiaJ0R87Qa0Q
	/k9b7vJPk4e67NkdH2/uMMVhsvYj7mBgUidsBNLrTc3KcY20l4DxpVcg9UGhWm6BIz77w/D1gA/
	bJVJ0D2BOL89e2OwutlMfRB04uSGBiAd886HwrGYaR0lp/Vtsb7exR2d5hCFYeTEVRLM7AqZIGA
	eFHdhQHEKQtagd3bm4HGeXK7DZc=
X-Received: by 2002:a17:903:11c9:b0:2ed:1b02:f6f2 with SMTP id d9443c01a7336-2f1b9eab88fmr145493175ad.6.1796738584390;
        Tue, 08 Dec 2026 06:03:04 -0800 (PST)
Received: from srsys-zirajs ([147.46.174.210])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9e40sm67794025ad.23.2026.12.08.06.03.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:03:03 -0800 (PST)
From: Junseo Lim <zirajs7@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm/slub: cap the number of sheaves in each barn
Date: Tue,  8 Dec 2026 23:02:54 +0900
Message-ID: <20261208140254.6380-1-zirajs7@gmail.com>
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
and obtain or allocate more sheaves before the first task returns. The
recovery paths then put those sheaves into the barn without enforcing an
overall limit. Although this recovery path is uncommon, a userspace
workload can trigger it repeatedly, causing the barn to grow well beyond
its intended limits.

Limit each barn to 20 sheaves, counting its full, empty, and partial
sheaves. When the barn is full, a newly returned full sheaf replaces an
empty one if available; otherwise it is flushed and freed.

Fixes: 2d517aa09bbc ("slab: add opt-in caching layer of percpu sheaves")
Signed-off-by: Junseo Lim <zirajs7@gmail.com>
---
Tested in slab/for-next-fixes (0983f88e2d6d734dc35cd9ba4f4c3b4082555024)

Before the patch, an adversarial userspace workload caused the total
number of sheaves in the barn to reach 60-90. With the patch applied,
the number of sheaves remained below 20 under the same workload.

I ran hackbench -T -g 16 -l 30000 on x86_64 defconfig-based kernels with
CONFIG_SLUB_STATS=y. After one warm-up run, I measured 15 runs per
kernel:

                         mean (s)   stddev (s)
  unpatched                6.2067       0.0242
  patched (capped 20)      6.1962       0.0140

I did not observe a slowdown in this workload.

I chose a total limit of 20 rather than 10. With a limit of 10, full
sheaves can occupy every slot, leaving no room to retain empty sheaves.
In the 10-sheaf experiment, this coincided with substantial allocation
and free churn. For example, the counter deltas for the merged 704-byte
cache (:0000704) over the measured runs were:

                         sheaf_alloc   sheaf_free
  unpatched                         0            0
  cap=10                    1,431,768    1,431,768
  cap=20 (this patch)               2            0

 mm/slub.c | 96 +++++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 68 insertions(+), 28 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 45e077c7526c..20cd32d5981c 100644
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
@@ -3208,22 +3209,53 @@ static void barn_put_empty_sheaf(struct node_barn *barn, struct slab_sheaf *shea
 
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
+	struct slab_sheaf *evicted = NULL;
 	unsigned long flags;
+	bool stored = false;
 
 	spin_lock_irqsave(&barn->lock, flags);
 
+	if (barn->nr_empty + barn->nr_full +
+	    !!barn->sheaf_partial >= MAX_BARN_SHEAVES) {
+		if (!barn->nr_empty)
+			goto out_unlock;
+
+		evicted = list_first_entry(&barn->sheaves_empty,
+					   struct slab_sheaf, barn_list);
+		list_del(&evicted->barn_list);
+		barn->nr_empty--;
+	}
+
 	list_add(&sheaf->barn_list, &barn->sheaves_full);
 	barn->nr_full++;
+	stored = true;
 
+out_unlock:
 	spin_unlock_irqrestore(&barn->lock, flags);
+
+	if (evicted)
+		free_empty_sheaf(evicted->cache, evicted);
+
+	if (!stored) {
+		sheaf_flush_unused(sheaf->cache, sheaf);
+		free_empty_sheaf(sheaf->cache, sheaf);
+	}
+
+	return stored;
 }
 
 static struct slab_sheaf *barn_get_full_or_empty_sheaf(struct node_barn *barn)
@@ -4828,17 +4860,17 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
 
 	/*
 	 * If we put any empty or full sheaf to the barn below, it's due to
-	 * racing or being migrated to a different cpu. Breaching the barn's
-	 * sheaf limits should be thus rare enough so just ignore them to
-	 * simplify the recovery.
+	 * racing or being migrated to a different cpu. The put helpers
+	 * discard excess sheaves to keep the barn within its total limit.
 	 */
 
 	if (pcs->main->size == 0) {
+		empty = pcs->main;
+		pcs->main = full;
 		if (!pcs->spare)
-			pcs->spare = pcs->main;
+			pcs->spare = empty;
 		else
-			barn_put_empty_sheaf(barn, pcs->main);
-		pcs->main = full;
+			barn_put_empty_sheaf(barn, empty);
 		return pcs;
 	}
 
@@ -4854,8 +4886,10 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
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
@@ -5344,8 +5378,10 @@ void kmem_cache_return_sheaf(struct kmem_cache *s, gfp_t gfp,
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
@@ -5953,14 +5989,14 @@ static void __slab_free(struct kmem_cache *s, struct slab *slab,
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
+ * when we return the displaced full sheaf, barn_put_full_sheaf() either
+ * replaces an empty sheaf or flushes and frees the full sheaf.
  */
 static void __pcs_install_empty_sheaf(struct kmem_cache *s,
 		struct slub_percpu_sheaves *pcs, struct slab_sheaf *empty,
@@ -5995,9 +6031,11 @@ static void __pcs_install_empty_sheaf(struct kmem_cache *s,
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
@@ -6191,14 +6229,16 @@ static void rcu_free_sheaf(struct rcu_head *head)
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

