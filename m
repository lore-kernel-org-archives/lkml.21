Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546701;
	b=QG3yai+wwafzxfyxpYZO2AK0ShsWL0D2ByvjV277+xa5xVwvQjVkQZxm4RGb5/cGX7XE
	 L2olbGY/21daPQQr5ujyCnD154q+pVux4fxImiUoHUg0yqoNy/2ALZobCqHp+ySZt0WlH
	 Q5SR5+BJCwJdVJfFnWxS0XfTIiGNssYxtirAPhZ5W9qBtiWWG2Q9cL9yvJFC3Zrd5G3zB
	 4CFF5xu/68ULjGbu/qiTW9UHUd3gTmm7XpguEAlBZfZOx9Ht41x59ytqdRzBSf4X+eb1M
	 opaNqQWG0Jn4py6S2AZ6LW+AVtGfmUUBhOLDh32FPJYOj2YY+s2NiD36kT9I7HGh7sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Ed2g3GK0eUMOtDgY7eJq3C3Y8uD2QyNQ/7X/ziEGZZg=;
	b=cU9/Oq4cb7Cf73i/BxA8uK0g4+2yEkWFyWqDm4/EthX4sK4tk6+aKjib1XR8skPZuoB0
	 ZglC4PGis9JJpf7hrXF0SA7ws6n7lamQ69VpaBQ1XX7UhaJPZXCJawn/pBcx51QqbfVPw
	 dcltIW4MCkKUahzd8WmI3CeI/MzH/GTSvHWtOhjPibA9OdmL50Cxfg1MCehQxM6X4Kucm
	 QsSq32nG6NF8rGqzLsW4MYlIA1jsk/q/Pll8pSWxT+QqQRTvl1Tpu2Ugz46I7zBgCeqLY
	 qrG+VTu6MZIrRsvSyb7h4GiNxh9yu/SV8COWQLhW/23xJUz72P6eP/Ko9qq1HHJ1a8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=JTdeIQvF;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEC1606A680
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EEC1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=JTdeIQvF
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-560479d5bbfso13397851cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546700; x=1798151500; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ed2g3GK0eUMOtDgY7eJq3C3Y8uD2QyNQ/7X/ziEGZZg=;
        b=JTdeIQvF82x11RnYUkjHsDIImqggl9Sh/211iplydGEs8+6Pf3QOsJKmeuNEWBWtET
         ft/NuUulPy9Sx0tYGVLi1L71vCRYDriMv7ToTvb5ffGnEMtZxnZV7vNQ0umAMyzAxltS
         Bntm8Q0BRq8cVUDxNi32FUG5bNZPCvsISmcVspYi1QhSNq5FtuGHyvnaq+2v/Rqf3eK9
         6uQOq8wAT1uiiKVfQT+TAEUKjLnGxsiFpptIC6HMx28BQa1B2Y2uXsKhuQdCTK9Ch1ss
         wHCZFUjslzMFate/PyNkziOUjg7jX3+YDGh6ztW6V0JdRcEh/tbt051QEukqo2AMmyEA
         oE8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546700; x=1798151500;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ed2g3GK0eUMOtDgY7eJq3C3Y8uD2QyNQ/7X/ziEGZZg=;
        b=DuYrgCXn/l8I60+SeT8S4B31Mi1N6y11IluE31xU5fobbBeGKOPxV90LpLl7XnqKXL
         9x2Ax0ZDEFjLQPxdAkLXd6FkmrPkdIWZ1q0hg/TZgiLrR7m+FvffQl6gGJcwf8qMo0oY
         fSTtlKEpV7zSG0TPtVYM5XKUfqWnBjI1D1IyprHDhxHsgoQnJzqTDH8gQkOjN0NYMvxe
         mUd1TmtEpE3QTdisdXXEqxFOVN8xcfBY4XhEQ5O/tx3wiQXVWQdMeqvnZ5zte48OV1uS
         PoZlyCE0VOTkTvXH7Y3qyFrzXS7lkh3z/9ryYvVc5pATIssh8P44fzRX1+YoyNHYoqDd
         Wqww==
X-Forwarded-Encrypted: i=1; AL+hErG9RoK52L9Js6Lmd0FEAE6PPMdJ5YuUU3fOrZnagBRsv33wYIiBTKA4LfcCeYXXq5XOb81+UcoY84L6TL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5yD1PwMucC6aHFuzVGUUQOE2w3X/YfmSFKjL4V2e/GS71HSUB
	sUjjZFHeIKdQX8UKvViyVT5OuCnnnGWlBRqQhoKQ+HOUS0rabM+6dNtUb1i3qD3SbYc=
X-Gm-Gg: AZFdTZcZCRj8VY48hECSFL5zSZ9vwYMEohAzRU6mxdQziwGJRiIShNrAIN2+lZkjvPa
	z4a6/cGfYzFqUS30qr80RaqgLFxVB87ojrvf2je9LSErftLavAdOWifcSu4xveebT93a1mgAy9S
	3uqx2mckGMsrizXtrChkRZowbL7ufXFor3xILrngnQJqLNy43AXLxxKhjXXWoFT4PFl2PKOXZ7A
	BEZcQScdqMYwGZwyFWl9b/JXWk+sKXT3XPXg4xk2Jh2jOZeh4EcmtT0n2N0AaDFh2XqCugsLiV8
	2DtHT1jiwi3s5H1RX/USb3RmZdKWNlX9vxqTmR/WMPQ/Q8brHWZnMzxOBH4I2rPG1Jslh6tzAB4
	9WGHzWjhym1SpVWqov3E5+PjZDEoNx6aGU/GKH+4XnW+camq9Ni1NMcUrtZsOT7zWwAoeP5LqnO
	4N96QA9U1DIKwKX7oVQApSlRuGz8tLxoKli8zB+wHE/gaWmU5SFdrvv7QBTh7xYkZrQ0e1LyA/o
	fhkyKtCbNZxA5+35amkmE816WUphF81Ql3FuAnI5cvBFtkgbNoV4JV6wrkPYllHZIj8zlw4N8tP
	hMPCWdN+rkQLVBNouD/nSFFCsMx722S/D/S/JbYorR3aTAsLCCrH1RVOnx+dXW4EuD/vMrVgBLM
	FzKLwiZky3xpcC0yGI+8C2zxete8=
X-Received: by 2002:a05:622a:120b:b0:560:30d5:737f with SMTP id d75a77b69052e-56050a42549mr56849971cf.53.1797546700255;
        Thu, 17 Dec 2026 14:31:40 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:39 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:21 -0500
Subject: [PATCH v7 6/9] sched/numa: scan PID-inactive VMAs for promotion in
 tiering mode
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-6-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>
Cc: Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

Commit fc137c0ddab2 ("sched/numa: enhance vma scanning logic") skips
VMAs without recent PID activity. Since only NUMA hint faults record
that activity, the filter can suppress the fault needed to promote hot
slow-tier memory.

In tiering-only mode every scan is promotion-only and never marks
top-tier memory, so a top-tier VMA takes no hint faults and stays
PID-inactive. The filter then only holds back slow-tier memory in
inactive VMAs until the forced pass reaches them, one VMA per window.

Do not apply the PID filter when memory tiering is enabled without
normal balancing. Combined mode also uses the filter to choose VMAs
for placement scans and is handled separately.

A 64-thread process in a 4-CPU VM read 32 MB on the lower tier, behind
40 VMAs that no thread had faulted on. Seconds until 90% of it was
promoted in tiering mode, in three runs each:

  before this patch    0.4  12.2  12.3
  this patch           0.3   0.4   0.5

Walking PID-inactive VMAs costs page-table walks over top-tier memory
that change no PTEs. They stay within the per-window virtpages budget.

change_pud_range() also starts a secondary-MMU invalidation for every
populated PUD before checking any PTE. That affects every prot_numa
walk and is left for a separate change.

On a host with 768 GB of DRAM and 256 GB of CXL memory, one large shmem
VMA consumed most scanning activity, while 2,537 other VMAs covering
84 GB were skipped as inactive. One stand-out result: a hot 20 GB hash
table ended up trapped entirely on CXL and drove CXL bandwidth
utilization beyond sustainable levels - resulting in a large regression.

With this series, the hot hash table ends up split evenly between DRAM
and CXL, tier residency tracks runtime load, and CXL bandwidth
utilization drops from 45GB/s (maxed) to 5-10GB/s, while DRAM bandwidth
utilization increases from ~200GB/s to 250GB/s+, resulting in major
throughput improvements for the database workload.

Fixes: fc137c0ddab2 ("sched/numa: enhance vma scanning logic")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 35819f566534..b097772ab679 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4482,9 +4482,13 @@ static void task_numa_work(struct callback_head *work)
 		 * Do not scan the VMA if a task has not accessed it, unless no other
 		 * VMA candidate exists. If a scan is already in-progress, finish it,
 		 * but track continuation separately from starting a new one.
+		 *
+		 * The PID filter must not gate promotion. Tiering-only scans are
+		 * promotion-only, so do not apply it to them.
 		 */
 		placement_due = vma_needs_placement_scan(vma);
-		pid_scan_allowed = vma_pids_forced || placement_due;
+		pid_scan_allowed = (tiering && !balancing) || vma_pids_forced ||
+				   placement_due;
 
 		if (!pid_scan_allowed) {
 			if (scan_started) {

-- 
2.56.1

