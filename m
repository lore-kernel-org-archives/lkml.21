Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708218;
	b=xdOm9wJFbF9l0d0Y9Vq6ZppYmXBYJyDI+fiV8tJ0YfHkrS/wDqEXHg3tUm8//wcBSe65
	 jTrl6VEA+6VsNEitHIiYCF5PQHR/MJZkdJgkxAFQl1eVVFGMpV6neV47IbtHiZ+xdtE8+
	 2cTctAoKZ8qMjvQReyMeym5tYAQ6ZF6+dcXh3ixgm5+HcjwIAgfUkT/sfj6hwEdaya0q7
	 Z3d1KOfFXiE9/4AW/SI+7dcb9pdcHTvxIGGMGsDfYVkgI+zZF9hpWFf5hPIfIUtuHLIDH
	 3r5XZZohGiDWyqoewYqeIy6rDeB6RQdJlXmfhoHGXOWXAxCsMLbjukocSfWV4OvqW2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708218;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZEAKhTJBVyhW8jg/Hb7Fsvq3T2/MikppGYOCCz6DwT0=;
	b=ukDrWrWzs2d3x2qDHYIxV2wuiGjjj+Z4TcAvHgtz8YAYuNEGnZC+8NFBW9OpmfEB6NFC
	 r2HvbtOwRB95qnVRLKmT581jorpW1YzVC7cSbXTGtxyEwLl+9JO4Yl0tmRqGLI4FjlD1h
	 OQdk+lck5tn9DojfZmTP3+HaFcuun43PFreGC5MAFYC9XXAWEKujnHnpuooQl5ax1rz7T
	 zD0ACXk8fMi4oMJOHmpbj9YYNbaRFRa03Qysrgxb9+re76Hh+6IO14SzO8j/F5J253NAk
	 I/a//9FvLgVLR1KDbYvu1imGbdgS/gNpiDKDtILyLOeEdeEyZ5moG7qjZveHM+/d0LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=nO43tZH0;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68585606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68585606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=nO43tZH0
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id C36EB20B717A; Mon,  7 Dec 2026 21:36:55 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com C36EB20B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796708215;
	bh=ZEAKhTJBVyhW8jg/Hb7Fsvq3T2/MikppGYOCCz6DwT0=;
	h=From:To:Cc:Subject:Date:From;
	b=nO43tZH0N/Bh7f24FgcQVsvw5jplYuf5Txq8q5gYT1PxfvF9X1Y0Q08RoHGfZUMGx
	 kS1lcfyIYzs3IZjGFJn8N50B8rnquADbG+6MqGSVZ6uIyu9U8Ia7FzQNaJlzOaFo2X
	 p2au9pt2WeC9kz8KwSO8k24UYdZ8A/78sFNnYWiE=
From: Saurabh Sengar <ssengar@linux.microsoft.com>
To: tj@kernel.org,
	jiangshanlai@gmail.com,
	linux-kernel@vger.kernel.org
Cc: ssengar@microsoft.com,
	srivatsa@csail.mit.edu,
	jork.loeser@microsoft.com,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [PATCH v2] workqueue: Skip unrelated pools in workqueue_online_cpu()
Date: Mon,  7 Dec 2026 21:36:48 -0800
Message-ID: <20261208053648.701672-1-ssengar@linux.microsoft.com>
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
v2:
- Grab wq_pool_attach_mutex once across both loops with scoped_guard()
  (Tejun Heo)

 kernel/workqueue.c | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index 803d2eb30bb3..b52b0b002159 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -6959,23 +6959,18 @@ int workqueue_online_cpu(unsigned int cpu)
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
-
-		mutex_lock(&wq_pool_attach_mutex);
-		if (pool->cpu == cpu)
+	scoped_guard(mutex, &wq_pool_attach_mutex) {
+		for_each_cpu_worker_pool(pool, cpu)
 			rebind_workers(pool);
-		else if (pool->cpu < 0)
+
+		hash_for_each(unbound_pool_hash, bkt, pool, hash_node)
 			restore_unbound_workers_cpumask(pool, cpu);
-		mutex_unlock(&wq_pool_attach_mutex);
 	}
 
 	/*
-- 
2.43.0

