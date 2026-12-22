Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907958;
	b=U759Xv19oU6ItS9ZiNR1mih8UA6NTWmeCifMNHcdVKGq9bGH2MRzsI6m/tBxkcEts9yv
	 ejCg6UXOLACrpx3aGdKARlaEFSeWCBWyd5QlOSyTTiE24eWY2/g1uBSMBR9F0L1+6rvcu
	 J9rWkL9aqfeULMrxYIQ3HfI2WZgiKmyWncs49NueZgYe5H7qrwPLcEsgtU60h9Vbk2GUx
	 Ca9AfE1MGtXxV0nd5nGyfqi8syBb86meDvHer1iw9r4X+7IyAySFj1yXTNd/oET5VaAuv
	 rK1PTk0jPNJvDoG5ANmwAb36rJPW5PELCgr2FcoEwJlJ9WqY6898TqY3CIQ4l7kyhtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vcjd1VGhrzEj7wxdvU6txwsCJPXEyIB6JZ4GqorAaO4=;
	b=kTIRCXS9J42YIcrHcdME7RbTYV4bv0C2jmer/yl2+khw/CzrFrx9xXhyPRhuJQMCJb9F
	 NrNVJlEtWQDVHH+/AyzZ7j4eNFfWXcJxeOYVezjpLhA6oaHiJnP0/KBIft/fH4jHX6/ok
	 5aACQodQrBD7P4CImL+qxutxwaEGtShsC4HKN2mVwd6QGq2FywApsH+FB4zZMGt/j6qZU
	 gt4IcCGj41Poebb9//zhSu5hlW04Ks7W4TvTfxO57umML52MjTmN1SGWOc9wR/k15uOO0
	 8nXKpyGS3X/XpTrqp6fR1W3N5yxWL9JCMh/v/9h+XLMKm1DCNyqgaW1MzjBzdHYsf4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bkl5wr7;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5B3606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B5B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bkl5wr7
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so317827b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907957; x=1798512757; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vcjd1VGhrzEj7wxdvU6txwsCJPXEyIB6JZ4GqorAaO4=;
        b=0bkl5wr7tqkffcObLIalVoHY0K/oIxdwVqVszu2KrsJRcvwaHNturc1aTHQLExJRzu
         f/qvdhmlDL7QrZhE/Jua7OimS2WotErNGHSsGYe1oTnk45E/WaQOh/IBrBOjtFbaRy6f
         k/iNUfLSuCoD5U88+oaicVq2vEB95Ne9MUnWJbFc8nDKiDGzhQRN0cbPxaVFEKuXGOkY
         4EOpOlTn1Yf2lLAcgTXeF2G1xKxhuDO159HLdJfz2a3X0Pdftw6cjEJbUxlopjhNli3t
         1LQZKKbwtPh6UuIL5/+SlQwAoAXcLu1KOn9uNHoacjJfKbDk5WtZOsSwQmZu4XC7YUna
         E+8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907957; x=1798512757;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vcjd1VGhrzEj7wxdvU6txwsCJPXEyIB6JZ4GqorAaO4=;
        b=xWr5jioGt0KXCo59DXvdW8r7ce1TDjGGT7972Ex2X3CFKpg5GMcJ81LhYqyA6FyA4l
         Yyfpawinq9+0ZgeWDm0fjIIFFdlArzQGox92G895X/b8q/eyAKkIqRXybi3aJZEFE+V+
         qfCV7ASCTvRjSFR8d11lSndOHiFZQ2gN8RMuLSPBLmamAXFePPHXseRixj16x8beMmsB
         mrhVXROYgbXr1+TWoTjMQ2uKPlvpQ1Qw/TImnTs2/Sai+Dp5D+r7GaS1morRCnj5dIP8
         bi1cNpxI/8ReKtK2SkfunwBdgYxYdSQPBh+D5RoWLSsWmah6j5tIppNyxxxlLymv6YLy
         9xKg==
X-Gm-Message-State: AB4q+uEmz25CvgpKqeR7EXDQ9YoW0vve5W070uJp84gow+/i9Lz/HX7D
	05m/YaoyGeQT+vYNoNtNUHujF52OWtypTJY9zyDoWBMbn4nY1VFG4BcZ
X-Gm-Gg: AZFdTZeW+nf7xA95cy8QvzoIWpIwqtmYixyPVKSm8qvJHOpVfUdoAI/eKryft/In2rX
	wHcnLlHTqpselWwt1FOgn17gBxjH+SNfn/hEwroMYCi2ZGXhn+0u0tl5ITD5+x+cg57nhNrlO0K
	YNuHvM3RO5qz4PqIbBekbxJfucj0XOot6XNkFCpJXSyg1hqQK4asDiGuCB5QLMS2iDidpFtnS87
	RppShEdiTsjLSFypguS4g+35yX+uN52nMnWlTd1ChD1yDLBqhNfEr8BAE/m73xb1xbPribeCUEj
	Q+oDI1n16R9xZ4qq/5Z3u56nSZODWQMz0iM2OpT4nMo5bi69iVQ2fvhJCKhgOljNA+q+pg5C/8E
	gKMzmbYQiFunPW5fYtrJYxsPLT9Zg2dvC5g7FVuXjjKIGMkLhZ2Qs0BiCkV3aw4+TWfcpT9OV9z
	WKzHDvRFNIkTADvTcI5jrDJD6OVNOgpm0OlIVOVuU5cG9BkAMZZyGmhMkyO3hTgJNKeuCPsPhCf
	lhwPk/yp87X5LSWmD+OYqoaRvDZlExtIYxnpnjJJ0WPiGE8PVEZ8bFfQu2H22TPUHftAqyAWMiR
	j+52Ej83d872tB5UtLXwwACoiJjwn86Qiqja6YSN6TDE4FD2IoWIiO7k1qUUIOY1K/nL6LUdd10
	WJlnpy98=
X-Received: by 2002:a05:6a00:a8d:b0:8e1:899b:ebf8 with SMTP id d2e1a72fcca58-8f274c09de1mr607282b3a.5.1797907957533;
        Mon, 21 Dec 2026 18:52:37 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:37 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 15/15] mm/swap: bound synchronous discard to one cluster per swap type
Date: Tue, 22 Dec 2026 10:50:55 +0800
Message-ID: <20261222102026.16f384397572-16-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

A failed order-0 allocation can drain a discard list while other
tasks keep adding work. Process one cluster, then give the allocator
a chance to use it. Let the worker drain the rest.

Walk the priority-ordered array including full devices. Pin one
candidate before dropping swapon_rwsem and recheck its list under
the device lock. An empty list costs no discard budget. A returned
cluster consumes that type's budget for this folio even if a peer
takes the cluster first. Track types because queue indices may
change while I/O runs.

Adapt the foreground bound from Kairui Song and Lian Wang's v5
series to the flat swap queue.

Link: https://lore.kernel.org/all/ed722bf572f44133ee44f5b2c3d90f53b99f38e2.1795439990.git.lianux.mm@gmail.com/
Co-developed-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 mm/swapfile.c | 80 ++++++++++++++++++++++++++++++++-------------------
 1 file changed, 50 insertions(+), 30 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 9ab45e3050e7..f27ef5649bbf 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -905,22 +905,14 @@ static bool swap_device_discard_one_cluster(struct swap_info_struct *si)
 	return true;
 }
 
-static bool swap_do_scheduled_discard(struct swap_info_struct *si)
-{
-	bool done = false;
-
-	while (swap_device_discard_one_cluster(si))
-		done = true;
-	return done;
-}
-
 static void swap_discard_work(struct work_struct *work)
 {
 	struct swap_info_struct *si;
 
 	si = container_of(work, struct swap_info_struct, discard_work);
 
-	swap_do_scheduled_discard(si);
+	while (swap_device_discard_one_cluster(si))
+		cond_resched();
 }
 
 static void swap_users_ref_free(struct percpu_ref *ref)
@@ -1594,33 +1586,56 @@ static void swap_alloc_entry(struct folio *folio)
 }
 
 /*
- * Discard pending clusters in a synchronized way when under high pressure.
- * Return: true if any cluster is discarded.
+ * Return a referenced, discard-capable device in priority order. A full
+ * device can have pending discards, so scan all devices in the queue.
  */
-static bool swap_sync_discard(void)
+static struct swap_info_struct *
+swap_queue_get_discard_device(unsigned long skip_types)
 {
-	bool ret = false;
-	struct swap_info_struct *si, *next;
+	const unsigned long flags = SWP_WRITEOK | SWP_PAGE_DISCARD;
+	struct swap_info_struct *si;
+	unsigned int i;
 
 	percpu_down_read(&swapon_rwsem);
-start_over:
-	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
-		if (!(si->flags & SWP_PAGE_DISCARD))
+	for (i = 0; i < swap_queue.nr_devs; i++) {
+		si = swap_queue.devs[i];
+		if (skip_types & BIT(si->type))
+			continue;
+		if ((READ_ONCE(si->flags) & flags) != flags)
+			continue;
+		/* Recheck under si->lock when removing the cluster. */
+		if (list_empty(&si->discard_clusters))
 			continue;
-		percpu_up_read(&swapon_rwsem);
 		if (get_swap_device_info(si)) {
-			ret = swap_do_scheduled_discard(si);
-			put_swap_device(si);
+			percpu_up_read(&swapon_rwsem);
+			return si;
 		}
-		if (ret)
-			return true;
-
-		percpu_down_read(&swapon_rwsem);
-		if (plist_node_empty(&next->list))
-			goto start_over;
 	}
 	percpu_up_read(&swapon_rwsem);
+	return NULL;
+}
+
+/*
+ * Process at most one pending cluster. Track swap types across I/O since
+ * queue indices can change while the topology lock is dropped. An empty
+ * list only rules out that device for the current scan.
+ */
+static bool swap_queue_discard_one_cluster(unsigned long *discarded_types)
+{
+	unsigned long checked_types = *discarded_types;
+	struct swap_info_struct *si;
+
+	while ((si = swap_queue_get_discard_device(checked_types))) {
+		unsigned long bit = BIT(si->type);
+		bool done = swap_device_discard_one_cluster(si);
 
+		put_swap_device(si);
+		if (done) {
+			*discarded_types |= bit;
+			return true;
+		}
+		checked_types |= bit;
+	}
 	return false;
 }
 
@@ -1925,12 +1940,17 @@ int folio_alloc_swap(struct folio *folio)
 		}
 	}
 
-again:
 	swap_alloc_entry(folio);
 
 	if (!order && unlikely(!folio_test_swapcache(folio))) {
-		if (swap_sync_discard())
-			goto again;
+		unsigned long discarded_types = 0;
+
+		/* Retry once per swap type that returned a cluster. */
+		while (swap_queue_discard_one_cluster(&discarded_types)) {
+			swap_alloc_entry(folio);
+			if (folio_test_swapcache(folio))
+				break;
+		}
 	}
 
 	/* Need to call this even if allocation failed, for MEMCG_SWAP_FAIL. */

