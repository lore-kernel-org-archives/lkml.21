Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181706;
	b=Sy8UcK+2UcS1n9/oCUpRyQNQ7cBlRPbomLkDdlN91k8vXubrTUSGbhUspupRQTgAQpx4
	 LYv9+WxHPC240uG5b8H3zhCnhGlk8TpfJji6wAxwGx7IykPOj4RbaB8VfZztZFPvoKCx9
	 XTfFStd2we48g804kPu9ViR+yCuno/jB93miz8+ghuvnXWRiXAT8ocwuNySd88Rj08mxI
	 vz8z7Xqum3MuIAXay5zt0c0MZfnUBXPEGyZ4GL6QCz1sLYTHouGtXOS3cMcX8A6QILjUH
	 umw/w3ppb1WSxqMGlvNGsXZRW9VbHb2YhJ0NVqQHmns8HOUC1f7vLn6DgxoyS0oBfoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+rpcXSQ+oXNp+22cpvD2yOzNg2xx7Q16Jd9OChgNl6o=;
	b=s7ODHRMxIPcXjjiOd9RjvV+XO2l72GYRF/ZFEKTUM4Eoq7nJFhob0bgMgTh51in8IPig
	 FOLDlLAbN0SIT47QIZHzUGjwOoLPHVITXdDBOx5+BgxVenOSh8/jnNIGLGUrg28XNkUa+
	 gkCxHQ+t8GVHT994DB0FRxDxjc8IOkZFGBQNQi1Ob8iBlyVUjLm+BrWB3j2XMaDVPdpvh
	 eN7X6YOzfwmXnmyYsmyed3+sftSTu23Ek5SnzYZhAKhwH8MELQUgQB54hpE2xmASjRcK7
	 fRdSIJU4s/eW/0Y2V+HJGFs5cz31XxAEGmUCQYnPsPqy73xqsM+JU/Kr4GNttD9ro2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rxzLph3/";
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75380606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75380606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rxzLph3/
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f03335ec43so12453335ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181706; x=1797786506; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rpcXSQ+oXNp+22cpvD2yOzNg2xx7Q16Jd9OChgNl6o=;
        b=rxzLph3/XU5tbbRT05476VPNfRfCQ0+LE+dx2nsXp9ZkWcCPWwGEM77k3cAG2tCElJ
         mL+ehPLCzhzJDbW5mCe7RQwlAie/30jBwXkK3OGg7xUVTuKfKaJfMl4KrN4Lu7zijGrB
         XNgiZC2WwEYaduDlMVti8VJuGVDS/3ZspXndt4a1zTjvSCewoXu/zr97ZZCBs6NwYjwF
         ALnfKrV7zG3c4sE2ZQhAtm2qj806iKLWeGvyaZxXe0k3LBhGaWs+PY3bxgNCtfANpWVk
         /v0iBFiQvopial5odAOHEwQY4PQhkYT+f6xntFm535ft25h25QYObQWkYwnFd9UGTrNX
         Nv2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181706; x=1797786506;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+rpcXSQ+oXNp+22cpvD2yOzNg2xx7Q16Jd9OChgNl6o=;
        b=yvloPb1KkZ6722IL+t/mv1SiaONh6rcUFjFZc0DdZoH4PhmokhHT30DlRHmT3c1J1a
         puop63zFSfyZOuZ/+9e1q5dldbwS8+PZ1aQEMMLVnnHPtEvo48sab81tCe6JQW7PuiVj
         8fGQ62zUn35x3GAx+BELbl80+seC+uuHOV8wuj3Xudn/5JeClHA98Yaer51qVlGiKWfW
         DR6kRiemLvOBpVSEHzIQEJApzVp/bIuoVPQdQzmY+BYSEN9EqFnwI/09qZCKsA524p92
         MtWOA9xCdAGkR7iD9FaBeAF2Fs8zt9/TgFEWXPBWqk2NJG3rPPfSHPOHd0ucA4VKoRiX
         X3pA==
X-Forwarded-Encrypted: i=1; AL+hErGAwIxzJXf8BuAAwJ55uqQyz1YgKATn84lwJwUWMys883rard4aCWC3NvZi8FjaNvTHzODiIJmMaHQQn7E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HRVWPhwFyxUjb33mogaVeJD8KPzc+WRywXnthJAjOLCasrq9w
	/l0tvrTtBC2V4PHExfI5yRMxA+UsKBa8EJmIvudNgQbdpn9OQgYxKuo564fvQ82CiX7sBghr
X-Gm-Gg: AZFdTZfcouAX8rBn4VYwRHxRY++ObEBN2Bn1GQYUQdhB56b5dUQaid+5c/7/V9VS1mk
	+xWZ7LDYbsxcoYfZETOeiCmxZBkwtHOFm++/UEAD503VZJhyrxiU1i4ICks4HHqNJfW3rbDhUUT
	tj9uMdVsm34aWMQtMAgZhrW8VQdiG1yobGlvWikjzRu/hSQnc8eFr+JWhn3sxS9nYmHJtCz5kHr
	z89saNwWy/qAyYJ6EwS+JGB6s9reXsgoGyzdzHUpiu3Mi1eeMTwvIv4gFTbR85Z2sbnhbnT7S7Z
	eCYt3gad64SvaucTNiLVi3Foxsc9ZusstAF5xiunr+A99L3YaVW3GqdwnIrhJ8UXMM0QUL6sdz7
	sApNzGHK6OVl9Apwr/KWAxwh/0v0Ly9oBtQgeTbkpu8QI56Z8fz0QkpuVCFSc6fmtmDjQF5IE6d
	tdDEfFlbPBCtsyw+r94hCchruZCHGk6RWZWAchYX3oWGOYUL5wdKfTkDmcUUTXg5jeOO1NzmsiW
	vzmKi7wgy7WYWqthRzmXmu6Lc0pZgkOUtqPSJ7O14Kbv8/V+9hsjVk1YAwOJasH3fALzJ8nYZSl
	7BUG8nG3COGhZ3v09CBU9dbJFQINTgvJB5ZPXmB2b92l3GWKLMjrx79mDZD0LWOz9rmx4/GSJa9
	rCZ5/MYQf4iEhO6dbZmpVfb6MEqq2GNBL17Ph7ymt216HAfWOips7/861G5oLoA==
X-Received: by 2002:a05:6a20:a122:b0:3e2:2234:62a with SMTP id adf61e73a8af0-42341f1c7c5mr3392144637.55.1797181705677;
        Sun, 13 Dec 2026 09:08:25 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm1166104a12.16.2026.12.13.09.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:08:25 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 14 Dec 2026 04:05:20 +1100
Subject: [PATCH v3 2/2] mm/hugetlb: fix subpool usage leak on
 alloc_hugetlb_folio() failure
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-mm-hugetlb-subpool-pending-v3-2-a44500af0852@gmail.com>
References: <20261214-mm-hugetlb-subpool-pending-v3-0-a44500af0852@gmail.com>
In-Reply-To: <20261214-mm-hugetlb-subpool-pending-v3-0-a44500af0852@gmail.com>
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Wupeng Ma <mawupeng1@huawei.com>, Lance Yang <lance.yang@linux.dev>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, sashiko-reviews@lists.linux.dev
X-Mailer: b4 0.16.0

A failed hugetlb fault without a reservation permanently consumes part
of the mount's size= limit. Repeated failures make the filesystem look
full: statfs() reports fewer free blocks and later faults get SIGBUS
even though no huge pages are in use. The subpool is never freed on
unmount, so with min_size= its minimum reservations also stay in
HugePages_Rsvd.

When the VMA has no reservation for the page, __alloc_hugetlb_folio()
charges the subpool with hugepage_subpool_get_pages(spool, 1). If no
subpool reservation was available (gbl_chg > 0) and the allocation
fails, out_subpool_put leaves the charge in place, because it only
handles gbl_chg == 0. The charge sits in pending_hpages on mounts with
both size= and min_size=, and in used_hpages on size=-only mounts.

Move the rollback of failed global reservations in
hugetlb_reserve_pages() into hugepage_subpool_unuse_pages() and use it
for this case too. The charge did not consume rsv_hpages, so no global
reservation has to be returned. Zhao Li posted a fix for size=-only
mounts [1]. The min_size= case, which Karl reported [2], is fixed here
as well.

Fixes: a833a693a490 ("mm: hugetlb: fix incorrect fallback for subpool")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-mm/sashiko-outbox-266563@kernel.org/
Link: https://lore.kernel.org/20260428113037.88766-2-enderaoelyther@gmail.com [1]
Link: https://lore.kernel.org/20260923065714.20781-1-kmehltretter@gmail.com [2]
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
 mm/hugetlb.c | 36 +++++++++++++++++++++++++-----------
 1 file changed, 25 insertions(+), 11 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 2e43cd09be2c..615640c2b7d0 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -296,6 +296,26 @@ static long hugepage_subpool_commit_pages(struct hugepage_subpool *spool,
 	return excess;
 }
 
+/*
+ * Drop a charge that never obtained global backing. It did not consume
+ * rsv_hpages, so there is no global reservation to return.
+ */
+static void hugepage_subpool_unuse_pages(struct hugepage_subpool *spool,
+					 long delta)
+{
+	unsigned long flags;
+
+	if (!spool || !delta)
+		return;
+
+	spin_lock_irqsave(&spool->lock, flags);
+	if (subpool_tracks_pending(spool))
+		spool->pending_hpages -= delta;
+	else if (spool->max_hpages != -1)
+		spool->used_hpages -= delta;
+	unlock_or_release_subpool(spool, flags);
+}
+
 /*
  * Subpool accounting for freeing and unreserving pages.
  * Return the number of global page reservations that must be dropped.
@@ -3384,6 +3404,9 @@ static struct folio *__alloc_hugetlb_folio(struct vm_area_struct *vma,
 	if (map_chg && !gbl_chg) {
 		gbl_reserve = hugepage_subpool_put_pages(spool, 1);
 		hugetlb_acct_memory(h, -gbl_reserve);
+	} else if (map_chg) {
+		/* No subpool reservation was used, drop the charge. */
+		hugepage_subpool_unuse_pages(spool, gbl_chg);
 	}
 
 out_end_reservation:
@@ -7210,17 +7233,8 @@ long hugetlb_reserve_pages(struct inode *inode,
 
 out_put_pages:
 	spool_resv = chg - gbl_reserve;
-	/* Restore used_hpages for pages that failed global reservation */
-	if (gbl_reserve && spool) {
-		unsigned long flags;
-
-		spin_lock_irqsave(&spool->lock, flags);
-		if (subpool_tracks_pending(spool))
-			spool->pending_hpages -= gbl_reserve;
-		else if (spool->max_hpages != -1)
-			spool->used_hpages -= gbl_reserve;
-		unlock_or_release_subpool(spool, flags);
-	}
+	/* Drop the subpool charge for pages that failed global reservation */
+	hugepage_subpool_unuse_pages(spool, gbl_reserve);
 	if (spool_resv) {
 		/* put sub pool's reservation back, chg - gbl_reserve */
 		gbl_resv = hugepage_subpool_put_pages(spool, spool_resv);

-- 
2.56.1

