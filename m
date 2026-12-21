Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851077;
	b=P4Ze6ob3+h89pEKtuq7prxlv5mZeEDG5AYAm2z0Vu14e5SVwwQR5GsN/PBiqpqjwSpMT
	 fG8tyVtP8stFACDJ1HfESRHDIOn6+DP2ss6im6el4BvDIh753kuDJatiUcSDjbIZ+CwDa
	 U6pI97O7JZKx0UyUrHQIRrRWpipvR8F4E4wtZzY8SDQImFYZvIxQtlRFeTZ84LnPDpDcM
	 wjpeZg4Ho6T9KMwiHioVr200We3K2TfiPoZhLyfTvvmnA19lgxpWjtQ51iPem5P3yV3B9
	 zdc7Ft09pjdALlZgG6WJepTn5LBVHv01TNeDIS3Rtp5tKcJVZ/wWkRC59WITSYD/xDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851077;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4Ayg5JwVZN3Rak8eDqqkthHUvXDiXPE98fgWrR78Puc=;
	b=24nQvewTOUw/F8vv9b4npKp1SVeodHFz4/Uw4eZjs8QMhO77o0aFaEGmL9Wfq5xX4GMr
	 4bKY575lqwIzRzV1wwQhP+AVlKyqNHq6InmivmWP1MIqnasprOqfCQdnu9cvsnBQJwbms
	 LLj8BOwC3BRXwfNXeBmsOdITANO9/KKlpgEA/1pT1QouDoh2KBjBXsnFabWP09R2e4O/d
	 ugv0VxCx9wszGSH20RwV84pncaVTZ/GtX3UIQoERa54+II1SFRJfKWtS8u0KS5jVWnaRf
	 ykMgt9Za/ffZaXoO342adVm32AVD5J3l8xVg1I+Z4c/238Zmn/0phyBAT7Ohnf6csMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b="CcNo/rQ7";
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29D9606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C29D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=CcNo/rQ7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=4Ayg5JwVZN3Rak8eDqqkthHUvXDiXPE98fgWrR78Puc=;
  b=CcNo/rQ7XOiJb6yhhOkkx5niLXf8npRL6Bm98Iv9GzB20R0Uj+S3iSDz
   GjPtiS7sGuG0jbrwBt/hzDjaCghTa3LXxnDeZMpDPcMFb3bKsyAkDkOAf
   o7R1KhjGOXz9XR5X2s7HAD4pmU+wNzYaD0rL1FFjx9ZM28vZGd4ZIrPG9
   I=;
X-CSE-ConnectionGUID: yGAQbEzvSx6LN1eHq3zxKw==
X-CSE-MsgGUID: Sd5AZ2DPTiCKR5PzqZ9VOA==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,118,1794870000"; 
   d="scan'208";a="311466628"
Received: from nr-lil-536.grid5000.fr (HELO gros-91.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 12:04:31 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Tejun Heo <tj@kernel.org>
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] workqueue: Fix strict pod affinity after CPU hotplug
Date: Mon, 21 Dec 2026 12:04:19 +0100
Message-Id: <20261221110420.227055-1-keisuke.nishimura@inria.fr>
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

When a CPU goes online, restore_unbound_workers_cpumask() is called to
maintain the consistency among workqueue's affinity.
pool->attrs->cpumask keeps the pool's affinity for all pods, and in the
case of affn_strict, the affinity is restricted to
pool->attrs->__pod_cpumask. In restore_unbound_workers_cpumask(), all
the affinity is checked only against pool->attrs->cpumask. So strict
workers may run on CPUs outside their pod.

Use pool_allowed_cpus(pool) to check the pod affinity.

This issue was found through random testing. I used coding agents to
help write this patch.

Fixes: 9546b29e4a6a ("workqueue: Add workqueue_attrs->__pod_cpumask")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
 kernel/workqueue.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index 114325ec59c4..006be7830ff7 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -7233,10 +7233,10 @@ static void restore_unbound_workers_cpumask(struct worker_pool *pool, int cpu)
 	lockdep_assert_held(&wq_pool_attach_mutex);
 
 	/* is @cpu allowed for @pool? */
-	if (!cpumask_test_cpu(cpu, pool->attrs->cpumask))
+	if (!cpumask_test_cpu(cpu, pool_allowed_cpus(pool)))
 		return;
 
-	cpumask_and(&cpumask, pool->attrs->cpumask, cpu_online_mask);
+	cpumask_and(&cpumask, pool_allowed_cpus(pool), cpu_online_mask);
 
 	/* as we're called from CPU_ONLINE, the following shouldn't fail */
 	for_each_pool_worker(worker, pool)
-- 
2.34.1

