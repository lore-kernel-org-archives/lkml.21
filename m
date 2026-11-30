Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075580;
	b=aqdnJbR1HjPBLAvhqrrB3atTgU2LOPntAJIqCXKAc3x3hcyUSsiQpGnjEYHPKVeS/9YB
	 sbu9Y1uNWWQITZTAMXE2Erbg6OtUxQB+W+5zifNBy+70LcpCDnwtgGsGfP5jRIlq/Bxv/
	 5sVwCANEjrW3hsWnAwEiICdddOfdBGZrONjiM5ObNVEXXN8o2dd/22EeIdTImziGWnzHB
	 YicsNFvySbP72J3IwdrccoQDferGYF9J//TIm2JMp2IeVPbl7JNLIy/TkC8CtESva10HK
	 Ttqz6ynAN/fQdizWz6FqP2YOcA3fzAEmr8DzN5sb93/raqg7GeCeKucZS/LhjWYWvmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=crBbep9JxnWX4DFI4fXcJXfFHAXrJbGX+IDDGSSMoaQ=;
	b=VBLoZPHsd74fWLRA15o0701cCHdct8iBTSkqRuF7WIO1hmE9dRPfrjDgd8tDELRSZNE0
	 kPmEvyXgrq7U1QAlijJPbgJCq4aY5XzfnnfVdLh2eIl0OqgQiYQWGW0B7YsYg9znL1wAh
	 c6yv9bpRz9e6bVB7m86aHY1Xm+gleU1WOlnqTHzJ8MEAt0IJPDRpBBAw024SlP7gxPKDj
	 QHxVc8sTpgCp+HH0UKrFabKpz5c6vfkbA4yhVbkNiaPkyVy+ojCfhyjTmYfSa8m0fFkHT
	 +jcpKDpRMmIftYXmKcYf6KyTduak4Wr/MpE6W+jqP0guJytgmSsIEUHHKEoegX1T1Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wy8lvq7b;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4D1606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4D1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wy8lvq7b
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4a76f0cce5fso4909831fac.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075579; x=1796680379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=crBbep9JxnWX4DFI4fXcJXfFHAXrJbGX+IDDGSSMoaQ=;
        b=wy8lvq7b3NZxZ95jRXeGKTSvA4XUH5OhUPm8RQCuW4k9cq39OKYUs6kvSUZgKVtOF+
         1xVkAiZh8enGpOwMpL90iHed43znMMs6vyD5lEE3mNlhLihGErpC5YrzKavOWQJWWR1T
         7Nt4mM3Eda+ovwkFebDpoLd58qOXJLuarrQ6LYVNklCAVc6EEgQ3Ds2F8mNrHGMUm1gV
         ThocJpqpw0zkyErlO6dpj+NgYCjrF8yD+F82d1MU0/MgBp9BfgRu/34qI0AsNVlk9TuN
         GCCxWbJgoCUUzqlhGN854KWGGLVWo8gCvZ4yqGMHmXLopr22o7iUr0SD8U8LzjwUgykL
         ylwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075579; x=1796680379;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=crBbep9JxnWX4DFI4fXcJXfFHAXrJbGX+IDDGSSMoaQ=;
        b=xhS8x0zePnCYO6bZjJfMI7A7fQz0SUHSPdb0RWGIFlBOQK1Fsh7CMPAmUiGKNIFTP1
         LhHFNCAOPN3wcjG/6XtsQ/YICyRC6ybqO3pm0dh6CJW6q+cCu4Ne6+ulPCo/lLmGCCzf
         Ge1V4txiQ5FcoBf7LkIzm+eLDQ0mBmrBal+VGmS1f+h5nV0rLYP1VxtoHc6Jbz8y7GVV
         Tp9GY1J4jGLNBaptE7ihBd3W1mmjTtd/RXUyxNwJkS3h66kkO0xy5CZpJlvatS1t99g7
         pEGwIcvCdsiXoVSQsyteyQNBDP6yggAUadIcEJp662UM6f225BBzQSeKOFAkPRXvIc9d
         bFgg==
X-Forwarded-Encrypted: i=1; AL+hErH+OwzvGpK0irTfGZ2Ml26a4moGDmG9zykd302cGbxMVQNH8GYTM0pySIODA4QKgt3tsmr8Sd9DMxcYUsA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qwE89a1d+SerwIULuBbCU2yIt7A+b1ctxKakvYg4TZ318mx9l
	Cw8/1vb9HEImC/bOfbgFoA+QQltQY1SPMVNMG5kjA65wrT0z5bpzIxkC
X-Gm-Gg: AZFdTZd/X+rM72MxLMFGUS+jGnzqm0Bpv0TIwTXtr01zNz6RwggjmLuXKYLrH1Gfde1
	hz5I6+KLcJWzqo8H76b1Nl+tjoYtHqAu1YmRbAiJTJiBR4SX720W48IBbDcxtrfYvQt2k4zKt51
	PC/ixpMV5qAs4WfI4CgAagceIoOcMBw5J7Zuv3E02pQ+H7Ha0mlotfikzrkgYAgCkL1kF8bcT9J
	vLOAPPAbcFZLmisS6ebk9XD7Zg5ExC6kRyqBtcZ715cwSUVglWC6dKipLEgJm441el16+SrSneU
	qg10ULDem+LCbZatgzdKnlo50BCHgU+nvZso0Dv8puWAOf0oZNVwyWUdWlrAnGrVy3tvQsaEGTb
	27xZYDVZDYKTZcN1Fk3CmOasfGt6WLNp3ZHRnjrXbnbIqTaO5eF7MgkFPdVvJ00gv94vAoGWPtX
	qVvIJ3OcHpzdO6TVhipKRVXL8mEajkQdzodWle+U6tuErnuGSPaaW7OtTHCMvdcjRRR+WAjeJS7
	ypr/NDAkf4awkRPpOqywrGBQ+tN9qXuTcPGYKYOa+wqrDMXoZsN9i6q/dlKgQw6oUtvLUguTWPJ
	uOdyAaheE/MswRraWr43/lTph1DRBLTAsfsYlKyboGYEn5+zXn41+alA3qP4
X-Received: by 2002:a05:6870:20b:b0:4a6:9418:da4e with SMTP id 586e51a60fabf-4bc85bf1952mr34341798fac.60.1796075578978;
        Mon, 30 Nov 2026 13:52:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:53::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc55895b9csm27808096fac.0.2026.11.30.13.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:52:58 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Michal Hocko <mhocko@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Zi Yan <ziy@nvidia.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [RFC PATCH 0/2] Prevent demotions in memcg limit reclaim when toptier has room
Date: Mon, 30 Nov 2026 13:52:55 -0800
Message-ID: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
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

On tiered systems, cgroups above their memory limit can still demote and
count it towards reclaim progress, despite not shrinking the cgroup's
memory usage. This is so that limit reclaim participates in the
cross-tier aging pipeline, as explained in
3f1509c57b1b (Revert "mm/vmscan: never demote for memcg reclaim").

The revert notes that in the undercommit case where the sum of cgroup
limits <= toptier memory, "shuffling pages out to lower tiers first to
reclaim them from there is inefficient".

In Meta production, we have seen this on undercommitted hosts and hosts
where memcg limits add up to more than DRAM, but bursty usage keeps host
memory well below DRAM capacity for long periods. Caching workloads on
these hosts saw pgdemote_direct taking up about 80% of pgsteal_direct,
so only 1 in 5 reclaimed pages actually lowered the memcg's usage.
NUMA balancing kept promoting the hot demoted pages back, and this led
the CXL bandwidth to be completely saturated.

When there is free space in DRAM, prevent demotions from cgroup limit
reclaim. The cross-node LRU aging pipeline is still kept moving forward
through proactive reclaim, kswapd, and direct reclaim when the system is
also pressured.

Running the same caching workload mentioned above on a pool of 50 hosts,
throughput increased by about 27%.

Joshua Hahn (2):
  mm/memory-tiers: move pgdat_free_space_enough() out of the scheduler
  mm/vmscan: don't demote in memcg limit reclaim while the node has room

 include/linux/memory-tiers.h | 11 +++++++++++
 kernel/sched/fair.c          | 28 ----------------------------
 mm/memory-tiers.c            | 31 +++++++++++++++++++++++++++++++
 mm/vmscan.c                  |  5 +++++
 4 files changed, 47 insertions(+), 28 deletions(-)


base-commit: 9f004372ebeb18fdeb699f9880a0e472df90135b
-- 
2.53.1-Meta

