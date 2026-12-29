Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565688;
	b=u3gw1SPRZuTVpXCu/9mJ4+1jZ9i7gUEvgVpfctdWgzBkHrZf3xXTHZqYXm0JalG4m88H
	 kFBXvUs6eSE26SlyZudT4XEMTfu8Rhva4fMzx8Tq21CjVWkb4jhMglp98feMBJDY3pLXE
	 LZH1aaohG6pu95h9Lt1EjjPbG442VCgbSOLJYEBILdWGrB/Pu8IwCP0Cws8RoC+egHKuy
	 GJzE85fzPjiv14+cprYXR3qOtVwF7P/JybIXMAiSlFfMXYMrSSLzxh8fHYnWquRfLyW6w
	 w8bS8Kx2nOwA1wlt7xfH0D/VjRSp4AMXrUQA6inqtj+4prIGtAmffjao+qfrGGi01WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/bx0g64TAh2+nCkNZpG7L2MAlPt7VJsbMtN7GSofrH8=;
	b=acv5xwgSVPN1A9Gc575VFr75W2/h0TzczWOcSnFbb9MIxMFCshtBFd5I/CwzND6NdAb3
	 gewenbP9vclGZzO24w4bAliBck6mpYu865nq/iqaHWRZTtWLmme427d8n0op9aXwB98tZ
	 8bT5+Akj/GVaGj2HnwKa9nxfXfgpfBpJcz2MHY3DaEAJbYyFKHZ4m3RX4NftctYWcqmZY
	 pC+l3GHpIoIcrkVn6lLePvppMeSRzUsqgBl8Ci2wL6U1EqQfdK9tvMQhsVEr7AKaPTzNk
	 WRH70bifW4DSepol8cfno4HPviEud4NWZiJNjdpUOJ6gfbaY3qC5+xXvjk2J3mo/TSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxmivCeF;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156D1606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 156D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxmivCeF
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab8092b33so9915198eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798565687; x=1799170487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/bx0g64TAh2+nCkNZpG7L2MAlPt7VJsbMtN7GSofrH8=;
        b=HxmivCeFxXDCocVNitLFnYTLvtKwWwCShRmLQJBMxYL6KQ+J43+3TadFTt717u4jzy
         mfMEPV7jzJDSjpwmkKC/QqeLwXOUc3mLd4b65mG61EOrjJVbbJ2YBwbmLUY0uf1HxdKG
         Voppk8uY5b+OoVWTJqHRKEDQwnqNrBasn2hxr1HMLxiEwcmQE+9TstBej71I0SY4B8fQ
         T5bYd5ERdfJJW61RGN7JzdHN9Q/Ois7bf60YdL9sb69S/iq3/TCcUy32UGDhUyEEEs+W
         Kg3j74XB8pWVaILFMUV7j1Yxa7cNcfxYUdIDr36r6GwANPDEgd2fVLiGBHt+o0t/1Gor
         +XjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565687; x=1799170487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/bx0g64TAh2+nCkNZpG7L2MAlPt7VJsbMtN7GSofrH8=;
        b=bTf0yd30zl/dDkP19gBV49cDClwIIEyHyrXO8NzlMYzT2149JX0sjUM8nuVEVNR3sG
         muqSl+wx50Fn6WhzTbFYW4doYMZD1rrmjX5k6I9aL+//CEXq+djPv0atHI2M59Ez99qw
         q0qMyklHhqZrPFGuLCj/DetkvpkFa2RQokhC+Qz0ehosV0NHxg8P4Yn34R+LOuVv9S8V
         uy5Xz9XFPKXOFZSwjKu0HYTDn7N/9vjyH1TD4Sldb6ZDi95KREOkDAkbDgT8gVKlJp1N
         UcnE5NZUIHV4lfnrDa3LzRwjEHoNCY5PXA0LAr7HeUk1RzvPCRWnhr1Ly7/a9Q8Bv7VV
         NBfw==
X-Forwarded-Encrypted: i=1; AL+hErHVok0CIWw0hkcKdHjux0tUWesDhpGFN/PO5U157VB09VnpeCmE3ykxWnajJ0nkVFbQiKXueOMgqd0OZlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIVxvLJQZUeqM9M5ZBv+897QY30OhfTDynDzGdNBXmXtafn2gJ
	O1u8ir7Oyta574ZstVQJsow+AUizpCKuvgLAYYRaLVv1Lbq1hgS3zyMmbmfOAHK2Oss=
X-Gm-Gg: AZFdTZcu5IGisyNvJ4MHF7J2LwC45zFd6MIe+LTPXwSmF96oTSDJwUY7kSOgyirgcQV
	FTg1SERQm/gtlG0jsSwIGax6nPT7ZVFiUNfzv40gew5Oys3uVmDZWTpWVHyV5b66jABn4xSQ7Ml
	vk0hf7NZcFJHake60N0Hl5vakF+lGn61j8Kmuwnbfwt0mGHJBeFrMC++uWLi/Sh3i7RVdWm7LhS
	60s7oemI82rbUddiHEYNR5bUkOxkLP5cabXnnICiUHXajSB0LDSZBBBhJy7AueNyJRzpong7V3f
	n8emqIUaFVe/xD/k/ff9BA41774S4DVCMA5eVKhU/YwL7eJrlMbGd8SRj3oaObRTXtagyP+srnt
	67AYHwKfgqlXkqa/NCFw9yCLoDfYClNYQf/QdtOIYYIP6try2sfmFvT4ySSFnFCnxBZTC9lsTYs
	v8BiAOWkPWMn3J8DUTza1/iX+XpoWQMW9xkkQU0JQRiPFE9MQL91XdekKU3baNPT9PN4Ro3cfVJ
	+c1Gg+PT7/7IyOG9R/zI0pfR6VRw1G81Q3qP2sA0hLD0b1PCs5ttdJwZSR9Xq/pfzYNrBmAseZo
	QY2ZmsVsNasNwo92ufk40bEpjyP2G4urO+1kMPdrQC2UyKJP79KVk5Utim8o5PcH+4tB5+7z4Bq
	EEir/TSr2TjYXTfV6lhWYr/o=
X-Received: by 2002:a05:7300:6da4:b0:386:959c:11ac with SMTP id 5a478bee46e88-38b2787c0edmr32870383eec.6.1798565687106;
        Tue, 29 Dec 2026 09:34:47 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm54467541eec.27.2026.12.29.09.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:34:46 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@bacik.io>,
	Jens Axboe <axboe@kernel.dk>,
	Yu Kuai <yukuai@fygo.io>
Cc: cgroups@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org,
	co+810e8f3d667f9bed@bugs.sh
Subject: [PATCH] block, bfq: unlink bfqq from old group position tree on move
Date: Tue, 29 Dec 2026 09:34:24 -0800
Message-ID: <20261229173423.997527-2-bestswngs@gmail.com>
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

bfq_bfqq_move() only unlinks bfqq->pos_node via bfq_pos_tree_add_move(),
which is skipped when bfqd->nonrot_with_queueing is true. Because
bfq_update_hw_tag() can flip nonrot_with_queueing from false to true at
runtime, a queue inserted into old_parent->rq_pos_tree before the flip
keeps a dangling bfqq->pos_root after bfqg_and_blkg_put(old_parent)
frees old_parent, and bfq_remove_request() later calls rb_erase() on it:

  BUG: KASAN: slab-use-after-free in rb_erase (lib/rbtree.c:443)
  Write of size 8 at addr ffff88800f87e5b0 by task kworker/0:1H/129
  Workqueue: kblockd blk_mq_run_work_fn
  Call Trace:
   rb_erase (lib/rbtree.c:443)
   bfq_remove_request (block/bfq-iosched.c:2433)
   bfq_dispatch_request (block/bfq-iosched.c:5310)
   __blk_mq_sched_dispatch_requests (block/blk-mq-sched.c:307)
   blk_mq_sched_dispatch_requests (block/blk-mq-sched.c:329)
   blk_mq_run_work_fn (block/blk-mq.c:2612)

  Allocated by task 132:
   ...
   bfq_pd_alloc (block/bfq-cgroup.c:517)
   blkg_alloc (block/blk-cgroup.c:372)
   blkg_create (block/blk-cgroup.c:419)

  Freed by task 0:
   ...
   kfree (mm/slub.c:7014)
   rcu_core (kernel/rcu/tree.c:2920)

Unlink bfqq->pos_node and clear bfqq->pos_root before dropping
old_parent's reference in bfq_bfqq_move().

Fixes: 8cacc5ab3eac ("block, bfq: do not merge queues on flash storage with queueing")
Cc: stable@vger.kernel.org
Reported-by: <co+810e8f3d667f9bed@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
 block/bfq-cgroup.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/block/bfq-cgroup.c b/block/bfq-cgroup.c
index 6039c6394689..a2d3d3d0e522 100644
--- a/block/bfq-cgroup.c
+++ b/block/bfq-cgroup.c
@@ -685,6 +685,11 @@ void bfq_bfqq_move(struct bfq_data *bfqd, struct bfq_queue *bfqq,
 		bfq_deactivate_bfqq(bfqd, bfqq, false, false);
 	else if (entity->on_st_or_in_serv)
 		bfq_put_idle_entity(bfq_entity_service_tree(entity), entity);
+
+	if (bfqq->pos_root) {
+		rb_erase(&bfqq->pos_node, bfqq->pos_root);
+		bfqq->pos_root = NULL;
+	}
 	bfqg_and_blkg_put(old_parent);
 
 	bfq_reassign_last_bfqq(bfqq, NULL);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

