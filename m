Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181432;
	b=OyhfxJIf2BpulhKUlDi+yQxyDYnY7YSFcuSvAEHR9GTCKoHXWGu/qBXNnokyh3bErD7Q
	 tLB9pXWvNWKiP3CmB4Eg7AeqxvJyW0GxgpkG5+/nEY/YZPwpi+T5NLKn3s7f586vwTvuu
	 6rhKVMlNMLzarN7PLfCwUhSdEJsK3lkQcDgolBPFZR7uRJYn/Ix9oPko3Mbj2vU8qpws0
	 Xw/NbO4K0VIPzdx52eGgZ0HPjfgIVFLS6YoeoBz5HIpsLkJOgnu6X4MDUQSGMJNspwuwv
	 6TmsPrHgRKs1QfGcEJvhPH4A1KhlOZjo/8wYZGbyuJiXuO2YGccA1fNTrpRMmz+QcSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mZQVyr58FLeZrJT4c2eA1afU4lT521vudEi1NTFyPk4=;
	b=Q+foAzXfqqTfRT08dIzldyORjkJMEZw/7sWUQgjqKqREoAee/oiieIAEsJxQORWKJM/6
	 nvpFQtYsQvw4+gLk0u/VyCc2duo8WJs5Dyic3qBuP/sU/jLwUGVj7qN1RzNsx178hr6dj
	 LTEfuxNY6skf7epOv4bvMepNu4/XvrxIugW4MAu71tOxtErCbhbMq+n1oHN3LYGRbMkJD
	 wPC4l3HkFPNfPi5yVHURl59M4vDqTl/XwoT8qClNWJSAz+Pj/TsxgT0f43uzHOK92IwpA
	 Po2hQO5nnnaUFcMHEZsRnIrooGyMpan7hPqgPgXbArDhxnllN/2nUzZZDcvHMyKjRYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVpHNreN;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC6260A261D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC6260A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVpHNreN
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a357b1c649so7060115f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181430; x=1796786230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mZQVyr58FLeZrJT4c2eA1afU4lT521vudEi1NTFyPk4=;
        b=QVpHNreNERjdKcsmUi1SjBA5gHZA9QjTQW46K3k7jPs+S5fpB270TmS50HzyrfNnd9
         18gTuJq0Q2aaLCpi+Z+AuoVxEbLLbG2VCwF5VCaR3nkS4Sjw8d3akFhOy2iOuvsLr/MO
         iEeDcfoxhROYwUtms74Mj7b/Hu4Q3pcJy9Ot/ZHFXH1rbiQGZDCZafX/y+ihnz2qFve8
         dJ49uT9t4MHjzFs7sXMqMQfIwhMFItnEAIzYXT2xc+e8rySjsgLTqWq9haGonHdbRicu
         AWjc66Ans1WTGuW7cpXsw8ddZ03dJdc8Z0jeMWVzl8t8WUz/3oaAbkVLn+bx86x25EWL
         ntxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181430; x=1796786230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mZQVyr58FLeZrJT4c2eA1afU4lT521vudEi1NTFyPk4=;
        b=21hnwW6CHnW5vAkzMxjclEv+trn9A4WO4Kry4pcAhrQ3ulNP37XeOOBQ7ZGVmSkJkf
         mXoJ7ndPcpiKcSnmFgYXFLDLlccDJp8cssuwm2GsuLoqngbhj2+bLGlRz5gbk+W0axJd
         lxBdpiZ68PQfSLvnL1OYLdnjFU+inhBVNFrbslEHS7FjoK7XR58pwf0jVKK7neR4tWhc
         fFGKq6zlSma/MGkpMb/qqOoeyawki6mekukQlcXplKdNY3CB3cfQLDgaHQGgdYvxAbIN
         lpysfGfeIKUOwqZ1AHEoy3p7IvYnWSZQDVDu4I7UkbgdEH3UcVs25OcWbD16n1EuuNOt
         28HQ==
X-Gm-Message-State: APuU4Z+SUbwQmIvX5lNcKIi8oKuF1by5f+r2e7N9n00Euqml6mQ5DluL
	kUbVkfHrZmTto1gSFFX2zPHOrUIGCRx4y9omGVY/8gv6p1RkFMy8lgCzdT35CK1BCJnIRwjH
X-Gm-Gg: AZFdTZdnk0SrSf6Ky1NBna9eGSpSoUcw9WAxCLKXnGi3XKSMzC+0o3fzwx6FAwpC27G
	ET5FWay5wISDaRijlVl7VHEmuUJriBTJdRofx9+6JSrqOBPznpVjD6XwTm8WC6E72x3KcEepU8g
	ZOD84TiLQlP6l4vuGxJo8UeeyCyLJJ5UGWfF74gg/scNB4M3Q1gxG4+DZIG33VJkgZfy/9icld8
	yp1VBYWYkIvPve/dq1vFAxAMJUqFMofeGwCxJ356vlrgxASgfQ6RG+2OcHgkP58uLxoZhrJ5eMh
	PipXUfVZWo6RxKtXmiF6Vv/oo63c1T0DP1cdLkvQ3chVqZKZ0OP9q26y1kptDFwm/tKgqsUiELU
	QrNIb5OGDOvCtkiJBGluRDamv/8nRN3E3cZozXCeLE9jHEbUgLnqtXMtqheV8nsm9kEPUVpeLL+
	5l0vK7xwxX6cviqsvnZnJjcTjkzFlnUHhCBTc5JlwRLac93grf1ThzTArrc3WEwSw7HB8ACRYqb
	5QuVS0Y+B6LmXwKkBY33Q6PHfAJo5FlheDigAJVuGcOB1+J5HtMdf+qb00YT5XVa5XpWVLtMq1w
	qnyIYd3gD4eOGxPkk9//Mc9GmTcW4TflU3Yfvw==
X-Received: by 2002:a05:6000:2902:b0:4ba:e268:831a with SMTP id ffacd0b85a97d-4bae2688342mr49340793f8f.6.1796181430419;
        Tue, 01 Dec 2026 19:17:10 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:09 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Jens Axboe <axboe@kernel.dk>,
	xen-devel@lists.xenproject.org,
	linux-block@vger.kernel.org
Subject: [RFC PATCH v2 06/13] xen/blkback: Size indirect_pages for the largest page size
Date: Wed,  2 Dec 2026 03:16:27 +0000
Message-ID: <20261202031647.1690622-7-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a
compile-time constant. MAX_INDIRECT_PAGES depends on the number of
segments that fit in an indirect frame, which depends on the guest page
size, so it cannot size the indirect_pages array in struct pending_req.

Add SEGS_PER_INDIRECT_FRAME_MIN, computed with the largest page size
(the fewest segments per frame), and MAX_INDIRECT_PAGES_MAX derived from
it, and use that for the array. Check the maximum against
BLKIF_MAX_INDIRECT_PAGES_PER_REQUEST in xen_blkif_alloc().

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/block/xen-blkback/common.h | 7 ++++++-
 drivers/block/xen-blkback/xenbus.c | 2 +-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/block/xen-blkback/common.h b/drivers/block/xen-blkback/common.h
index f5890b3f1df9..14c244aa8807 100644
--- a/drivers/block/xen-blkback/common.h
+++ b/drivers/block/xen-blkback/common.h
@@ -65,6 +65,11 @@ extern unsigned int xenblk_max_queues;
 
 #define MAX_INDIRECT_PAGES \
 	((MAX_INDIRECT_SEGMENTS + SEGS_PER_INDIRECT_FRAME - 1)/SEGS_PER_INDIRECT_FRAME)
+#define SEGS_PER_INDIRECT_FRAME_MIN	\
+	(XEN_PAGES_PER_INDIRECT_FRAME / XEN_PFN_PER_PAGE_MAX)
+#define MAX_INDIRECT_PAGES_MAX \
+	((MAX_INDIRECT_SEGMENTS + SEGS_PER_INDIRECT_FRAME_MIN - 1) / \
+	 SEGS_PER_INDIRECT_FRAME_MIN)
 #define INDIRECT_PAGES(_segs) DIV_ROUND_UP(_segs, XEN_PAGES_PER_INDIRECT_FRAME)
 
 /* Not a real protocol.  Used to generate ring structs which contain
@@ -353,7 +358,7 @@ struct pending_req {
 	struct list_head	free_list;
 	struct grant_page	*segments[MAX_INDIRECT_SEGMENTS];
 	/* Indirect descriptors */
-	struct grant_page	*indirect_pages[MAX_INDIRECT_PAGES];
+	struct grant_page	*indirect_pages[MAX_INDIRECT_PAGES_MAX];
 	struct seg_buf		seg[MAX_INDIRECT_SEGMENTS];
 	struct bio		*biolist[MAX_INDIRECT_SEGMENTS];
 	struct gnttab_unmap_grant_ref unmap[MAX_INDIRECT_SEGMENTS];
diff --git a/drivers/block/xen-blkback/xenbus.c b/drivers/block/xen-blkback/xenbus.c
index 8d0ff8fcac22..d2d51fe6081d 100644
--- a/drivers/block/xen-blkback/xenbus.c
+++ b/drivers/block/xen-blkback/xenbus.c
@@ -174,7 +174,7 @@ static struct xen_blkif *xen_blkif_alloc(domid_t domid)
 {
 	struct xen_blkif *blkif;
 
-	BUILD_BUG_ON(MAX_INDIRECT_PAGES > BLKIF_MAX_INDIRECT_PAGES_PER_REQUEST);
+	BUILD_BUG_ON(MAX_INDIRECT_PAGES_MAX > BLKIF_MAX_INDIRECT_PAGES_PER_REQUEST);
 
 	blkif = kmem_cache_zalloc(xen_blkif_cachep, GFP_KERNEL);
 	if (!blkif)
