Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579084;
	b=evH/CQqmYLwtz8RNC5yzM3BESSQKPz4dk3bJh5t2p6pINJrjm58m+oHVNWW1vRIvCY9R
	 fQIddUlFJEpdYSPaivyvpdO58zx5hjllM6b+wwBb4sVsozkHEGahzsjK27d3vkE4vPiOU
	 vZBuCpF8WrteK7VoPzJpPU0TGOeKxGdTsxUKDjzzbGol7VzKpJuALIvyR1eLKaIqVAOCZ
	 17YpGXD5GutRGxFI43Lue25zmAivyDkYu72v+jmE/uBB5WPkpNokPj+ZLEf6XXeG4cSrl
	 dajvbAXcGafYWIAEqPGKnCeux0zuFhjrkikYgaR5uFS50Z3qcGtRSptqPOKtg5Lowig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579084;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xnhkUMUyX684/m1RIf5J2BZWZfkUSSON9U7qNlw5hmc=;
	b=ZRuErdipLmCaoKpu6VmeeoKmms7ShTMN1OGDK5y9COdyu6rCGih+tkBY4EU2XuBmcMKP
	 SfxOFcwzgT67kBD3gI1lFOKtwo5q08hSVQ7cZ2MYCJWiR9hSoHn6j8dzrxtzz+7GXYVSy
	 HAX5iqKjX9qK55u7xIxJPVBob4xuOWl35fxiXSIXiQ5HAQqD2Yvefcm5Y7gq6Xh17nTCF
	 dHnBN3yEqPasJXoy7QIic+sXaL67+/HL4HvnIrfEXKUquIyDgcLgQ6bp19Yp3nrwtTjUB
	 DPIZxknsooHGmV8M3YmgPLXNwonIX/BvDaeIcdSardFjjMxN9FPVk31CkskyC9kqD/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=rAlqBSbG;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 486EC606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 486EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=rAlqBSbG
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 8C65020B7178; Sun,  6 Dec 2026 09:44:36 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 8C65020B7178
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796579076;
	bh=xnhkUMUyX684/m1RIf5J2BZWZfkUSSON9U7qNlw5hmc=;
	h=From:To:Cc:Subject:Date:From;
	b=rAlqBSbG6SlRXFyz9Q9pMU729uy7VRvuAw2L5dvgSIvvN0gZbyr6Gndo31ffNfhMU
	 ZjzDfasD/Q3nJLbcy6rKSBDZheho5d9rorROPc69W2CdRZ0GjMtp1elhF1gW2ebvJH
	 OHtDsrzNtGzCrtfQvOMvKTUhX/r+9Vn1wiuaqCWw=
From: Saurabh Sengar <ssengar@linux.microsoft.com>
To: tj@kernel.org,
	jiangshanlai@gmail.com,
	linux-kernel@vger.kernel.org
Cc: ssengar@microsoft.com,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [PATCH] workqueue: Skip unrelated pools in workqueue_online_cpu()
Date: Sun,  6 Dec 2026 09:44:05 -0800
Message-ID: <20261206174405.427455-1-ssengar@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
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

workqueue_online_cpu() walks every worker pool and takes
wq_pool_attach_mutex even for pools bound to other CPUs. Repeating
this for every CPU makes the bound-pool walk quadratic at boot.

Walk only the incoming CPU's worker pools and the unbound pool hash.
The per-CPU iterator skips BH pools. The hash and the IDR contain the
same unbound pools while wq_pool_mutex is held.

On a 640-vCPU Hyper-V guest the walk took 277 us per online, or 177 ms
in total during smp_init(). The new loops take 7.5 us per online.

                               Before     After      Change
  Pool walk, 639 onlines     177.1 ms    4.8 ms   -172.3 ms
  smp_init()                  1005 ms    830 ms     -175 ms

As the cost grows quadratically with the number of CPUs, larger machines
save more.

Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
---
 kernel/workqueue.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index 803d2eb30bb3..b06ab33d7405 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -6959,22 +6959,21 @@ int workqueue_online_cpu(unsigned int cpu)
 {
 	struct worker_pool *pool;
 	struct workqueue_struct *wq;
-	int pi;
+	int bkt;
 
 	mutex_lock(&wq_pool_mutex);
 
 	cpumask_set_cpu(cpu, wq_online_cpumask);
 
-	for_each_pool(pool, pi) {
-		/* BH pools aren't affected by hotplug */
-		if (pool->flags & POOL_BH)
-			continue;
+	for_each_cpu_worker_pool(pool, cpu) {
+		mutex_lock(&wq_pool_attach_mutex);
+		rebind_workers(pool);
+		mutex_unlock(&wq_pool_attach_mutex);
+	}
 
+	hash_for_each(unbound_pool_hash, bkt, pool, hash_node) {
 		mutex_lock(&wq_pool_attach_mutex);
-		if (pool->cpu == cpu)
-			rebind_workers(pool);
-		else if (pool->cpu < 0)
-			restore_unbound_workers_cpumask(pool, cpu);
+		restore_unbound_workers_cpumask(pool, cpu);
 		mutex_unlock(&wq_pool_attach_mutex);
 	}
 
-- 
2.43.0

