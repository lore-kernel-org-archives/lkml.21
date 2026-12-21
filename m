Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835367;
	b=qTcan4/Ix/tkVEmJ7lDVdB7rb0VWTuveruNsXcnNXdGpg7imzRWhaNTycTz2JvAeZOmj
	 4DpB/c4LUf/vMWcPdbhnlwG3qT0yfJACaFCly1owOroYKUSdgNz4NxFiQRdO1rQR1opkZ
	 uzqBEEiCtpEOeRJ+Q4KWSOT8MC/cxxqIQDDcvDjSo1vTEViGv9EoC/Rb7xCF3VPa5RbY1
	 b9QQcyAJ24C5PK7lzJvk9IwDtuqUfhwceb/DTThTEJUosI4QlY549biZpoA6mDBVUmHH7
	 EL9IoK4d61u5jBiYERDOssXUEz9SNNNRT8vjSd0S76LpDcW/cV8HUUHvge0LAEKqjmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
	b=5l3ajywvWhqcf1uvdgjnNCLLuKK+NEBr3CBPMK8EW11QVd6wOkvwtvQhjj3w5mvPLSE1
	 b0u9FW4l6+NYM8/xzW74+jBMJhOoLzWb/4nMrAywbE7C75AyGSSBmHkicG/jXMmb0f0fG
	 LcIicnwTMmafCQAHS1iBMotwQQ73BClparareVx3Wul90mYr6ooeftV6cIXdOySy7vtxm
	 GJ/Oqe8lwLryRqUKKDXaIIiF8MO1qvLKvEycKI31HSjUBUjVbhldroWBcFTVw71Euxx3M
	 SBrTMz+GpMLRrCCK4yafOUENQ6723kpG3+PCV3buSzhOmFqd+TtYFm9hnkOVv/9k7fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUpk41gE;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53091606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53091606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUpk41gE
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab58f2d41so1988776eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835366; x=1798440166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
        b=UUpk41gE3aBD7IwUIU6ocs0urhL0FKcURGHOva4Pz+DqJD9ffyHylyJ8mtFGxjt6ga
         eDHGyJUrrn0w/66+j83Qw2jsYqPBjveI3Z+Pi7NSKO7i/n+Bfzkp0oJQDzjdgXXglXGv
         hSUJ/b+wEnUJoCvzkHN2VqLUBn0mEq6sHgNGyjGNJOltSVPHC5aI+z//gdCDGrB40uDF
         m6WQQcLDELJjsQWBdgBLW/Ff42QKokSbBv++58qV9kEhxxqwOT/L0OPk+ZlqrfCQfiGD
         CgXB4I40F1YoZ9lZyaxbre4pTCdaQzudrRNCxQ5pG60h5FDdSlnd2A5ePm+sRCnjT0tb
         mA6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835366; x=1798440166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
        b=1JWFpDHMZqVvdOM5ot8G03agXidrSDitjz4xTnfDcQUycCqSKtzMDXIci49CnYH6QR
         l6kCxZd7+f0mRETx9G+OOuvzrgLDApLfjB3rsTiGZC2f41uLXnSWfAcNhgnU0i6vPDRZ
         pisFW+K9HTFEqRyKx4AVYQECLAegfzQBaQD6/KwCwp+MNQlo9W0Iqy87fgG5JOuokjKC
         FvZ32KfD+84RYwqmdxw4p2n8cv03TDp+1zCH+kFWhfbmabz28YcDkt/MTfkeviyAdk2q
         5yiiOx8T0sUL5ueVSlDM0wsG72L6Vu6mCGwhUoxZhSYenCigkThtFkeXS5q4vw2yV6GF
         a3mA==
X-Forwarded-Encrypted: i=1; AL+hErFO6+CzlWWRnCb6N7/Ev4ALOYPA6VYT+QkUYoU8J4TfzCJwizPRq1sPZ+NqvPWQnlinlJhK8btJ8Q+VzEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUxtCOna7ujGEjmYAwzIiSPmF4eaOvx0/16yibRd0p4uIcPtVY
	gk90t4zEPZdDPrh4fYQAnVoYf2jO1rHj0KW6El3WPyXNk3/XnmkW52c+
X-Gm-Gg: AZFdTZftp4DKjsP5a5jWL2BFs202jraY/PaPihW4DJad5567dPEf8xEvhr0Vus3/ZRN
	3xkYZK6OwT+jbc0e8MR7/OrBpqS4IwKC0Fqm2r8MuQ6xFyI9wvBojfsVdoXpeUMuC9hp9c6wLEP
	yJ6sPJPJc9YJFymhDP/9rh1N+bAi4AZyKsdqiZEMjm8VYSr2TUIo2HvH6jfqIxCsFMb2PiQshfX
	msiSD5d0wKMdSN7FYS6EHFhpU/clS4Vz3+Z9wcR/UM/eRQcs4zOMOIbaRslguQQZO25uisMMQd6
	xfR4L/W9K/DjaGTix8HC9Z0vbVTw0x5bQmrauXax6JfLUMwOWEgNzPXkZRLfpkSg4IIXI34Q8we
	oKax7VlqpG2nTgB0Y8eeFKxIh9WO7RM2Yud4fQ0N0zNNOinY3HznJUjfTfKu4MbSVncCO9Fvfvj
	p6OimXZjf2OqZBxrusg4cMtx4ibEwDMwM5xPhNqnqTh2PgQ+lX3Duz+e9+w6O1LXXsuMJKdgetb
	cEANWUHS/qXGv+gv285GOQf2VkuLdoHPkWmd2ydMrlzFRWGoy2+/c4KldSBvTjCvg0dFL7LdlIf
	Ic1v8YCwPgwDUZ1vSEhZ+qz3wPldkqyAdBlKdMmZ2IUtWQENG0YEPA06tAt1xF0=
X-Received: by 2002:a05:7301:19ad:b0:386:636f:c25e with SMTP id 5a478bee46e88-38a9a384bd8mr8584071eec.12.1797835366391;
        Sun, 20 Dec 2026 22:42:46 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:42:45 -0800 (PST)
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
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: [PATCH v8 01/10] mm: zswap: Iterate over all NUMA nodes in shrink_memcg()
Date: Sun, 20 Dec 2026 22:42:29 -0800
Message-Id: <20261221064238.7333-2-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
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
index cbaf928f869a..43146c997299 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1424,7 +1424,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 		return -ENOENT;
 
 	blk_start_plug(&plug);
-	for_each_node_state(nid, N_NORMAL_MEMORY) {
+	for_each_node(nid) {
 		unsigned long nr_to_walk = SWAP_CLUSTER_MAX;
 
 		shrunk += list_lru_walk_one(&zswap_list_lru, nid, memcg,
-- 
2.39.5

