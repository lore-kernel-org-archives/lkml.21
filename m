Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181357;
	b=pNKAgANVgreae90tOhbYELnxtdRlAg4Qs5ZFu7igqJnRGgChJrP+S/E8SacweDA0mxbN
	 n4CwNdT4bg38wPcApCyBUZd1yGsW4M2iLmBxyILNB4DIhQ8vdj+WftgSXNzYrqv4g0CnB
	 mKokNh4V9vaobtTg8qWQIk2ToSCtw4glVGeg3gALkaBo4X8/Y62jBlZXvxWpDwhasz5D+
	 q/jd9zBwRoQgwzRZR6IphCgWii7B+Bu4sSYOUD9H0o6UL+5uKp4H3hS/72sI1ThvuDK8v
	 eaPxO97b5yeSkoghVEdPBfAqD6qyJihyr8DfcHJ8EMD8FYcenUmGcEvZgrOumjAO4CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6Hu6G/MiT9rmjf7uqlqXgfKG0RHqlFrvfMYIIZ3YWgE=;
	b=1c8SWCxBfEGCLeBUkBPpLTtU45/5GGYFFK8DN9IjTvzwxKSZwSiC1ptTMKeSDZl3Gkbu
	 79xXRgSxo3NjtrbOzdBCxDqsKY3dmnwYPSQ5E88zuThbnUHzh/rJFSw2+d7ralsOIOsSC
	 aFi9HRCqaFyuUo3kkK50qm3p1vWdYIa2EGRb4onAyh0dIfCjMvMVLqB6/DxiQxr9qGoc6
	 hzCosNdFpRqDAwd4k78absHw1QxkQEOWuew69DSZxbz2dD6nSpk4JhTmkA9vaoIgyu93T
	 dd9fFn5kAY8RxsZupjHp6SgvnZyYfg/PxbUakbtNri0jwBaBFuRlYcy0DI1QLHlYFjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRtcweQU;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716FD606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 716FD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRtcweQU
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so62603625e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181356; x=1796786156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Hu6G/MiT9rmjf7uqlqXgfKG0RHqlFrvfMYIIZ3YWgE=;
        b=zRtcweQUaLkQ0OCDZXGpUhLCRSobeqnpVyxL3cfiE1iLMctODz5q0SSY+824bNhOWP
         l5KWoQI8H+gaY342/iEsKnH9gtFOvnxjDuwmnG88260tZTd/2xpilJphsgPaFmJM5ecc
         lOkK0HEWH5jx8PX/rcGCGnVEr4pfM/AjN/2TCftI3P+jdV/09pBCREfXNd3WvZWLb7Ke
         kv10izzkpqv7qO6ofDe8MrpmEYpE4RsPiLy4B3lUpvZbxvA7kz08WvVzTJGeEUszeLXK
         Y1DhzJqsAuhaM+jA3TMpnFzlHEgLw/eH0tLjn7qRKlyzzAHPeWBBR1e2kL+EB01DdWOx
         EhzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181356; x=1796786156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Hu6G/MiT9rmjf7uqlqXgfKG0RHqlFrvfMYIIZ3YWgE=;
        b=U2dceHF32pvafViTRN5BLanG46STtPZBBvJzbS3HP/WWXHtEJI6W6WHY14BTYahuPX
         hyqLIZ67PjsXGM0DzgJwCMiKhTFaqd4lYpPSXglWJBb0ryfCUfJt4l0lnAlr9ZI9vSu7
         SFRGinrSf8BfhzFaLsBehSHE3Bp8szL4CWtJByiYjCKw1pHj/sT1MKkHsRDxF5sSiBeN
         8vNOBpneceDuuNrVA6UodWyhx4acVnd+08WTh9IqDcZrwu7fVYbDbNk8IKFmz0T6yRif
         DdhzYipSElfCixEmykyZt4SyuUx4L4RL3tr6qjFJFxOnDqBr8GYNfCpshFz8d7rHX3Qv
         BZPA==
X-Gm-Message-State: APuU4Z98a6a7LUtIOgSwbIHE5x4zJ1kFMgab3yAupOkaPcH7OSKGm6M+
	2+IGYMaVV9LuT7aahipFCeGqLZUuVyZR8fLHNUuegF1il09cd92w0OkJ4mQXJKftINpf7B2M
X-Gm-Gg: AZFdTZdp1xtFIaIfaZGZGrUb5XQRTArTkO5qLYgarJMNZcQyQu/kMqrRFM6iXQfg8+p
	mM1iSzB3mpbe6dU6rpCrwsma5jkf0p5ZptcF08BPlMEecN4f1fA7CU+Ztn4CVXlYafoDPAwH9pR
	4fN8peBnX2xYYe+BAeGzvRh3cjzOo7R/lBa6ONyLGXbvUYlRLXjXYS60cdZ+qEl/HsEzlxX0MtV
	Pz1SVMqGZ9ZfqhYLk25xPmdChL8KTXid2ys1yOIotmxaMKC3DWvZJVjqMRSxouaeYZV6li0ODun
	OF3Le7zH6yUOIFlCnTnGT+niNqBK5NUDCh++YMtSF74ubEjK4hA6+CSrbpCQ/4DKG/othYzDlfD
	mJYSHq7y/4lBBTKYscEVqJGlHAMYZCFdsK32aQl2M2R9d+a12I2ZgCvpH+8zOFPVlkgNBqD0ec0
	e95EB34cfq1PG5ovv7ra9zFEeiY09ktys82iiYETNXoeImfnbLX/aSnXlkSXjUIFws7jyT7NwvD
	XdFzZ4kc/6IN05qqISEoeQImIjqqY9O79Uc2djcv2OuGR0zqQ0y1og0cMnwVUOsOk4Pjmus9V4p
	EhejllNy1MOpIEE/Wqa/hGAYjm2/i+4caKFbAIw=
X-Received: by 2002:a05:600c:5249:b0:4bb:665c:a078 with SMTP id 5b1f17b1804b1-4bb8893a89bmr783646435e9.28.1796181355843;
        Tue, 01 Dec 2026 19:15:55 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:54 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	jfs-discussion@lists.sourceforge.net
Subject: [RFC PATCH v2 07/22] jfs: Use PAGE_SIZE_MAX to size the metapage anchor arrays
Date: Wed,  2 Dec 2026 03:15:10 +0000
Message-ID: <20261202031533.1665444-8-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so MPS_PER_PAGE cannot be used in #if or as an array size.

Add MPS_PER_PAGE_MAX, based on PAGE_SIZE_MAX, and use it for the #if
that selects the multi-metapage-per-page code, for struct meta_anchor's
mp[] array and for the mps[] array in __metapage_migrate_folio().
MPS_PER_PAGE continues to be used for run-time indexing and loops.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/jfs/jfs_metapage.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/jfs/jfs_metapage.c b/fs/jfs/jfs_metapage.c
index 41fe12e641ce..29266de09132 100644
--- a/fs/jfs/jfs_metapage.c
+++ b/fs/jfs/jfs_metapage.c
@@ -71,14 +71,15 @@ static struct kmem_cache *metapage_cache;
 static mempool_t *metapage_mempool;
 
 #define MPS_PER_PAGE (PAGE_SIZE >> L2PSIZE)
+#define MPS_PER_PAGE_MAX (PAGE_SIZE_MAX >> L2PSIZE)
 
-#if MPS_PER_PAGE > 1
+#if MPS_PER_PAGE_MAX > 1
 
 struct meta_anchor {
 	int mp_count;
 	atomic_t io_count;
 	blk_status_t status;
-	struct metapage *mp[MPS_PER_PAGE];
+	struct metapage *mp[MPS_PER_PAGE_MAX];
 };
 
 static inline struct metapage *folio_to_mp(struct folio *folio, int offset)
@@ -158,7 +159,7 @@ static int __metapage_migrate_folio(struct address_space *mapping,
 				    enum migrate_mode mode)
 {
 	struct meta_anchor *src_anchor = src->private;
-	struct metapage *mps[MPS_PER_PAGE] = {0};
+	struct metapage *mps[MPS_PER_PAGE_MAX] = {0};
 	struct metapage *mp;
 	int i, rc;
 
