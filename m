Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509016;
	b=TLarn8LU0Jm5JbtMqShzqqgYD4ofeo6QYMCHvRDre+HkrIIq7+jfWV6ZLTT9vhzSJTWa
	 9rBDVCwIDB/oDFyK3oZaP/zyFSJjDx4ZcSeN7HGgYtC2kvjYMofDExGInNjML4voUEmZ3
	 T6H5MD9x+Emg0YoMLb2uUgD9N/3y4rd3zmQTuXLCD6NeO1G8Ou9bFBic5tS7V+cfKZCLe
	 kqX9MHaZ1zf1uNVDc1Slkq7rT9UQKkNn0NEI1xGJ25U2K2Ou5BDL5jfbgjG1wo3vT8DuE
	 M5lM6+vge24Ggi14f5Y+Z9yRbkXmYi09Xktywts4d2lAmA4xhdMvR7j1Zlg1snK3EcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ugLKv//9rVZx567zfnbx353zzBJlb1YSaZ+Uz55k7FA=;
	b=QdE4Sx/x/w8/e524/VLHlu2TVjT7dNPUavBMLTH/RHNu1qa2Ec6ZalGW5HZNi563jwab
	 QsiCIjvOCEkSfH2LBsYEDne1hKC60kdF+WlG4HaoR3DRhr9nwrYUJMOPEP0gDnm0csoS2
	 cT/A5GeC2jgo/gKOjPDzfEGCSEgxI1GUk0NKDxVH4YXp/OCGBtJX7qQnVSGIjE8wzZc7Y
	 cFwL43zxkFrcksLiX2h0x9Nu1kqhDKzz3jj3cBUizdUrb+ruL389nj1Lv96gVhDAU4ZFc
	 4c/BJ44I+wdpGnK9HOb/uWIzoiZZSl/8PVbyhyt7aHeRJpwqSsFhetGEc0W2qKMszOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5gLDdAg;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BEC606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80BEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5gLDdAg
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b51284667cso31498a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509016; x=1798113816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ugLKv//9rVZx567zfnbx353zzBJlb1YSaZ+Uz55k7FA=;
        b=F5gLDdAgogVoz35QyjggzrpAkPjXVoMgpGxh7f8PCACpBNNGAOCM5CXrYZfjWKKYMX
         hZH6De6+N2f4voG0cfrt0n4uQ0KtCdpSuc2ozfOG7K53Hk0Votclx+SYBux5m1AwK7iI
         V6dT0k79NPzi0Jk6Ge8CeFO9OjJl4K7QNkp3E9QrWFiIW9DpozeZIPTfQkD3lOQ6xrkJ
         B2RNPr4WaCxGe6VJj1v1N1YYCL5ZPNvfqd4lD2axYbuHueN25xZTCtV/MnEGk3PWNE4M
         a1qWR9Ph9m6ydJzMxVfc9UNi4zi5hYyxhiwuonbfGufOSsPkKkNXsS5URFn3v4tfm2oe
         qwew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509016; x=1798113816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ugLKv//9rVZx567zfnbx353zzBJlb1YSaZ+Uz55k7FA=;
        b=wIu9729mW2NGs996wgCa0T9WW3osK+J+/rfwPh+e43sF4UygfwPieYT0a/Uq3BNCVv
         TUjd5kjp4qcNOwhNn/bwdQkoxxQe3fp8Z/UzL4Ko/A8bUYr0NxzgQb4St38Vh6is4B5q
         9k9jVSTpSQZMCqtpNW3o/AdfmzJglhnd8yyK7b1nMd8WMDS8q8Kwi7a/MyLe8T7fzKm/
         0MukmK7ehFM6bbWonLeRoNpaV+IAL0XUXcpylZh7bopUnXGoMogE7b3O8seAhUH92e/H
         sB9gvIfAai0qmApqHYWnM0c36sIddkuft3dKOvxXGLKW15Hud7kn2kwSNATsc2ITSi2+
         yXow==
X-Forwarded-Encrypted: i=1; AL+hErHH34679tbhVjdjKLYvGIUgBL0rKFYHPUmUgxw27Qw583yy9+xiqgHUnTif36Nq4skWhqVmI2g4klgnLks=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnuaBsv/82vRtBuL5LCFsWCwTS3qnOof8vdKIRK+69ZStgcZR8
	fp+OrZgrVG4Sei3fstecjIBq/q9zIPzik/0eKOJvInvXIzb190mITxCG
X-Gm-Gg: AZFdTZczbka5pBIkEUGXuZTx3oIq2EKHrDPJ/dNg+dTwktb8ZBxyYhl4tPPFHaKD23Z
	VLrt5zT46SDiupWEO4KM4EeEAbSk9rfpYj/hBErqLayQzzkezmbCVujTCoGWC9r9JWDGunWO4r/
	FA+3FMQrC83L4yMUckVNO3qpnD07Yw+jiTLokC2b8QubETQJ6XLeYwoMb52RqUO4WUzwm1/KhUT
	3L6+eSm0G2FWWRB3NfN+51+HP9f1VC2C7nm8wDz8w6F3A2FHJngvB9yh560Xginx44Nnx63vNh7
	+NMw3o17DwOwkxsZkm5D10y4L/lHWfTFiOaNrYdDe75evSoWHuYNVULIMdN6Xgi8sbdhOKRJKFV
	0tL0JcU1OfJ/7u3UiELpz5nWe7nyMesGbvUesLuWaDyn0NGJtU7pVPRv+T/g8o9mJUR1M8vxgfN
	iLm+MsQYH+/gFHBwUn3dlRkYjw15izltBINwByb+ZrnIEEtfWzOf5z+kb/ZeHPrgBqIN7fJ92qs
	hWrERpDNF1/ZXj4AkVX8H5yCAGHDeNIIEhHNcPFRt4k5pAUPrVtOFtieTbSTnLtTvTCfuNOoHyM
	9SE68BODG47u4bPH3QkiqvMVFBBz9KCjrs1exhRr235oIYshTpXWf5NW3XmOLLkYtZEkixjgC+/
	6Tm7JxaSK
X-Received: by 2002:a17:90b:2243:b0:3a8:9db2:a59 with SMTP id 98e67ed59e1d1-3b96f3c0d6amr2228500a91.0.1797509015725;
        Thu, 17 Dec 2026 04:03:35 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm15400537a91.0.2026.12.17.04.03.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:03:35 -0800 (PST)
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
Subject: [RFC PATCH v2 4/4] mm/mglru: update the docs for the per-VMA lock walk
Date: Thu, 17 Dec 2026 20:02:21 +0800
Message-Id: <20261217120221.4124777-5-hanchuanhua802@gmail.com>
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

The aging walk no longer takes mmap_lock, and walks each VMA under
its per-VMA read lock instead.

Update the design doc, which says the walk calls walk_page_range()
with each mm_struct, and describe the VMA lock handoff. In the admin
guide, the page table walk no longer worsens mmap_lock contention,
but it can still delay a writer to the VMA it walks: say so instead.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 Documentation/admin-guide/mm/multigen_lru.rst |  2 +-
 Documentation/mm/multigen_lru.rst             | 22 +++++++++++++------
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentation/admin-guide/mm/multigen_lru.rst
index e59621fb052f..c36e6de1a010 100644
--- a/Documentation/admin-guide/mm/multigen_lru.rst
+++ b/Documentation/admin-guide/mm/multigen_lru.rst
@@ -38,7 +38,7 @@ Values Components
 0x0001 The main switch for the multi-gen LRU.
 0x0002 Clearing the accessed bit in leaf page table entries in large
        batches, when MMU sets it (e.g., on x86). This behavior can
-       theoretically worsen lock contention (mmap_lock). If it is
+       delay a writer to the VMA being walked. If it is
        disabled, the multi-gen LRU will suffer a minor performance
        degradation for workloads that contiguously map hot pages,
        whose accessed bits can be otherwise cleared by fewer larger
diff --git a/Documentation/mm/multigen_lru.rst b/Documentation/mm/multigen_lru.rst
index b532ce961371..c0b3a8e36a4d 100644
--- a/Documentation/mm/multigen_lru.rst
+++ b/Documentation/mm/multigen_lru.rst
@@ -118,8 +118,8 @@ generation when it finds them accessed through page tables; the
 demotion of cold pages happens consequently when it increments
 ``max_seq``. The aging uses page table walks and rmap walks to find
 young PTEs. For the former, it iterates ``lruvec_memcg()->mm_list``
-and calls ``walk_page_range()`` with each ``mm_struct`` on this list
-to scan PTEs, and after each iteration, it increments ``max_seq``. For
+and walks the page tables of each ``mm_struct`` on this list to scan
+PTEs, and after each iteration, it increments ``max_seq``. For
 the latter, when the eviction walks the rmap and finds a young PTE,
 the aging scans the adjacent PTEs. For both, on finding a young PTE,
 the aging clears the accessed bit and updates the gen counter of the
@@ -163,11 +163,19 @@ An ``mm_struct`` list is maintained for each memcg, and an
 ``mm_struct`` follows its owner task to the new memcg when this task
 is migrated.
 
-A page table walker iterates ``lruvec_memcg()->mm_list`` and calls
-``walk_page_range()`` with each ``mm_struct`` on this list to scan
-PTEs. When multiple page table walkers iterate the same list, each of
-them gets a unique ``mm_struct``, and therefore they can run in
-parallel.
+A page table walker iterates ``lruvec_memcg()->mm_list`` and walks
+each ``mm_struct`` on this list one VMA at a time, calling
+``walk_page_range_vma()`` on each VMA it locks to scan PTEs. When
+multiple page table walkers iterate the same list, each of them gets a
+unique ``mm_struct``, and therefore they can run in parallel.
+
+A page table walker holds the per-VMA read lock of the VMA it walks,
+not ``mmap_lock``, so a writer to an ``mm_struct`` only waits for the
+walk of the VMA it modifies. It skips a VMA that it cannot lock
+instead of waiting for it, and a later walk may age it. Within a
+page table, it hands the VMA lock off to the next VMA in that table:
+it locks the next VMA before it releases the current one, so the
+page table stays valid.
 
 Page table walkers ignore any misplaced pages, e.g., if an
 ``mm_struct`` was migrated, pages left in the previous memcg will be
-- 
2.34.1

