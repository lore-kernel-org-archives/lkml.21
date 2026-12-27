Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374088;
	b=QBbvaVFxuan0dZkmQ8vI23HSj4OIVXe2fFzeOMwhnaw8pNpCT/qFpXDMCUQtdAkA6tGf
	 zEfgUaQooTI0PUSOX805clEp7C+SOXpZimzIMjqR7ZJKaHjFC0LIVYsW50igHYKjDoPpt
	 dUuDWeh9mtNFa2EI6m5/D61EQm78aL+8FoMryq2Js67ncSvZQtlUNsUH3pG3mEyDr4lZC
	 kLb/vH4pniXSI6B/0npHGBwt8Vq8cmPWeAd6JaFjWML1TVW7Qo8t8Zh+S5PUM91kDcA0J
	 PlYI0qqL4cvn8HfOPfq8CHlXuhpghF4lOp+Xm7l9JZjX0u93dIpQzs3t3HfuQrmO/aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Sayshn0avQDWnwUylXhMjEa1EcKEvfnmkO4lHzo0bds=;
	b=MnYVuSGqcZmhnh5MsZGv6yvhAr/3avdAW8CitWxxKtxPiPD5pBFt6S5ZrhaURU9DK8/6
	 DeH4aPUObvGAJWUleFhh/qJ9ZX6oGTXJ/2gfQKD5PBEZn1aCGY6XZcvJNSHpZ8I6OIMcu
	 DYXhuTFze1rQDFtLp8hzzE8gRYdhqs01/7ixS8ucXnm/iPf+duN6g3q8wiSjqS3GFYchV
	 xhLoCD4ounH3Rd3BjBTTDEff8X8oatypMIgcvtrP18JqdW+rU2lMX20ZDWzX4K0ERJtm9
	 0mJhHjyUzwHjdKHEoKDcJPuaMDRp17YsrTSQdY8248sebgfaDiWH1+DsclWCIn8Uazg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFUsU9cj;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E1B606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E1B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFUsU9cj
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa42d64daso7571668eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374087; x=1798978887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sayshn0avQDWnwUylXhMjEa1EcKEvfnmkO4lHzo0bds=;
        b=KFUsU9cjvuZip85vw8JhRUR3wZ+ZyxqYAf8h5yDbC9CMqkI6nbJp04g9EVK7tAp5Rx
         jw+bVlplC7ql8puuf4g1zXvtCYHArdfKlJZonpjOHU4zdxVLYML5QFOLhs5l+bsYVgyf
         CKeow9c4vku0az4z5DTx7baGW7KKqO7TKKj1B51BQaUNPVglcj/nzoaDaVthOfi/KNG4
         zs5oik/yAxdLRu4amR3A1cqOqSdkzq35HPBcnw43dBxAVVyz0xNX6CL2QYEAj+ONwdlY
         UIlklwpOgOcXhMB06zwPBsmwLLZPexUyUJGOnidNcvw7ceYFXQZz+8p5awuBPhSKCnn6
         oaPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374087; x=1798978887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sayshn0avQDWnwUylXhMjEa1EcKEvfnmkO4lHzo0bds=;
        b=hWm1eKYPAjK6Py4NUooKgYhHSIEoFAgaFRZa8bV/rxqgX3WN5Ehb27KaqTua4dy0iz
         BRwU461ZtRdOzqN3FsllAXA6/yuPNz6zaTCJzgI9iS0B/HgyRLi/GBdy3piQkCyaxh8b
         RSdwYpEIb5wg8NBTgBNz93Dsn6IsuCzN8nDp5dWebVgOvOHLImtKBisOHk0X2/Ca2ojG
         AoCASe+6LE1JU/yjLhVUy2u69vnZxv95ZMhEw8M02Hc/f57pH3F2YIVGBBDlGeHzZBgp
         3yBQn6Dy/1bkVEYNqJ4w6xNtwI3DMtVYei+2pMphX/rCJ0M5T2KJPq/qdoZ2mmWW8fa7
         h8GQ==
X-Gm-Message-State: AB4q+uEcL9gt6afAaPmo9OTMs0OOMeKpWmluB4iwIbw+A9vVUg4kM368
	pv45wfLfxAJXMehqgIfPJ+dOgz6u475UPVlWW8BVycSaiHLX2Jo14sED
X-Gm-Gg: AZFdTZeeIq8FQTLPyPiY0l0YNXGiNoXlRuQxf30Kg+8vZI0Y4HF0afbsPBVWZFphDkO
	WHYgLHq0HbxGdRNeNguzz2dRqv69ySwuP27/m1hkcf4V4t7pJPVU9FikN3v2jcUmv+XBV79IZQr
	FnU1h11gztIcZkEY5GjAUYscc4ffXngwjIF/W7YAZZ8y9C74A5LGWP+zaUoAHqME2QRXEaxjN1l
	6Q8cpFyj59gIZpIeGV751oHYcOSqgKAJBhaLMipglPOYbySKB0K0tDV8VUpyLJRALX3MJFLPYbW
	KPEnr/5eKVokh0tKNsO/FWzmEUnBVX6Q4vaWd86Mua3gALIvJ5FZrF+kPTDEOEtPn2yDmG3HvHP
	tODxnPDHTxMV29XYrQtZO7+DcZiJ8x7n8ij9nVcezD1DodiLQEhSxlUSgNaySm6irNH8p4lBqZl
	XoOT4/tpye6vJJvWW3YR5qYA+E9h9aEMzjxJ1pq+kyal/ffQpy1kLc3OwqbNFkIsx2pDjfK9eNy
	oPd8AHrUxeQx2fkycjVRH8BopkdGc0K3dpbaunbQbuMGsZAMXfIxcZElqDFMmHj6bKVN2aX302i
	MrxyNZcSewMXeMvtOfTDO5C/0cL8YdXoRd5po2oJxN6bORFpyRU1xFUyagBdroO+FsKi3IyUpHC
	wOwGbz8HMxVcUezaZFVyyTG0L3rSg+n6Ko8+l40fr2NM6qVlsczVOTrNWWkLmaSizUCFCjmK1hq
	ow6VA3yr8uw9hQOwwAULsb39lrXFvVsALzgvI=
X-Received: by 2002:a05:7300:6da2:b0:38d:d75:c300 with SMTP id 5a478bee46e88-38d0d75ce71mr19524399eec.32.1798374087318;
        Sun, 27 Dec 2026 04:21:27 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm13367224eec.17.2026.12.27.04.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:21:26 -0800 (PST)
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
Subject: [PATCH 2/3] mm/mglru: don't let a page held by another CPU pin its generation
Date: Sun, 27 Dec 2026 20:21:06 +0800
Message-ID: <20261227122107.169580-3-matthias.goergens@gmail.com>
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

scan_folios() evicts from the oldest generation that has folios on its
lists. If isolate_folio() fails because another CPU has cleared PG_lru or
dropped the last reference, the folio goes back on the same list. If it's
the only one left there, every further scan picks the same generation,
finds the same folio and isolates nothing, no matter how many folios the
younger generations hold.

This normally lasts only until the other CPU gets the lru_lock. But if that
CPU is a vCPU that got preempted by the host, it can take long enough to
OOM with most swap free.

The other CPU is typically in folio_end_writeback() ->
folio_rotate_reclaimable() -> folio_batch_move_lru(), which clears PG_lru
and then waits for the lru_lock.

On v6.18.71, KVM guests with 768 MB of RAM and a 2.5 GB swap file on ext4
hit this in 14 of 15 runs. With the same change none of 15 panicked, but
one was very slow and hadn't finished after 420 s. Mainline scans for
longer before giving up, so it's rare there, but the futile scans remain:
with a 200 ms delay between the two steps in every 20th batch, an emulated
guest made 2,027,216 of them in 253 delays, up to 101,745 in one. With this
change it made 17 in 262 delays.

Move such a folio to the next generation, like sort_folio() does with
folios that must not be evicted now. The other CPU still finds it, because
it looks up the generation under the lru_lock when it takes the folio off
the list.

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
---
 mm/vmscan.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index d5f9732af11e..d1b1e71dee48 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5252,6 +5252,18 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 			else if (isolate_folio(lruvec, folio)) {
 				list_add(&folio->lru, list);
 				isolated += delta;
+			} else if (gen != max_gen) {
+				/*
+				 * Raced with another CPU, which needs the
+				 * lru_lock to take this folio off the list.
+				 * Until it gets the lock, don't let the folio
+				 * pin this generation and hide all the younger
+				 * ones from reclaim.
+				 */
+				int new_gen = folio_inc_gen(lruvec, folio, gen);
+
+				list_move(&folio->lru, &lrugen->folios[new_gen][type][zone_idx]);
+				skipped += delta;
 			} else {
 				list_move(&folio->lru, &moved);
 				skipped_zone += delta;
-- 
2.98.0

