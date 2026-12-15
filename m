Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324150;
	b=fMNNoSVRqCpZFHyolbO0BwErL6J/u8DQEr/4JlxGMHqjCx+H1cF6GKHSPnOUx4T7e0gn
	 a9sRHGdjP9dkOw8JpgdSFn2bknV+oRLgu0GzfLyS+V+JgW8NwSktFWQRu5gBZyeuCvBl1
	 zG/RM59AxbkBCZBE+nUt21hbu5PPgnwq/EkV/a763pntilFvGiCa3992YFQFGLabFUcPD
	 fSUN/0B57UXDxjv/W5QFIkAhmZ9UK9AbA+OJ0o9F7ZvIao4pJnQg9b8QShd4MTfYxxvXu
	 hOo3o5Zu8QFHiLW0aJCzzIzzj4GTilWo1D9gahGPqBgS8KeKLF7G/lJVqt/ELUhCoHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jmX5pyP0NFT5spc711qLPqI/QwAn1pkt0K+60ccOHDo=;
	b=szJtLlyfQHSyJc8hts/pCM9J9yqN3OOc/qVLu32OXZk6v0OobkV4JfCijaC8ab5al/0g
	 s5BFDGAK2Z3B0SNTveb1XYXeChAsa2RhkfbkH0NfFS4s3CPlgpw6sQS15XwUmqWFfuiri
	 KySkhdZmQDjXWPHnRVe7bRtOt4nNdehYh5POlU5YiaF+KDOnIfRJGbBPam20zFcClrWo5
	 tLcqKOKg0+rsuI+yphFFPL94tmQRdpT0Aq0wH9+7aZxFTJcZ9VLjTZqHDdHPitOsgW5cQ
	 GiqXIdSZK/D18jmclqjoIociur994g4nNB/uizOUcFZafvqHpEBfEL6qjER6qUlotFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3bpfaQc;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B86C60A2600
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B86C60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3bpfaQc
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d60183f9so519057c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324148; x=1797928948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jmX5pyP0NFT5spc711qLPqI/QwAn1pkt0K+60ccOHDo=;
        b=Z3bpfaQcNPIcy4HpMZZFeZelcdCe+VBb8BIHhgW5vznf2x3ziPL2DI4MuSmxcLappm
         gakZciLDDLkaJcOWFQuNrYq2NIuhK4uEQA5WMV/37rrbmcNoJn0wb9whhyKNgjewcduH
         vRIPs3dPzdxgWXqeo83Nyxf1PBhL8wCSsy1RVtUOcNayEBcVVSd7DQqqxHGLn3fyHDcu
         nrriC0l5gLOE6dmTeGqT03eN9WnzKhx0EgOZptxjUVbdoizbdjgp01cBO2LKf5Nd1/Wj
         4NHk1DLMXfAXIUcvX2R/ahcvAoVK+ieL6O4FXa1xIgm6ViPvayqElZVS1J/1cG6tQVul
         3ZQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324148; x=1797928948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jmX5pyP0NFT5spc711qLPqI/QwAn1pkt0K+60ccOHDo=;
        b=bliJX0SfsvY1yVnal4rVo0WAr2jW7NOo50wLFu+OgfFQzFEAky7GGoDQEFvAYUP128
         EBhK96scQfbN7C4z7BGQl32MjpLO+OzzpPFvm3QDC8Ujfa3FzwXlCd2eB1PKF3koqrjH
         JNki8ir5TfDzy8VUg2U4+co3tbyAI8fcBEE0TL74wR7UvKtPpHrG9gYKpRLt7BBNFDg1
         M/BifAU6jlHvykAGla52m2mpQnJCU7kw9cswu5aRc2jmMzpPvcPfwS8pAy5+t/0qFz9X
         q3nMBjQWN262IS+Tu7i67jyJXEdnSKfuudsQ/QFispv/xcIWILZI8AvwFGV/ZGuJhuem
         d41g==
X-Forwarded-Encrypted: i=1; AL+hErH2fjcd5NmNL1Gzv7KU2EUysagZ7zSYyqfAuOsRV+YndDq2MfO9nrmBlbfPMMaZVE/z3nCEss8OTSAhT/k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KduT98flYF0Mk24sqT3ITw270QbCNtvl+DHJkSmNPVMxMWhIf
	ALiXt567MPg3RSvEHqjl5ECybJC1sg5zvC6fpu+gBdpubDnuMHtqJ3GO
X-Gm-Gg: AZFdTZfCss8nfJCOeFr5uc+PXHmmLePULeU9DmYMSc9l4U45jPlIJlDIIiD7q/xK6rZ
	6vwrfhMu8hyTplBd4HjDa5Xb9jD3cZSy6USz1f1V89TGRTC3IDDIFJ9JjcbitRvnzrsrldsRJrs
	ssGtfocGB63+V2OoX11NKgSWiqOnJY+aMyLdUaVlI8NhAJqUO6gg48fnfU9KofNc46MXRYTZ7J/
	vUGliCMGcs18walYK4rssTjX6GYajh0aAWZNvWwp+QxUklgzEKVy+ej8XoH2jUHLuur1vfrUye9
	QTUVwrsYcHWL7y4UkD9U6CpMabS+Wb7DkrkUHWvztG0GfIV6lxRuz3KV2F+wgr6pKWNMAdtiztl
	HcDwbAYCrqt0JtsNnWOqL6F8ZbgRcWwV0r0pTxwo70+ArQrEBtMa08NebdF0hDY9u0VOB3CxTK4
	ZuwNm36C5E/Qw/KmC27KWtvUQoOVem7QvWto8nI3QuJGZPA1SzBFgtFJ5fR5JmQjILSL+S7kNGX
	kKDcRnXthlO3IWpwpS+ghLeUt2bKicrJ+xQ0OaFml8zScnV+/qklZKsCDlzQT4McWwLGPz1dcve
	+L74bqSOHXmHsLlFIV0Eb5J1jvH2F3u1fBuCFJjNTg==
X-Received: by 2002:a05:7023:c9d7:20b0:1b6:1fd3:dece with SMTP id a92af1059eb24-1b783bcb038mr1192473c88.7.1797324148215;
        Tue, 15 Dec 2026 00:42:28 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:27 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: [PATCH v7 04/10] mm: zswap: Batched objcg charging/referencing and pool referencing
Date: Tue, 15 Dec 2026 00:42:10 -0800
Message-Id: <20261215084216.426-5-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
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

A new obj_cgroup_charge_zswap_many() is added to enable batch charging
of compressed bytes for multiple pages/incompressible pages in order to
accurately update the MEMCG_ZSWAP* counters.

With this, zswap_store_pages() does the zswap atomics counter
increments, getting pool references, getting objcg references and objcg
zswap charging at the batch level.

Performance validation with ZSTD on Intel Sapphire Rapids:
==========================================================
usemem30 with Silesia dataset at 100% over-commit:
  usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g
  Cgroup memory.high: 90G
  zswap max_pool_percent: 50%
  zswap compressor: ZSTD
  mTHP enabled: 2048kB

                         before          after
 ----------------------------------------------
 Workload metrics (Average across 10 iterations):

 Sys time (sec)      3,725.2198     3,731.5372
 CoV Sys time             0.85%	         0.63%
 Throughput (KB/s)       63,329	        63,260
 CoV Throughput           0.88%	         0.71%
 zswap_store()       2,271.4653	    2,265.9400
   aggregate
   latency (sec)
 CoV zswap_store()        0.04%	         0.03%
   latency

 zswap_store() latency distribution - PMD folios:
 Average (us)        15,925.824     15,850.314
 p50 (us)            16,801.496     16,713.317
 p95 (us)            20,269.154     20,199.495
 p99 (us)            20,591.615     20,543.885
 Calls                  922,600        922,607

 zswap_store() latency distribution - 4K folios:
 Average (us)            29.155         29.203
 p50 (us)                29.068         29.114
 p95 (us)                31.695         31.709
 p99 (us)                33.533         33.509
 Calls              275,130,861	   275,170,246

 Note:
   zswap_store() bpftrace latency runs were done separately, so as to
   not allow bpftrace overhead to skew workload level metrics
   (Sys time/Throughput).

 CoV (Variance):
   Coefficient of variation (relative standard deviation) measures
   spread relative to the mean rather than statistical variance.

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/linux/memcontrol.h | 13 ++++++++---
 mm/memcontrol.c            | 16 ++++++++-----
 mm/zswap.c                 | 46 ++++++++++++++++++++++----------------
 3 files changed, 47 insertions(+), 28 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index e58506977552..535776ce4455 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1249,6 +1249,11 @@ struct mem_cgroup *mem_cgroup_from_css(struct cgroup_subsys_state *css)
 	return NULL;
 }
 
+static inline void obj_cgroup_get_many(struct obj_cgroup *objcg,
+				       unsigned long nr)
+{
+}
+
 static inline void obj_cgroup_get(struct obj_cgroup *objcg)
 {
 }
@@ -1951,7 +1956,8 @@ static inline void mem_cgroup_calculate_protection_path(struct mem_cgroup *root,
 
 #if defined(CONFIG_MEMCG) && defined(CONFIG_ZSWAP)
 bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  u8 nr_pages, u8 nr_incomp_pages);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
 
@@ -1965,8 +1971,9 @@ static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
 	return true;
 }
-static inline void obj_cgroup_charge_zswap(struct obj_cgroup *objcg,
-					   size_t size)
+static inline void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg,
+						size_t size, u8 nr_pages,
+						u8 nr_incomp_pages)
 {
 }
 static inline void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg,
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index f077e59a339f..cfc888ba912f 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6348,14 +6348,18 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 }
 
 /**
- * obj_cgroup_charge_zswap - charge compression backend memory
+ * obj_cgroup_charge_zswap_many - bulk charge compression backend memory
+ *                                from compressing a batch of pages.
  * @objcg: the object cgroup
- * @size: size of compressed object
+ * @size: total compressed length of a batch of compressed objects
+ * @nr_pages: # of pages that were compressed to store in zswap
+ * @nr_incomp_pages: # of incompressible pages to store in zswap
  *
  * This forces the charge after obj_cgroup_may_zswap() allowed
  * compression and storage in zswap for this cgroup to go ahead.
  */
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  u8 nr_pages, u8 nr_incomp_pages)
 {
 	struct mem_cgroup *memcg;
 
@@ -6374,9 +6378,9 @@ void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(objcg);
 	mod_memcg_state(memcg, MEMCG_ZSWAP_B, size);
-	mod_memcg_state(memcg, MEMCG_ZSWAPPED, 1);
-	if (size == PAGE_SIZE)
-		mod_memcg_state(memcg, MEMCG_ZSWAP_INCOMP, 1);
+	mod_memcg_state(memcg, MEMCG_ZSWAPPED, nr_pages);
+	if (nr_incomp_pages)
+		mod_memcg_state(memcg, MEMCG_ZSWAP_INCOMP, nr_incomp_pages);
 	rcu_read_unlock();
 }
 
diff --git a/mm/zswap.c b/mm/zswap.c
index eff1b4bf1a1a..434bf0a63448 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -481,12 +481,12 @@ static int __must_check zswap_pool_tryget(struct zswap_pool *pool)
 }
 
 /* The caller must already have a reference. */
-static void zswap_pool_get(struct zswap_pool *pool)
+static inline void zswap_pool_get_many(struct zswap_pool *pool, u8 nr)
 {
-	percpu_ref_get(&pool->ref);
+	percpu_ref_get_many(&pool->ref, nr);
 }
 
-static void zswap_pool_put(struct zswap_pool *pool)
+static inline void zswap_pool_put(struct zswap_pool *pool)
 {
 	percpu_ref_put(&pool->ref);
 }
@@ -1560,7 +1560,8 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 			      struct zswap_pool *pool,
 			      struct obj_cgroup *objcg)
 {
-	u8 i, store_fail_idx = 0;
+	u8 i, store_fail_idx = 0, nr_incomp = 0;
+	size_t total_batch_comp_length = 0;
 	bool ret;
 
 	zc->nr_pages = end - start;
@@ -1627,22 +1628,10 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 		if (unlikely(old))
 			zswap_entry_free(old);
 
-		/*
-		 * The entry is successfully compressed and stored in the tree,
-		 * and further failures will be cleaned up in zswap_store().
-		 * Grab refs to the pool and objcg, charge zswap memory, and
-		 * increment zswap_stored_pages. The opposite actions will be
-		 * performed by zswap_entry_free() when the entry is removed
-		 * from the tree.
-		 */
-		zswap_pool_get(pool);
-		if (objcg) {
-			obj_cgroup_get(objcg);
-			obj_cgroup_charge_zswap(objcg, entry->length);
-		}
-		atomic_long_inc(&zswap_stored_pages);
+		total_batch_comp_length += entry->length;
+
 		if (unlikely(entry->length == PAGE_SIZE))
-			atomic_long_inc(&zswap_stored_incompressible_pages);
+			++nr_incomp;
 
 		/*
 		 * We finish by adding the entry to the LRU while it's already
@@ -1657,6 +1646,25 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 		zswap_lru_add(entry);
 	}
 
+	/*
+	 * Each batch entry is successfully compressed and stored in the tree,
+	 * and further failures will be cleaned up in zswap_store().
+	 * Next, we do bulk accounting for the batch: grab refs to the pool and
+	 * objcg, charge zswap memory, increment zswap_stored_pages and
+	 * zswap_stored_incompressible_pages. The opposite actions will be
+	 * performed by zswap_entry_free() when the entry is removed from the
+	 * tree.
+	 */
+	zswap_pool_get_many(pool, zc->nr_pages);
+	if (objcg) {
+		obj_cgroup_get_many(objcg, zc->nr_pages);
+		obj_cgroup_charge_zswap_many(objcg, total_batch_comp_length,
+					     zc->nr_pages, nr_incomp);
+	}
+	atomic_long_add(zc->nr_pages, &zswap_stored_pages);
+	if (unlikely(nr_incomp))
+		atomic_long_add(nr_incomp, &zswap_stored_incompressible_pages);
+
 	return true;
 
 store_pages_failed:
-- 
2.39.5

