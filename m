Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130819;
	b=NsB8/s7nItblYz98Is7X9UzarHa0yHQdFExEZBcbxD/PBsRXp3wB7seyrBFfpxY1OfS0
	 OzEMUGWS/8zuu1lRTPHBNoRcUTXIL65lypnaSIz0d8JCIn4xoWoVLyULybuP2i/Pd4qoT
	 XGBz9E2gncj4r8P7J3vZJXJbITlak6p1j85CPT4DeEYG+YiubSjwvKKDYf5HmpFB81vxt
	 /J0WOLzvL26kAeXWRSrIQEsBxPv0uVTqSOm3+nOPxu/Nz7t1fwB5+jQZYYs1yaaio7Koy
	 UMjOFUAZTcvkZ7KDsLh2Kgg3ps1BxEL+Ab+J17bpq0TsitkUAHoFm+v9CP15JrwuHjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2b+r4U0F9VXUGY+X+XFeC9ej2DIUz8PL3pS5Rc16ue8=;
	b=QZnEA/j3sVrvdmIM0eVrfx7BeSlRdCGbOHDO3/S0lZPPN9/fF44G052KpDXSq3MwOdH+
	 RQucKRq5VVgRL5ZQtkgPT0dc9BJC63+Nm5p72lLycb8cNs+CWFblqbfJvCnSv6TD8B2R7
	 q2KMw/ENWhrHCO9X5uSiiCxGbq75KkYnEVXHI5vzuOzaFn0LJmwWc3eCu8euWKOIrMf6y
	 l/eG8rRW04fIU6I+aeNyAXgbjaRjYT1oPeH4sGEAC5qKNVcnXy5HkahjI5r+l3cP/oeqH
	 nvswbjExIUnY2dwPZJSJM+Nx0+gtJqBXPqGYH8JzPkud6tcp3nToKYV3ar9aMud7Teg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HOlHCUgv;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD25606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HOlHCUgv
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f11b4d6484so5453635ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:13:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796130818; x=1796735618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2b+r4U0F9VXUGY+X+XFeC9ej2DIUz8PL3pS5Rc16ue8=;
        b=HOlHCUgvqOPoXNNrwodRYqYvrd97ab9gsu7LvCZvgamp+zOtAA5XQSzcIyuR3xNL1A
         n0Wny6P0zstKazawR6H3hTkgXak21R0nXhAaxJXviFYGcjsCimH6u3+8fv1Geimb5BY7
         ziSio6la6Jz4BfeJL7hdJ69FjtNWOrSsw4jRV079n0OSQzDgoNvJB29putQuiSwYhxtB
         qTuSJoygGXDuFYGmSktRP17/P/Nrs+eoRS5C57q4yQhRDjbjksOwuJmTuDGh9kdzGcb/
         N07IHVn4xqGyeUXaKVw/58s0Ur38hFDjS6XW7JT8I+ovMBXK8JScQ6rBj73k4loBk8bl
         YB9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130818; x=1796735618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2b+r4U0F9VXUGY+X+XFeC9ej2DIUz8PL3pS5Rc16ue8=;
        b=wL/g/vuYGQBUKKojmVc/oCVrJ+vy5rWsVAMBGltBQWliXYZNNdZJYqjE3PxsmOu0RJ
         dRekTZCYctqF8omgg7guonK3mUi81Wxly9VbnMT4hX4Lc3Rfoc7/qm08IV3ZYtcyReLt
         VCh6aY+K+bxFXyEPVO7Bi94Q4NuFIJYCID5S1BGhzOWva78XTZm+4ybAwVYYNyeeWd1f
         BJEgZ+66Cbd1/oq2t6SQnU6t0J9nKbjjSrkIY9b/+kMsujnMGVSTi54s9akXxwOqnfW+
         Qg6uhx49PQlstuBWIrkfc7I4EtpOioXpx9Qhh33mKQTafetviRak2UokERW+XeRtDexX
         ACVg==
X-Forwarded-Encrypted: i=1; AL+hErEg4pCdvdTWEo+NY6KLuIik4ycaCRlhkRrOKeQMlQ1VwdVKMREkW3GRGIBVmjsVl/pL5DrjfEnfaUGzPLA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lxa87i1M2lO3uCLw9ib7fSD8huqj8iHX4IdHvVVod5kNcuwHQ
	2Ryj7rmZIR0kXRrpAbqUdyO5NC3Uz4yy6El/pl3okuufiVgKKqfiue4q
X-Gm-Gg: AZFdTZcQrmZwZJHrI1dyur7EOeFTO4SCOA5CjnhNajuODbmPtRn07/8oAU+Y9G9dN4/
	WBOZRN7MTeicmP+MkZPEJip2mE5IoiT8fUcTltSj+VJb2uJ5KDMa9ti097Ue8EWjYapmkMf7Kno
	vqlzEbvzC9Z2Xd/I26qHnX7O0YNSbCcJTUKdC8DdtIdWdrR6mfabgSRjSAL6p1WfHmoU9l9GTAF
	meoX7mPH2ah3ChRo50JawJdn63jzeZywC0YnMt7NiNNwIp29QI/0go0efNv4j6F3Ziq5yY7cQrM
	J6rq7ZPGBKJLUv3oYHOJT0qB4P6eUAegInxCUdmHwZflzWPx17Lqc+TExTE8pBG4lgx83XifCKt
	7iDejXZM2Pb5mW6gTJV8gmohjF0RighAigoFNBddZq0oR8JBOagZ6bdgXG/PFVDznyheacOcVs1
	RVmffwsNKyzBIh6swWkF3+szLvU0rEp5eAI/9WRpQxybWz9uAfe4PgudIhYdPVoTBaanP4wf1MH
	Z7zm/d5xguFGtgfww4c9Up78gqM3oMcJ0QNDPv4H4IEG+wa1l8+486amWEa4BOAqdfgqMSWlesV
	myTr8KSho4NbYPx5nMFGxt7KhveHXET5+5lqxeVC24B1+yA=
X-Received: by 2002:a17:902:d2cf:b0:2ef:da10:beaa with SMTP id d9443c01a7336-2f03ef6f937mr567104585ad.1.1796130817686;
        Tue, 01 Dec 2026 05:13:37 -0800 (PST)
Received: from localhost.localdomain ([129.126.148.243])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm84313995ad.54.2026.12.01.05.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:13:37 -0800 (PST)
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
Subject: [RFC PATCH 5/5] mm/mglru: update the docs for the per-VMA lock walk
Date: Tue,  1 Dec 2026 21:11:35 +0800
Message-Id: <20261201131135.2914944-6-hanchuanhua@xiaomi.com>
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

The aging walk no longer takes mmap_lock, and walks each VMA under
its per-VMA read lock instead.

Update the design doc, which says the walk calls walk_page_range()
with each mm_struct, and describe the VMA lock handoff. Drop the
warning in the admin guide that the page table walk can worsen
mmap_lock contention, which no longer applies.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 Documentation/admin-guide/mm/multigen_lru.rst |  3 +--
 Documentation/mm/multigen_lru.rst             | 22 +++++++++++++------
 2 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentation/admin-guide/mm/multigen_lru.rst
index 9cb54b4ff5d9..5bab313284ed 100644
--- a/Documentation/admin-guide/mm/multigen_lru.rst
+++ b/Documentation/admin-guide/mm/multigen_lru.rst
@@ -37,8 +37,7 @@ Values Components
 ====== ===============================================================
 0x0001 The main switch for the multi-gen LRU.
 0x0002 Clearing the accessed bit in leaf page table entries in large
-       batches, when MMU sets it (e.g., on x86). This behavior can
-       theoretically worsen lock contention (mmap_lock). If it is
+       batches, when MMU sets it (e.g., on x86). If this feature is
        disabled, the multi-gen LRU will suffer a minor performance
        degradation for workloads that contiguously map hot pages,
        whose accessed bits can be otherwise cleared by fewer larger
diff --git a/Documentation/mm/multigen_lru.rst b/Documentation/mm/multigen_lru.rst
index b532ce961371..f7d01ca152fc 100644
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
+instead of waiting for it, and a later walk ages its pages. Within a
+page table, it hands the VMA lock off to the next VMA in that table:
+it locks the next VMA before it releases the current one, so the
+page table stays valid.
 
 Page table walkers ignore any misplaced pages, e.g., if an
 ``mm_struct`` was migrated, pages left in the previous memcg will be
-- 
2.34.1

