Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394668;
	b=oF8LiXC/O+COvRtN3piKclQQPoDcyqqI1wQTwR85IBWYqLclt6qQTh7rtdV+y0R/s7nn
	 nAwRKDkVTuVk2xVzTROPIq000B4X0RqScdhVTyeFrd+OKXO8nabBQWCqmpnuxz8hUVkcI
	 kJyW8fIuDBrfS7/hMMvl79AMT5jPlV66bWPI3WmD8l64nDK+PwCLOnBHSwrBv6N/92k37
	 OBhcRo7OQtJXtXE8kMwyOrDYNC/+8FWobI004fs+oOALYUNXnP7qJUVtfDv3aH1B87Pr1
	 voRisohleuXkuEKXU9pCfAY8sqi9cHKImWaAkeLAv3BTCT7i5RL53f0kpRqY7diquJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/ZncG9HxzQD1f8Sxzl8mKyLRfwAtOQKxhepV/fdEgmI=;
	b=o1bucqbiGS0uBVaBGB2QCs3bjSo7dNpRsGMKVh7BxLTXyKmW6Nvrm7S3MAYge+asz4bi
	 FJ3l9X2RLc5FU1JThxTFEEFxw2L/lRAffXUYRbhw/R+d+KRPpk0gbdYIjIh35Ze9mnLLX
	 stt8/t+NKVbQTgzdd+RlVuafQfLnWRHsTofoWYAMuYpJSRmnP+8/Qj+1k8zsfb/XWOFU4
	 P5cZnZDabB0/indIBHeyMkfWnBfkZKb/Ic/U+cj/g2zXir/icqEhBxee/TC2ibQkny4U7
	 +qQ9oml2mZLIaXbBUDXdExAa8EwoNqCgvF/qJLw3FQ0h+nLgb1lTe45YZ/qbB7ZCRew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKVlBXHS;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFFC606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BFFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKVlBXHS
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so877392a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797394668; x=1797999468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZncG9HxzQD1f8Sxzl8mKyLRfwAtOQKxhepV/fdEgmI=;
        b=HKVlBXHSdylmgKjJma5Li3SZwpxeV9arv4AZtss0WUzh+ltZiggN5sdOQaAd0o6rIl
         AaO3Wa0Ycu68eVd8i9Z0nt0lk0eDZ3/mIDHMcVEC4dVCrxdJM26X2XyJt4ysiOVm2Epr
         efLCbcDKC4UA/qVgTW7ai0GOOAEgoBcNCqxqqMVQighi/84oFnaoqcWm6AO2LDcdKLta
         +UIiQeHTjaXuemok2CVlJO0WnPGk6EOFE1ubl7SnGjtjFgRo8RDNNiGemXtw7bfmRpfV
         7PG3iKxzHqOAg6LG2F2LLiX/hgx77DoPx03np6X35dSCGflp84DhEu80EiVFAHe++ZrR
         L3vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797394668; x=1797999468;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZncG9HxzQD1f8Sxzl8mKyLRfwAtOQKxhepV/fdEgmI=;
        b=EAzW7zchQJsijEhAgnGP4BWDdCVh0kIyyziCPkmYNi+OFUF2A2shbXXB0pw12sfm9h
         wRXcrzEQMhgrvxIxIX9BEGEt5EwNe2lenxGqwHEE+op7Xu2L5Ugx+SP3D8x109RYP71h
         Bk5qv0HFOn8vOWGPqhcG2V0slVoYG/Umf/6b37uqKpODweXsoQG28SziOrNrGbtisrUr
         6zk72KtsBYgy72oIsULyFzoTorP8EQvKtgQNE0FpTshsizRFGcQ9zEi0VXAybkyN83cm
         Eknq3bFwXI/geGqXAFySJdp/rEsfcqWplrOz9NYhJrTKCAqOQ+TbAzv4TGzF5q3WDdUb
         6rRg==
X-Forwarded-Encrypted: i=1; AL+hErF+pekh1deh2Tnmgu59KkV0hy/phMEkKWfpJG67dUcZKrXIzTdgkGBr3D1Ogx6985WuwIA879jSY5bicCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlxLclfqFcK9D48UhS6ZASSQc7FOyiA6YT5Aln0XEKJM99nIft
	RpUdKUSuJlKCM2XwJYzmQcFU0drFDhcQZGy1Xeww7FtEB7+7y+HpZQAq
X-Gm-Gg: AZFdTZceMdgsNW+flB5WWiBpKUfK0kyMVScKrU9853RzAo7hhKRnkRLThSBdszlP/w3
	dwyy5HWvBXgyrKqpTjT2hjcfYKHB9DBA9mI8aYfObd9KbAGF0T9OH8fKUL4yyxRsanMciMnXDVE
	a3ujQyZmabblaTf/ASXQRd1qx/xQImd90r4PZozn/g5pWzGZs9F08jVLIOK/sftDl+Z4ClhXQiY
	jympexwbFr15uquUdf1PFbKk8wxD99a1i762EI+5UIi3IBjWc4KxkGpuAZxUkYfCbUGVUbbWQuU
	n4Vo2ihlYRbMtUraovRoM49CuvhcrkuyZrRU+tJ/QKuf9P475gtt34pBBKoWvSK25zP/cVA9BYl
	/y+9dyGsSlVtsRaIUJT2yqdm/L5dYsEPdEO6JsQLz1EkkDSXPwngtTWjtRebXo2xHEJxIV4QMrg
	FVGEk8IgUAzBr/4uLcFG0KuiHv4b3PjMOAE2bUi5TWM3vWY6Y/H9luaC6AoE5Yu6oqpIUAv01lM
	upTU6Bt5kBnWSkAdOIOa1CoJsKCqOTfdsfOOhQs9o//3SQgCMv+iaVY/BROmgOs5gutTU0KC/k8
	MMcPBEJ+aya81spYwOYSQ1bmi6I69TGOxAllEv1OXj9i3kWgyYoj+90X2kY0KgU=
X-Received: by 2002:a17:90b:3985:b0:3b4:fa58:73d4 with SMTP id 98e67ed59e1d1-3b94ca46a63mr670346a91.50.1797394667683;
        Tue, 15 Dec 2026 20:17:47 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e36sm7146489a91.4.2026.12.15.20.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:17:46 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: david@kernel.org,
	vbabka@kernel.org,
	rostedt@goodmis.org,
	hannes@cmpxchg.org,
	akpm@linux-foundation.org,
	ljs@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	hughd@google.com,
	Alexander.Krabler@kuka.com
Cc: liam@infradead.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	surenb@google.com,
	brendan.jackman@linux.dev,
	ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	apopple@nvidia.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	riel@surriel.com,
	harry@kernel.org,
	lance.yang@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked memory
Date: Wed, 16 Dec 2026 12:17:22 +0800
Message-ID: <20261216041725.3378564-1-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Wandun Chen <chenwandun@lixiang.com>

Real-time applications mlock memory to avoid page faults. If compaction
installs a migration entry in a locked VMA, a task accessing the page
can still fault and wait for migration without priority inheritance.
Alexander Krabler reported stalls of up to 1.1 ms during compaction on
PREEMPT_RT [1].

Even with compact_unevictable_allowed=0 (the default on PREEMPT_RT),
compaction can still install migration entries in locked VMAs and
cause latency spikes on RT kernels. This can happen in the following
cases.

1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,                                                                                                                  
   which checks only PG_unevictable, can select a folio in that window. 
2. Even if compaction also checks PG_mlocked at isolation time, mlock can
   still set it after the folio has been isolated.
3. A partial munlock() can clear PG_mlocked on a large folio while some
   pages remain mapped in a locked VMA.

The series is organized as follows:
Patch 1: adds a per-task context so the migration code can detect
         when the current task is running compaction.

Patch 2: makes compaction skip mlocked folios and check for locked
         VMAs under the page table lock before installing migration
	 entries.

Patch 3: makes the mlock walk wait for migration entries it encounters
         when compact_unevictable_allowed is 0.

v2 -> v3:
1. Rework the first two patches, drop the tracepoint and defer CMA [2].
2. Retry the mlock walk at the same address to avoid double counting.
3. Drop the Fixes tags. The issues addressed by this series are
   longstanding and cannot be attributed to a single commit.
4. Rebase on mm/core.git for-next

Follow-up work
1. Address CMA migration of mlocked pages in a separate series.
2. Avoid unnecessary migration retries when compaction encounters a locked
   vma.

[1] https://lore.kernel.org/all/DU0PR01MB10385345F7153F334100981888259A@DU0PR01MB10385.eurprd01.prod.exchangelabs.com/
[2] https://lore.kernel.org/lkml/20260707125925.3725177-5-chenwandun1@gmail.com/

v2: https://lore.kernel.org/lkml/20260707125925.3725177-1-chenwandun1@gmail.com/

Wandun Chen (3):
  mm/compaction: prepare a per-task context to detect compaction
  mm/migrate: skip mlocked folios during compaction migration
  mm/mlock: wait for migration entries during the mlock walk

 include/linux/leafops.h | 11 ++++++++
 include/linux/sched.h   |  4 +--
 kernel/sched/core.c     |  2 +-
 mm/compaction.c         | 16 ++++++++++--
 mm/internal.h           | 58 ++++++++++++++++++++++++++++++++++++-----
 mm/migrate.c            | 14 ++++++++--
 mm/mlock.c              | 32 ++++++++++++++++++-----
 mm/page_alloc.c         | 13 ++++++---
 mm/rmap.c               |  7 +++++
 9 files changed, 132 insertions(+), 25 deletions(-)

-- 
2.43.0

