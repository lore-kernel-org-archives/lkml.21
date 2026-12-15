Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299568;
	b=Yh2+zSuf9nFRr7efBeWiaU6ORl2IDh1XP0RGbgwaMjAt/lVlYoVRZ5+21SG4Bj5JSURp
	 6NLVvmiJGXSzMk9qaq3Gk+liQoDl2RBEn+m2+oYMh7HDmThFwBDJXTnMctJWFuGUSAU7V
	 IWrlq3wy7Cpa4GpyPB6SBrvNgN4+OsEEuCD0IJLvLP4GGavu1Nn6gKjXGGDYGHAG7BplP
	 VPvp9IWuUKRjnYpsnsj5lLhxNpN152puI/ljRMNUFNk+4KFIu+Vv9ootvxYwMKrNLW+zE
	 JwdBjDiJ5nLoYu7by3ebNripfygnTA6Ms8AZjPLgCU1R4pxzVE9DRCaUK+c9/D2opQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=M/6Wt407NtFoF3oFQrk4wTOQxHydOXwaQT8wFWiKXug=;
	b=N4U/BRrZm/WVPcIU/Lt/FnO4ia6F2tMt73XzJUqgYRudryrb8KzGG/uZy1j1ifAQwXKX
	 xNa/CXz8JDlOG+QRYwpV3j1s5caxQCA5EpEiB6hOO5KXujaH0DYsIAHi0lOspXhI1PQtS
	 5yVn5hfZiOwUdcQY82I3sEpiXE1jzXARKPwgrwuKcOvWXoqc0g5SYzd9f74C76wDbIALa
	 FqY5h5jGZ9iHQfAzo0Qx7L3Kyg9xJ1LtAKe0AiUDrKtp57AaW1erMH9YH3suKLawy3DWQ
	 otonK6s8jb4dNs8sLYKcRG9rstNFYhBukAMKqBuQ2l20e2nj8hsldniSHWgk1Szf7KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CWnD4O99;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F443606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F443606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CWnD4O99
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b620482f57so211178c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797299567; x=1797904367; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M/6Wt407NtFoF3oFQrk4wTOQxHydOXwaQT8wFWiKXug=;
        b=CWnD4O99LkDy2weRMmZqi/GHiBTAdczG2s5Xiqtq/gV6yfk7zMdRhiwZ9P1M6DUqb1
         lwoQ3Nlri9uMi0Sw8dtiqHNj7CR7wxfUyjb1zszlbJBKB7k866O+HCBsDKWREjvf61KU
         p/n5NCssjcGWEB3L+kmHmeQvnAevKZ94KQLOhBSQLHYca7BPTjECp6sf/YmkNx4J5x/H
         2RgWkCv58NT1i5UK/hlae0bGdjZibUoMo3CHDym2DlLjZBKekVHJPyiN44uDfqHzCm6x
         86zefCm/qkc5PKpcIjaC0tOOMdGxU4+VYSNeq5vnCCbiMNeNdXh9hi3Qms4Y0JOoB8Lx
         yCmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797299567; x=1797904367;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/6Wt407NtFoF3oFQrk4wTOQxHydOXwaQT8wFWiKXug=;
        b=FBxxwyaX9hflEzVSdI3He4jOjcFwdUEL9A+jpBpMDGskhG00p5jS1K3+CD6Lx5wzWM
         jAN/s3EiZoo87j8h5/xXNDEAMc3WPynrMiJ5ue1QrJT3qdCYNasVjGnvswQk891xXqz0
         q6gb9zcYi5uLXJSpfwuYHGt3B2Prdbf/hBWILyebNp0+htIjUlAEeAXgr0KfJk662mc3
         0nuweCm3u/8IVa+HFoBLSaGQyCcmqdiwnR6H9XGccf8KwfBXV26e/jub0p1P8EdvsNK1
         1s0o4O8vLlqScqmxr3U8SqBMP6Q6qxjjwuhb0GkT7UvvKhv1gJzWxLDzC0KJh/0/01aR
         FVbQ==
X-Forwarded-Encrypted: i=1; AL+hErEHwZc/OCgNihgbhIo12u/3Q0XzYTeP+kL2hTS9YsSii1ypxqTmBxiiy3u1jikle4r5WWV3+JGZzBySCNk=@vger.kernel.org
X-Gm-Message-State: APuU4Z86RiC6P1t8RwQX1rbts44w0ZhKNxvZFnE2+Md6AzpmTHSNMgGv
	WymxFmcp1kW4nCiwRVKVleTA9xYLIuWH8izUqZoTDPPV3HH27qaA0vZk0fodf2S5ufpDN85kv02
	UK6hQAg==
X-Received: from dlbsn7.prod.google.com ([2002:a05:7022:b907:b0:1b5:2d3d:de79])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:e43:10b0:1b7:732f:f18
 with SMTP id a92af1059eb24-1b7732f117emr3611111c88.11.1797299567057; Mon, 14
 Dec 2026 17:52:47 -0800 (PST)
Date: Tue, 15 Dec 2026 01:52:44 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215015244.962018-1-weihsu@google.com>
Subject: [PATCH] mm/mglru: set PG_referenced when restoring refs in lru_gen_refault()
From: Wei-chung Hsu <weihsu@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>
Cc: Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Kensuke Miyagi <kemiyagi@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, weihsu@google.com
Content-Type: text/plain; charset="UTF-8"

Commit 4d5d14a01e2c ("mm/mglru: rework workingset protection") defines
LRU_REFS_MASK as valid only when PG_referenced is set: folio_lru_refs()
returns 0 whenever PG_referenced is clear, and lru_gen_inc_refs() clears
LRU_REFS_MASK and sets PG_referenced (resetting refs to 1) whenever
folio_lru_refs() is 0.

However, the non-workingset branch of lru_gen_refault() restores
(refs - 1) into LRU_REFS_MASK without setting BIT(PG_referenced):

	set_mask_bits(&folio->flags.f, LRU_REFS_MASK,
		      (refs - 1UL) << LRU_REFS_PGOFF);

As a result, for any recently evicted non-workingset folio that refaults:

1. folio_lru_refs() reads 0 instead of the restored refs count.
2. The next folio_mark_accessed() (either from a subsequent read() or
   from folio_add_lru() on a page fault after commit 6cbdd9726fb5
   ("mm/mglru: use folio_mark_accessed to replace folio_set_active"))
   invokes lru_gen_inc_refs(), which sees folio_lru_refs() == 0 and
   wipes the restored LRU_REFS_MASK back to 0.
3. lru_gen_folio_seq() places refaulted non-workingset file folios into
   the oldest generation instead of the second oldest generation because
   PG_referenced is not set.

Set BIT(PG_referenced) alongside the restored LRU_REFS_MASK bits via
LRU_REFS_FLAGS so folio_lru_refs() returns the restored refs count and
subsequent accesses advance it properly.

Fixes: 4d5d14a01e2c ("mm/mglru: rework workingset protection")
Cc: stable@vger.kernel.org
Suggested-by: Kensuke Miyagi <kemiyagi@google.com>
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Notes:
- Based on mm-hotfixes-unstable / v7.4-rc7 (also applies cleanly to
  linux-7.3.y and linux-6.18.y).
- Uses set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS, ...) rather than
  folio_set_lru_refs() so the fix backports cleanly to 6.18.y and 7.3.y
  stable trees, which predate folio_set_lru_refs().
- Kairui Song's MGLRU-FG series in mm-unstable replaces this block with
  folio_set_lru_refs() for the next cycle; this minimal fix is intended
  for v7.4 and stable kernels (6.18.y / 7.3.y).

 mm/workingset.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/workingset.c b/mm/workingset.c
index 1504f91..d07acac 100644
--- a/mm/workingset.c
+++ b/mm/workingset.c
@@ -329,7 +329,8 @@ static void lru_gen_refault(struct folio *folio, void *shadow)
 		folio_set_workingset(folio);
 		mod_lruvec_state(lruvec, WORKINGSET_RESTORE_BASE + type, delta);
 	} else
-		set_mask_bits(&folio->flags.f, LRU_REFS_MASK, (refs - 1UL) << LRU_REFS_PGOFF);
+		set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS,
+			      BIT(PG_referenced) | ((refs - 1UL) << LRU_REFS_PGOFF));
 unlock:
 	rcu_read_unlock();
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

