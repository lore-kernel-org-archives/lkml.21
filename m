Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508989;
	b=Jo88EDw5MzQ69BOpbQCYIjS2OnvocXXQhdR5xZkN5eE/PgZHYFC34Hbm01h7Cc/nD11T
	 9hQpfkMYQHw5/gs5Jyf0Xmg901g2SXeddp7V3WZfI4Djv12px5lS6Dtw6ULkOxDWam/qB
	 0ptLuX+VnQcHFSc2bC19NRH1ogeLuzfVvgRBqwd0qnQHncXvKK9964T4+vBdq5/R726PG
	 McUeW6wp9hb1wdYRminU+JGfzOrIC4rp55kIq9DBBg5jx6OjZwyB9g4SPjPpI/nr09zFx
	 kT/t8kofbEuzbADiVine0XK3vvvFjPrOujH6LzxYknkFiQ+8BCh7JS1xWaKqQTElaJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sOwEFXcnz5rY+pzWcF+Xe+xXHHhKYzVpjDdpRvf4m/s=;
	b=hXBVta4cjtvlvMKEqs6wvMM6W53fLWcY+jFO1SRtZYvEJAutPt4tRYDASU8klV88CjNF
	 AmilwrOEFhim6yz6d3drQIOqtU4PGyZyaI9W7YZ+v7ZWwckucVG/EuEPwPi5PwwOQk42I
	 LTSTsFPWlrBIUej6liOZ9Rdsd4U4NqychfqbiqzbsrLERNkjU3OimJgV8dOgE9QBTay3s
	 kRx2CFYxDs4YasWzHvpDEtHKHXK5lNbrLk8YXN0LBLJTCv9W6GJvNikPxF3errLRQafLh
	 sB+OytUamcKmLYjROxy9kB8YZzWdBfD9OsKyN5IlBfksGg36bsJCK3fiCxDQbVWkB1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBLXHLVM;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DAC606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92DAC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBLXHLVM
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b959916493so79024a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508988; x=1798113788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sOwEFXcnz5rY+pzWcF+Xe+xXHHhKYzVpjDdpRvf4m/s=;
        b=RBLXHLVM7zM+iTC3omcYrmMP38fyDogTFniiHH/nDLBWQQwEJ7ZVf+FM/jcZb8cqnG
         x0PtTtnbgnTfRObpomTQZkQ8uUcgWlki0C3bGl8flerThBwiHtylEk3YjhztLl/eKGyM
         rY0tw92MSGCxC+8U4sCxqydWAJx1gk4EnG1bVKCsU+EpERA5L7JT1hw4J2ooqIWEbQN3
         NfDdazLJTwSvs3imY/Lho/IYYqblR6LZC0cijMgP6gWDsRx7Jbdp2Qynn7GyDo+NNjme
         zh7R+Hmk3T6DKoQkB/JtpPj5pujFsyu5zEOP3W2YHGy77ZyHXs/rf0ryPuPWBAjiBBaz
         ZarQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508988; x=1798113788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sOwEFXcnz5rY+pzWcF+Xe+xXHHhKYzVpjDdpRvf4m/s=;
        b=gcs07rGXY96twb1ZKMWiZ10dIxl5/Y727L5SabGhnx87M9/TN8c0/B6PJKmey2xfPH
         tcEzy6pWhaiMhtxkhndsbU5dJ+6Tustkt0YCn97wwQ58eVRpeOLQqX/7zc8O3oZ0Gqym
         sFBiS6ZazolCGPPCPiWMU5wjB8vHPF5G/s/9sqtZFi0LGrWpmKkLZndnkKbDCb3kXv5t
         6esaOebdo0wM0buTDHyePozRBalDkY0Z1YBKgGorkCT36lpSZ3vp3Z74qZwez5I0azLM
         PzFOpCc8u+0TO8dzDaP5ONosCU6q42zhipahn3ZREhR1V3bBsUKRSEWGgJbCgUFmpftm
         8tzQ==
X-Forwarded-Encrypted: i=1; AL+hErF1WC/wIJ7pMdq3Z9bB/osDtKllrwddZhkAJHV73b4PYQ9mzP6i546CvpK9VwjHoAqlG+cgELQAP+afx/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzqFWDCQdcsjFy3LHmBUAuQMP+ItPSZeCaCEkyx8xdb7lhx6Qq
	i3IFcgu2WGVfAB9dYmoLcqA0DWFImm88LzNbcM6TRH1oOOyZXJDqL7+y
X-Gm-Gg: AZFdTZdLx75CAHbbzxeQc3gTlBMM74QRzAjlJ8AR3gPUds5MmgMaKPybM/wihs2lk5I
	fhROwThP/xVoa+bgpubatrvL4vSFfzozWXVhPq4EB/WVRaasQ/pJQs8wfnUlwh+jk0TmiA/b0F9
	Obvs/T+sGRLXW9WEr7ZoGPDKP/KSgwKkddvncNvWk1PTTM/gj0qz5ZiLMt8tUnh1K29EnoMv4c+
	DxHU0IBRHK5EZFiUVcbDf/mjZkm5WhsJOujR6CpImJvsTdYwLo6+LmGFJAaMsEVfqf7PKSn4142
	AL+lT5VXHmRfnUyomTgKLoaXvWGyFm8ugHYTfnBNQZ5HamuhB6I59ZJFJjnrTo2Mtc5HWVkWzMF
	bu9UWbOm6BDg120yc1ZgGh1+QsIVIH0tyqGqfUaxg9C/p8xapedsVmvZ2Kj8jfumQFX1LT+OJTz
	7bJRwmhs1bFzWUa2gsgk+fkme2LhgZMb5Or1TBxK0QHtR9ETtrHTJy8JXiG6S27hTgCCYP4k9i6
	qpvQ5WuMpngeAG33mEjx4pqtXh6QESDGxDa9s+OsHqTkpPyzSsbLLvBbJYnRj9MXmG05mSyRzJR
	O2R1q0fk5pi8x6L5qOzAEoD0/9bRXNQvelVZw+FKvpAptiJW5y2Yn8WRLc4gO5J1JC9CnNoksvj
	P4C/t2NDM
X-Received: by 2002:a17:90b:35c7:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b970027898mr1999335a91.6.1797508987717;
        Thu, 17 Dec 2026 04:03:07 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm15400537a91.0.2026.12.17.04.02.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:03:07 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Chuanhua Han <hanchuanhua@xiaomi.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Zicheng Wang <wangzicheng@honor.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 1/4] mm/mglru: make should_skip_vma() take the VMA and the walk
Date: Thu, 17 Dec 2026 20:02:18 +0800
Message-Id: <20261217120221.4124777-2-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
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

From: Chuanhua Han <hanchuanhua@xiaomi.com>

In preparation for walking each mm under per-VMA locks, change
should_skip_vma() to take the VMA and the walk, instead of the (start,
end, mm_walk) arguments of a test_walk callback, so that the new walk
can call it directly on each VMA it locks. Add test_walk_skip_vma() as
the test_walk callback of the existing walk, which the next patch
removes.

No functional change.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 mm/vmscan.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..fbd087f664e6 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3677,11 +3677,10 @@ static void reset_batch_size(struct lru_gen_mm_walk *walk)
 	lruvec_unlock_irq(lruvec);
 }
 
-static int should_skip_vma(unsigned long start, unsigned long end, struct mm_walk *args)
+static bool should_skip_vma(struct vm_area_struct *vma,
+			    struct lru_gen_mm_walk *walk)
 {
 	struct address_space *mapping;
-	struct vm_area_struct *vma = args->vma;
-	struct lru_gen_mm_walk *walk = args->private;
 
 	if (!vma_is_accessible(vma))
 		return true;
@@ -3718,6 +3717,12 @@ static int should_skip_vma(unsigned long start, unsigned long end, struct mm_wal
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
@@ -3737,7 +3742,7 @@ static bool get_next_vma(unsigned long mask, unsigned long size, struct mm_walk
 		if (end && end <= args->vma->vm_start)
 			return false;
 
-		if (should_skip_vma(args->vma->vm_start, args->vma->vm_end, args))
+		if (should_skip_vma(args->vma, args->private))
 			continue;
 
 		*vm_start = max(start, args->vma->vm_start);
@@ -4143,7 +4148,7 @@ static int walk_pud_range(p4d_t *p4d, unsigned long start, unsigned long end,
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

