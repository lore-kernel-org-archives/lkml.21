Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950501;
	b=GIq4e3zbJciATkg8TMTD/6itKcI+F/bRWvZIG11YDKdSS8t+a6DAxN2Hk7NibCURPgWb
	 8Fs61aSwsdg34GuSpHmK+FLFP2l2/cy0AcI9MGzUb7EC58r8qor366sx+Z9MBy9TFIhtT
	 FM0j8d5njvXHVok2HUMSEL8S3GWe+ZGacQazgxhmFLFWWcuLxL0VX5PHCQ6euR5434LVm
	 uKcy437MsTjr1KELzLcDiDxz2acCMM8CJcSnLdDcO8tpUF18LlGf0+Ein9r0KtpvzQxCj
	 BKPUoG9xkkphOkqTANZ5bwRvkEjzQ7LfO8k6UgoaJ4ZJBswygx7CQO81x1DoenTM6Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950501;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+Gf662L3/3fu0mARt9JEOzr0Y47IjItGsBxkAOZ19Pk=;
	b=FtHqDZVfPNGzhCZhHJU14jU6jYqCTWibZ4QNHmbXUQdDVHb/e0HUzMJqt15thpix9HD2
	 mX983PiS9SiIFJOaktREkdXzybPL8YCZc+ztQDlnrG1QjvtZtS9ynGHvVzaEL7Uoh6BFd
	 SNoqvwTVI+stmSZvbkANZIJCB6iVR9IfQsgDPMTJvXQ6VcIdT7VsQ2HTTq9aDhY+I4M3+
	 7S6IoY+55fO/FPBm+B8jwRR8ezzbB6w+SPV1WFdaiYZND+SSFrAu1C8ftiZYUUUll7dfB
	 z/MOaY6Vk3ngs+t7cE9XkAKoqNJ5dmWnaL/ag7g59QVOAVCXyRWFiqEX+8p40mF2fuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=GXrOFccW;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78ECD606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78ECD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=GXrOFccW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=+Gf662L3/3fu0mARt9JEOzr0Y47IjItGsBxkAOZ19Pk=;
  b=GXrOFccW2XxFJfe1U8m516v66kcEfUKG6GvTOHeqfp4SHz8moO5XfBU6
   ALh683zFUCqU1lfcaP+Nz8UrfRYsH+uu84tUWpujGbT7gGbKeytqz5MFX
   BnOopuBvhaEpZ7XQMrD/+CpdL5/blJp/sgi/N6qFYvD3mHFwZlGmbfG+m
   k=;
X-CSE-ConnectionGUID: OHgG5OpTTBqEssYYX5mAdw==
X-CSE-MsgGUID: x4/sjQwPQTmb8hNnUpb6GQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="166330302"
Received: from nr-lil-536.grid5000.fr (HELO gros-99.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 15:41:38 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Tejun Heo <tj@kernel.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Waiman Long <longman@redhat.com>,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] workqueue: Fix use-after-free of wq->rescuer in destroy_workqueue()
Date: Tue, 22 Dec 2026 15:38:56 +0100
Message-Id: <20261222143857.389204-1-keisuke.nishimura@inria.fr>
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

destroy_workqueue() stops and frees a rescuer without holding
wq_pool_mutex, while the workqueue is still on the list, and clears
wq->rescuer only afterwards. A concurrent update to the unbound
workqueue cpumask can therefore cause a use-after-free:

  CPU0                         CPU1
  destroy_workqueue()
    kthread_stop(...)
    kfree(wq->rescuer)
                               cpumask_store()
                                 mutex_lock(&wq_pool_mutex)
                                 workqueue_apply_unbound_cpumask()
                                   if (wq->rescuer &&
                                       !wq->rescuer->pool)  /* UAF */
    wq->rescuer = NULL

Clear wq->rescuer under wq_pool_mutex before stopping and freeing the
rescuer.

This issue was found through random testing. I used coding agents to
help write this patch.

Fixes: d64f2fa064f8 ("kernel/workqueue: Let rescuers follow unbound wq cpumask changes")
Fixes: 6d90215dc015 ("workqueue: Don't rely on wq->rescuer to stop rescuer")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
 kernel/workqueue.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index 114325ec59c4..eda54f304811 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -6437,6 +6437,7 @@ static bool pwq_busy(struct pool_workqueue *pwq)
 void destroy_workqueue(struct workqueue_struct *wq)
 {
 	struct pool_workqueue *pwq;
+	struct worker *rescuer;
 	int cpu;
 
 	/*
@@ -6454,11 +6455,14 @@ void destroy_workqueue(struct workqueue_struct *wq)
 	drain_workqueue(wq);
 
 	/* kill rescuer, if sanity checks fail, leave it w/o rescuer */
-	if (wq->rescuer) {
+	mutex_lock(&wq_pool_mutex);
+	rescuer = wq->rescuer;
+	wq->rescuer = NULL;
+	mutex_unlock(&wq_pool_mutex);
+	if (rescuer) {
 		/* rescuer will empty maydays list before exiting */
-		kthread_stop(wq->rescuer->task);
-		kfree(wq->rescuer);
-		wq->rescuer = NULL;
+		kthread_stop(rescuer->task);
+		kfree(rescuer);
 	}
 
 	/*
-- 
2.34.1

