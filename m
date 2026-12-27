Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374082;
	b=L+xgPFfN7lESuo3rsvV8mfE3ZMQkKg1o+hi5QjK2dvhmQs+FfkSWYF0gAWffuia3E8NK
	 zIj6l7ewPcKJCuNJl/FjDKsEaXD6VMLq4zKG6nizx3J+TOyd1KSF/ikfAYTtgOkSvBHyW
	 wviCK9pcpVnOGVt9o1pUA4RCZZzddCuKvMwOZ+VdCd6QEK9804oUejbZW8JfXJCIZ32cA
	 bCDUrSUkrJro/uhT+UK+FFAqyXIWf0p0zfGJua4Yvb1MeJzgJGrst5xdNOGmDDTdZmyge
	 qltCvwqwzpTLZPlMeQvA/brNFCBkBU5fqz3Zj2Z6kAeRRv2vhb6WHZ/J8u5yNZCAZpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CTL2mMMEykVb9jSYOIfE6HPrxBRNOCf1GdL3UWiBVuo=;
	b=uPwS/yejKmhuFDAlKX3Hy571/yvPnHcE7PVsWrB8EF5XWKQF6VGVaw4dlpssj0wNR1UX
	 1WZXOCk05m9HVxI6YOf9Cf9NA6b8LyxGJPYHGTz9PnMmcS4bUOd231OGOLadr/czyKata
	 5iiAbvVKDN4/u8pRhINdTAjUtgRZxfS5Y3UKQP5MbrBcthEOIf0cmUIai6hZqtbHbw3Ut
	 lz2vOenWEqMPw8nXiXE4/pfsU6X6wLFHb6x1zUxa69P3xKEbtS0pU8qRQ2Na42bbc+pYq
	 Y3nfTtOH9BVAyuDfoVhdBsYcLfUiel4dSKXRg77Mdw3c8WTkwFUQ9oy+PACCKR34npw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/CiZb+q";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694DA606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 694DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/CiZb+q
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386bd881d39so6965325eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374081; x=1798978881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CTL2mMMEykVb9jSYOIfE6HPrxBRNOCf1GdL3UWiBVuo=;
        b=N/CiZb+qqFlU2b/SOnqObs3eZiHO8jD8CDdjG5/vGmNRM2Fu5XWNPsS84cmUVHFJWR
         mK7dOSbtEcY5K9Lq3F4WLrSk7bl7W4wxwrZ2u8ze48qfoyKZC/89oVBKD1tO3Cq22VKD
         1z3hSwGtVXR7PGxJaj8+xSuYnCwtn05CnlC4suFWf7nE3nWxhXCH2JxJpoZr4sHzZaXa
         +6bCVhm+cdBIPIALWVVEIazUMHtK+lp1ZOEZUwwWSszw0AzUMBp8ZFst1tQeh86CuW8I
         dQ2nmltlwrj/cyNK8/93IEtgsshkAVdmh2W//1IVBINyDyPpleSXvrvFia52EyZe2Gq4
         rbew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374081; x=1798978881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CTL2mMMEykVb9jSYOIfE6HPrxBRNOCf1GdL3UWiBVuo=;
        b=Ell33gvj9LuxQxmOkTIhMgVzNHIXaa+No8hY6fpJ47AOnQwC9mWdOGOpoK9PuQ6P+K
         iQgJs81xM6YeevH/FqQDa64YPrRdZOHtKYlIZkVywSGUahpIuEdSxhrIio8QOyGS80mX
         5CEsOH92DFUP4zvUwX3Jw7+ORA+hUpcLb6lHY1XzDekYnDJP67iRvRv0jthDTV9oXVvd
         dntroVy4yiro2/WgipKXx4pHBZkaYFl9aacmIne8AzoJ6TeKWCxNbKs82SVExkMVC/g0
         5+k0vjB+hKSrpAvhoq9lMjrwDJYD+2lDcuHqc9zYC6Bh2R4uNUjHuFFXHKOTZdvBOhlK
         rDqw==
X-Gm-Message-State: AB4q+uGjqw8UnF9k4xyJca+BHcP+s11e4EdxOmIQF/2ESUknKMduLk/Z
	TdnW446DWCtycB4vu19bLQMqe9Z5WCISk72tNSopZ2W2epJvddmMhnkd
X-Gm-Gg: AZFdTZfxKJSkHxuNQ5NXiyDmY32ECP/h51QE5oPp/JpE2cOquLGNRHt1F+aMz8MmmOX
	zOYMX6oVbWOZBYEBpqtMKEPe6mCfQcLiJ+FSKN8yA+nlVsZfi80fL7PFHN4Kn5A+TFz0SQ0e59A
	ysI5n9yA+jLAyMuiUV9lXev3oe/PNj+OWh1wJIY23lryOBkkpeR+wHRTh6Fg8nsms3D9rC6tHYo
	DyyPZ3dWfx6yrF7K5A4OxU5zHZNICGqGbbvw/u8pGYoAeA+SmGbbGe1B6mIpibN4VuQmjC1RQrS
	S9CxB/DSuMT5/RX9Kx3NUJtSmu/4aL9V0Y4Mta9PH7A3p3x/Uw2P1yog1fkDb99xLsIOemESr1H
	NEfvx5EyUJLuqbJP6AxReagchi+oSnuV2unAQcMeqt9RCfyVzXSIX2OhFNBx67zoc4H/9BuPlIQ
	SwlmT8VhlGQekOu6bFxZkd+JIAebfDoKbTN6YLnPUahbhiPsW3er3cLvD1X4VLKr+MXvCSdTTqf
	Pp4S0uyC8Tm7MT3jbgG6EC3ousrh1RU1ZRGsbQVA+JsMqADcuJ3yypLwLnC+rANbVjYhlJhMuzU
	KWESigA+tSCbxjVSv++91DfhYkf6nCv2D6S1hgjMtEMSnZ1mC5AgsVLSf4CHXgBTgWhM5GpJEr8
	peXLd5xM5mdHNZyCn3f0jTo2J+Od5LIGkLl7TLUIuMYpgUpkIcPVGXQMYFj0TC9pZPDy0VwZHO9
	SYQKh5oppyLqEJI7hDntmqcdysEPuAuwkE990=
X-Received: by 2002:a05:7300:d709:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-38b2785a2f5mr25512929eec.8.1798374081255;
        Sun, 27 Dec 2026 04:21:21 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm13367224eec.17.2026.12.27.04.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:21:20 -0800 (PST)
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
Subject: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before giving up on reclaim
Date: Sun, 27 Dec 2026 20:21:05 +0800
Message-ID: <20261227122107.169580-2-matthias.goergens@gmail.com>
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

folio_check_references() keeps a folio if its rmap lock is contended. All
anonymous memory of a process can share one anon_vma, and split_folio()
holds its lock for writing. So while one CPU splits a huge page, the other
CPUs in reclaim may find the lock contended for every folio they look at.
They put them all back and declare OOM after 16 rounds without progress.

This happens with a swap file, which can't take a huge page in one piece
like a swap partition can. It also needs the splitting CPU to be delayed,
for example because it's a vCPU that got preempted by the host, or because
it's waiting for such a vCPU to flush its TLB.

KVM guests with 4 vCPUs on one host CPU, 768 MB of RAM and a 2.5 GB swap
file on ext4 panicked with "System is deadlocked on memory" and most swap
free in 42 of 60 runs with host time slices of 20 or 100 ms, and in 3 of
45 with the default of about 3 ms. In most of these panics, the lock was
contended for the folios that the failing task had put back. With 100 ms
slices, 28 of 30 runs still panicked with only the next patch, which fixes
another cause, and 0 of 30 with this one as well.

Keep using trylock at first, to keep latency down, but wait for the lock at
the last three priorities, where the alternative is to give up. This
doesn't add a new deadlock: try_to_unmap() already waits for the same lock
later in shrink_folio_list(), with the same folios locked.

In the test above, this also cuts CPU time by about a third (0.67 of the
unpatched kernel, 95% confidence interval 0.57-0.79), because reclaim no
longer keeps rescanning folios whose rmap lock is held by a huge page
split. With the 4 vCPUs on 4 host CPUs, there was no measurable difference
(1.01, 0.97-1.10).

Fixes: 6d4675e60135 ("mm: don't be stuck to rmap lock on reclaim path")
Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
---
 include/linux/rmap.h |  4 ++--
 mm/rmap.c            |  5 +++--
 mm/vmscan.c          | 11 ++++++++---
 3 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/include/linux/rmap.h b/include/linux/rmap.h
index 9f5bfa317a5c..1cf19e015fea 100644
--- a/include/linux/rmap.h
+++ b/include/linux/rmap.h
@@ -864,7 +864,7 @@ static inline int folio_try_share_anon_rmap_pmd(struct folio *folio,
 /*
  * Called from mm/vmscan.c to handle paging out
  */
-int folio_referenced(struct folio *, int is_locked,
+int folio_referenced(struct folio *folio, int is_locked, bool try_lock,
 		struct mem_cgroup *memcg, vma_flags_t *vma_flags);
 
 void try_to_migrate(struct folio *folio, enum ttu_flags flags);
@@ -998,7 +998,7 @@ struct anon_vma *folio_lock_anon_vma_read(const struct folio *folio,
 #define anon_vma_init()		do {} while (0)
 #define anon_vma_prepare(vma)	(0)
 
-static inline int folio_referenced(struct folio *folio, int is_locked,
+static inline int folio_referenced(struct folio *folio, int is_locked, bool try_lock,
 		struct mem_cgroup *memcg, vma_flags_t *vma_flags)
 {
 	vma_flags_clear_all(vma_flags);
diff --git a/mm/rmap.c b/mm/rmap.c
index 93355f076854..8c84d8749543 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -1072,6 +1072,7 @@ static bool invalid_folio_referenced_vma(struct vm_area_struct *vma, void *arg)
  * folio_referenced() - Test if the folio was referenced.
  * @folio: The folio to test.
  * @is_locked: Caller holds lock on the folio.
+ * @try_lock: Give up if the rmap lock is contended
  * @memcg: target memory cgroup
  * @vma_flags: A combination of all the vma->flags which referenced the folio.
  *
@@ -1080,7 +1081,7 @@ static bool invalid_folio_referenced_vma(struct vm_area_struct *vma, void *arg)
  * Return: The number of mappings which referenced the folio. Return -1 if
  * the function bailed out due to rmap lock contention.
  */
-int folio_referenced(struct folio *folio, int is_locked,
+int folio_referenced(struct folio *folio, int is_locked, bool try_lock,
 		struct mem_cgroup *memcg, vma_flags_t *vma_flags)
 {
 	bool we_locked = false;
@@ -1092,7 +1093,7 @@ int folio_referenced(struct folio *folio, int is_locked,
 		.rmap_one = folio_referenced_one,
 		.arg = (void *)&pra,
 		.anon_lock = folio_lock_anon_vma_read,
-		.try_lock = true,
+		.try_lock = try_lock,
 		.invalid_vma = invalid_folio_referenced_vma,
 	};
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index bd966d911f04..d5f9732af11e 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1118,8 +1118,13 @@ static enum folio_references folio_check_references(struct folio *folio,
 	int referenced_ptes, referenced_folio;
 	vma_flags_t vma_flags;
 
-	referenced_ptes = folio_referenced(folio, 1, sc->target_mem_cgroup,
-					   &vma_flags);
+	/*
+	 * Don't wait for a contended rmap lock, to keep the latency down. But
+	 * a CPU that splits a huge page may hold the lock of most of the memory
+	 * there is to reclaim. When about to give up, wait for it.
+	 */
+	referenced_ptes = folio_referenced(folio, 1, sc->priority > 2,
+					   sc->target_mem_cgroup, &vma_flags);
 
 	/*
 	 * The supposedly reclaimable folio was found to be in a VM_LOCKED vma.
@@ -2587,7 +2592,7 @@ static void shrink_active_list(unsigned long nr_to_scan,
 		}
 
 		/* Referenced or rmap lock contention: rotate */
-		if (folio_referenced(folio, 0, sc->target_mem_cgroup,
+		if (folio_referenced(folio, 0, true, sc->target_mem_cgroup,
 				     &vma_flags) != 0) {
 			/*
 			 * Identify referenced, file-backed active folios and

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0

