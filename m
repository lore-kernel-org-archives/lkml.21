Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526976;
	b=CiVJM7XbIoVAGyKzUdHqswfy89k8EMGo0a/5bBrT0Xqc4tUknEilUx+PeXq8urAJxe+6
	 KbWFCHIkNSzQqgRhYFIQkXj5ji/sVOfiHK/PWaOddeHGltdYfwBpTEtDEk3HFhb1gh0GQ
	 H6IOIPJKSFf3rckxr+vzd487v8eivGbbNopQP1UQAt7yBLdofK7towdjqpkyHYSuHf+1A
	 4IW9t72RUB6wrq26Ar/oC1Ff1rkgvAG/80wp/jdgiN9GQArpIFf4HzsaLJX7xxogYDBj7
	 gI9NetoIw2uP3EzSexJPkyo3SR2VAxVgvCfiJ0mPxTyh/93nh9hAoCpb2oi4kODdr9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GN5hLnBPp/ZkEBP3KBQepmiPF9J7vdrkVbEaxjNi+WQ=;
	b=GBgRJjs53sxm4Wiqt8Dnq3X28Cq3MVr2SZQcMbVpjhUgE6Y7JqAVrhpcsLFmJKJFBQhu
	 WaGnXtINY9mdUBGBDsaN+ZM2O4xxqg6CyFzcttgfYVk87LNCS/0f6alYlaqVwXwmAvwnE
	 Ui5L0fsgNlMeFl5gZ63wECeQg6wmxtjOG8asq58vfmsFMyRuHLWQEVo/xlIJsbmM/uQcv
	 GoBk4Rl7xhZXw2Zd4vf/mI1WIwTG7kgmBdvM95fTUkKGqgSLmE627PYdBIWcFxiG4LZKm
	 080qTMisH5FUhoZAzkYRDUxd/ybGGWbpSkmc/RM5+mGEuyoty5UMVZEwlbLk13PzOpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwkOYUBV;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F060606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F060606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwkOYUBV
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f2262f39c8so104935b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526974; x=1799131774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GN5hLnBPp/ZkEBP3KBQepmiPF9J7vdrkVbEaxjNi+WQ=;
        b=rwkOYUBVCmU62Fd2f8xHQ1efcw7WkUyqoJoNM+gAfp0KSmMXomOK1RU5goSRV+eDd8
         hIZw9fSwqgzr0WI+fg3Vx/LfcDEFZoULV6Wbshmu4/k1tmRaO9pSKt51eOrSisSzQy6L
         Rp/mUk1m4Zo4UZ/IMaqaYlUmVlnk7P7HOpCCbljqTTdfuC2klgIqSeVJwjWNBeU1a24F
         eaJr7LnHdkzGODNkGWdkJnG7f1psv4VA4rdtsurH49julTIdRW3gajUSeuRL5UCx8Wck
         fLmnu9sv34xT0bTSXIWuoUWbHTny1/nQZBur7+SeKaSaBTsxSS7yDY0MPBM5XhwVxyu1
         CzAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526974; x=1799131774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GN5hLnBPp/ZkEBP3KBQepmiPF9J7vdrkVbEaxjNi+WQ=;
        b=PyyGMUwkOlfhLgjsrECVS/BVRSK4VGSQpTbXyMjNNBuRn/ywuDAbNFMI2VtSqvTFiz
         rhjbzkgqtObn6VxfAiNDilJTS7DwXyJN24ily8Jt2NLa+PUWtyVk2hReRgWthS9hsBa2
         TZImjYKarMDqSyMAbdDg94+3lrYfauHQBngMf2Jjtc/Z2eozEyYhRvkULgKMV4Ml8Lk6
         YAcq/hjBVdvvvjZSebMLEhZd5GOrwL3SNNpDen+sTFdK217evXXhCjqh35Ae4+GndSD7
         MnC2Uh6akiPGq2psAQ1BT5ZnmWkWRAEof8g228KJQKyPjoL3wDTVZ4584stkAtbaVnQP
         DPCA==
X-Forwarded-Encrypted: i=1; AL+hErFEmTQYPKhxjBZsyBlbmQyOvxLblISWju0suuwxx+AAC6Ix4nPztHHmZIPhUVlsF5rNatjKPhtomoULv5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKYo5oru+JWuPho4e0oY2BkRhN2NGsvnQgJQRRsKnzprTGBKue
	Y++U7C+IJhYhqYl1OaJKpGvVj3ViaTV612FAOLuf2CGxL3004CqQA1hT
X-Gm-Gg: AZFdTZfsVEJet3EegFTg4q1GUbLUKMRfLiNr0DGkZzHh//iUu8zjTYkIoBuffa9SKG3
	Yp3KXGyceNf+iPxwY4L0spv2/fZCffIxmdLR/MDPfhmXnv2Dse6XglHmRvCKh4F4vxhP5q6yLXL
	SeLQWla5sZufT0AHnJVdZRPip4VMaMEEEXV+W9KrPsJhLbV/WVSN5+tzPD0KDqqsl1b9YOvvV3K
	8TQw9/yImYFyvBfwaPuaxnaHnyD4BpbNOKEoT2v2sYCRvyFVwvWjrv1X3ky1MXaNfPtlA2FNPwj
	aoL+vduE+n9oU66vss5sa+h//ol8GJTUE709+BFM1eeVLck0JMBdaQETWk7zMj2iNvfq9lSE3ZE
	Ssdwt6JDpDGH99S3k5Zo8Q6ulaRc025qq2XvXH5GHureydR1xOo3lKvpzY2Ip+XkIfoxsGX6y1e
	83FHhPEZlwKdfVMhJZhxI5gK8ZLsbzMvc14XZKnCy96U5eF842hfkpOaZvC2dEG4pDbfj0VoG8f
	tcvKu/3Q2HFQB9n+J5a7+8aKNOl1IOcPyjHS5+Zyj6luOW0ZnOxVjQrjW7L1CiJoKopvdeSk1pf
	N7FOyEfGsdl18N+1WYbEcuMnakwjKL2Ow0O4e8CLmy1hI7zYeBZw1Y6QV1ZQt6iFeDg3CNRZcMj
	BQsZCgOVgzeWP84F9c1o7xnskJhBPUVXfLJ3HKtl+asmJOZ+MazUKKJjhR48W8q9/j2+dkIE4tY
	BmvmCBO2rgqAav8Rjdz5QxXao=
X-Received: by 2002:a17:903:98d:b0:2f5:9ff9:5c40 with SMTP id d9443c01a7336-2f7720c8cabmr296688845ad.1.1798526974394;
        Mon, 28 Dec 2026 22:49:34 -0800 (PST)
Received: from gs-framework-13-pro.tail9e6fba.ts.net ([2001:569:be8c:8a00:986f:efe:24c6:a420])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm127120275ad.32.2026.12.28.22.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:49:33 -0800 (PST)
From: George Sleen <gsleen@gmail.com>
To: Natalie Vock <nat@pixelcluster.dev>,
	Arun Pravin <arunpravin.paneerselvam@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Dave Airlie <airlied@redhat.com>,
	Simona Vetter <simona@ffwll.ch>,
	"Eduardo P . Gomez" <eduardoprocopiogomez@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	George Sleen <gsleen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/ttm/pool: update allocated_pages before freeing pages
Date: Mon, 28 Dec 2026 23:48:39 -0700
Message-ID: <20261229064839.30896-1-gsleen@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Unloading a large local LLM from a program like llama-server can freeze the
display for over a minute and cause intense CPU usage in the ttm workqueue.

ttm_pool_shrink() takes all pages off the list at once, but allocated_pages
is only lowered one entry at a time, as ttm_pool_dispose_list() frees them.
Until that's done, other workers keep looping in ttm_pool_free(), calling
ttm_pool_shrink() on lists that are already empty.

Subtract pages from allocated_pages as soon as they leave the list, before
they are freed. Update ttm_pool_type_fini() too, as it previously relied on
ttm_pool_dispose_list() to update the counter.

In ttm_pool_type_give(), count the pages before adding them to the list.
Otherwise, another worker could take and subtract them first, and the
counter would no longer be accurate.

Tested on Linux 7.4 with an Intel Arc B390 (xe) on the Intel Core Ultra
X7 358H SoC, by unloading Gemma 4 26B (Q4_0, 262144 tokens of context,
about 20 GiB of GPU memory) from llama-server with the Vulkan backend.
ttm.page_pool_size was 131072, and memory was being swapped to zram.
Here were the worst results of 8 unloads each:

                             before         after
  time                       92 s           < 8 s
  ttm_pool_shrink() calls    278 million    115 thousand

With the default page_pool_size, I saw no freeze in 4 unloads without this
patch. However on more aggressive page_pool_sizes (I had previously set mine
to 512 MiB) the system can become totally unresponsive.

Fixes: 0180d6ff34e6 ("ttm/pool: make pool shrinker NUMA aware (v2)")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5.6
Signed-off-by: George Sleen <gsleen@gmail.com>
---
Eduardo's RFC [1] makes the same change to ttm_pool_type_give(), but from
my understanding, the loop in ttm_pool_free() is still there. The two patches
change some of the same lines.

Without this patch and with the default page_pool_size, one unload made 378
thousand calls to ttm_pool_shrink(). Only 32 of them found pages to free.

I wrote the code change however I did use an LLM to help with:
 - finding the cause
 - testing my patch
 - reasoning about the code

[1] https://lore.kernel.org/all/20261125024630.257843-1-eduardoprocopiogomez@gmail.com/

 drivers/gpu/drm/ttm/ttm_pool.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index 2f6c666868d5..b95213448f2c 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -336,11 +336,11 @@ static void ttm_pool_type_give(struct ttm_pool_type *pt, struct page *p)
 	}
 
 	INIT_LIST_HEAD(&p->lru);
+	atomic_long_add(num_pages, &allocated_pages[nid]);
 	rcu_read_lock();
 	list_lru_add(&pt->pages, &p->lru, nid, NULL);
 	rcu_read_unlock();
 
-	atomic_long_add(num_pages, &allocated_pages[nid]);
 	mod_lruvec_page_state(p, NR_GPU_ACTIVE, -num_pages);
 	mod_lruvec_page_state(p, NR_GPU_RECLAIM, num_pages);
 }
@@ -405,7 +405,6 @@ static void ttm_pool_dispose_list(struct ttm_pool_type *pt,
 		struct page *p;
 		p = list_first_entry(dispose, struct page, lru);
 		list_del_init(&p->lru);
-		atomic_long_sub(1 << pt->order, &allocated_pages[page_to_nid(p)]);
 		ttm_pool_free_page(pt->pool, pt->caching, pt->order, p, true);
 	}
 }
@@ -414,12 +413,24 @@ static void ttm_pool_dispose_list(struct ttm_pool_type *pt,
 static void ttm_pool_type_fini(struct ttm_pool_type *pt)
 {
 	LIST_HEAD(dispose);
+	unsigned long num_to_free, num_pages;
+	int nid;
 
 	spin_lock(&shrinker_lock);
 	list_del(&pt->shrinker_list);
 	spin_unlock(&shrinker_lock);
 
-	list_lru_walk(&pt->pages, pool_move_to_dispose_list, &dispose, LONG_MAX);
+	for_each_node(nid) {
+		num_to_free = LONG_MAX;
+		num_pages = list_lru_walk_node(&pt->pages,
+					       nid,
+					       pool_move_to_dispose_list,
+					       &dispose,
+					       &num_to_free);
+		num_pages *= 1 << pt->order;
+		atomic_long_sub(num_pages, &allocated_pages[nid]);
+	}
+
 	ttm_pool_dispose_list(pt, &dispose);
 }
 
@@ -466,6 +477,7 @@ static unsigned int ttm_pool_shrink(int nid, unsigned long num_to_free)
 
 	num_pages = list_lru_walk_node(&pt->pages, nid, pool_move_to_dispose_list, &dispose, &num_to_free);
 	num_pages *= 1 << pt->order;
+	atomic_long_sub(num_pages, &allocated_pages[nid]);
 
 	ttm_pool_dispose_list(pt, &dispose);
 	up_read(&pool_shrink_rwsem);

base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
-- 
2.56.1

