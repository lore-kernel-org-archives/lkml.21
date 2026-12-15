Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324145;
	b=K9v71rw/hwsN5a1iq8j1pAeFeFWG3ivSc34NL+0ZirBNZEfc3O+isUmAZ1Tmvyr9MTAB
	 x08wQJVQmxZQlhTUoblMrLFj4g7m+Sa94HdkeOUIo0d0p836dU2mWCbAuJRFYzGwU8avG
	 o9Wu1hqpGfIKv5Kd6JhaAt/7cD7hXTS8s8hFsKx/LJ1ZjsmNOhI7ZiZZeQrePjbvpF9QE
	 NJFi1OdB9fsM4qaY8PuKiNBuMKU/Z/p24FzLaneVgMsnWN7o33JJ7uFqomeu2LDUi/0yq
	 fx4LBRdV97uCJjtaL0NmBlHib8WNN/EtMXIq0vWrsqC3uepBz9vKiMWg56FrHJJHFcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q0lWz8S6McvW9bUlo8F8barVieUfTqyuZ7xM87u1+pI=;
	b=LLooUC+BWsHcrIV9C2oN9oqEyXOIjRWbypqP0WbtoPvW2uJzWgv2R7B9bA8ySpfGSOi6
	 dyzUqCYN3cdMHT5Ac7PtlLKyNCnuSChS8Hjr4sYKHx+BgUz/ID2/5OSoeUi175GqhmoGs
	 40ZoPQ2z1pXQVlw5rXPkTRcG+rFmJn2DWBWjUxlEsT0ti2ObEt45q9msIa7BbdTfpcXcO
	 ho9UuM2aqNoT0McQHUwi21RHmA88cjZ7Z7+IDxI4HTZoDHNZ0atrCe6tbKB3RuiY3+6zY
	 dKuSzsByr3gBkbzB0a75GinAHk6lSS/CNFPhUmKr1RiYpacWaiRBdLJlqmawnv19+uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vy2ixBUG;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEAE606A32F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BEAE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vy2ixBUG
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf1681so586118c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324144; x=1797928944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q0lWz8S6McvW9bUlo8F8barVieUfTqyuZ7xM87u1+pI=;
        b=vy2ixBUGNekyWPpBoDxdYR5Ubb97BdzrFQ8c08zIG1UsSpzGmMmdPm1dPH6LhFH4EZ
         SzeV76MbGi2WGgdKr+kpLtXE8yWZ30YFYn+GTX9OlRw76OVNwBm1sK7aWY7+7nYL8VOD
         uPcO+MaAoQfuTWlAzJePO6i45qNyOQ1YIicZ2wQBVFa013kX+g2rdlhg5zsnwGmbjnnW
         +6xqar5n5zMpz7sYOJei6dSgnyoiZ+CVHneaWObCNX8SCWr651pFmfHQx6/XBmUDgSIY
         +UWv42OVxM2vEM22bpxlQCXnd8PMyB1nBdFvdbnBPIns+z0nAjFNHHW5cOq9bLOUrRHE
         G8Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324144; x=1797928944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q0lWz8S6McvW9bUlo8F8barVieUfTqyuZ7xM87u1+pI=;
        b=fY+6koHq+x0G58FwegYTXVUvsCRCIf1x/agjkfmvokCL7ZYvxn8dGuDsuDV8D4szl6
         p0ICZO74D/LFRFhDnLlpd5OuT3ZblsadCXgKYLdxacPzekB/WY8Rz7C/leKjr+6nrKLg
         StK/Mq3bpU6CVnRenltlaE80+DEdpUhUbIQjUHgUo+jPJVsf8C8TRUNohqjgxl/EtcbL
         H37AdmpF/KRVH0xVOx+xvwuHBYaJoQs7C4ra51zJz3m3FfVfqKkNtEK2LlWsGwe0NKVx
         s50cNMGTgDkNiXN5BVzH5XluobB4JIVD4TdZ6MkjJjY6EKx57BOB+QmTtJu+F6hqyMTr
         oPhw==
X-Forwarded-Encrypted: i=1; AL+hErEtlT9NTkJyn4nykMIi2tGPLrzh1kNSd0iAeuTivxhrDvzdrw9Z8N5Xb7O8VSQJ9yTNM1NqUA4jZOJ1qEM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Z/cfHaaVcYeJLE+67A3eKZnpG4M1hnmgcRUibHM9WQmDqvCXZ
	e4+BFWFnElRSvKqzbqHQfV/ysY7Cen8pc1edf4/i87srEqjzV1YsGA1w
X-Gm-Gg: AZFdTZciifOsHKV6M5bxfx+tZ+jdVkZU3cp1GWPBhBBJRn3iVkRDqr/FEVMbrDYF5GK
	OYw7bQkKGuNAyCGWQyx/tXI0kmo+yQRGSq0N5szUfNHT+vlrDfQmfh2wc3nzkNo4awHXyDr8/Yg
	EHiCDf2GpDvWZPdamN7KIEyXbppvjXHynouaAQCCFCq4AmKxXs6TsisdPgNpBHmdgVAC2QSoEOe
	FJ0iH9OAszjQ5MyLFyv01X0dN4MuQCMKUj8mtPkrk+AbhijISTB3gQL3lAqIISnuCu0GoVUyamZ
	rOn3XAhOUjH0GkPqd3d5CD8qSqhbKcU2fKZt2z+DUZ5zSOkHhyj/KqmDmrsy3xkcC01AP2eud7A
	syUaRq8DGyYrocJOon3gPqaYEVSiKyIFl4h11mJWo4xuFtBdhnhQci2ERmA0tX1utSdwnBEUzgB
	xms6hHwqnFvIwknwxbdYfkWfgfvM+en7m5xSgacRpTN88qjaVfS74cUB/nz2gyS+Y17L36Li6J6
	XIo3eIROX6JFZZQ70gXU8m/8/X6V+M4QINKZvdX0IqHXScnI9bI1GSbKl7MSMiL/L2uFyJy3lJq
	iIbb8Z/uuuMvRET2JcrpIuN92+9ggFTlwFoznSZAEHVXQYsbpjmqLEkIfmqfqwY=
X-Received: by 2002:a05:7022:28b:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b783be71e1mr1287502c88.11.1797324144026;
        Tue, 15 Dec 2026 00:42:24 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:23 -0800 (PST)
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
Subject: [PATCH v7 01/10] mm: zswap: Iterate over all NUMA nodes in shrink_memcg()
Date: Tue, 15 Dec 2026 00:42:07 -0800
Message-Id: <20261215084216.426-2-kanchanapsridhar2026@gmail.com>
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

As noted by Sashiko in [1], shrink_memcg() currently scans only
N_NORMAL_MEMORY nodes. This can cause the zswap_list_lru elements
belonging to other nodes (e.g. ZONE_MOVABLE-only or offlined nodes) to
be skipped. This diminishes the effectiveness of the zswap shrinker from
alleviating memory pressure on the memcg.

Implementing the fix Sashiko suggests in [1], by iterating over all NUMA
nodes in shrink_memcg().

[1]: https://sashiko.dev/#/patchset/20261208063714.20814-1-kanchanapsridhar2026@gmail.com?part=5

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 7e580cd9c812..0dfaffdcf1aa 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1413,7 +1413,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 		return -ENOENT;
 
 	blk_start_plug(&plug);
-	for_each_node_state(nid, N_NORMAL_MEMORY) {
+	for_each_node(nid) {
 		unsigned long nr_to_walk = SWAP_CLUSTER_MAX;
 
 		shrunk += list_lru_walk_one(&zswap_list_lru, nid, memcg,
-- 
2.39.5

