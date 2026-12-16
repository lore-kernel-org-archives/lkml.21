Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428084;
	b=nypGchIdeGGgB2Mp0tnNXFuVLqC9V2PqqNqvJTf5FAeAeOwTC6DiZ5GYxB7pKacfOqZk
	 9pLbit+pUBRFk8NPFuHSKMKxb7AImYb+HiGDtvmwWtwkttGbEk3o6/AFzn6x9mIm+lOzv
	 OvUeWTcrzObT1OVzXBlDFuAQ4aez9mVoT0wuK7ljgyG28jiEI2xw9GEz81nXNkWJ4lnyO
	 rGw3m9OcbXnZCKNBsLG3SvQLHjuCkZ/N0NrRe8Uu25yAA7xJAWQS6bNp+QzlTfedFbzx1
	 3jB/8NvLKRSJ1UJuUfHZQ9fR2lEp6L6oI68PZOSn5VzHN/UEtFk8etuPNJSt3BXkv+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vKOQLTBFzv4wpiTUUUxOlx9Wgu0fg5f2t/mwZHWFqtk=;
	b=exOgAUOAEb8Sz/Q3z43wWievoPsy9WaQriIELBSJJhofrNuqYLB7lODPkRyHrbZjdWK4
	 DcyzHrRZuv4NAV3g4muiRiEAkKAIDJNXSsCacAc238ONaa1psNL4qX9ebiL6X1kY6V4TP
	 y0C1t+PBm+SQXAJwXSvE5J8/aFnFGhFwkSNk1Gpqz5tgWtYAF6XvGCFnZzxaontrcvgDV
	 yUOo0ohMEudhC7C8liGBgtRvBHLevW95+D5i5Jvo4jodHgyjwZ5/z8xPk0NoRm4iOHLJE
	 HMXqZhUjRO/7xsepU3P4HfLI+AhwAi41HNSGP7o1stSEMz38biLHBoaIfwaDp4KbsRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulJOwppT;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52981606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52981606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulJOwppT
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-923e49b8d97so13360726d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797428083; x=1798032883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vKOQLTBFzv4wpiTUUUxOlx9Wgu0fg5f2t/mwZHWFqtk=;
        b=ulJOwppTZF0FT44REsjOGIoUixmJV/Ycvd/QCaby1e/MlFLJQ6EX5OB3juU1VqlW/d
         V/PpnPD9eDFpsEx0HOX49G2ro1q2u2pkr3z8xWqay4WjrG3hKcwLbgeEUUv1TmNSCHzt
         lS8pCDFxWjnENJMemP1PX9b+nsVDlqFvsfSsaISvY0i9ITC+Yb8+DTZrDEqUwhaVttVs
         WaAAMIc1god/e1zH0APG93zeEgn6JVkKJI6xVW8CmplrjEYkN1ViK8TBbEfEb7fNCsE6
         7GCz7COorY/0wqt+7bCvmdRQNeFOebx5PctZ7V/6TdH80daxnNrucvqJVZsbnEMDy8Xt
         2MQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428083; x=1798032883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vKOQLTBFzv4wpiTUUUxOlx9Wgu0fg5f2t/mwZHWFqtk=;
        b=YPBreg8kC4KOojikuenSvX9wKcqf8eahQkx/MPswAzlKCdfXDHtLMCS2VVYsnuWyru
         uy/v7oo4P7Nvn0mElVmxuncfeVJ7LGgDPHd9vuzvMhrC39bO8HGoVaSvxaDNvZnULScp
         H4I7Sla8ZURAhiA9+6tqWsk1sx8k+52Id0FV9B5asxQgxShWwtOoxoPE4AIt6eHrZ5EN
         z4hhud+anFOAGkEw1RYYxSKYkLo3dOR3zh64Y1bhbNoI/fPzWqfcyFGPwh105msaYZdv
         HyoBGbCOTqHuTvy0R8bCooBpwohtKi4Q+6ITwz1woiWd6AGgtblD7AxdFmDDgk6PvnUh
         1YQQ==
X-Forwarded-Encrypted: i=1; AL+hErHkuGe0u7YBG6ly4g1QX3GWD9KpE8SRRl+7YE5z4YC+uAjqpoa0MOWcYrwzNKdKEHG2ksX+CDgKrbZZziI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIiJgo/uKRj8Kbs59ELN94AWIskdedmqvznBh59zrUa7+gjJkG
	xodnyOgU7lrV+9IfyqFsAZtI4zbR3y8WGOUYmYJIj+2eQjgNR1f+WFmq
X-Gm-Gg: AZFdTZdbLHC+eLFnBNZrL+P4ZwM6KrvlU8wt6RwgDTYg526V4Rvk1fsZhTTbAyafjUz
	ohoCJYlgDxUa51+2UItiapUEM8F4//j4NIymgGNSCpKqpyGkeBwLDuLZs5FRGQzCw1xwpsSvbwh
	XcFLektrRlHbeIA0QlWMG52F8/+A+BV2KgHXpPHm90N6LimZaVGKezkN/PpAJz+t1h24a7rq7HR
	foU22NEuRXzbiEC5FPJqY1SJ+A03L6GHmhfu++PSNVY52IOSNBqYy9x5l77/ZjPklzfaHvOso4p
	qrAlMLkNJwuY3HtTUYeaWFA5Htu+rR8vFiIfW1lv5t6JN1yMOU4xC4j5e/juUZ6Vf54fYzrvZa/
	EjPiUSCLhwmz8U60trF0juyVDL/Qn4INId6oi38GPVQITYHsi7+U/Klf8RTnngTrqlqiZeYk0nq
	Kr40s1gKlEVd8mSSEKR0DK+yTHNuNNQHdjoU7M5aUTXg/i0QeBmWnIgn+5nrZEQUHU2kCtUpA7V
	5AegHELe4htNt4bb/225fvgLIR8QINYRjtN1hYwmcWglKWo55vd4ZjNs6lHOFAH2B7IeTEC5GbB
	BUJ5gEl3Fz8TusRqpLBvALk7tGvvmBmVqYhs6JWo3E6gv95ei9hobLCIb/oP8DdMdDa81njYec9
	Um7DLw7+xmjSRv2ySSCSikbhcbQ==
X-Received: by 2002:a05:6214:2e45:b0:91b:9496:6a11 with SMTP id 6a1803df08f44-924358d629bmr48616826d6.29.1797428083239;
        Wed, 16 Dec 2026 05:34:43 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:a::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581c88bsm18693606d6.26.2026.12.16.05.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:34:43 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v2 2/2] mm/swap: don't retry swap table allocation from reclaim context
Date: Wed, 16 Dec 2026 05:34:39 -0800
Message-ID: <20261216133440.3663947-3-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261216133440.3663947-1-joshua.hahnjy@gmail.com>
References: <20261216133440.3663947-1-joshua.hahnjy@gmail.com>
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

When swap_cluster_populate() can't allocate a swap table atomically, it
drops the cluster locks and retries with GFP_KERNEL. Every caller of
shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
the retry is unlikely to do better than the atomic attempt:
- Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
  min / 2 watermark and no access to the PF_MEMALLOC reserves.
- __alloc_pages_slowpath() gives up before direct reclaim and compaction
  when PF_MEMALLOC is set, to avoid reclaim recursion.

The retry also doesn't pass __GFP_NOWARN, so failures trigger page
allocation warnings. Even with warn_alloc()'s limit of one warning every
10 seconds, these show up O(100k) times per day across the Meta fleet.

Skip the retry under PF_MEMALLOC and put the cluster back on the
free list, as the existing failure path does. Callers outside of reclaim
are left unchanged and keep the fallback.

In the worst case, shrink_folio_list() activates the folio instead of
reclaiming it, the same as when the retry fails today.

Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap table")
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/swapfile.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 778483e133bf2..982fd75a6adeb 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -570,7 +570,7 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
 
 /*
  * Allocate swap table for one cluster. Attempt an atomic allocation first,
- * then fallback to sleeping allocation.
+ * then fallback to sleeping allocation outside of reclaim.
  */
 static struct swap_cluster_info *
 swap_cluster_populate(struct swap_info_struct *si,
@@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
 					      __GFP_NOWARN, true))
 		return ci;
 
+	/*
+	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
+	 * watermark as the atomic attempt, so it is unlikely to do better.
+	 */
+	if (current->flags & PF_MEMALLOC) {
+		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
+		spin_unlock(&ci->lock);
+		return NULL;
+	}
+
 	/*
 	 * Try a sleep allocation. Each isolated free cluster may cause
 	 * a sleep allocation, but there is a limited number of them, so
-- 
2.53.1-Meta

