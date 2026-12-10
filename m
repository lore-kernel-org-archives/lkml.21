Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906869;
	b=CgEKQxTO6Q1gW2jaVbPqLsgQ1VFkaUyGsuyHDlGEe5EDwaRr6DXY2kDBAcNw+3fH/vaP
	 +Uv5EZPXEjEDTXn97F+YciiUh37sEqHYm9qcm1AW7DR/+X7cvgGAILN5EwQnGPl2IAvCf
	 tu4qk3CIMA4lqosJ3eNDCiCAEjnnuMNtKaPzvMkWkVm5dooPgphYDBK+2ZF/31Z4NsgJ4
	 NAAL/WnZJ2fCze5O6tde/kdBmScVnFEprVSqM2KkWTrfR8wk0aXQLM2p2W5C0vCfk79Df
	 ZF8hkUlk2L157ZT+Z4U/eP8gxxeI0cP3MI5QUGOT9nQYE+9gbtF/8pw422ml1/j8nfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906869;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o+hyvxtYmfQBtQ1g/fjjXD9goJpqb840wP9rKEWrfEw=;
	b=ZUPRd0+zLyB0d/h0L4OLoyl/noOY97tW8BIo5mKiEANu2DRYlr+agfLY85erGnTnV1NF
	 +1aLToVH0+M0GQWrZD4hBexCuGOvarY6MX3DohN33UaWHNsiAhR3Ig6WMdYgWjuZ1hmoa
	 UUygRppcn6gtTGUA0iZbqPUB/jILH2VAreObxi9Fdzd3/xD5jMeubCSpEBdgMbkVSQlq1
	 tXtW+4JefwRdpHAm2dBnuzSQjKM/+5jDjAiE1IUGFXgV7NDZyEkTy6b86Zb5kbfVEzsWh
	 xAvke/wvgwZL9v8K2L8PDTdlx9PapRgOOC+O5p8eujAVNh7fKvgpQmBwYjS4heNBl2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oM5hVd5W;
	arc=none smtp.remote-ip=95.215.58.34
Received: from mta1.migadu.com (out-34.mta1.migadu.com [95.215.58.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C0C7606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C0C7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oM5hVd5W
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nVf/DhfeqsgYivYCnobtRuIMrSIwB4hTcxsQzQC3Za4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796906867; v=1; x=1797511667;
 b=oM5hVd5WGVFJx23ShKRWfsgvzwVC8KLA4L5cmdjNKdZE4RcwxYols9S6W/JaKP9uMHMl/XEC
 gUwvu99sMA0IgR95jXL+M3Hu9U3xuiO/ZMChWVYPTBv348w80Vljm3mOaUpOWpszsc1u9E3Mn4i
 1ERC9Vo0w3xW9Ol0WkNWYnCw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bc66c05712e130ad;
	Thu, 10 Dec 2026 12:47:46 +0000
X-Mizu-Trace-ID: bc66c05712e130ad
X-Migadu-Flow: FLOW_OUT
From: Hao Li <hao.li@linux.dev>
To: vbabka@kernel.org,
	harry@kernel.org,
	akpm@linux-foundation.org
Cc: cl@gentwo.org,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Hao Li <hao.li@linux.dev>
Subject: [PATCH slab/for-next 1/2] mm/slab: don't set SLAB_MAY_ACCOUNT for kmalloc cache copies
Date: Thu, 10 Dec 2026 12:47:05 +0000
Message-ID: <20261210124722.154275-2-hao.li@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124722.154275-1-hao.li@linux.dev>
References: <20261210124722.154275-1-hao.li@linux.dev>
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

When slab_tiny is enabled, KMALLOC_RECLAIM is an alias of
KMALLOC_NORMAL, so SLAB_MAY_ACCOUNT needs to be set.

However, the current code also sets SLAB_MAY_ACCOUNT for
KMALLOC_PARTITION_START+1..15. This is unnecessary because no
__GFP_ACCOUNT allocations can reach them, so we should exclude this
case.

Signed-off-by: Hao Li <hao.li@linux.dev>
---
The Fixes: tag is omitted because, although the initial logic came
from commit 7def2e8549e5, the recent commits ec81fa8f7dbc and
08c78a6d33af have changed the code structure, and these two commits
are not in mainline yet. Mainline is not affected either, since
slab_tiny can't be enabled together with partition caches there.
Therefore, a Fixes: tag does not seem necessary here.
---
 mm/slab_common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slab_common.c b/mm/slab_common.c
index 464695504248..2c36aa74787f 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -1017,7 +1017,7 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
 	if (!mem_cgroup_kmem_disabled()) {
 		if (type >= KMALLOC_PARTITION_START &&
 		    type <= KMALLOC_PARTITION_END &&
-		    !slab_tiny_enabled)
+		    (!slab_tiny_enabled || type != KMALLOC_NORMAL))
 			flags |= SLAB_NO_MERGE;
 		else if (!(flags & SLAB_NO_OBJ_EXT))
 			flags |= SLAB_MAY_ACCOUNT;
-- 
2.56.1

