Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653191;
	b=sDpr2XZ79iYj+NlUK4avdbC0izzbmyhW7wX6Al7hzzfqRymzwYB/l3cC0az9qyZcyJNn
	 x95uRWRrayYDmnLnaTOv73wtS6rjJoCd7nf9FK1bhehY7ylRdfU92DirbQNaJIfj7Qptj
	 azI3KREO/wZ37jVRGceOh8TW4EQ0LsHKLXEEKb/rI8QuSgCG5zHIIJTYOkoMJ0vnwHkyn
	 J0vWg6K4QUja1Ekgao6PCco+INliea5WX1H8MhfXl+sxJUl1EGFiUozslpPOlG9a4Tk/D
	 fB54jO/sishLnl9zPORjUXUtz1y4DyXxHYmnT6haFlL5wHfhRB13zh8xKU+OKuBL8mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z5mjB8NR/wDvuh6sunr+XSnBjAtB3Jt76+jm6RJ3QOk=;
	b=Z65REBAf43iK8q57ifvNAGg7PerI2mBYoT7Mi/avZPCMJKICijYTnsb6/rrXVug09NRY
	 D48cSZ61XMBY4tvgCbxUFWfVYMU6NGSgJUMspXpF+8N/UPGxQOqM6gEVSuGZQvc5UavKP
	 CxUTeMJv2eWygdEsjkPAGcx2wR/EpNTN9QqNe3DxHXjyhp9FLQdKWO92UOJ5FiimqF/VZ
	 NyR7ne9E12n51yv5Gk6ufGCtB7CwjwSk7ktWqzVAKr2bqSS8R0+PNoYy3fKhC+zYKiSHQ
	 aUchs+uEK5tpOw6bsj7xNOyvt75tq7d2/Ebmlkyqid/P7pK+psjwOUa8hgTXXAW6BXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bh7G084b;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A58606A693
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A58606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bh7G084b
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-70b875f6f1fso2968282eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653190; x=1797257990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z5mjB8NR/wDvuh6sunr+XSnBjAtB3Jt76+jm6RJ3QOk=;
        b=Bh7G084bN47ZNYM767WKGSUQ/EP+peHm7TXRRudn0DOfoC5IXpJWBW9wT8Tp3y7ncF
         4PLDFvoeVC/S80QAds3t1d+w4SAfwknKhbh8UtegiyOp8Zkq5z10ycZVrBCFlDUeY4ns
         5EkTmm3qRF9jxJ1rb+y99Y4903T0wTx3aNksLJQ9hgSeEuQMY5Z+VDrJontP9ecg8ruV
         3ECyhOexQPz5dil3zcVqHYPV7TDr/5PLMCmV8tz3YL6U7WqciGU/0VsTEAZZxKW1CABH
         SYiSEvFwzspX+ClRJTxhrqYqzikoMod24qSQU0W5R7DiO3eUdLQ9zszBKn+Db7l+HMh0
         w5hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653190; x=1797257990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z5mjB8NR/wDvuh6sunr+XSnBjAtB3Jt76+jm6RJ3QOk=;
        b=SEg9w3RCgr5/l1zHLXIzZDj2rwIMV+Lu7cHGx1lV4kMh/JdpnMphBdKwajHfufcHWK
         Pc9c/bqQlctF6QWsCWNN3XxAHPgQOm9wVO/v/coVYiFWt/esZhIZEczgfBmmwwmJu6ZB
         P0KprlCvKvlE8N5E9ugTeMzolQbSeRrlRmKFo8ey/d/1VBI257fzpDO5/lu7Idp/8LBV
         zazZhzhO8sgVtYGIe48YRVBjRaBOe5Bcc3QIcucmB33I/2EvFTEKL+KgVDKhYYgysVX5
         UB+FfsDlKoqvoEg5FejOKKfcbhQOKQDGF9W7geDTEiXl2i06QndbWMGW/9EllawVtPpn
         s1Bw==
X-Forwarded-Encrypted: i=1; AL+hErER+82+E8b0M2U5XYUve1dSmvs29RJbdJLZPFFWCbrG8sfaFC0zRAfOdwgsk092W19JYPE2/HKdjUoJroc=@vger.kernel.org
X-Gm-Message-State: APuU4Z87d0cy+yofhJUDEnnaWcFTwQl8cWW7aszuSdDxULg2xZrLpI/1
	5jYGEpdYRUk6+lfbX4l346E87JB0emm1540vzRqrbJd7JuS8hmnkPpDH
X-Gm-Gg: AZFdTZeXmqcLxSa2sn+8Tyz23/eLJLlSM88SV+FXvgIOTpcLtRu3y+VHYl1LweWG5WO
	agBX8byHQYZ8Ec5f/TYri51/nFoMMkGD0IHiFrjdwd+s+vgIuVYjHCJBhyY6sgJczTpAdI/4k9s
	RPzcUu7LmggLmymqmb/8zbe10NiuPjQLKE6Bpd8pnv3+Q+4qd7QI6VMT2G1eZ30UoLs/4H2/5j1
	qiP/kAUgHLuPLbbcvB6k9GwdKAKFZA2GpsBWhMbAvmpvdeCx4l8bGIdHxd5LvGFNaG7kvJG+VTL
	LNj7lQ3AluSQ5OEAdenK1/c4CqcObcsIxhEs/+XVYJD2Nn5lkryJdjtov/DHEKaztVzE6FlgIsp
	5R+P2NIXYq1qNx+qUapHRLI5zd+s3PL7weZhxVO3QRNq21XHSFveTxaz51UcGA55Ctqa+qXa0S3
	qHAuNl7lvV1B4khbx6fT56eYu7TNq3v6S7CQYMm6z4/Vzc5g2OH/wuG4UeKM/APQu6QELhNsZfx
	7wJev4ioITa9SeX8b5bMO5cReR4T9qzW0zsLrHWsAbRD1dKvH4yqY/7FB1i5PIbvtDVFxOFmMug
	pQjmfh6MnWdL/G4Ifm3NlZgRV/eTx60KkR+djUaAt1dQDLp0dQpzZABempE=
X-Received: by 2002:a05:6820:c7ce:b0:71a:f121:3f7b with SMTP id 006d021491bc7-71bf208f59cmr5981214eaf.68.1796653189714;
        Mon, 07 Dec 2026 06:19:49 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:c::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef137524sm10128672eaf.11.2026.12.07.06.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:49 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v9 RESEND 4/7] mm/memcontrol: check PF_MEMALLOC after trying the limits
Date: Mon,  7 Dec 2026 06:19:37 -0800
Message-ID: <20261207141943.3506310-5-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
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

PF_MEMALLOC charges are currently forced right after consume_stock(),
before trying the limits, so that they skip memory.high and the
high_work worker can't queue itself from its own reclaim.

A later patch in this series moves the memory stock into the page
counter, so that the stock is consumed inside page_counter_try_charge().
That leaves no place between consuming the stock and trying the limits
for the PF_MEMALLOC check.

Prepare for this by checking PF_MEMALLOC on both outcomes of the page
counter charge instead: skip memory.high on success, and force the
charge on failure. These charges still do not batch, so the resulting
usage is the same. The differences are that a PF_MEMALLOC charge that
hits a limit is counted in the cgroup-v1 failcnt again, and its
MEMCG_MAX event goes to the cgroup whose counter failed, as for any
other charge.

Suggested-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 37 ++++++++++++++++++-------------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 49a379f04eaa1..692349f70bb66 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2839,23 +2839,8 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (consume_stock(memcg, nr_pages))
 		return ret;
 
-	/*
-	 * Reclaim may need memory to free memory. Let it go over the
-	 * limits for a while rather than fail or OOM kill. Doing this
-	 * before trying the limits also skips memory.high, so the
-	 * high_work worker can't queue itself from its own reclaim.
-	 */
-	if (unlikely(current->flags & PF_MEMALLOC)) {
-		/* Find the cgroup this charge puts over its limit, if any. */
-		for (mem_over_limit = memcg; mem_over_limit;
-		     mem_over_limit = parent_mem_cgroup(mem_over_limit))
-			if (mem_cgroup_margin(mem_over_limit) < nr_pages)
-				break;
-		goto force;
-	}
-
-	if (!allow_spinning)
-		/* Avoid the refill and flush of the older stock */
+	/* Charges from reclaim or non-spinning contexts don't batch. */
+	if (!allow_spinning || (current->flags & PF_MEMALLOC))
 		batch = nr_pages;
 
 	reclaim_options = MEMCG_RECLAIM_MAY_SWAP;
@@ -2880,6 +2865,13 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 		goto retry;
 	}
 
+	/*
+	 * Reclaim may need memory to free memory. Let it go over the
+	 * limits for a while rather than fail or OOM kill.
+	 */
+	if (unlikely(current->flags & PF_MEMALLOC))
+		goto force;
+
 	if (unlikely(task_in_memcg_oom(current)))
 		goto nomem;
 
@@ -2975,9 +2967,9 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 out:
 	/*
 	 * Don't forget to raise a MEMCG_MAX event for forced or rejected
-	 * requests. mem_over_limit is NULL if a PF_MEMALLOC charge fits.
+	 * requests.
 	 */
-	if (!raised_max_event && mem_over_limit)
+	if (!raised_max_event)
 		__memcg_memory_event(mem_over_limit, MEMCG_MAX, allow_spinning);
 
 	return ret;
@@ -2986,6 +2978,13 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (batch > nr_pages)
 		refill_stock(memcg, batch - nr_pages);
 
+	/*
+	 * Skip memory.high for charges from reclaim, so the high_work
+	 * worker can't queue itself from its own reclaim.
+	 */
+	if (unlikely(current->flags & PF_MEMALLOC))
+		return ret;
+
 	memcg_enforce_high(memcg, batch, gfp_mask);
 	return ret;
 }
-- 
2.53.1-Meta

