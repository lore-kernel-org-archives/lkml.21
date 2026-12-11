Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007205;
	b=wPZUTvAupSS+4ClIABDavzb/xsPTMZ+KrtDNZ87ReVoN3y7H8AG3yhUzGeEs9y7jA1K7
	 IOr8ZsOuuv9bf2el3A2IgOCQtaaPpAtd5t5oyY0Rh0gPzOo9k1dQaFtdWUrcnxkeUPisI
	 C8CKjpG9yBXrw9uzdXwcj9jscDDRBnz14pZ8B2xudUx1Q99XdjOQ1n39dvCTSH2FoNISg
	 YLewJF4asys+DhkL5ES4T510UWLQMDNSVWtL4JZDp2TzdmTXdj6aVeOXiLARCaIYaMRBO
	 eRFqIJon6hTToOKkc0+uHqMmnV1Z05BH3ZZdSmwWjHGI8w3Evu4P89y5uxi/hq5wGmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nc97TWqWwnCpX4fAWoI1DUwi6ytsNUkD7GDL6D2yOp4=;
	b=Bb+r+G+8WqVILp0I3Rh6XQPqMAyU8T0IPbBOMTMtIP6qtcVORUs4EdiE91hiq0vWZtRv
	 mjerhE/AweuOafldvLDwE9MK4Y+wsabHniaoXeru34Pc1DOh+jdZsdMQ7eW73eUwfP2bQ
	 uKk5TMMy9nlW01+DXmz3Q3UQitWHCtF7GjCTYgWDyF5bocDnz0X8ut27ENvDR67Xh7mqD
	 /wSWi9lyTROeYAAvZTsdwdttCzrOtcnyRmyrr5DYKpTJhQafJaTbpHfmx8OonKdYvKU78
	 Mu3z1eJgKOXc52RfvhuX+7ZX8WBoYISSObgkQxBrikrkiGLuVCYSkLtWaj0I0TPXxgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqx8qgH5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CEC8606A68B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqx8qgH5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75EE31F0156B;
	Fri, 11 Dec 2026 16:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007204;
	bh=nc97TWqWwnCpX4fAWoI1DUwi6ytsNUkD7GDL6D2yOp4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aqx8qgH5PpcW5RuylOQ9fhEH2+ccZ0znM+Z7/8NvY7YGhimYtUO5W3n0hI4kveDcA
	 MrC0btfkjc8R0vvhuLL/p4pL1k3W94bEVrDgyNRkCpbSZA1u3NFbjFciEoSbdStwOJ
	 LcHJQC5V1L3Or5eoj5Qzg3I+HoWTd0QWKuThU5X59LPvh8Ow5yqe/Nu7SGqx3M5hrx
	 +uhOEQBEKUCYJN9QOXr+GsU9Ww/3M+gDt0BF5dJDQvZFTM40/nOFc53bFOh9R8bzp+
	 KMSj2jaoGTVmqd6u205u887+JCQih4IolXBwg2k/dmhx24YY1HUZCBUX6l5casArSy
	 LDd0Mw3dsudDQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [RFC PATCH 06/10] mm: zsmalloc: factor out locked object resolution helper
Date: Fri, 11 Dec 2026 16:39:50 +0000
Message-ID: <20261211163954.2782889-7-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
References: <20261211163954.2782889-1-yosry@kernel.org>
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

Factor resolving a handle to its obj and zspage under class->lock out of
obj_class_get_and_lock() into obj_get_locked(). Add lockdep and
VM_WARN_ON_ONCE() assertions that class->lock is held and the resolved
zspage belongs to @class.

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zsmalloc.c | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 6dd84aa7d2735..4f5fd805e2771 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -1443,6 +1443,28 @@ static inline unsigned int zs_obj_class_idx(unsigned long obj)
 }
 #endif
 
+/*
+ * Resolve @handle to its encoded obj value and zspage under class->lock.
+ * Holding class->lock blocks compaction and migration, so the PFN is stable.
+ */
+static inline void obj_get_locked(struct zs_pool *pool,
+				  struct size_class *class,
+				  const struct zs_handle *handle,
+				  unsigned long *objp,
+				  struct zspage **zspagep)
+{
+	struct zpdesc *f_zpdesc;
+	unsigned long obj;
+
+	lockdep_assert_held(&class->lock);
+
+	obj = handle_to_obj(handle);
+	obj_to_zpdesc(obj, &f_zpdesc);
+	*zspagep = get_zspage(f_zpdesc);
+	VM_WARN_ON_ONCE(zspage_class(pool, *zspagep) != class);
+	*objp = obj;
+}
+
 /*
  * Resolve @handle to its zspage / size_class and acquire class->lock.
  *
@@ -1457,7 +1479,6 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 					  struct size_class **classp)
 	__acquires(&(*classp)->lock)
 {
-	struct zpdesc *f_zpdesc;
 	unsigned long obj;
 
 	zs_class_lookup_lock(pool);
@@ -1466,11 +1487,7 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 	zs_class_lookup_unlock(pool);
 
 	spin_lock(&(*classp)->lock);
-	/* Re-read under class->lock: PFN is now stable vs migration. */
-	obj = handle_to_obj(handle);
-	obj_to_zpdesc(obj, &f_zpdesc);
-	*zspagep = get_zspage(f_zpdesc);
-	*objp = obj;
+	obj_get_locked(pool, *classp, handle, objp, zspagep);
 }
 
 void zs_free(struct zs_pool *pool, struct zs_handle *handle)
-- 
2.56.1.987.g2ec0ab4260-goog

