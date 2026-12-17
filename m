Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541287;
	b=s4Os1bQ8m/bu5i2eCOewTZKNZR2AN3IDg4LYvD8RlRPSgfXn/UaEfelnHk/43C1eyBOC
	 1lX0gNc1BYVu+Lw9WJU3gJaoGF2Ugz5lYerbUDO8IZ5230K/YKQa9p4WhqUDarKSIiz51
	 1VwGism4ULL+Ll48rz8oHDNN6NYYIzpE6X8M4TTTWQ3m2ny59+A0F9ALxHvI1d8PGQZuQ
	 /y6GqaDmP5QaOETGFdPm8hV5l4ITAL/J9SxsLwnxl+Qebu8da2Yr2C68Z6qo/c3ACcu3S
	 2psIItgDCd8AtHzlyLb83AIYE0lgXZNK89427c3zUBxAGPSHUNCzy7YjB27Qqrca+4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=tkkSXKpm03KdBfgXZscZKQnndb3vvWJ6FBavvDv4FEw=;
	b=fZxXp3vPvueTrILb8XgsVXkZCmUABZJhIFOxCNcQFAfHU/b0eXU7cuwSYJiqWTDw8PFL
	 FESnu3ConAgGl5vfR37tCEZkPmwdMW89C16fvi7CjMkz3ZSo0KLS9kNZqBPSULTWBFTwq
	 goBixuG0IOVwvrExkgua/8MQxQTaBXY+KpmN9/MXcgPBkASYfzeWpLqi6b5CE5yZHzBpF
	 XB4P/n4dgGNkEZMMu1oCTv7D32btghuXDwKH89DEPJYsYP3gKoBXVwcaj0VyVi0zA5Haf
	 2aMl38yC1kgjU0THs3tYFCBTJ3br3RpTcJhvmtWAkMokTPwCIpFEoki2h8LirK+zncA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=edmYr5M+;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47ED2606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47ED2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=edmYr5M+
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd81927addso10083935e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797541286; x=1798146086; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tkkSXKpm03KdBfgXZscZKQnndb3vvWJ6FBavvDv4FEw=;
        b=edmYr5M+b6DTb5nw9CM8W0ngSHQtqYDJaZWCfpnJ7P9lZ7fqao7jMMRkwGffegaYj0
         edGhZjIke4+88bQptkA2hHHtwRS5CQDVIm0qMyhv5uCu1YRHrMkWPkdOonnTNpfAo9z1
         YnjhxSkdoVAc/bT4TxHoyzzoMGYKupQ7H6G2Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541286; x=1798146086;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tkkSXKpm03KdBfgXZscZKQnndb3vvWJ6FBavvDv4FEw=;
        b=HsDN9a9iTyRJL5uC2aRRC/UW/SxloOSRL42TlloVQ0II3rUzq9wT5VByNJCK3id3q4
         O/vioOu30dr/M2eCBp1BqqciHk6qfcrrOAAJpudOfCDzLK/wlQUQLJWnwEJ1SumSbLi4
         uT9F/szkuyARwAgJSwzqJL7XM4cmScPfoFUSMhAH6JnL14xbA9HeRT5EQYbxZAne+eJJ
         uoKVFkbNCImisNFwkAvdXCXSnGHhP4W06xYfOjmTK13g+8nShOfSUjlRPBEGh24OfqGB
         ZW8RHNzIVL8v/Mg/UdugKU9hocJncZirpSIx7yKkmu1/CuK0bEAvk3yfJijeHZw9rTc4
         saZw==
X-Forwarded-Encrypted: i=1; AL+hErGNhuNe44xIOGVlRmLmYiJ/JH8efVFtV3518AC+otMSGNJKnDjcsxzIQg0PnDfOwEFZ+fKuhOfMdVdSEtg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQZcBK2BEked3EAfiG30H9vFNk0yGzVul86GycdYEHlCT5FG8U
	+hlBM9y5jFxAOWBsjSeG6UE4HFctbcPmkRURvvOsXTBWK+nbK1Ycf7p6W3JhHViNNNo=
X-Gm-Gg: AZFdTZe/sDKVK0ubRaZlghRd/P0LE8ywx8ouW6TqtPsRQIXpclCnebBl8PXG4WB5qXt
	Rf9QP7HPBmtMu3a19QuA+K8MnXDCRFB1T8hwFFrHdDDBB+UYojnCV91VnpMBcoDz0wVTW9Ro8rv
	Sj+KwV2T2tPPVmldoAVXQjLHjR88xfaqve6VdxmemdWaw7nDQL1hE4xZk0OUucjW0tYVll5nCfv
	qd2zqfmhnde4tf9r5Gq1kCuZP+CsbofoloDJUydSSY+Of0mHoedwzG9rEyql0fKKRZtGKWl6fGr
	BK1a6etYffYfB0Tf5dWWxHOqV1PPf963RSDFG2frkfIQ0MoP1knQHDsLAhP0BQHCYJMyL2Gyqfn
	VBYYXUsBafvt9A6GDW5VC3M4CpmQxxkz79Gi3yAgn/1/zzUW7+u/AzTETI1MWPLgeLvf4YTLanQ
	BiIonbu3Wd5Ljr8L1yozATiu3tn6xlWtQVbnqGfbKbC2qQFuUSL0ban+/bbN6bmBaie7x4AFgg7
	00BHBkFAEsHNLqmuyC1ex9NlNRtYGZim6HhweCirn3WlKrqsvGxzLtOo8b8KNxQ2Vbi8PXmoPK5
	PJ7UboKSTGBsABU/EI4S+IpfX+1+P4375ATHUyInzkHDpP2OEXidFGfFogZc4kYls2jweeNjbRo
	9Z3pwAWivF1Fn0uAYdo6p4MxaWcfc1BMy/Q+1zVvL6J+rv37I8mlgMl9t32RwadPArhRKSwPtW2
	Y8sh+hjqdc0rnZGJUfQTz2qZS8lyYwvwZnLR4OU+dlxZDRfh1V4IWBOvVvCQzfq2Cqpk3fRb/N5
	XcIpVBH7ZRcu4QanrwkdxgsbTH2S6iZFfhPUkpuVcAeUlNDOII=
X-Received: by 2002:a05:600d:82d0:b0:4bc:3a6a:9578 with SMTP id 5b1f17b1804b1-4bd9e0fb8cdmr54240005e9.33.1797541285631;
        Thu, 17 Dec 2026 13:01:25 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm219806335e9.3.2026.12.17.13.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:01:24 -0800 (PST)
Date: Thu, 17 Dec 2026 21:01:22 +0000
Message-ID: <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
In-Reply-To: <cover.1797540904.git.chris@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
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

When direct reclaim has gone through all of its priorities without
reclaiming anything, do_try_to_free_pages() sets memcg_full_walk and
tries again. Only after that does it override memory.low or report
that it has failed. On the classic LRU the first attempt may have
walked only part of the memcg tree, and the second visits every memcg.

Under MGLRU, root reclaim instead takes its memcgs from the memcg LRU,
and the flag is completely ignored, so subsequent attempts simply repeat
the first.

shrink_many() only walks the old generation, so a memcg which has been
moved to the young generation is out of reac. It also walks without
memcg_lru.lock, so it can find no memcg at all while
lru_gen_rotate_memcg() is moving the out of the old generation.

This is not so easy to hit right now, but the next patch will move every
memcg below memory.low to the young generation when it is skipped, so as
you can imagine this is fairly important to fix now :-)

Fixes: b82b530740b9 ("mm: vmscan: restore incremental cgroup iteration")
Cc: stable@vger.kernel.org # prerequisite for the next one
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/vmscan.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index ca2b39ccb1f3..5bf826741bde 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5698,6 +5698,18 @@ restart:
 		goto restart;
 }
 
+static void shrink_all(struct pglist_data *pgdat, struct scan_control *sc)
+{
+	struct mem_cgroup *memcg;
+
+	memcg = mem_cgroup_iter(NULL, NULL, NULL);
+	do {
+		cond_resched();
+
+		shrink_one(mem_cgroup_lruvec(memcg, pgdat), sc);
+	} while ((memcg = mem_cgroup_iter(NULL, memcg, NULL)));
+}
+
 static void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
 {
 	struct blk_plug plug;
@@ -5748,6 +5760,8 @@ static void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *
 
 	if (mem_cgroup_disabled())
 		shrink_one(mem_cgroup_lruvec(NULL, pgdat), sc);
+	else if (sc->memcg_full_walk)
+		shrink_all(pgdat, sc);
 	else
 		shrink_many(pgdat, sc);
 
-- 
2.56.1

