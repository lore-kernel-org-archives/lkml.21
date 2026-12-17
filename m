Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541290;
	b=Rp58nE9MzFwtzMxF64IBS9bYObiI29G49Vave9oF+DbnvuY+/OCylHHOXbHl0UzaImTh
	 Llg7dwZvKAbhko6ym1RSNVF04x9n0s2ejwZgp0tkCkpHFqVcHiryK6lAnsdGbHg277v5S
	 Q3t1WwVRCRHsFf+iqkefA2hPxYKLBfu9iw8QGNnzNmIwyJJeoMZaHv2sfbdQ8nrJIGdCX
	 SIuE7hl6ZfaqUbCoqAbyuvsV3r0vHt9mYn490TMa6ewXTjvIT/rBJJDhkpRqD6arHbCoz
	 qrAwYrHv7T7nu659zYIvT4wm1QMX3DGUNO2BDHOsFORY4Zx5aVTNleh1OfQ7y9AVoKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=CyyWRd4sGWAuUinqiFNn39lEQiiGIYDtouCFEeDp5vw=;
	b=oMkkEjbBuVMAU7wBosBNuE+qGBUyKFljuc7UkJpyXfhtW8J1SZKWKbdROeXiPH9qZlx3
	 FNa+W4R9v5HoH5X5KLphV14sSkAr5uF+UPlIfoxmZGqAldpfiJAtHhsgDjaXJMH7vUGUT
	 vFtlo+Xd4Omn15RLcSVpnWveM7dAlKAn1+9ajJrse0n2qqnsXXwKr1Ckto+0R8ifMj6CF
	 T157++Od6Hq7ceLOCzmmEJCRPulbhBDs3EOxgRITbpXx+xdEm7U+hOuH/9GZO16R9ZV9z
	 WkjkPv0EeKdH+Zlr8Vwn3kxERMMAkiZSaHJ/egsFQ/4J07FKcxz/H1K2Z8FsgFQ40tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pLtQmD7t;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4FF606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC4FF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pLtQmD7t
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo885364f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797541288; x=1798146088; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CyyWRd4sGWAuUinqiFNn39lEQiiGIYDtouCFEeDp5vw=;
        b=pLtQmD7t6c9yyB65Vz3w8Q+xIQmX+n6iSGzzjb14rcBe3hagdtyo/kgPdTvb7K+2eQ
         TRKesI6wwpatjaE3NmKPGvfm6sFH/0K11rGXqROMfpguKMQ+9vE9jDHFRbehi4T79X3W
         rOUVpOLS3vo3lcRW+sIHbSLuvAomHa0N/lUEk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541288; x=1798146088;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CyyWRd4sGWAuUinqiFNn39lEQiiGIYDtouCFEeDp5vw=;
        b=p+ghqptE621SFa0pQ6SXPL9PqbDUNfF2xzhIhukc/PXGFz+IO2lZqs66O1JTs0tV4K
         /62T6p5FFiJAnztZK6pyEVWj5pUSZ1wshUqScMJjg7iBybPO+/QHPnmeQsmnD6wNfozk
         xREsm+aZ687rYgpXEcCexfH7ztLrSgfcQmozLJJRm3zNvM0M5FWRPebEt98ZiYkrDfVQ
         mrI/9VHvIsFN7M5OLhHhmND1AkSZhAQtExdF683dPppZruD+s+0SJK2lP33vJVhnh8X9
         tB4m3gvi/G9cK3aWylqPBOWNcJ+7qq4z1Zdm4j+cs5FfpsSZ5U5E1PxZFOVWFrJs5ute
         o+Rg==
X-Forwarded-Encrypted: i=1; AL+hErH242kb4m1OJ2Wq6owUHXD8sCnRQRATF3ETX1AFAud1RkVp9SXdQM1tgIWvYsAtLRaK3hSXBfxjkmq3aOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjkUZwZT1XBmvs7unOe2givzPFAoxYltThKxCihvRLoO2AiEZg
	RwLdz+Xd+6HK0zueYWwsMImGV4NBmHldMWoJByDKDItWO3SyVNL9IY3KnF/pGf0FxCI=
X-Gm-Gg: AZFdTZcB6pdy5unuqK13j+A43T9vOAEzd9/RCYW3iKybp1UlFZegGqoHOGa8YoJbX4t
	Smi5GR7Oq/HfbLQkl8H7tZ9ltem4pcF2Ifbj2gMpCTRTbWJcRSxXZ0UGIcyRDmlrLvq488XFcs1
	MC7xdz0O2uR+raudKI+WyLMmBiK0S+fAKJeGsOvOSMN4tcvP/Za+hoeyB2ZcJgcGEzxPzTwij4M
	0RFlyzmf1L8OTximS9pKcCnfGt2XI1HrtDOQ2FzYi17ZdYTp6L+MmN5CMVWGaiWpZzKHHmqdgRk
	T5bNL6fLEyZZCQmv8pOBARfbcHxIDP6E0nW9O2EM9QH1QlPkzmjFfHSypqKheJwjxAqu8uHeCvy
	q6xi7cbUruXShalwQ6iVYyqQYbMDXtbf2bPATev3EMY7oryoXkKdIljFEDc6Z1VeogpAo3AWsE/
	LDGw79DuZHxh15mYVD+QWXBOQVngl64uDV5TmjDhHR8rw0LAkaaDdo0/QkAkYXaCYnfUAlhOmBo
	HKSU3OrOGbUZ2clQf1cOtOFT7ome2VqukaaDojzJOhFbeyXFsYZuTwOcD72wYgD+y9fXGsAn/Tm
	gldhmBpYp9YYTtU11oRRaFm9eGz8XTfrgSMR2DWxdx3IilmNSCIpcSBitEBSkzqInrrpls9whuZ
	xcBeJjp8ynkkISBAyiLw4NIqzKVQ3cNIju7VJ65XpOA2HutQa2xMy9x4kVsuXkO6QeN2NUKMtDA
	VcA3hHLGV/tfVW+hZbdwTwnx3bQxxh0PNlPk8wcdQ5ntWLeViHFei8O4cqw5U4PiYde+KiTuU24
	0K+XTWYbyULVfC0FQuRFSpuOPhc3w0A27gSvQ+P95jY/fgsJ03zb7ULUYt1U5PjYXFXWXk=
X-Received: by 2002:a05:6000:1787:b0:4e4:65d0:8e3 with SMTP id ffacd0b85a97d-4ec1efbd70fmr5598981f8f.49.1797541288046;
        Thu, 17 Dec 2026 13:01:28 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm15243882f8f.58.2026.12.17.13.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:01:27 -0800 (PST)
Date: Thu, 17 Dec 2026 21:01:24 +0000
Message-ID: <325c292375541c019afee13668cac90529c5cc1c.1797540904.git.chris@chrisdown.name>
In-Reply-To: <cover.1797540904.git.chris@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] mm/mglru: fix memory.low under MGLRU
To: Andrew Morton <akpm@linux-foundation.org>,
    "David Hildenbrand (Arm)" <david@kernel.org>,
    Kairui Song <kasong@tencent.com>,
    Johannes Weiner <hannes@cmpxchg.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
    "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    Barry Song <baohua@kernel.org>,
    Qi Zheng <qi.zheng@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Axel Rasmussen <axelrasmussen@google.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Baolin Wang <baolin.wang@linux.alibaba.com>,
    Michal Hocko <mhocko@kernel.org>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Stevens <stevensd@google.com>,
    Ridong Chen <ridong.chen@linux.dev>,
    Thomas Andersson <thomas.andersson@gmail.com>,
    Yuanchu Xie <yuanchu@google.com>,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

memory.low is supposed to be respected unless reclaim has failed without
breaching it. But that's not what happens in MGLRU today -- memory.low
is basically not functional there right now and we are misleading users
into believing it works.

For example, in my tests with a cgroup with memory.low set to 300M and
holding 200M of page cache while a task in an unprotected cgroup reads a
6G file twice, this is what ends up happening:

                                    THP              no THP
                              left  low events  left  low events
    classic LRU               200M           0  200M           0
    MGLRU                     0.6M         508   17M       10919
    MGLRU with this patch     200M           0  200M           0

Let's fix this and have memcg properly follow memory.low's stated
semantics.

When every memcg of any size is below low, kswapd has nothing left that
it may reclaim and the work falls to the last attempt of direct reclaim,
as it does on the classic LRU.

Reclaim for a memcg other than the root is not affected, since
shrink_node_memcgs() makes this decision before it calls into MGLRU.

Fixes: e4dde56cd208 ("mm: multi-gen LRU: per-node lru_gen_folio lists")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/mmzone.h | 4 ++--
 mm/vmscan.c            | 6 ++++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index e78a95096e1d..f85fc380adf3 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -692,8 +692,8 @@ struct lru_gen_mm_walk {
  *    "default".
  *
  * The events that trigger the above operations are:
- * 1. The first attempt to reclaim a memcg below low, which triggers
- *    MEMCG_LRU_TAIL;
+ * 1. Attempting to reclaim a memcg below low while memcg_low_reclaim isn't set,
+ *    which triggers MEMCG_LRU_YOUNG;
  * 2. The first attempt to reclaim a memcg below reclaimable size threshold,
  *    which triggers MEMCG_LRU_TAIL;
  * 3. The second attempt to reclaim a memcg below reclaimable size threshold,
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 5bf826741bde..3804cbd37b0e 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5590,8 +5590,10 @@ static int shrink_one(struct lruvec *lruvec, struct scan_control *sc)
 
 	if (mem_cgroup_below_low(NULL, memcg)) {
 		/* see the comment on MEMCG_NR_GENS */
-		if (READ_ONCE(lruvec->lrugen.seg) != MEMCG_LRU_TAIL)
-			return MEMCG_LRU_TAIL;
+		if (!sc->memcg_low_reclaim) {
+			sc->memcg_low_skipped = 1;
+			return MEMCG_LRU_YOUNG;
+		}
 
 		memcg_memory_event(memcg, MEMCG_LOW);
 	}
-- 
2.56.1

