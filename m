Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591210;
	b=4bTOxBjOjKurcgAe+NyHwNSNWiuXTusMmXT4mTrwJHZDm77x/U9WnVupvuMCBAh5uLZh
	 7MAmFA3EsvxmbbpJr1QyS9XFzGOkA/CcOd5LNMKXclZCCdN5tj+ptt30kpF90jijTQ0J5
	 WuTe9cWU4cSBMZobxKWGdm8O4AsNFO0Db0Hq22KTNGvAJtCuo26yX7HPAG31N0agg1/yW
	 Yzz9dkbhLxRejCkmQ5hbrIqH3GrnTYIcAqOQkx0YCvm4L79LQocEoqUcUztzytrxrv5De
	 XxO//6OVmbFmccEA5635PWn7Pnth/a7VGJCSdxtXl6uMIgdCcmSe/u3A++ksHNKg86Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WTJUcdokoZws4PbDN0NGUKa/6fPgV2YUBTAgyulydCY=;
	b=yYsEKMuuoM9+6ugLsnXc3YIUQ8mGYrutI6hNTID1s0qtzPMTcPTaP8hPhlMsSgw6Nyu1
	 TxhqgtcaUygLHHfFy5RssuKd/tO19TafXA2adt88+iS5TXUFche8G2WmIcx6I1VyRU0aA
	 sl+bATRLQ3KH62Ha+cgmCmDvr5Y2O+Qi5XvVDI6R7CFkUFQdKipqTaFq5i0sXI5YDAsOG
	 dYvzK1NZYa+Tcg1TJB1e6BpEvwpbq2iaenewd9YpUNQ5EDPWPxwlne2pubcQSAHoW9b8y
	 xl7GINoZztbwkeALiLPn0FjHBTMvmKgvO/dDUqhA6zq1LI+8z1IFwnIVkgwvQSdE7ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7LNbrrg;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39332606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39332606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7LNbrrg
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so1658566eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798591209; x=1799196009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WTJUcdokoZws4PbDN0NGUKa/6fPgV2YUBTAgyulydCY=;
        b=N7LNbrrg8QI8CuDyUMVpIepxjgFyHqJ0QbJyART+gocm8tKEB2s71ccBE7ggt512XI
         GwWkeNvhshp6/o4/sCGdNVzjoqC0Fai62W+hMR3JfEn7Q8f7Sn/ZPGv1JZ7Le+c767hC
         H7qN+fcgD+QvvL+fU+qCP6ymU5QhkzaHunWPjnF6a7kTPjg5sWfPT264nzh3CnlxcNe9
         3/PSigOkAsh4FlsOwWnzMI29EaiyvUOGw679a/jMrhoRoXd/qyljbxzhJPCzIATO1pxO
         Gdbgrh1c03940Sno8kGfuTqU4hLODC781+8iPg0KpmuXBToZbdSGYQeAmGEE3PBGX5/B
         Fblg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591209; x=1799196009;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WTJUcdokoZws4PbDN0NGUKa/6fPgV2YUBTAgyulydCY=;
        b=Cs8MqjZM+jKoG9VId4798g/aDVHyOAnb0uMBQuSOmKOuGETRLe8gF1lFuavhBlZZWs
         oRJHbY0EjQomxv00UPrLO3Qh2EQjaRwkwnG4f6Y07x0uY1q7PvFm1yyyIdIX0Rd2WJlz
         s9i9gxw6vpBj4nRGlCMvLMpwLKqqhAfuJadTyLinP4XUVlNG8RrZRHmC/HwB+SckYVyR
         iI3vJRzeseQ6ZFk67aF/H9xH7GJIoG/LSYnKPFUi7OqvVmqJDCgyGjonUyoiSAHDtnGF
         z4FoFlcqwOqG9j0Q2zsIsXjhlNyq0Si0cjPNqlCgJQE7qWBMP8kLXe7ZY0SwCl311cnu
         VXKw==
X-Forwarded-Encrypted: i=1; AL+hErEPc3o69tl40M6DaTR0qnEvFGFhYPUwvE0q6dbUhRMNTgOzTkwP41NFcVQKtC2Jw5Fen6DnY88QWBc1Jf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSlM/gEjyplM8GlOo3EmK1OHamcy/ngLrqe0hdKIuhSb1sZPCt
	cuJfgI25tnHQvDtwTn5DWuTrqBFyUya9Fr5gJ4pJk6epP8Ivpqa/lloEfAUU8g==
X-Gm-Gg: AZFdTZfD13nOyHkRwPyp4Q2nwhnCRkB7uR+vkVYQr1zRuxrxtjB9Q8e4PeCVwthVwzU
	0zCKV5J05sjnKuVj/kkK2cDIaCnZXbjx+5/tmiwEcwBBlk5haE414GN3yiTfLNs5Sw0+pe2XPHX
	4EmVNCR4an/Vh40ZuO1fIf2qHn6Z1GPVqp5bTjTSiynYAup1ebWCFxmJYXF8j/A/x7v8dkRZooO
	Sit4dYRAc2w8eLIWUB36oaDPYyUF28s1h3vqWgTEkVvgXTOJBT/DQfN6Lu4fYcFToQ3mX/JtQc1
	EAyhht1BtdKlwIupq3/TxntHyoiJNcurw1g4f70X5GmjhAoriZJbnWhmeqCaYyx3AJ6UrLwPoDA
	ZkoAhYnnivhx4fO9BQyUgiTUt18NASZG8pBm55IrF7WhYz3dNCUT9fo9CQG7H1rdkxc1XQXlZkk
	HPCcgU2NmWSBB0Y8vVs86kkDoGef7S7J+F3EWlpLOLyTdsWlfLhnSJNUloP1HaVMwKl4zVtaWOH
	au7nCu0pydci3PIrVS8Fm/mXlgCYJxmMo5OqCtGJOadzAxvWsbnPyJmUUdNrlXU8cCaV/P+qdyN
	omBi1Ry3OwnNOoXEbzt+1w3loQ3BY/+6lHreP8EuzdtUPpzk0zvvABoK6gvAe6z6ua9P7poWk9w
	NOzA9UjQNTsL857g3hNxRZ26Q7CTkFHwsOw==
X-Received: by 2002:a05:693c:2202:20b0:38c:ff4f:45a7 with SMTP id 5a478bee46e88-38cff4f46f4mr26833659eec.1.1798591208882;
        Tue, 29 Dec 2026 16:40:08 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm101015000eec.4.2026.12.29.16.40.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:40:08 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] workqueue: Reuse PWQ_STAT_STARTED in drain_workqueue()
Date: Wed, 30 Dec 2026 08:40:01 +0800
Message-Id: <20261230004001.93309-1-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

Commit 94ff2d27fafad ("workqueue: Fix drain_workqueue() missing work
items chained across pwqs") added pwq->nr_started to prevent
drain_workqueue() from returning early when a work item queues another
on a pwq already found empty.

However, process_one_work() already increments PWQ_STAT_STARTED under
the same pool lock each time it increments pwq->nr_started.

Reuse PWQ_STAT_STARTED in drain_workqueue() and drop pwq->nr_started
and the extra increment in process_one_work().

Using a separate counter makes the original fix easy to backport to
kernels that predate per-pwq statistics. This is a cleanup only.
No functional change is intended.

Cc: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 kernel/workqueue.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index 5f46b6e7475c8..cf0e798a9d9f4 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -254,6 +254,9 @@ struct worker_pool {
 /*
  * Per-pool_workqueue statistics. These can be monitored using
  * tools/workqueue/wq_monitor.py.
+ *
+ * drain_workqueue() relies on PWQ_STAT_STARTED being incremented under
+ * pool->lock for every work item started and never reset.
  */
 enum pool_workqueue_stats {
 	PWQ_STAT_STARTED,	/* work items started execution */
@@ -283,7 +286,6 @@ struct pool_workqueue {
 	int			total_in_flight; /* L: sum of nr_in_flight[] */
 	int			nr_in_flight[WORK_NR_COLORS];
 						/* L: nr of in_flight works */
-	unsigned long		nr_started;	/* L: see drain_workqueue() */
 	struct list_head	flush_node;	/* FN: node on wq_flush_pnode->pwqs */
 	bool			plugged;	/* L: execution suspended */
 
@@ -3481,7 +3483,6 @@ __acquires(&pool->lock)
 	 */
 	set_work_pool_and_clear_pending(work, pool->id, pool_offq_flags(pool));
 
-	pwq->nr_started++;
 	pwq->stats[PWQ_STAT_STARTED]++;
 
 	rcu_read_lock();
@@ -4478,9 +4479,9 @@ void __flush_workqueue(struct workqueue_struct *wq)
 EXPORT_SYMBOL(__flush_workqueue);
 
 /*
- * Return 0 if any pwq of @wq is busy. Otherwise, return the sum of nr_started
- * of all pwqs encoded as 2 * sum + 1, which is always odd, so that 0 can only
- * mean busy.
+ * Return 0 if any pwq of @wq is busy. Otherwise, return the sum of
+ * PWQ_STAT_STARTED across all pwqs encoded as 2 * sum + 1, which is
+ * always odd, so that 0 can only mean busy.
  */
 static unsigned long pwqs_nr_started(struct workqueue_struct *wq)
 {
@@ -4494,7 +4495,7 @@ static unsigned long pwqs_nr_started(struct workqueue_struct *wq)
 
 		raw_spin_lock_irq(&pwq->pool->lock);
 		empty = pwq_is_empty(pwq);
-		sum += pwq->nr_started;
+		sum += pwq->stats[PWQ_STAT_STARTED];
 		raw_spin_unlock_irq(&pwq->pool->lock);
 
 		if (!empty)
@@ -4539,7 +4540,7 @@ void drain_workqueue(struct workqueue_struct *wq)
 	 * a pwq it already found empty. Anything slipping past the second pass
 	 * needs a work item that was in flight at its pwq's first check, or
 	 * that started between its pwq's two checks. The first makes the first
-	 * pass fail, the second changes nr_started. wq->mutex keeps the set of
+	 * pass fail, the second changes the sum. wq->mutex keeps the set of
 	 * pwqs stable across both passes.
 	 */
 	started = pwqs_nr_started(wq);
-- 
2.39.5 (Apple Git-154)

