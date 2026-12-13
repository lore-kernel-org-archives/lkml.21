Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181680;
	b=HuzUlkuDvzMM/qwU4LxpvJ74RsyzZdIneSjsDgW3eCakj2wyR98m6bSDXoqEapeIn3Uh
	 7uAPWcbHpnHWUO3BwROJzDXp8R/hBjxtZuiD4WVf8c2+TjiWdiGDu8YYuby/A7PxVHret
	 wBbOpT92IXjisykHMKcp88ATEbpUJl3J+Uqv81x22WjEJMjbgkJsfQ8hgmpb1Q2HmT97R
	 USxCkXeLQ/nVX+WHmSr0I2jEO67VG11Jh3Eup3y0Ctv+xqGWDZwhw9vNe9gGiOrB+BoOJ
	 +ZcoL8ZMDujRcFc6y7SWnYXeqpVhTOJ5yXH63I6TncsxB04gPKAm3OzKoBOBOCQ+Jag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zXlphSeiqS7xLeDu04nl4nAq+ghpQa8hd09rSROrg90=;
	b=VEw8Hmvv2BlS4gLap2Dj+prT6figabARPJZlMpHUSkbyA2m1EBui4HIhG5M4yMIlN86m
	 GQ7ByFYb8orGPnXmCAiOzVGQnEBw4qjRkEdhuw0Ip3ESOaWE8F/gwMsSdJw/EY+2LDYdQ
	 CSf7Xcv89K1grLt30HPJ+zDim6avwQSerWHx5wYA5e83tE6qkWJiwxsrfV/8TYsyogh7+
	 kGo9EyZJTCXcVbUzFueoi4IMIJBGl1gOpVB7pnE7Brf0KLS92eAx0K7TQocQ3OwPcN5mt
	 WmyTj3kOYd8vbwJGBp9FCaGqkFuwWEzpk9lgxq+LA1PcB722IIlhW+04/JfWe+jfNTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=auy+4yPT;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C36606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=auy+4yPT
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b497279c25so1101275a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181680; x=1797786480; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zXlphSeiqS7xLeDu04nl4nAq+ghpQa8hd09rSROrg90=;
        b=auy+4yPTGT9tu/WtRRH9fvU8RBmZ6Cgdgf2k2CdmWbCdbm/VqAFpj8FgBi+9LZD67w
         ek1mOxqROhRQVTfPQ2gSUAzSI/R0XydXIWOw2ZFqbnlPOuxKTnOiOdNzEy8aCxreeK1A
         eTjEC1adKki3W2Wja2U49SBVFkOwq1H2VCew/H/kWrUhx79owbhJGAtorCEjIKRitxqD
         Id7QV1xMYUrWx9dxgwpR5aGPElg6Gh/xgUmGU8z7Wzlgdfbcp42+ppie+N/k+JBVe8MB
         /F/6BpYNNMdRVVxqWMAHh35o7u06P76O2+13c40Cd9Hq44CrajNuQTT7eA8eLUZSx2vU
         0Wbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181680; x=1797786480;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zXlphSeiqS7xLeDu04nl4nAq+ghpQa8hd09rSROrg90=;
        b=VN9C38WsVgZLWFE2qgOvoPET9HeEfuDbKDTSV5VxdrWaTLSKuAIRTt0BZgI3OHHoNz
         aftR/fWoPe6Vmv6ivdohsxZe5Uibm50KByarAPLXlnC+YFohVohYXcWe11WsCgGR1QoH
         wBK7+4vfHJfksM60ZS9tGztQl8MBHghIuhFn6E2tRzDjVls6+ldUGZ/XwlppCq7en8IK
         MTl8ghlse963/Y0iMmqh1M9GRBG/U8vdofFqPkmScCnbaM/pX6cDRxtJGIJKY2PmR/i8
         Lzv9cAHiqfWZFPT5KskvShREyl7w/F52zU3MPeM/A+cufX+jpnu8Ti3POAcHxk8wqHD7
         CGEg==
X-Forwarded-Encrypted: i=1; AL+hErFpX6ZAA26gLRNAzOEHBJcLqHpeTpocNcZZfYHTTk9D7A0rAU1dZCuVFarBCJqpj6ojqEw18HZINq4Bp4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFGBdPvdnGBN3PG+mLSTjkKdKPvXIZJ1FODWWMz+pKVF9maM/Z
	aLzpTvFqDRD1pPt06wYcj9KDDXat/RjcHCBiEo5eBOVMI3qXGIMiMGzC
X-Gm-Gg: AZFdTZdThJ8UQNWpm/205YUftjSDcuDqk7eylKQb8uqhnuTO146MtZhonc22kJ+9Yib
	fHHxhIIYuc9jbswyo2O78WeJAbWWwLGbWCYED1pgtIAVSEwZVRLTNNl+gMK61Sp3LQq6qQvTg+S
	RwlJITONFZ2KZOSy5KWNGQhHaTAvhak+VHd0Ujx+fWsacV8LPtcUMijAk12KdBmv9gag2mJ0OhE
	2fWINN1RRkwjnyP31yjTEabl9rz0/EwwLBtso8l3hCCnpPlWEBEwJ45eCZKuMqesM3OmVmjSvEV
	YeQ8RnSUcYh5C5fZ/9S+Fox7bO6902EQAB4RKCiprk5DTf5YwXm2vzrPDNccliKtXUl68NUTu1b
	C+TOscee4ARnF5z2v4D1RC+go47V1yN0iy9cUXA/dJMG23SHUpyeK84j7YF3QL/vi20bDvc4ubG
	kimezzPEx4vSUjr5EZRALAGOs/8tkYUwIjiuTSFtRtFNXrp40JFYE2QZefBqx5SFAnlO6awuRTB
	uwvDtgCDEkmJziM5vXb2EeTen3Gg8hCjX3bIehAusrKjDOwgQWoX7FgTv0TA52t8HcXNERValNn
	Pr/+77VvSO0Jr+n7bGbhXT+NxPGl0EAe4hEQZLhf/lQuIjopgVFzqPgCTHa8pMqEg7ByXmqYN8V
	R5qQMWC4EJ4d4AlgQHRGylVSjOM7b8CCzvwHmMK+6IuLLQV/CZy7rocaDMwUzSls=
X-Received: by 2002:a17:90b:1d47:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b8e067b0b3mr3423072a91.40.1797181679632;
        Sun, 13 Dec 2026 09:07:59 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422fef60sm1617391b3a.7.2026.12.13.09.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:07:59 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 14 Dec 2026 04:05:19 +1100
Subject: [PATCH v3 1/2] mm/hugetlb: exclude pending charges from the
 subpool minimum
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
Message-Id: <20261214-mm-hugetlb-subpool-pending-v3-1-a44500af0852@gmail.com>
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

On a hugetlbfs mount with size= and a positive min_size=, a reservation
that fails global accounting while another task releases pages on the
same mount can leave the subpool short of its minimum reservations. On
unmount the subpool then drops all min_hpages global reservations, more
than it still holds, so HugePages_Rsvd underflows or another mapping
silently loses its reservation.

This happens because hugepage_subpool_get_pages() counts the request
against the size limit before the caller obtains global backing. A
concurrent put that counts this unbacked charge toward the minimum can
release a global reservation that the mount still needs if the request
fails, and reacquiring that reservation during rollback can itself fail.

Keep the portion still waiting for global backing in pending_hpages when
both max_hpages and a positive min_hpages are set, as Karl suggested [1].
It still counts against the size limit and is visible to statfs, while a
put uses only used_hpages to refill the minimum. A request that overlaps
such a release now fails with -ENOMEM if the global pool has no free
page, as if it had run before the release.

Once backing is available, hugepage_subpool_commit_pages() moves the
charge from pending_hpages to used_hpages and returns any refill above
the minimum for the caller to drop globally. In hugetlb_reserve_pages(),
commit before publishing reserve map entries and clear gbl_reserve so a
later region_add_limited() failure returns fully backed pages through
the normal put path. If hugetlb_fix_reserve_counts() cannot get a global
reservation, it uses one of the refilled reservations instead.

Fixes: 1d3f9bb4c8af ("mm/hugetlb: restore failed global reservations to subpool")
Link: https://lore.kernel.org/20260927170103.2381-1-kmehltretter@gmail.com [1]
Suggested-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
 fs/hugetlbfs/inode.c    |  3 ++-
 include/linux/hugetlb.h |  1 +
 mm/hugetlb.c            | 62 +++++++++++++++++++++++++++++++++++++++++++++----
 3 files changed, 61 insertions(+), 5 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 1c61fe65e121..e971edad2b8b 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -1142,7 +1142,8 @@ static int hugetlbfs_statfs(struct dentry *dentry, struct kstatfs *buf)
 			spin_lock_irq(&sbinfo->spool->lock);
 			buf->f_blocks = sbinfo->spool->max_hpages;
 			free_pages = sbinfo->spool->max_hpages
-				- sbinfo->spool->used_hpages;
+				- sbinfo->spool->used_hpages
+				- sbinfo->spool->pending_hpages;
 			buf->f_bavail = buf->f_bfree = free_pages;
 			spin_unlock_irq(&sbinfo->spool->lock);
 		}
diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
index 2d06d648b2f6..683bafdb7f15 100644
--- a/include/linux/hugetlb.h
+++ b/include/linux/hugetlb.h
@@ -41,6 +41,7 @@ struct hugepage_subpool {
 	long max_hpages;	/* Maximum huge pages or -1 if no maximum. */
 	long used_hpages;	/* Used count against maximum, includes */
 				/* both allocated and reserved pages. */
+	long pending_hpages;	/* Unbacked charges (size= + min_size > 0). */
 	struct hstate *hstate;
 	long min_hpages;	/* Minimum huge pages or -1 if no minimum. */
 	long rsv_hpages;	/* Pages reserved against global pool to */
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 0c9e6a255ae4..2e43cd09be2c 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -153,7 +153,7 @@ static inline bool subpool_is_free(struct hugepage_subpool *spool)
 	if (spool->count)
 		return false;
 	if (spool->max_hpages != -1)
-		return spool->used_hpages == 0;
+		return !spool->used_hpages && !spool->pending_hpages;
 	if (spool->min_hpages != -1)
 		return spool->rsv_hpages == spool->min_hpages;
 
@@ -215,6 +215,11 @@ void hugepage_put_subpool(struct hugepage_subpool *spool)
 	unlock_or_release_subpool(spool, flags);
 }
 
+static bool subpool_tracks_pending(struct hugepage_subpool *spool)
+{
+	return spool && spool->min_hpages > 0 && spool->max_hpages != -1;
+}
+
 /*
  * Subpool accounting for allocating and reserving pages.
  * Return -ENOMEM if there are not enough resources to satisfy the
@@ -234,7 +239,8 @@ static long hugepage_subpool_get_pages(struct hugepage_subpool *spool,
 	spin_lock_irq(&spool->lock);
 
 	if (spool->max_hpages != -1) {		/* maximum size accounting */
-		if ((spool->used_hpages + delta) <= spool->max_hpages)
+		if (delta <= spool->max_hpages - spool->used_hpages -
+		    spool->pending_hpages)
 			spool->used_hpages += delta;
 		else {
 			ret = -ENOMEM;
@@ -257,11 +263,39 @@ static long hugepage_subpool_get_pages(struct hugepage_subpool *spool,
 		}
 	}
 
+	/* Keep unbacked charges out of minimum-size accounting. */
+	if (subpool_tracks_pending(spool)) {
+		spool->used_hpages -= ret;
+		spool->pending_hpages += ret;
+	}
+
 unlock_ret:
 	spin_unlock_irq(&spool->lock);
 	return ret;
 }
 
+/*
+ * A put may have refilled the minimum while the caller obtained backing.
+ * Use those reservations first and return the redundant global charge.
+ */
+static long hugepage_subpool_commit_pages(struct hugepage_subpool *spool,
+					  long delta)
+{
+	long needed, excess;
+
+	if (!delta || !subpool_tracks_pending(spool))
+		return 0;
+
+	spin_lock_irq(&spool->lock);
+	spool->pending_hpages -= delta;
+	spool->used_hpages += delta;
+	needed = max(0L, spool->min_hpages - spool->used_hpages);
+	excess = max(0L, spool->rsv_hpages - needed);
+	spool->rsv_hpages -= excess;
+	spin_unlock_irq(&spool->lock);
+	return excess;
+}
+
 /*
  * Subpool accounting for freeing and unreserving pages.
  * Return the number of global page reservations that must be dropped.
@@ -1040,8 +1074,15 @@ void hugetlb_fix_reserve_counts(struct inode *inode)
 	if (rsv_adjust > 0) {
 		struct hstate *h = hstate_inode(inode);
 
-		if (!hugetlb_acct_memory(h, 1))
+		reserved = !hugetlb_acct_memory(h, 1);
+		rsv_adjust = hugepage_subpool_commit_pages(spool, 1);
+		if (!reserved && rsv_adjust) {
+			/* A refilled reservation can back the map entry. */
+			rsv_adjust--;
 			reserved = true;
+		}
+		if (rsv_adjust)
+			hugetlb_acct_memory(h, -rsv_adjust);
 	} else if (!rsv_adjust) {
 		reserved = true;
 	}
@@ -3285,6 +3326,10 @@ static struct folio *__alloc_hugetlb_folio(struct vm_area_struct *vma,
 		goto out_subpool_put;
 	}
 
+	gbl_reserve = hugepage_subpool_commit_pages(spool, gbl_chg);
+	if (gbl_reserve)
+		hugetlb_acct_memory(h, -gbl_reserve);
+
 	hugetlb_set_folio_subpool(folio, spool);
 
 	/*
@@ -7098,6 +7143,13 @@ long hugetlb_reserve_pages(struct inode *inode,
 	err = hugetlb_acct_memory(h, gbl_reserve);
 	if (err < 0)
 		goto out_put_pages;
+	if (gbl_reserve && subpool_tracks_pending(spool)) {
+		gbl_resv = hugepage_subpool_commit_pages(spool, gbl_reserve);
+		if (gbl_resv)
+			hugetlb_acct_memory(h, -gbl_resv);
+		/* A later region_add failure returns fully backed pages. */
+		gbl_reserve = 0;
+	}
 
 	/*
 	 * Account for the reservations made. Shared mappings record regions
@@ -7163,7 +7215,9 @@ long hugetlb_reserve_pages(struct inode *inode,
 		unsigned long flags;
 
 		spin_lock_irqsave(&spool->lock, flags);
-		if (spool->max_hpages != -1)
+		if (subpool_tracks_pending(spool))
+			spool->pending_hpages -= gbl_reserve;
+		else if (spool->max_hpages != -1)
 			spool->used_hpages -= gbl_reserve;
 		unlock_or_release_subpool(spool, flags);
 	}

-- 
2.56.1

