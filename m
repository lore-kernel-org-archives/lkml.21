Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869693;
	b=q3X9NMOhP6x+B1qWt5yC8geeGBCrWmwl7EDxbMrbAOKU4IUM+KiRj6JNAHqP1TwXHmFd
	 QMlushywsorAoEtQVYp+VnDA+CSTfeUVMZxZRcdJwL6uPwnJu4ILW6BNWryum7nEiv25S
	 /Z3RJncaMEH4m7zPsNKUP/y/Xg36N0YZRoJSRM9GJqMAvmsIF6AKkGzTnRfEP3SALfrCn
	 hG+eIO0qHTEN1H/Kji4/9RGMw6m3f5nkJVu2vM2hHYs9HwHf/kbAvYme3Xwvxflx+SDMe
	 pR8r2FEmYHZdY9o/D9KkuDcdOav7/x+OZBkiAlslYj7U/4ehswCBnQY8KhXlK1YFBzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=55KJwxFrFSD4aK4B2NA97CLrlpD9LxSxxiQR1SwFTqc=;
	b=cFgf+f7XCIQICEkVV2CMdIBlOgVkaaLAkBBVQFr1gYcP2T4xcnzTeBIH2OdSoLiAsXef
	 /eydOGQKEcGYubU27oRns01HenXZFe+kr16yqQauoZC//h5J1HqQtgzf+z1rgjt3Mrp3q
	 U05CseynV4fafoXsoHctSfZtUIPIxSuYbjiNaXeaF98yP7X3jIDAc0JC4EaBBdCPvVGJS
	 it27Q95d4T1V2BgeoCLNco89sgEDqnjZjdLjxDMG8ZWGSLvLqfTfxGjruVWWSwp+kUAe5
	 ZQ0+7NhIBO4fQ2b2978wrHztBppcn2No4UhAf8AfMIHm4kZ37/K970ThXSEXKH8lfdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=eSHfvkkB;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29EC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B29EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=eSHfvkkB
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5430f70c827so14772151cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869691; x=1797474491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=55KJwxFrFSD4aK4B2NA97CLrlpD9LxSxxiQR1SwFTqc=;
        b=eSHfvkkBDFM27qELBuLhuoZ3kGPesxwtWMUZvd71o6IQZpBYtBCjN9EGheL8uuNYEA
         tcyKYXGpG6gA9gEmbOz4/xmOyz5Q2uf1oDYkqttnrBxGvowGTyuT1pnBX9dLiwSiHXYU
         Ug//D5rwTH4gryW4Vue5U+cXDzrPeUDX6CAKWCDQnptwPZsTKnT8FhkAnJXZCsmJewBZ
         M4jIlrYjI6UURFZHYpDiMD7gAEqPqQeQSJzcLCpH3/89oAT8Ok1xi/nAzgjRjntlzECa
         5c7uzmOQBw7ZeUvqV0APiBOV/iKuT0sY711b63RSeveeBPfRfUScA1R9uvpR6hYwt5vM
         hLYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869691; x=1797474491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55KJwxFrFSD4aK4B2NA97CLrlpD9LxSxxiQR1SwFTqc=;
        b=Ne+53O6hU1/ZrtnomugvW7D9at6VKZUH6lEmOHCJyVEP9gsngj1GQcWcM7noY8TuII
         AvF50byC31wYEBtvIMnlp2cmTvpiqOwivchkrAGwckBg2YwFt0juC1rVAJUKjPDCOoCO
         4RoW1p8ytJn3wbSbwqkQ6Cj9YrJEwCShkumGKEjUKdKwy91H5507jO72J9BUKx28VAhv
         Fxmo3WB4ecidA9it79KaIXWlHyaf13yf8jgJ4zOY1eGjkXFD4QsPuYmy1Ie8Qo06A7e/
         h564oHd0FQc+1nAOHHmvqij07YTfpGV2Gmb4JcvaEIB5n0rzKb7UnbjsENJmOSpN1jbx
         TcrA==
X-Gm-Message-State: APuU4Z9WtgXkcJmvANbdnd6GqLHOd4M5SEBUN8DOnFh15DzdQLIdshYp
	u2iIkF9h6Kqk/4AegHB9zAK6D/Cy77KdGJ1SbuS5PdGFeSr56eSsC4bZFHFr/y8N0/c=
X-Gm-Gg: AZFdTZcv38Z1RuWQGR9N5JQSGvufSi4TiGrX7Zj51Rz9O8MPr9rmIvM4/vUSszW5nBQ
	aaYcZbVeEzK7fvUZVXrzjNqMJuF3fLdT4IdzNzldRbqG4ilZkBgBuIfjZDCC82TkqzsV41Tz+nM
	1nZeaf/AhUepkwfEnhm4tJaXM0hA1VoN9SmP10xT4/xTUT5qwXZpro9rw0a9FXoXe3sOLAe7BJa
	pzJgfzf/74cjqhRpFfhnn+VDIQZr0VCkkYEQ4Stwfb/XV/sCGCA2pXJCKfNuAeXECMc/p2FWqPg
	aM/zof67D02Sqrdz1fCWOa9kZ9MdlqC60ciU9FiOCA63fxEabI/OEQ/bVrhzi62+Swo4OcjujAl
	rFpVXwikag5fsYuGhDe7FwjQezS7db6spBSFR3JzEWyY97S4gw7xTINIzQps0XlMbSmcuOtFZai
	XN3oXwycSB2JXxAnAdrpNbOGW4EK05pr4R2sSxe0VYLNxclcRffmARQ1UmlSYgc14TRzCyxtwBL
	hLdLdCX76/MBRrQduzFowHH03FFuRQoVxkj65Osd3RVmN9V706sKJ23EPSZSkFb5rxuADz20bi2
	TGj/aqWTBS6UhkCShlKaatb33HuWP5lB19PcCxwox+LBiS0ttG/pazFXJ+ZHpuHxv2AFUWMRwhb
	LGOfVoxYIn4RMY1JTSgKQicLZiPjFhQ==
X-Received: by 2002:a05:622a:4812:b0:55d:17e:f7e with SMTP id d75a77b69052e-55e7da7f58dmr65927361cf.75.1796869691451;
        Wed, 09 Dec 2026 18:28:11 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:11 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	shy828301@gmail.com,
	hannes@cmpxchg.org,
	yu.c.chen@intel.com,
	yujie.liu@intel.com,
	raghavendra.kt@amd.com
Subject: [PATCH v6 0/8] sched/numa: stop VMA scan filters from gating promotion
Date: Wed,  9 Dec 2026 21:27:57 -0500
Message-ID: <20261210022805.3519876-1-gourry@gourry.net>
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

NUMA balancing uses hinting faults for both task placement and
memory-tier promotion. Several filters designed to avoid unproductive
socket-placement faults also prevent promotion.

When testing fairness controls [1] we observed unexpected
bandwidth utilization between tiers. We found that numa balancing
was completely broken - starting with a recent shmem fix [2].

No other numa controls are used on these workloads.
  - no numactl / mbind / mempolicy
  - no cpuset.mems

These fixes impact the fault-injecting side (spraying PROT_NONE),
not the fault-handling side. So mempolicy and cpuset doesn't really
come into the picture.

The core issue is that the global balancing mode says which mechanisms
are enabled, but it does not describe the intent of an individual
VMA/PTE walk (placement vs promotion).

This series plumbs the scan reasoning into the prot_none injection
while retaining the placement-scan filtering.

Testing
===
We tested on an AMD Zen5 platform with 768GB of DRAM and 256GB of CXL.

We use kernel.numa_balancing=2 in production, but there are subtle
interactions with numa_balancing=3 that are also handled by this set.

Workload: two ~430 GB databases with large (separate) shmem VMAs.

Before patch series:
  - 150-200 GB/s DRAM bandwidth
  - 40-45 GB/s CXL bandwidth, saturating the device
  - request latency above 5 ms with longer tails
  - Large portions of hot memory permanently stuck on CXL tier.

After patch series:
  - 250+ GB/s sustained DRAM bandwidth
  - approximately 5-10 GB/s sustained CXL bandwidth
  - request latency between 800 us and 2 ms
  - Hot memory now gets correctly migrated to the local node.

Stable Backporting
===
Patches 1-6 form the backportable fix set:

  1. Add promotion-only NUMA protection walks and derive private VMA
     state in the folio eligibility check.
  2. Permit eligible shared folios to be promoted to a fast tier and
     rename the promotion predicate to folio_numab_promotable().
  3. Scan mappings covered by the legacy file placement filter using
     promotion-only scans.
  4. Record a VMA scan as complete when the scan budget runs out on
     the VMA's last chunk.
  5. Separate VMA placement eligibility from partial-scan continuation.
  6. Scan PID-inactive VMAs for promotion and account for placement scans
     separately.

Patches 5 and 6 are technically part of the same fix, but are separated
to make it easier to review - they must be backported together.

Patch 4 fixes a pre-existing bug and applies on its own: the scan
budget check jumps past the completion update when it fires on a VMA's
last chunk, so prev_scan_seq goes stale and the starvation check in
vma_is_accessed() keeps the PID filter from skipping the VMA.

Patch 6 records prev_placement_scan_seq at the same point, so without
patch 4 such a VMA is always due a placement scan and does not get
the promotion-only scans patch 6 adds in mode 3. Patch 6 needs patch 4
when backported.

Patches 7-8 are independently requested cleanups.

  7. Use BIT() for the change_protection() flags.
  8. Use the VMA flag API in the touched NUMA-balancing code.

Changes in v6:
- New patch 4: record VMA scan completion when the scan budget runs
out on the VMA's last chunk (Sashiko [3])

v5: https://lore.kernel.org/linux-mm/20261110150446.2452975-1-gourry@gourry.net/

[1] https://lore.kernel.org/all/20260807202059.2620949-1-joshua.hahnjy@gmail.com/
[2] https://lore.kernel.org/all/20260629163337.1264881-1-hannes@cmpxchg.org/
[3] https://lore.kernel.org/all/sashiko-outbox-207664@kernel.org/

Gregory Price (Meta) (8):
  mm: support promotion-only NUMA hinting scans
  mm: allow shared folios to be promoted to a fast tier
  sched/numa: scan read-only file mappings in tiering mode
  sched/numa: record VMA scan completion when the budget ends with the
    VMA
  sched/numa: separate VMA placement from scan continuation
  sched/numa: scan PID-inactive VMAs for promotion
  mm: use BIT() for change_protection() flags
  mm: use VMA flag helpers in NUMA balancing

 include/linux/mm.h       |  23 ++++----
 include/linux/mm_types.h |  13 +++++
 kernel/sched/fair.c      | 110 +++++++++++++++++++++++++++++----------
 mm/huge_memory.c         |   3 +-
 mm/internal.h            |   4 +-
 mm/memory-tiers.c        |   9 ++--
 mm/memory.c              |   2 +-
 mm/mempolicy.c           |  37 +++++++------
 mm/migrate.c             |  13 +++--
 mm/mprotect.c            |   7 +--
 10 files changed, 148 insertions(+), 73 deletions(-)

-- 
2.56.1

