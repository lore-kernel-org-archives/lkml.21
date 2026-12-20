Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797767330;
	b=0N4CQKCcCb5tASz8blDu6rta/dctxiN+DPyke15xoS7nKSwHa7cZlMexjSEdr4LhNZ8D
	 Be8I1ap1e8IKVAKd3WqxymsAmOu8FeSqsCiqQeXM6I1fOxdEpOUrRFntb6Q+//TAiynLY
	 PHCWPjD+ZcO5pZvTESOYGojgHZ+kVTtXSr/yYXzmGbAPriqJEn0Ac0mzF1rd5qMwTCTvH
	 ydKEtgszoHIzy3MQKn05NnyxMCjjvCk8dZ9zTh30IVjL+HekpPIoMePISUCbTLLbwhSOy
	 EtJd/6yQ9vjjlJ8iyG/Groav+SByc+DG0Fj19+1GEBtOQG4v/A6EqOKF4LEVvj0G94g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797767330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZTXYyEIXMaNkraeiX/FOG4Q+VpnusvdMC1opNbFy5yE=;
	b=luo+Z5A44HfVy9/1ysYF9oAUVZ5A/EvLhGgFX+OsOij3zUwEL1TDVGZF79wxaecG0heY
	 WBKmBiar5Z7YQxKand7ckdIS6cTuXIz9EZo4YS0xquWu6DoJM2fflFNevTwyhzpi6xPKo
	 Y7sHSj+nre7It4O7bi5lEhJWH1nKP0STkCUECHR63aIZIL5YHRazrFm8vJVkFVTGJCuhS
	 QMYnfWQzHmNILamjCRTjuLyrzeP+jVIROhcC1XV7THFNXuHcEiD/itREG/OkSR3wE5i6W
	 Arb3xYHFl/7jC4z40XAdV525DFd5GvzrrMySWKuWjB0tt96AtC/xdpzpJA8BbNrX/Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CsU6dkgE;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAED1606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAED1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CsU6dkgE
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f5675d6bc8so20854385ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797767329; x=1798372129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZTXYyEIXMaNkraeiX/FOG4Q+VpnusvdMC1opNbFy5yE=;
        b=CsU6dkgE8Dy/5h/EPNIhau3eOZGCAIaufCK2uq1ndlOP+5uW+enbtMzQexckhg+MnI
         wDJWPLJnIoPQQkYwUgLW0iLyAbjYlFWRR52ofGhk06rLwurypkszsViQ+x0AlnGOWUvj
         77bu9MHM10O/pHkbF3EN3Zt5Jw97+sxdIqGNVnTiJryQd6mKfFpe/cYgp3r5nq6L/VzH
         Jleu3N1O2kOrHlKvP7R4EtQvUn0d/OPmYj/34tc9j+UfPKy+4igAEH4Ub4PEqU4YXINW
         3IR4mzx7T8SL7zJeVJ9MPRU6SKrXMQOq3cE0t3HlVex0+kWSjQBnd0PYWGH8y5jWSfak
         8sUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797767329; x=1798372129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZTXYyEIXMaNkraeiX/FOG4Q+VpnusvdMC1opNbFy5yE=;
        b=N443jC2EcXvKOf0fnxBY3xB2xTn/6/ph0lSSqBC4ePxC2rrlbRV6xB8TACeu7tvaSh
         KUbcmND3SiC+sN7pY7TPmOTaa5M6OtS1GXWruX5gBJYJTr9oHkm8gatypy9l3P3rFUnX
         Eu0FBFPiPuS04j2rrA//+0/hnU9lJqdjJp0r2iyCmttgxEI1VEJ4iYN1B6ma7Pbx2iwF
         JMOFOoKvhavG98Y05IUVd74q0sGeg3FjIqBAhXYiO7Xqha5Dwh2DHkJdJ8KTNs5JWZc/
         iQVHeGSBxqpkh53Qoi+AVzpCsXUpNRVY3iZq1DqJOi29Qww/lDpdXxSKiws7odJKYCTe
         iZlg==
X-Forwarded-Encrypted: i=1; AL+hErGWUbO4GHM7Bq0KXQDkYbqljFojNTpCFVmppqTBJYzBamJDE44+XD8mTiFHGrJU/ml7UPlmIJa3rZeHG6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0Kx9T0DeF1lPtayWaz1ww5qPzuhWIdH/uD2iWnls9HFPWuB7h
	G4B//mPBZe9AgDpspiDctPQEY2qO+5tXGXX7AoMCWKd3kW6XtMDWyuSJ6kiCsFPwALOa0lV3y0G
	F+uXd3kU=
X-Gm-Gg: AZFdTZdUwJnIANndBY/ZPitKkNO49vaIHxvHBMf5AjgH3CVEZFMgMfmt7UQWOGUzqjq
	cR/O5rS838GRtyb5gTDWt3diinin7YbSaOgWrd3VTGEV9oP0JfYU9BpQx8f3K+DvWq4Ftly+Xe4
	wZeLdxsMEfrqk0s4GQyhh7J9PZ6imdpN0o0/7c08SWy34v85VBSuw8tYTNRcJJfC57BnVvIRcoo
	AhQxsbMwEjL606RQ0w/+jpRyJmwtw9oSnRWAG2zPTOUfisLBULpsEMkRxPSRo7OWkGCibU4U7fU
	65enYWC+ay05XH2rVJXC/v8fuZ7NAon8/ThEVwsElmXpWHS+fJAXshqlWVefEh2ijWuMmBvUdg3
	E0DautXBDJU33qDqjUgfCoVZ2McBh+zedWJlKy9yB65p8cdwaYzxqd4InyQEp43FW1n/YaTrmnC
	bLYeOPZpUO/aLjb7yjBfW05sxe+fKcqHMcWrEN7Xm/aRrUxbXSwbDGQMErFfj8dVAN9ycta14Bj
	XGRYuj5G4oYjsvgTnSkrT3//CH8/MZ6awRkomqCYibzdq64Zwewi+80wXp82M68/n/XcKzJBcTH
	Lm2uTfQdEVjXFufRtwzqpAzd1XXRXJKi3WBnP0oP+ukgYGcKqW3e6LfoI3U6nW3Ku0fvGfi9zxe
	J
X-Received: by 2002:a17:902:fc4f:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f590d50c16mr34509735ad.28.1797767328907;
        Sun, 20 Dec 2026 03:48:48 -0800 (PST)
Received: from localhost ([116.132.239.98])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72a544826sm2677455ad.29.2026.12.20.03.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:48:48 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Tejun Heo <tj@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] backing-dev: convert cgwb_release_mutex to rw_semaphore
Date: Sun, 20 Dec 2026 19:48:42 +0800
Message-Id: <20261220114842.3175722-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
concurrent cgwb_release_workfn() executions.

Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
writeback structures on the same bdi can execute concurrently across
CPUs.  Using a mutex serializes all of them: if one worker stalls in
wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
cgwb_release_workfn() workers on that bdi block behind it, delaying
memcg/blkcg teardown across the host.  We have observed this in
production, with multiple cgwb_release_workfn() workers blocked in
D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().

All operations performed by cgwb_release_workfn() under the lock act on
per-wb state or are already synchronized internally (wb->work_lock is
per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
exclusive synchronization against in-flight cgwb_release_workfn()
workers.

Convert cgwb_release_mutex to a rw_semaphore (cgwb_release_rwsem): take
the read lock in cgwb_release_workfn() and the write lock in
cgwb_bdi_unregister().

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
Changes in v2:
- Fix bogus From: header left over from a temporary git repo.

 include/linux/backing-dev-defs.h |  2 +-
 mm/backing-dev.c                 | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/include/linux/backing-dev-defs.h b/include/linux/backing-dev-defs.h
index 4f1084937315..0fc4f15a3e14 100644
--- a/include/linux/backing-dev-defs.h
+++ b/include/linux/backing-dev-defs.h
@@ -197,7 +197,7 @@ struct backing_dev_info {
 	struct list_head wb_list; /* list of all wbs */
 #ifdef CONFIG_CGROUP_WRITEBACK
 	struct radix_tree_root cgwb_tree; /* radix tree of active cgroup wbs */
-	struct mutex cgwb_release_mutex;  /* protect shutdown of wb structs */
+	struct rw_semaphore cgwb_release_rwsem; /* protect shutdown of wb structs */
 	struct rw_semaphore wb_switch_rwsem; /* no cgwb switch while syncing */
 #endif
 	wait_queue_head_t wb_waitq;
diff --git a/mm/backing-dev.c b/mm/backing-dev.c
index fad1495d3b20..7e413483ff7c 100644
--- a/mm/backing-dev.c
+++ b/mm/backing-dev.c
@@ -614,7 +614,7 @@ static void cgwb_release_workfn(struct work_struct *work)
 						release_work);
 	struct backing_dev_info *bdi = wb->bdi;
 
-	mutex_lock(&wb->bdi->cgwb_release_mutex);
+	down_read(&wb->bdi->cgwb_release_rwsem);
 	wb_shutdown(wb);
 
 	css_put(wb->memcg_css);
@@ -623,7 +623,7 @@ static void cgwb_release_workfn(struct work_struct *work)
 	blkcg_unpin_online(wb->blkcg_css);
 
 	css_put(wb->blkcg_css);
-	mutex_unlock(&wb->bdi->cgwb_release_mutex);
+	up_read(&wb->bdi->cgwb_release_rwsem);
 
 	fprop_local_destroy_percpu(&wb->memcg_completions);
 
@@ -836,7 +836,7 @@ static int cgwb_bdi_init(struct backing_dev_info *bdi)
 	int ret;
 
 	INIT_RADIX_TREE(&bdi->cgwb_tree, GFP_ATOMIC);
-	mutex_init(&bdi->cgwb_release_mutex);
+	init_rwsem(&bdi->cgwb_release_rwsem);
 	init_rwsem(&bdi->wb_switch_rwsem);
 
 	ret = wb_init(&bdi->wb, bdi, GFP_KERNEL);
@@ -862,7 +862,7 @@ static void cgwb_bdi_unregister(struct backing_dev_info *bdi)
 		cgwb_kill(*slot);
 	spin_unlock_irq(&cgwb_lock);
 
-	mutex_lock(&bdi->cgwb_release_mutex);
+	down_write(&bdi->cgwb_release_rwsem);
 	spin_lock_irq(&cgwb_lock);
 	while (!list_empty(&bdi->wb_list)) {
 		wb = list_first_entry(&bdi->wb_list, struct bdi_writeback,
@@ -872,7 +872,7 @@ static void cgwb_bdi_unregister(struct backing_dev_info *bdi)
 		spin_lock_irq(&cgwb_lock);
 	}
 	spin_unlock_irq(&cgwb_lock);
-	mutex_unlock(&bdi->cgwb_release_mutex);
+	up_write(&bdi->cgwb_release_rwsem);
 }
 
 /*
-- 
2.39.5

