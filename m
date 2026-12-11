Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007207;
	b=Xz7KGyVeSO31oXsQUK/OFL4PsYU2sZ47eDmKzWW+h4l+cE08ScV5LNj+U/zabjN8I0eI
	 Xc246iEFaf0Jntj9EZK80NrWLPyXlhFrUzd2UPF/OHvGvW5AEITq1/XRkHVt92pI/Kl6q
	 hkUSwEcT1h4mLycP3AlRepVr+d53aNK7t5IEdsKa3stDajQlH1FUC2Ro2d+G+bDqMPeo9
	 7R+qEODApWxvW1ydYB7FxOKEqHJNugo97UNaUmM9R5kUEL3N8//ZuTRlNMN+osSrxZhwJ
	 d9cUvA6DidbzGES/WO/EMSoebF23Ye6bHMzf5f5sgfuGYy2Y8Cr1xn58Vp3TiM8bStw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007207;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ksSaCi4N79LU5Wtb0C+46bClFoE6zeUcrdlh/4/FpYU=;
	b=asmW7pg8kyRWhx1mlJQKMqcjZAMfNg5Xvs4vye+tvmDvzvg3t4N9s10IJ2wBITTtZbaa
	 BhChqMWWTxbXoYjh/c2JrjYb6s9DYNiKuT4VtJX4NsEiaxLBw27a6+Ckbq9iy8d5001cd
	 a2G7VpB3mOxTPM62U+B6s8I4x7Qmqhp8CS+jUao97K1pqdnm+zYkNheXUp3BuoykpDbOH
	 qiWOIxS6IwudGU6D2RANIH0WhuHfW4NgXEB7B0lC0T2wUxACP6LtlW2sp7lhTYK5whk52
	 rB5NkhI2rbVHlBqQdwQa3VUo/4l2xgEf90m3s9/1twxOGbdqbzAlg7YqYyB2MgwOO+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjRN10XG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879D9606A6AA
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjRN10XG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E07A31F0156F;
	Fri, 11 Dec 2026 16:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007207;
	bh=ksSaCi4N79LU5Wtb0C+46bClFoE6zeUcrdlh/4/FpYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gjRN10XGGHGundutiEb+1bLxwaJKbwInvxN3Dh309+tJwawEMCg79AXSnCEyHBVzq
	 ME6grktw2+E85D+U/2XaPv1yvwgk8QZsDjD9MUcowMOL/auC17xdQSshwgVglMGsk5
	 H26Jyfy8LE/mU2OeLzhsLF65PBc2+czvshhlKcb2JMbDprb3+BxKaGWdNzFfm7xEwM
	 jiEr2ffD8VxB/yXpqbrVjjaErX/gu7nPLUGJ0ZfXoO++E2EEVZH6Czfon79fmT7NJY
	 8F0dX3GeBWLAwMHPF4laKfu34enRVYNweBWgXoCgZifInJFcJBbOxPdW76XGoK/8b3
	 VEBlx28XJv1QQ==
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
Subject: [RFC PATCH 10/10] mm: zswap: batch zsmalloc frees when freeing entries
Date: Fri, 11 Dec 2026 16:39:54 +0000
Message-ID: <20261211163954.2782889-11-yosry@kernel.org>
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

Replace the per-entry zs_free() loop in __zswap_entry_free() with a
single batched zs_free() call before uncharging and freeing the zswap
entries.

This activates batched zspage freeing, batched pages_allocated updates,
and size-class lock batching in zsmalloc for zswap invalidation.
Measured incrementally on top of batched LRU deletion on a 48-vCPU
Sapphire Rapids VM (2 MiB THP, zstd), the combined net improvements are:

- 16-class munmap microbenchmark [1] (256 MiB/proc):
  - shared memcg (1 proc):
    - wall time: -19.4% (18.36 -> 14.80 ms)
  - per-process memcgs (1 proc):
    - wall time: -21.7% (20.10 -> 15.75 ms)
  - per-process memcgs (48 procs):
    - wall time: -39.5% (230.71 -> 139.53 ms)
    - sys time: -45.2% (10.26 -> 5.62 s)

- vm-scalability usemem with the Silesia corpus [2] (shared memcg):
  - free time: -2.2% (1.35 -> 1.32 s)
  - sys time: -0.3% (474.7 -> 473.4 s)
  - wall time: -0.3% (28.69 -> 28.61 s)

- 30-process vm-scalability usemem [3] (10 GiB/proc, shared memcg):
  - free time: -87.7% (22.21 -> 2.73 s)
  - sys time: -34.3% (1691.7 -> 1111.6 s)
  - wall time: -27.8% (70.44 -> 50.85 s)

[1] https://lore.kernel.org/linux-mm/20261016120927.3191690-1-hongfengchen@xiaomi.com/
[2] https://lore.kernel.org/linux-mm/CACpmpofN-JfCgJtW9D0wNu0_pL1pRWGfNphUQnE9Bse-P5tHpQ@mail.gmail.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/wfg/vm-scalability.git

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zswap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index aeca5af0ef5a2..26be27b5113a4 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -834,10 +834,11 @@ static void __zswap_entry_free(struct zswap_pool *pool,
 	if (WARN_ON_ONCE(!pool))
 		return;
 
+	zs_free(pool->zs_pool, handles, nr);
+
 	for (i = 0; i < nr; i++) {
 		entry = zswap_entry_from_handle(handles[i]);
 
-		zs_free(pool->zs_pool, &handles[i], 1);
 		if (entry->objcg) {
 			obj_cgroup_uncharge_zswap(entry->objcg, entry->length);
 			obj_cgroup_put(entry->objcg);
-- 
2.56.1.987.g2ec0ab4260-goog

