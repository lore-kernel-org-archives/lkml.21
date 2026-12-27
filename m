Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374094;
	b=purU8qQlAXU1wkAykmms7ZbIbPj2DHwcC4Seq/0aCLiCSRsNDqM3Z79lbX/C75UTasni
	 JWPPaMdFAIzYzjmZLMLAqrAfyTVCf3J921SqNnMtwG+NtnQCO6BBUOHJ/08k7rCI+KQz2
	 aJODx5OU0FutawDdVyH3GfWKRUXjY99fz24AqZxMdCLZYpln7/obaWOtH0iz2SDYwym6D
	 TXbNSbQctKY5FodMJsXJ+iDsqQVjtEtk0BsYXKRVnNQGD6jPFMYmIeRQBRaDL3y3amdsx
	 YZt+aRjrBIILteFGoAebIOUlZRfw/IfqRR7F5Anj2lQd8VwTe626rYirKb1y8YkaS6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kItYJQwLwN3LMXYlILDDJzb8Lv8KvG/5tQ9aroE9BTA=;
	b=tYMr7x+i5LkW8kzoZtF6LGBL6+AvOYh0THcYqI9EKbfxC1vkIikMipm7qMJ4TTvvUw0B
	 PRP5we8t3WlqHYmxe87XTbwlFKUpD/ZRH3+p3PpqcKKGJhyyrca7/OfeZOYQg259vKmt0
	 MMoV+lxbxRYWh+/EK/Hw6UHiWX7eJO/uc1hQYs6Jj0A4qZmLYzyWQ3sX5az1bcK5HJHvK
	 cLa/6anIDrOaftVfjuiJxv8BbmOzX+FiTuPfCwqcuAQ9DGs65Ynf0za1UIkBv9s7ttAbi
	 B9FpSsaMVbSPJI9wR+JA2oIuni8LFCOhCec/dM1geVqL6IjYXIUcqa2en5e17A4nwqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyqmoYDG;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F419606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F419606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyqmoYDG
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab58f2d41so10795483eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374094; x=1798978894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kItYJQwLwN3LMXYlILDDJzb8Lv8KvG/5tQ9aroE9BTA=;
        b=vyqmoYDGiVbR9eT5RsnXB3c7YeFGiBEO7MonHlyg9ySD9arCiIdVEBCOFWs4JlCA7v
         UXv1owpKe2JUrUWelyoGWf0qchRL31aIL4eQ2oBIoi32IFjHZU0XZC9NrOFPhkcnWLTa
         Dl43V/yEDbhqXxW+Lq5f1CLeHWywl0p3IH6ctfALI0GwdPShaRr64dQa26CxLc9HenOR
         7N3x4Z+zbhOqruac9C7ETCCzo23fEZzTk7GavvLjtlqbOPabrLHQpuQjedeCUTTLcbR4
         znJzih4OjFah5Yvip10Ea69Wpmu73uYbCG9NwbqTJLruKY2AZndvVE2chTcvMWqplxaS
         MXVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374094; x=1798978894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kItYJQwLwN3LMXYlILDDJzb8Lv8KvG/5tQ9aroE9BTA=;
        b=p66bElH4BNRYoHfPpsz9H90iwITDVJOZp5Z7GjDaMdYsvT+BrIPZ1/k42MY7ikQ+Ay
         QLuTrzEQyRdljhzN8PQdjm8pWgMIOjmccTm3N2FN2/rr2OglJLtPjTE44lSAXJow2VdB
         rZrtBdXO9sgSQ58sidhsuQ+/t+HbnXzqS6AlH9Rr0x1lozixZYiNEei7g5MLmohp4pC+
         zPdhOXWHlGe4a19y0buERplG6gZpQpTsiPgzMCDbaH3HQtaBMPgu+Onpp0SKHAfEUyPx
         SbFQDGqEP35PoUSFiNOCfLI1zFvwztDrBQprRaeNDPmZmefH9lRaTnquLmSsh0xaD2Uq
         y4Jw==
X-Gm-Message-State: AB4q+uEnFWYkSxbR8k1euMBMNvwGxhXrKAbtKbfH+G12maKckqgm3UYF
	j+OPNlmeYfukrVJqHhMOVTcpxLTcnNxmehznWV0KxDHtHJHhyy/YU0zq
X-Gm-Gg: AZFdTZflgOvRdjMgtDIXdHAQrH7UnG4MiqKMbWtV5kEFB/5I8vnhqyncvLC1pOV96RN
	w1k6Ln2QXelGHYwuPbZ7yMXxb9qQJ53PzFLi0dexQo7cklUmMB1RklcejVNV3O2UyUZaUNjIjGD
	iS/8LU9U8iP2hu9mQMjKTfNRMHkHFng+wvShmBwmhEcSfpeOhPllwL/GDlJ9Zox1nlltLjvMcZp
	0ybykrO/9KbpMdvW4W2ohBOGTBl1CPYHX+XXUL2XyKTqT83MBPsHlkv18Jmtsqr1IEVbQg0pW+A
	uCBK9cNQ5cmzYLk299PONGXK83rNrrfIDYuzxm8axpnLXs8kWgAAgSur9EmkdfnbNeHwtkKVLwr
	GJ2dgQxZ8GM49W94o5NcFRQu6Umf6AKGoITYALxAdEJhNwvSd/2mspjPBlbdkOQqP5/w1LsT1BX
	zWTiYzUJNzzaZ5rvw3XmQBE0FlhMjC2M+sbkrP9ASYZ2rgJ9dX3FSZp9bfrgKIZFRQebf1eD5qT
	Zw6JW2Lw0pWP47mqhJf6zIpbTyctPmGUIUC2iPo+kJDN3JOiECzehCFAKFyj2t05Ye6sehRoFMC
	dM0rk77kuZL3/wRluh8bi6+yFwUxoaQDRXoOUyanzu65XilZwl8o/BFCqDcSLvcE1mFPxuBiuq5
	LyKnKozD6ur0Qt8vofJUXLWXsW9N9nEWOPV3jtwZ7/glHiJmHrhYgYm2EuSzT7vMD5WE3xIvCc6
	2iVHUouKGpLvISNuzPTHXo5zRsaE1mRFZJqR8=
X-Received: by 2002:a05:7300:dc05:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38b2790945emr20915515eec.19.1798374093389;
        Sun, 27 Dec 2026 04:21:33 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm13367224eec.17.2026.12.27.04.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:21:33 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: akpm@linux-foundation.org,
	linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Matthias Goergens <matthias.goergens@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Rik van Riel <riel@surriel.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Minchan Kim <minchan@kernel.org>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	Yu Zhao <yuzhao@google.com>
Subject: [PATCH 3/3] mm/mglru: wait for a memcg that is changing its generation
Date: Sun, 27 Dec 2026 20:21:07 +0800
Message-ID: <20261227122107.169580-4-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227122107.169580-1-matthias.goergens@gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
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

shrink_many() walks the memcgs of the current generation without taking
memcg_lru.lock. lru_gen_rotate_memcg() takes a memcg off its list, puts it
on another one and only then advances memcg_lru.seq. In between, the
current generation can look empty. This is most likely with a single memcg,
for example the root one on a system that doesn't use cgroups.

If the CPU doing this is a vCPU that gets preempted by the host, the others
find nothing to reclaim, go through 16 rounds without progress in about
1 ms, and declare OOM.

The window is short and hard to hit. I saw it once without a delay there,
in an emulated v6.18.71 guest: a task gave up after 0.5 ms without having
looked at a single lruvec, with 158794 pages in the oldest generation and
almost all swap free. It didn't happen in 80 runs of KVM guests without
this change. With a delay of 10 or 200 ms added in the middle of every
fourth move, all 60 runs without this change ran out of memory, and none of
60 with it.

If a walk finds no memcg at all, wait for the lock and walk once more.

Fixes: e4dde56cd208 ("mm: multi-gen LRU: per-node lru_gen_folio lists")
Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
---
 mm/vmscan.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index d1b1e71dee48..528d97dd9dec 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5791,6 +5791,8 @@ static void shrink_many(struct pglist_data *pgdat, struct scan_control *sc)
 	int gen;
 	int bin;
 	int first_bin;
+	bool found = false;
+	bool waited = false;
 	struct lruvec *lruvec;
 	struct lru_gen_folio *lrugen;
 	struct mem_cgroup *memcg;
@@ -5828,6 +5830,8 @@ static void shrink_many(struct pglist_data *pgdat, struct scan_control *sc)
 			continue;
 		}
 
+		found = true;
+
 		rcu_read_unlock();
 
 		op = shrink_one(lruvec, sc);
@@ -5864,6 +5868,19 @@ static void shrink_many(struct pglist_data *pgdat, struct scan_control *sc)
 	bin = get_memcg_bin(bin + 1);
 	if (bin != first_bin)
 		goto restart;
+
+	/*
+	 * No memcg at all? Then lru_gen_rotate_memcg() may be in the middle of
+	 * moving one. Wait for it and look again, instead of reporting that
+	 * there is nothing to reclaim.
+	 */
+	if (!found && !waited) {
+		waited = true;
+		spin_lock_irq(&pgdat->memcg_lru.lock);
+		gen = get_memcg_gen(pgdat->memcg_lru.seq);
+		spin_unlock_irq(&pgdat->memcg_lru.lock);
+		goto restart;
+	}
 }
 
 static void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
-- 
2.98.0

