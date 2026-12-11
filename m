Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007205;
	b=V5vFLcDonr98bD71c3So9RoQM3hi4xmyA+zL/tDHiMutGhhprTe/A2/GEKSDqFZsCvn2
	 GIlrWD8kUBbHClLpUzyoF/k2hQAAd/Vbu++XoGP5mgplgRGgdgyRcdohsHiYU4/v5Xtix
	 ivRC96L7uZKyS+d3dGwcJW7MJsNtsAo5fdV2aAVwaG8Uu1Ol0FMsr3dmwTi+uqHbkAkjf
	 viNtMT3aWK2mvs6J9m4UpPsbGnjWFe0KpKdSGalgyz79vx5Lck7XnJfi3/tmBiTdqTNXK
	 Cm16WQPlbHEHut4626iM04935XBWVx6AxA2y4fyJZvEHhzAug9Y/2hwcjCwGF89MT9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ldPh5oK5Q32y43E4G19w109arBFLflT39Yt+bHCs3nc=;
	b=x21RcX26l8eANIRTyeb+oet2tbq+GqlEDUhtIXXs4KSHWYawrJ2H4ZXGzqK+5O77pH0a
	 WrhMHVCb44f+xHtHLqHgNz3EEJykBa7z0/mS8+DHRg3Nv8o/U3TcPXnNExqIdNjxNE5GM
	 QIBk39fcqWbYpVULa7u80FdLc9bCZ6Qj/aKhvD+juj/jkh0YechfcLqZ8EdK8W9igs4fX
	 OrC+Y4Bjv9xU+hAKanUrvApvgLtcbYKONWMIcLCp144UNkYDZga0rAahuGKe3jhfWSh5z
	 dZwpkvFejUkxHpm7I4zzXGrDydPEaioJTsSLejP+TMZBPz4ZgzUFj92ZlHv2O+5hzFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiRIZlIR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3E5606A6A4
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiRIZlIR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 168241F01568;
	Fri, 11 Dec 2026 16:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007205;
	bh=ldPh5oK5Q32y43E4G19w109arBFLflT39Yt+bHCs3nc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jiRIZlIRnbJQ26LEGriFPWeA3yvpeqv2gQpAXKq8Y+0U24vAtVQEtZb4U0d5Y3sXc
	 /WITLlu0Frn+1sSSEVcduaB3om0bv0oei7SW5/csZFS0Vr39kzsWVaTgMkRI0CG5yM
	 vUG4aElgSWbRWdCSNanx/oTJgJYmPguPKlWwjDWXquiXxqX/NTSZgU8agXHiM7TAmC
	 ujjtzPydRmJ/BTLzCETpNbaFvJCqOq3n5ss3PWPkU7AG3U9uLSs7So5Sbds12o91Fo
	 o+aXZlWn9GhQR/n2DZOW1H9urUoIz+yt8yrDsXwYM/PsfQpDqprBqeyuVfvYbwHwV3
	 FSFQAcfA4PdAw==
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
Subject: [RFC PATCH 07/10] mm: zsmalloc: factor out locked object freeing helper
Date: Fri, 11 Dec 2026 16:39:51 +0000
Message-ID: <20261211163954.2782889-8-yosry@kernel.org>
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

Factor the class->lock critical section of zs_free() into
zs_free_obj_locked(), returning an emptied zspage to free locklessly if
one can be removed.

Instead of calling obj_class_get_and_lock(), perform the size class
lookup and locking directly in zs_free(), and resolve the handle under
class->lock via obj_get_locked() inside zs_free_obj_locked().

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zsmalloc.c | 35 +++++++++++++++++++++++++----------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 4f5fd805e2771..533df6d38e37a 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -1490,18 +1490,15 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 	obj_get_locked(pool, *classp, handle, objp, zspagep);
 }
 
-void zs_free(struct zs_pool *pool, struct zs_handle *handle)
+static struct zspage *zs_free_obj_locked(struct zs_pool *pool,
+					 struct size_class *class,
+					 struct zs_handle *handle)
 {
 	struct zspage *zspage;
 	unsigned long obj;
-	struct size_class *class;
 	int fullness;
-	struct zspage *zspage_to_free = NULL;
-
-	if (!zs_handle_is_allocated(handle))
-		return;
 
-	obj_class_get_and_lock(pool, handle, &obj, &zspage, &class);
+	obj_get_locked(pool, class, handle, &obj, &zspage);
 
 	class_stat_sub(class, ZS_OBJS_INUSE, 1);
 	obj_free(class->size, obj);
@@ -1513,12 +1510,30 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 			remove_zspage(class, zspage);
 			class_stat_sub(class, ZS_OBJS_ALLOCATED,
 				       class->objs_per_zspage);
-			zspage_to_free = zspage;
-		} else {
-			kick_deferred_free(pool);
+			return zspage;
 		}
+		kick_deferred_free(pool);
 	}
 
+	return NULL;
+}
+
+void zs_free(struct zs_pool *pool, struct zs_handle *handle)
+{
+	struct zspage *zspage_to_free;
+	struct size_class *class;
+	unsigned long obj;
+
+	if (!zs_handle_is_allocated(handle))
+		return;
+
+	zs_class_lookup_lock(pool);
+	obj = handle_to_obj(handle);
+	class = pool->size_class[zs_obj_class_idx(obj)];
+	zs_class_lookup_unlock(pool);
+
+	spin_lock(&class->lock);
+	zspage_to_free = zs_free_obj_locked(pool, class, handle);
 	spin_unlock(&class->lock);
 
 	if (zspage_to_free) {
-- 
2.56.1.987.g2ec0ab4260-goog

