Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442015;
	b=olhp62GoErAjT/T1OtUzCRKggYfW/5TWFF0hT+A9rcHJ63plLEVx1A5+L3gnPSWTdS6r
	 VpCd31+jm4MqeRIt3Jrj+9lqZdINVfbig5Q8ciq5KNPgAArcuhzuQxzkdeihZRfLsZmzy
	 CD+gw+rxH2l0VcPO9VRSH8fzByoUTlv9fbbXMm70igA9d6a68kjuUQ0SLjU81JxbrPCyV
	 cwcpKmZCDGxubQtGwqeIZq1SJwD/Ddtu4ugoz78D2qGUhOnRAd4p/PJluXl2LYZAqOmfA
	 dmlhm207klSzMuRCNUWPo64e1HhbGDCbdp/HtqUCKFioogtWhxyGNhp/y1Dl7rdfqgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BXyvyckh2nchJ4WSyBGE5o8OBCGB0fMMZnOwtKGUBkc=;
	b=06kNDok72RYBsoFcBR1dNP50Blo+2M+FPcGVfqjfmijTEUOXoivvyJTI0X0Sp2GRabuA
	 fdeMgfzWGXcSGacav0cxp1CLEcyO4LuwrOZt6+gUDBtLwgfE8qaqZyy14mDI/iCUxQJjD
	 3mYKTptxh80FVfBiWIRX1nsa0EYcFu8GuKeYQvxSEgpNzjW156HahndDeJavA8qekRGBR
	 kf5rQs/itSA9xI+hgR4SbUep6gH6yqJzrX0BHQfn6D7cWmPk6EssaQlWoMBu8cyEDqQLe
	 zlVNhJzmaWmH37T5MDq17AWyUqHJN6rfNiQd9/ubBjeqDaw+Xa2u2FtZrzBe/aLsKSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+6zfAqH;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9FF606A32D
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 03:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9FF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+6zfAqH
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b403511a3eso266140a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442014; x=1797046814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BXyvyckh2nchJ4WSyBGE5o8OBCGB0fMMZnOwtKGUBkc=;
        b=G+6zfAqHqfhn5bpD3/hTjO7Bjs6UgdPp/SoZigqBndUwX3UkE72Hf7a/NssVxpmT4+
         sXzmhlzqIAdjhSioaduwlrMJTKqacQjI04GILwee6VlL1ARARHJnU9qwhA6EHc/4+Beo
         JV70o3Z3t91mITFB9RcFVo9YL1G/idBIs37wWuadfMSPcqScJSYeT8tqtsd6V8Se0iE7
         MemDebI2VR8MupV54VSwLSqdCUsXW+QNQyWyHqE+EbfDEjUqi4rAA9yCzO6uXugMsvJ/
         WCRdm5RyS3HnHVirVIsz8Pf4IkJJAe1C1V0xksAuThKXzQBaK0jmjqVyyyBJvynLBRE5
         vVKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442014; x=1797046814;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BXyvyckh2nchJ4WSyBGE5o8OBCGB0fMMZnOwtKGUBkc=;
        b=yokg7sY4aRLmsuxy72jdfw4Mckh2tt9S885qeMsg7hmwynAIbojYcjeLrCPqupdkaN
         t8FlWeRx1eJoSXhkKpCTO2zDB4T6PhjjZH/Y7pGqdAgWi17n/RTpdo0L4TXVmVpMGxhT
         RLDmKBRpY6d2ZJylCtmS9sYQbNQdL/JbMFwqjwCnHEKi6E2MerTbyDzoPqpxyrNDwSr5
         z4BB1vcmnqwWwjDrRfdwCXNIQqzXGEgemg5rvzXZIJpN5VuEiXuqGitOEnNBjHO12MQM
         1aL9+1B1sRQqNs2wEjMebAg8oJHM2cva5ML6LXv67gCy13j8xxImhGaVvvY/VwfVhIKI
         3pow==
X-Forwarded-Encrypted: i=1; AL+hErFSnS28Vug/zsfHlrQOhy2BInOkrK0YkFa2lIyMRXnkvNrTCgdx1Nstvskm9w9NDBEaxZQhOSvpgpJxWzA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwCQK07OEaN6KSqB1uknUUNbyCx0FTycMTLcKMwoebjrAshyTu
	Y8Hapn6dNZJKVkoL0zsFU3O1/HUHMa7I8ytNhRRKqeJE2ePLumSigXWX
X-Gm-Gg: AZFdTZd7W+OXW60QWLJREdxByNJbXka5zBpTfrFi2fTfNC6gOtUUpC54xKgHI/bwCQu
	CKWcG0KymwzCUsQ3S3jaRMtu7aKOSrhgB/tE7WoSDJrpEFBGlnxVIXprxE0DOksQnd5OoRSU4Gf
	P5U5r8/uaESeHNJIF+QEYOOElsSsGDeXHmd8v2lNgw56FQeLnF3+ewFaMcJPPPOqfclP076HBfN
	bbN3TXQtPZkXUZE2s2Qe/viD/8OUJQltLmeuAPe0bnkdBHCJWbksl63w3c/7OHEQumL7BBeTbvF
	iGxATJZMQrSqqgarrrQXAF3S4ePk9gAhsKPzUIM3f53pdU0/QvAtFpdD4pWb6xLVCIn9fOF29QI
	/TjFhKVUjXMeiBgL5vTV5rUm4ZnphA8klRYC2mQVtQOm4FCptzGRZ9TuRJj5szDS524cEPdPxMI
	DJLot6qbOtCenWkfirXTqgxNNkcNchAgM4FtY52Vf281yGKsivIWS3+QABV/h4INcoOaSSTDaFd
	KpmJIto1C6isLQDBGh/BHBBlRxO1KulTbxDsfR8MClMnPQJ/b3SproknobnGhQNpCF2AJ55cVPL
	wIbCT6RmxNBoSuVc153CBhvkEqnW2jBcwSRmIWYgw8EuqSra+CeY1LOohP1qynayF+9anoNjpB/
	9sjdXuAi3
X-Received: by 2002:a17:902:e5ca:b0:2e9:6468:2005 with SMTP id d9443c01a7336-2f1e83c5bdemr26041075ad.2.1796442013955;
        Fri, 04 Dec 2026 19:40:13 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941896sm21423225ad.52.2026.12.04.19.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:40:12 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Chuanhua Han <hanchuanhua@xiaomi.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Jann Horn <jannh@google.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Barry Song <baohua@kernel.org>,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/2] mm: add try_lock_next_vma() and use it in the BPF task_vma iterator
Date: Sat,  5 Dec 2026 11:39:49 +0800
Message-Id: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series adds try_lock_next_vma(), a variant of lock_next_vma()
that never falls back to mmap_lock and skips a VMA it cannot lock, and
converts the BPF task_vma iterator to it.

In the discussion of the RFC "mm/mglru: walk page tables under per-VMA
locks" [1], Suren suggested a lock_next_vma() variant that does not fall
back to mmap_lock [2], and Lorenzo suggested modelling it on the BPF
task_vma iterator and naming it try_lock_next_vma() [3]. This replaces
the vma_start_read_rcu() helper from that RFC. Suren asked for these two
patches on their own [4], to see whether they fit his planned cleanup of
the VMA locking APIs. I'm happy to rework or drop them in favour of that
work.

try_lock_next_vma() takes the caller's vma_iterator and an end address,
is called under rcu_read_lock() and never drops it, so the iterator
stays valid across calls. It locks the VMA the iterator found with
vma_start_read() instead of looking it up again from the root. Since
vma_start_read() leaves RCU on failure, it takes a nested
rcu_read_lock() around it. This relies on commit 44926897b6c2
("mm/vma: drop mm asynchronously in vma_start_read()"), which is in
mm-hotfixes-unstable, so this series is based on mm-unstable with that
commit applied.

Once locked, the VMA is checked again. If it was detached, or no longer
covers the lowest address of interest, that range is looked up again.
If only its end moved, the iterator is moved to the new end. So only a
VMA that cannot be locked, or one mapped into a range already searched,
is missed. The BPF iterator already skips a VMA it cannot lock, so it
keeps that behaviour.

Patch 2 has the numbers. In short, a debugfs microbenchmark of only the
lookup and locking, over one-page VMAs (the worst case) on an
i7-14700, goes from 68 to 39 ns per VMA at 5023 VMAs (-43%), and
-38% to -45% across all sizes, with turbo on or off. Under KVM, a BPF
program that walks all VMAs of a task with bpf_for_each(task_vma) gets
about 37% faster at 5037 VMAs (504 -> 316 us per pass).

Testing:
 - Performance: the microbenchmark in patch 2 was run on bare metal
   (i7-14700), and the end-to-end BPF benchmark under KVM on x86_64.
   Both only cover the uncontended case.
 - Functional, on x86_64 under KVM: the BPF selftests iters/task_vma,
   bpf_iter/task_vma, task_vma_dead_task and find_vma pass with
   PROVE_LOCKING and PROVE_RCU, with no splats.
 - Stress, on x86_64 under KVM: a BPF program walks all VMAs of a task
   in a loop while 2 or 4 threads split and merge random VMAs with
   mprotect(). No splats, also with PROVE_LOCKING and PROVE_RCU. The
   iterator resumes at the end of the VMA it returned last, so if that
   VMA is merged with a neighbour in between, the next VMA returned
   overlaps it or even starts before it. This happens without the series
   too, at a similar rate: with 2000 VMAs and 2 writers, without
   lockdep, about 1 in 10000 passes with the series and 2 in 10000
   without it.

I used an LLM (Claude Opus 5.5) as an assistant throughout this
series. I have reviewed all of it, double checked the results, and take
full responsibility for it.

[1] https://lore.kernel.org/linux-mm/20261201131135.2914944-1-hanchuanhua@xiaomi.com/
[2] https://lore.kernel.org/linux-mm/CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=YRF8Qk5tWLck3uadgKFWA@mail.gmail.com/
[3] https://lore.kernel.org/linux-mm/aw_fpcuaRgHvMhpW@gremlin/
[4] https://lore.kernel.org/linux-mm/CAJuCfpEWYUfVOYKGzvRJoEsb9ny1SczEg7zkgFRMwHw=cEc26w@mail.gmail.com/

Chuanhua Han (2):
  mm/mmap_lock: add try_lock_next_vma()
  bpf: use try_lock_next_vma() in the task_vma iterator

 include/linux/mmap_lock.h |  4 +++
 kernel/bpf/task_iter.c    | 44 +++------------------------
 mm/mmap_lock.c            | 62 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 70 insertions(+), 40 deletions(-)


base-commit: 7d1a16abe4cc5dccd21e3d6262e44433a5885d27
prerequisite-patch-id: 5dff458c923da4b2ce990cf4e1f009e7043d88bf
-- 
2.34.1

