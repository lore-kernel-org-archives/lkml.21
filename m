Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130781;
	b=IDFzWVy1XhLqR1uzR40Bd82eauJ/Hf45H8wzw6sQo8aRFnuHnW88Z8mtZUToCsvKnBTM
	 AmISiPT8Oxh+S5NMXlNviE3jkdX08D0X2ie8/WHDx7UA0vICRCI5WG76N92yL+hkoUhjn
	 osm+oHhCXlRozCXUgKy0fSRiyNlz2BLKjfVzguJ4iIF16AjX0rnDKExVWd8/rN+bE1Uvj
	 Hr/UhNi7A2140ZO1b4XZ9FmKGCBRbcZBVv9YJwDU34Pf6bMpOyGeAPZKkDHBgNMcK7Lcg
	 yGJ891vsyj7Zq4hIoEk8/j6yxSjsKhVuVJADVM8xueFn/9g7kRUecxSTH+fLcijaT/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GJlFoRhGh2Z2PomAq5aFne2UojXY8arsgJwsheP/ALY=;
	b=F2K+pjuH4mEKf+Rx1f9CiIVEClwaveJzAPVX1YmK9SNvfVMM/NfzZTP1PWViJnEvINMA
	 MevjuNG1DMd5i9CmK+3p2N7fjexBCf5C1UT3SiZSnn3dJu4Meae5D6XrN3X2X3flCvw+K
	 oKYbd+4b7nOWyOB7ds/gKrGKaEoGBV0lJkxl/JYfbrigCkJkdjjdqH5O02ZQuGA+nN22C
	 iACvsbcnWI6rpMVPYqaWK58xgIIge/Opvamrwvbwbcw6kX5igZ0hwO1emv3vDAyJPfZ2R
	 GG0+zdoZ5fqSJI+Od+wlP5eTBnl+iGPtXjwvy6OUwbJii709gchM+eeLUbHTQI8CrPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pFmKz/U9";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FBB606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09FBB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFmKz/U9
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f09190e85fso11913155ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796130780; x=1796735580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJlFoRhGh2Z2PomAq5aFne2UojXY8arsgJwsheP/ALY=;
        b=pFmKz/U9eKYioyoedPp5CFhGW2CQ4LcV95TUTUj0djoFirc26929dzkWvHTjJPo551
         a9nUtzVe+swZfwPrw3LufO6lXN/iy9pa8Qg1NDXUqLe0E4J0Fy1QJ6O8bNMbp0tR+wGh
         XHxthcpjin1d5R3JJDs+JAW/TmbWRWC80IBQrS2yqtDFwnDilYoab+jXM8ynGarm/RWf
         ISXcVoRk45U2mtM7NGmStdnKSO5RaUtz0AmoeEYU3C3nP6/Jt5wsureSEnJrrhc+NZsk
         z+bTxyG1A5RwRuX5RfUUCt6PeIr/wGLDHbFxAc8zEQSK2mEObaJsbj1DlFKh+YZ7Q+JX
         Dr8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130780; x=1796735580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GJlFoRhGh2Z2PomAq5aFne2UojXY8arsgJwsheP/ALY=;
        b=BmtppPreYZeSDYIMENXhs9DuN9YJtSC2UV4vnysUmyIk2AmAZeKdCdVNvn7i+Ta539
         18PFfR7/VDvXXXFIFRJREnQvp9n8UQq0aH0Y46RhS19c9Sn4si1Hf1tNqoAPfEYk4+Jf
         TEQXg9wSS+KD54r31yv+WpYBqDunqhxUxNilbYxdLBGuYfrM93mklMMPcWC/RJaiErOV
         X6QPC4N+vJTdy9lreIxEK4zyx8f5SftL2EkJtnFuPD/FmwvneSq4KdPG53U5KapA4Ob9
         Q4cZ7wETNWgMcBvJLzFWO0NqYCEfXisFyYCn+KFUUGzb/5rfLMVD86Y0HugpCOGYCHXk
         gKdw==
X-Forwarded-Encrypted: i=1; AL+hErH2PuIFWgXrwxB66FxT+TlphhI32nqeJx2pc8NPCrCRT1Lo0GjkrhBUM+Ug4cv12UA2uSzn+hWygmHum34=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BA1MlTPRPJXPaNa5pO1DX4Md8tngeTUQDV9WbZ3bzZAmNLDoc
	FRVmM8vF2P76mcSJJct+Ci+6LZCJn3Ix8u0IkaRBJjKucydYAgFbcZ98
X-Gm-Gg: AZFdTZer9NmFVkcNjR2hSfZqYB3resKFutXoCu2HzkrX5M511O2Uhy1I10v5WTM3/pv
	EPnwzfzgdq8iK4lPzGaJxfutq4nXDPdv8Eu7nVrnTiHaa/rqJvmV+iryMu/ecgtHePX0iBtn11J
	fTZmrYrnaXTRmkAuDEWjWQlL7xzFcxpv/zbqNU8N2yeznAhcOeWL4Cx7i4hizzWJDHA9hssYE1Z
	26EfRSoris5fSOWlvdl+hVoL6LioQQ7rSqOWUNguXjRlOB8nyMtOzDljItTg04UxVhzADl0Gn9v
	snQAZ/cptwW8WYOakmpxkU0iVVbTziEpb6ZBq+hMZgDAcfFOhiMBi8Zwlkmh9Fj/ksqXl53xAqB
	cU24pGl3N3DgdxXdEIDuhCTZNVEDSFx7LCLfHogNb5vAKcdaaqSXxdmFPYKFUuotW6TsLFUFvzX
	U9Ga+jyWxv8kMB0rpu5vDS9wCjh5zntJBAxHRSYaLFZ3xtDYlvVHT34V25V9+kB1O3hOwZjaMsH
	y4fWd+eZDNpprFSp+vq/zOCFygwy5HmxX9Bq0jC5sQ9cKU7BDZBN1Rbt4he1d1m7mn4FFLky9CR
	KNIP+VBpK42/jUILHbgjwbLqwXfymqhfkI0CAQLdZyEY3RSijHzj/7AMcwlNG0swacTS
X-Received: by 2002:a17:902:f70f:b0:2f0:3956:3a67 with SMTP id d9443c01a7336-2f03f113631mr613118325ad.1.1796130780194;
        Tue, 01 Dec 2026 05:13:00 -0800 (PST)
Received: from localhost.localdomain ([129.126.148.243])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm84313995ad.54.2026.12.01.05.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:59 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
X-Google-Original-From: Chuanhua Han <hanchuanhua@xiaomi.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	Michal Hocko <mhocko@kernel.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	linux-kernel@vger.kernel.org,
	Chuanhua Han <hanchuanhua802@gmail.com>,
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [RFC PATCH 2/5] mm/mglru: split the VMA flag checks out of should_skip_vma()
Date: Tue,  1 Dec 2026 21:11:32 +0800
Message-Id: <20261201131135.2914944-3-hanchuanhua@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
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

In preparation for walking each mm under per-VMA locks, move the checks
that depend only on the VMA flags into should_skip_vma_flags(), so that
the walk can skip a VMA before trying to lock it, instead of locking and
unlocking VMAs it skips anyway.

Before the VMA is locked, its flags are the only field that is safe to
read. vm_area_cachep is SLAB_TYPESAFE_BY_RCU, so as long as the walk
stays in the RCU read side critical section in which it found the VMA,
the memory stays a vm_area_struct and the flags word can be read, though
the value may be stale. The checks that follow pointers, such as vm_file
and its mapping, need the VMA lock. A stale flags value only makes the
walk skip a VMA it could have walked, or try to lock one it will skip,
and should_skip_vma() checks the VMA again once it is locked.

vma_has_recency() tests both the flags and vm_file, and is also used by
the rmap path, so open code its two halves here instead of splitting the
shared helper.

Change should_skip_vma() to take the VMA and the walk, instead of the
(start, end, mm_walk) arguments of a test_walk callback, so that the
new walk can call it directly. Add test_walk_skip_vma() as the
test_walk callback of the existing walk, which the next patch removes.

No functional change.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 mm/vmscan.c | 37 +++++++++++++++++++++++++++----------
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index bc7579d47f9b..5820d6fdb452 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3361,22 +3361,33 @@ static void reset_batch_size(struct lru_gen_mm_walk *walk)
 	lruvec_unlock_irq(lruvec);
 }
 
-static int should_skip_vma(unsigned long start, unsigned long end, struct mm_walk *args)
+/* The checks of should_skip_vma() that only need the VMA flags. */
+static inline bool should_skip_vma_flags(const vma_flags_t *flags)
 {
-	struct address_space *mapping;
-	struct vm_area_struct *vma = args->vma;
-	struct lru_gen_mm_walk *walk = args->private;
+	if (!vma_flags_test_any_mask(flags, VMA_ACCESS_FLAGS))
+		return true;
 
-	if (!vma_is_accessible(vma))
+	if (vma_flags_is_hugetlb(flags))
 		return true;
 
-	if (vma_is_hugetlb(vma))
+	/* the flags half of vma_has_recency() */
+	if (vma_flags_test_any(flags, VMA_SEQ_READ_BIT, VMA_RAND_READ_BIT))
 		return true;
 
-	if (!vma_has_recency(vma))
+	return vma_flags_test(flags, VMA_LOCKED_BIT) ||
+	       !vma_flags_is_mm_backed(flags);
+}
+
+static inline bool should_skip_vma(struct vm_area_struct *vma,
+				   struct lru_gen_mm_walk *walk)
+{
+	struct address_space *mapping;
+
+	if (should_skip_vma_flags(&vma->flags))
 		return true;
 
-	if (vma_test(vma, VMA_LOCKED_BIT) || !vma_is_mm_backed(vma))
+	/* the vm_file half of vma_has_recency() */
+	if (vma->vm_file && (vma->vm_file->f_mode & FMODE_NOREUSE))
 		return true;
 
 	if (vma == get_gate_vma(vma->vm_mm))
@@ -3402,6 +3413,12 @@ static int should_skip_vma(unsigned long start, unsigned long end, struct mm_wal
 	return !mapping->a_ops->read_folio;
 }
 
+static int test_walk_skip_vma(unsigned long start, unsigned long end,
+			      struct mm_walk *args)
+{
+	return should_skip_vma(args->vma, args->private);
+}
+
 /*
  * Some userspace memory allocators map many single-page VMAs. Instead of
  * returning back to the PGD table for each of such VMAs, finish an entire PMD
@@ -3421,7 +3438,7 @@ static bool get_next_vma(unsigned long mask, unsigned long size, struct mm_walk
 		if (end && end <= args->vma->vm_start)
 			return false;
 
-		if (should_skip_vma(args->vma->vm_start, args->vma->vm_end, args))
+		if (should_skip_vma(args->vma, args->private))
 			continue;
 
 		*vm_start = max(start, args->vma->vm_start);
@@ -3826,7 +3843,7 @@ static int walk_pud_range(p4d_t *p4d, unsigned long start, unsigned long end,
 static void walk_mm(struct mm_struct *mm, struct lru_gen_mm_walk *walk)
 {
 	static const struct mm_walk_ops mm_walk_ops = {
-		.test_walk = should_skip_vma,
+		.test_walk = test_walk_skip_vma,
 		.p4d_entry = walk_pud_range,
 		.walk_lock = PGWALK_RDLOCK,
 	};
-- 
2.34.1

