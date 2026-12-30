Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634378;
	b=cfwR2xUv6fwsPodqiIFOpi0HT4dsJGVYiCOyEO4PKCe3sjA/pCmr1YAB5Bl5Q4El8Mbg
	 iHAomyS6UVQnPB3BxW0I4eZPEtY4MEA4hW+T6mdH0KUcRA/h3r3FeQjAt+ktn/nIT1nb3
	 OgB1Te6aP19F4ecRld5KLyLCRlBvoJsOmIUqVIuubCBUosepUYJ52S5PAk6xViUd1AEev
	 qgyl2CGk3uj7sO8wQYn7tELtVwiTXnHzjpOWvjAUXsQmIYd28dOS3d07NntVpNps57eRp
	 3EVkc7AocddfaiNG6xY3i0y0Ppuvtfs3C/kdZ0jXW4wGUWaejBcZ/1TUyB7ACM7PHjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634378;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PFbttPbrLeg2VMLbJmfmuqL3HkidwMJ9T5SiydKCC0A=;
	b=2V61Jw+YtmZ0V9JRY47sOdg7HGgcz3+hiYjypW04Ni1cJaRGTreisyDx9BGbzJXVt/AJ
	 r3owPM22iCQ0Ei+PQMTeYAjQ2Ds9QiHux/ooovVAkvx3gTaWQOxILch0aYdkCfRQGoWVJ
	 tBw/sEgik3rMP+n81uOKTnK+1kl3hJJuGpgaQAeYskgYlakHrnZY0gSNffvrF106MEqlN
	 FAyAwpdej4TIWgz3xUkZDzL1YyZ0eaEo1eFAqG+ijSaSCcUVV98m2C0MGV/jhMQ9a9pWD
	 nS5MJa4hP7HvQmK25D1wlaPPF0GQmrx/5lAMgLwQ2y6ApwMclTXEDcNMJerbAq0hE1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hitmux.com;
	spf=pass smtp.mailfrom=hitmux.com;
	dkim=pass header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=PgLldffJ;
	arc=none smtp.remote-ip=115.124.28.222
Received: from out28-222.mail.aliyun.com (out28-222.mail.aliyun.com [115.124.28.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FBD606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8FBD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hitmux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitmux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=PgLldffJ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798634368; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=PFbttPbrLeg2VMLbJmfmuqL3HkidwMJ9T5SiydKCC0A=;
	b=PgLldffJoxmhbuy4BxfMQIoKWPvMDnDIC9Bguto7HpHz56HaEAy+oTk3XQhTuRilwvK61we3IwrvLpzeHebk6HVmlJnANO8VXK1UeTByEIOTfUP5J6fhnTOng6IGJ2YtxCcj1a1+EpHbpBk+tibgOdlSAN345KLztXHhvKD13DXbj2k4jPYr3RZ+q7NMH0iwiGYP83tGq3mpDSWeNRgGz/xEL2N2kIojhVIFDVEEbp2PLh6iBi63NjkvHvUM3rKrjPPSyHS5ympX2r8dNdSOWpEzQkpkQpaZxnX9bLjZolGsQ9zHwAfsjBOwcWQFCodWPI9t/VZHcK1OGrfKjMkOBg==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1626525|-1;BR=01201311R101S46rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.207247-0.0683171-0.724436;FP=13680763783316834531|2|1|1|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=ck@hitmux.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kZgDoqt_1798634363;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kZgDoqt_1798634363 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 20:39:26 +0800
From: Cao Kai <ck@hitmux.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	Hui Zhu <zhuhui@kylinos.cn>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Cao Kai <ck@hitmux.com>
Subject: [PATCH 1/2] mm/compaction: skip no-op move_freelist_head() in fast_isolate_freepages()
Date: Wed, 30 Dec 2026 20:38:24 +0800
Message-ID: <20261230123826.288731-2-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230123826.288731-1-ck@hitmux.com>
References: <20261230123826.288731-1-ck@hitmux.com>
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

In fast_isolate_freepages(), when the reverse scan over the
MIGRATE_MOVABLE freelist exhausts the list without breaking and no
fallback high_pfn candidate was found, freepage points to the list head
sentinel. Passing that sentinel to move_freelist_head() on a non-empty
freelist fails the list_is_first() check, so list_cut_before() cuts the
entire freelist into a local sublist (transiently leaving
freelist->next == freelist) and list_splice_tail() immediately restores
the exact same order.

Guard move_freelist_head() with !list_entry_is_head(freepage, freelist,
buddy_list) to avoid these redundant pointer writes under zone->lock
and to prevent the transient false-empty window on the freelist head
visible to lockless free_area_empty() readers such as
__compact_finished() and __zone_watermark_ok_mt().

Under fragmented order-9 THP direct compaction in a 1 GB 4-vCPU KVM VM
on linux-next (next-20261221), instrumentation confirmed this non-empty
head-sentinel path triggers across all tested workloads (hits / locked
order scans, with total fast_isolate_freepages() calls):

  Deterministic direct compaction (720 MB frag, 5x 1T + 5x 4T):
    176 /  9,993 locked scans (1.8%, across  9,778 calls)
  Deterministic direct compaction (760 MB frag, 5x 1T + 5x 4T):
    1,883 / 45,347 locked scans (4.2%, across 43,199 calls)
  Concurrent THP + slab churn (5 runs):
    614 /  8,084 locked scans (7.6%, across  7,408 calls)

Signed-off-by: Cao Kai <ck@hitmux.com>
---
 mm/compaction.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index b4031348a..42e490d36 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1651,7 +1651,8 @@ static void fast_isolate_freepages(struct compact_control *cc)
 		}
 
 		/* Reorder to so a future search skips recent pages */
-		move_freelist_head(freelist, freepage);
+		if (!list_entry_is_head(freepage, freelist, buddy_list))
+			move_freelist_head(freelist, freepage);
 
 		/* Isolate the page if available */
 		if (page) {
-- 
2.47.3

