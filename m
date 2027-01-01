Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826497;
	b=1r/cBsApuWJeQxFHbu7xmAJXK3F+Ldlf3i6g6+bu8+0vprJO4m6mwrk8l4CwasnOebgN
	 7Q3trFx3v1slou9EqVJqxSJeoIiDAR3AVPbtBOlS5E3bhkG+GPI3u4omv6r9kClCBzw2n
	 t+JwLUaPpxcRpAJFxs0sWJqSEoUpmYszB/HpoKPVF9jIL8hh+C7V8vsWGnzxCSIHGd38g
	 6wAuLfL1Pu/7faQd1ywJjwLeqdVXDZyvWOrYyy49GzSQ/gzh/opE9YJnJ4x2mDcgAFEHa
	 OnMMpg3Im2gclUWUug5cZLJs/PP8QvwmJiEFTvzIdaK+vTwieZqy0zRYHLkM7XlyBxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826497;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XDZLZs6KcGF4nawwUqrAv72duBXhImF5roqigRH4gjo=;
	b=POfOaG7bNa7PVmEXy2b/SgR6kL7upAz5QuvTxVwMuvXVo6tRu8BqmXqy4K4jY4/THoj6
	 bA9WLIBwO7iwgfP5nLFh5o7b7SoR9CqfvsIQb968NLfgoAHVLLPjeJu+oOpDcdhNRNxI4
	 85YLDKSRN2zfSFWRC/T8cQZqF3EPY89JjDpRK9bbVvJFAShlYNF2nej2xgcu37EbIPk1w
	 TdoguH0DrLBCFTtP9wKy7VbubbCy22lqFDSA6Q/68ddTrewSBz2oxst5mUdcWhmW/aykl
	 uisRbmqkbJAtpLpysm7X4N8Ziz76EV67JZnCIJSmoATA111hXVJAurXYumAhfi5w/5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jujDpiM+;
	arc=none smtp.remote-ip=91.218.175.86
Received: from out-86.mta0.migadu.com (out-86.mta0.migadu.com [91.218.175.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD05606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 18:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD05606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jujDpiM+
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zmv7D0SydEYIIhOjb8dpwCEh714XOibFgHSnMGIKnIA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798826495; v=1; x=1799431295;
 b=jujDpiM+MUfMfDRcbyTa9JUVUFZZoKPup96+V6xrPmp8QozWRyh2NYV7fwwu1G2VRHzykOH9
 b9W56fwcr80Z4o1aErmsPpmXNq2n/bT7PIl3lEO+BLNJ7YLrn3vsersuY3K/K50+7wfKi16UP0i
 SnLnr1p4/VCaKWpdQMqlQnTU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 61ca6f1cd29250a1;
	Fri, 01 Jan 2027 18:01:34 +0000
X-Mizu-Trace-ID: 61ca6f1cd29250a1
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Kees Cook <kees@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Mateusz Guzik <mjguzik@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [PATCH 1/2] fork: remove the max_threads_suggested argument
Date: Fri,  1 Jan 2027 18:01:31 +0000
Message-ID: <20270101180132.2483710-1-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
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

set_max_threads() only gets called with MAX_THREADS. This is useless
because the max_threads_suggested check is just the same upper bound
clamp_t() already enforces, both are just leftovers from when
sysctl_max_threads() still called set_max_threads(), before
b0f53dbc4bc4c.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 kernel/fork.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/kernel/fork.c b/kernel/fork.c
index 67270eed6609c..00d5595d58a37 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -796,7 +796,7 @@ void __init __weak arch_task_cache_init(void) { }
 /*
  * set_max_threads
  */
-static void __init set_max_threads(unsigned int max_threads_suggested)
+static void __init set_max_threads(void)
 {
 	u64 threads;
 	unsigned long nr_pages = memblock_estimated_nr_free_pages();
@@ -811,9 +811,6 @@ static void __init set_max_threads(unsigned int max_threads_suggested)
 		threads = div64_u64((u64) nr_pages * (u64) PAGE_SIZE,
 				    (u64) THREAD_SIZE * 8UL);
 
-	if (threads > max_threads_suggested)
-		threads = max_threads_suggested;
-
 	max_threads = clamp_t(u64, threads, MIN_THREADS, MAX_THREADS);
 }
 
@@ -857,7 +854,7 @@ void __init fork_init(void)
 	/* do the arch specific task caches init */
 	arch_task_cache_init();
 
-	set_max_threads(MAX_THREADS);
+	set_max_threads();
 
 	init_task.signal->rlim[RLIMIT_NPROC].rlim_cur = max_threads/2;
 	init_task.signal->rlim[RLIMIT_NPROC].rlim_max = max_threads/2;
-- 
2.53.0

