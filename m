Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959815;
	b=jjjSIow1Rbh6BCQzKGv58x3nJ+33cYxyiSJ+4v+j4v3NHdhDVpnimF9l73N+8n6r1idy
	 HYEWf3YZnt58/XbAU6tGxTjh10yi9mKwH509ecQii5BAxus/R1yZaNCB1qzmOtKu4UyQ2
	 Gm1yEYPAEGo2/Luh7tnmYY7YaD/9S72jxZ6gOts/Skh3UcflpVs6e2gmj4krfI9RVvJ5G
	 R1TDieBfEd5cjJS0r9HMU9rhaOifdjzr+7YAj1cPRuLGIMQJDaQKe0KhjLsFQRx70be2H
	 5KU5Qis/YLwIhMlHRUGrsPouEZtqYibmikWexYNTO6WPxkLiII14E0S3AFu4+QOsPSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yEk9gYCSQMk7MhCcEKERrDMxvCY9l7MEU3gCrm5sKx0=;
	b=OxT71DjI857H4Oj1i1GNXAMusnRgs3WWnN6sq9VtOtggcmW8EkoQ5ZMd2YF/7gTFoe0M
	 YOeovMp5Q6Pu+bEeq5+xI0WgY3K3wRi+Un0rBFfBIINFGX9gakbmUFd1Gn3P5cuCQTTrl
	 xZD7m2azeALncKfb5zjabxqMkHrDoUulaEiU39mh2hAz1VTs3DXSZ3pl18sg6pGUSFdJk
	 +ARZOnUCmBIUU2+8Jcmff7QVl36AGB0T2iIpyLIuHB3TvLD4swdhSTAhODdAYsFryeDHx
	 1BfYlIk5X3C/4RaqAJ0hQcYEGM4otH/FlAqAbkpMOCILFX/KNxkjHvu3iZ+PEBq9twA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvbF1TAU;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAE3606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CAE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvbF1TAU
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389ac2a1c91so98915eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:30:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796959814; x=1797564614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yEk9gYCSQMk7MhCcEKERrDMxvCY9l7MEU3gCrm5sKx0=;
        b=dvbF1TAULp6M90XmU336OU3eBVeuUhudrD7i4VO2Rp5ufhff+Js6+s05NiVD6/J8L3
         La9aW9uE7XZ7K89FEc74TsABQNr8K2aPhaxEb7BltI5DsmJuw0A+WP5qM3Kya/A1a6HT
         auy8KwomGvNJQ4shq2zMCTwH21VekvQOE5b2EzxNBYr+ChHbruHUTyaSCGjyr3yqNr+9
         jkF6eZq/D9SumWBHBQCsLTmYAjN57XN1JW0PF6hR8CfQX3EuhHKd4GCp9N63MO/7vXMq
         Kbx1khGSuNVouvYQ02+Izf04+hAVJxG4ts4CaD/EZ5mfZCNla/SKWTlwyyr9z3SSRYrT
         g7wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796959814; x=1797564614;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yEk9gYCSQMk7MhCcEKERrDMxvCY9l7MEU3gCrm5sKx0=;
        b=noFOJaAOBVm+3wMOkEfmsE1Wqja2wo9HwwIkLTZXK7pFNDgt2ioXmAYsjB/Zb19JWp
         rr1agjKEAPLB8g6xrXkZHHrwPUdstTlfV4AWef4sBfGwzn6XKKh8cOcyr+8ZwewGxaeu
         mR3+2dnSJrE0ZfHShJE6eqcby+V6D/Zkpx5bkKJiXXB8Fh6SkYJyd8g7KKfOr67vLEif
         MQJw16q/DJwd/8vv+Z1GxFGjlRK181feP8aj/Wsj1ML6HF2ZEgDuJntLNmfo1x+yeMx+
         H3Lgar6s8QWVcNoUuLTG5BFIY4CM8YYOVCtmL3mqffGwywSxdX8wGZpuY7Vb322ImeQR
         8UbA==
X-Forwarded-Encrypted: i=1; AL+hErFgw1N2NzByYFXCATT8+mBS6agFK5yUgSkNfH7TSIRX76BPuO2XzfqybJ+JoVEfpBCsJFLr0Oq5iA1UBJ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zIB5IwEDiGV2RC0g7gSh0alHJLogdNK7qL2q6qWAi1Qc5FF6L
	ZVlnTMQIEmxpZTu+pu9l0FgBq+lnynAgNrCqZX3jKFv63ZvnY1Q/ZQr/
X-Gm-Gg: AZFdTZdaDYKu5BmdjyGYnYcK9d73kPqZYiRC4Z2SjZqnYpZvXXTrhY0RuUKhoDrLlOm
	SZFzH5jZmOuqpaNuMF0CBgjkIQ23WxiOzg7Tx/9v8vVsDPG8iRBvOG5zb2daQ38iXcHbs0r7D5w
	h6X79XeR6L3utQkDIr8BMEpLRX+Bh2Ja0PqJZDRC46je9fdeJ4hx5P3jrjYVkfecVwr/tqUjd/A
	PPgP2JfgkcsA0mtqOT5+57sOWc/Tgo4dNjflot8Evor4wu7Wnze+Mog93i1azOE6pX0vQAk6CXR
	SqIMTJnqtjCcRSJXgOH5uno9OQUNXlGixcPN5ONnI/+H1b7PKpmjIPrWfyeRnLny4IiHq7opW4f
	Lz91XnSW4sjrlw0HtYUj9oO7or8IkWWx2Bz6bTQs9tj0UN3W7tKuKLrsfsYUJu9CYc7SatAa9q2
	GT8moChBkh8KvgrAR/0Nj04AufWH0OX0VmFfhtOJwzijK7Q6Kf7gK9YaXTtbY9U4rGr9G3Ugipa
	fj7xzWd2vkwihKlKUOIgPSvxHuyyvvIaByBvbtvtWWkQdMV0jx1/678zCtVHpdvgF2jnQnw4d0H
	h7sHpN0u2tt5c7lhT4Q4PpOBXBwhTJect2yNOsKCRd9m67t9d1bjwwFhHQ==
X-Received: by 2002:a05:7022:b182:10b0:1b5:5a81:d388 with SMTP id a92af1059eb24-1b614d5315emr1238506c88.4.1796959813813;
        Thu, 10 Dec 2026 19:30:13 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c276c1sm1059484c88.9.2026.12.10.19.30.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:30:13 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Thomas Gleixner <tglx@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-rt-devel@lists.linux.dev,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] lib/irq_poll: Fix list corruption with preemptible softirqs on PREEMPT_RT
Date: Fri, 11 Dec 2026 03:29:56 +0000
Message-ID: <20261211032956.1256337-1-zhangjiayi1014@gmail.com>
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

Since commit 3253cb49cbad ("softirq: Allow to drop the softirq-BKL lock
on PREEMPT_RT"), PREEMPT_RT kernels without
CONFIG_PREEMPT_RT_NEEDS_BH_LOCK no longer serialize softirq processing
on a CPU. irq_poll_softirq() runs with interrupts enabled while it reads
the head of the per-CPU list and calls ->poll(), and it can be preempted
there. If IRQ_POLL_SOFTIRQ is raised again in the meantime, for example
by irq_poll_sched() from a completion handler, another task on the same
CPU can run irq_poll_softirq() from local_bh_enable().

irq_poll_softirq() assumes that nothing else works on the head of the
list in that window. The second run finds the same irq_poll at the head
with IRQ_POLL_F_SCHED still set and calls ->poll() on it as well. When
both ->poll() calls finish below their weight, both call
irq_poll_complete(), and the second list_del() finds the entry already
deleted. With NVMe over RDMA on rxe this happens right after the first
connection:

  list_del corruption, ...->next is LIST_POISON1 (dead000000000100)
  kernel BUG at lib/list_debug.c:58!
  Call Trace:
   __irq_poll_complete lib/irq_poll.c:53 [inline]
   irq_poll_complete+0x57/0x190 lib/irq_poll.c:73
   ib_poll_handler+0x90/0x310 drivers/infiniband/core/cq.c:159
   irq_poll_softirq+0x21b/0x580 lib/irq_poll.c:110
   handle_softirqs+0x1d9/0x6c0 kernel/softirq.c:669
   __local_bh_enable_ip+0x16f/0x2b0 kernel/softirq.c:325
   __alloc_skb+0x1ae/0x7d0 net/core/skbuff.c:700
   rxe_init_packet+0x235/0x7c0 drivers/infiniband/sw/rxe/rxe_net.c:599
   rxe_requester+0x1109/0x42d0 drivers/infiniband/sw/rxe/rxe_req.c:805
   ...

For an RDMA CQ the list is not the only casualty: the two ->poll() calls
share cq->wc in ib_poll_handler(), so the second __ib_process_cq() can
overwrite work completions that the first one has not handled yet.

Serialize irq_poll_softirq() on a CPU with a per-CPU local_lock_t, taken
with local_lock_nested_bh() around the whole function. The head entry
stays on the per-CPU list while ->poll() runs, so the lock has to cover
->poll() as well; on PREEMPT_RT, tasklet_action_common() also holds a
per-CPU lock across the tasklet callbacks. A second run on the same CPU
then waits until the first one leaves irq_poll_softirq(), and the first
run is boosted to the waiter's priority if that is higher. The time
window of a run starts after the lock is taken, so a run that waited
for the lock still gets its full time. Without PREEMPT_RT the lock only
adds lockdep annotations, and with CONFIG_PREEMPT_RT_NEEDS_BH_LOCK it is
never contended.

Fixes: 3253cb49cbad ("softirq: Allow to drop the softirq-BKL lock on PREEMPT_RT")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Found with a test that runs NVMe over RDMA on rxe in one guest (nvmet
with an rdma port, the host connected to it, four I/O threads, and a
thread that deletes and reconnects the controller every 7 s), on
syzbot's PREEMPT_RT config with KASAN and lockdep. Unpatched mainline
(292ac9b693fa), QEMU:
  PREEMPT_RT (no BH lock):              3 of 3 runs crash as above
                                        at the start of I/O
  PREEMPT_RT + PREEMPT_RT_NEEDS_BH_LOCK: 0 of 3, 150 s each
  !PREEMPT_RT (PREEMPT=y):              0 of 2, 150 s each
A test-only check in irq_poll_softirq(), which WARNs when a second task
enters it on a CPU while another task is still in it, showed the two
runs directly: ksoftirqd/0 was still in irq_poll_softirq() when an rxe
work item entered it on the same CPU from local_bh_enable() in
__alloc_skb().

With this patch on the same PREEMPT_RT config, a QEMU run of 300 s
(259k I/Os, 35 reconnects), and three more runs with the previous form
of this patch, which read start_time before taking the lock (170k to
260k I/Os each): no crash and no lockdep or KASAN report. The same test in kGym (a QEMU test platform built on syzkaller's
tools, 5 instances of 10 minutes per job): unpatched 2 of 5 crash; with the
lock taken before start_time was read (the previous form of this
patch) 0 of 20.

AI tools assisted with the analysis, the code and the changelog.

 lib/irq_poll.c |   16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/lib/irq_poll.c b/lib/irq_poll.c
index 08b242b..a3ddb90 100644
--- a/lib/irq_poll.c
+++ b/lib/irq_poll.c
@@ -11,10 +11,18 @@
 #include <linux/cpu.h>
 #include <linux/irq_poll.h>
 #include <linux/delay.h>
+#include <linux/local_lock.h>
 
 static unsigned int irq_poll_budget __read_mostly = 256;
 
 static DEFINE_PER_CPU(struct list_head, blk_cpu_iopoll);
+/*
+ * On PREEMPT_RT without CONFIG_PREEMPT_RT_NEEDS_BH_LOCK, softirq
+ * processing is preemptible and two tasks on one CPU could otherwise
+ * run irq_poll_softirq at the same time and both poll the head entry.
+ */
+static DEFINE_PER_CPU(local_lock_t, blk_cpu_iopoll_lock) =
+	INIT_LOCAL_LOCK(blk_cpu_iopoll_lock);
 
 /**
  * irq_poll_sched - Schedule a run of the iopoll handler
@@ -77,10 +85,13 @@ EXPORT_SYMBOL(irq_poll_complete);
 
 static void __latent_entropy irq_poll_softirq(void)
 {
-	struct list_head *list = this_cpu_ptr(&blk_cpu_iopoll);
+	struct list_head *list;
 	int rearm = 0, budget = irq_poll_budget;
-	unsigned long start_time = jiffies;
+	unsigned long start_time;
 
+	local_lock_nested_bh(&blk_cpu_iopoll_lock);
+	start_time = jiffies;
+	list = this_cpu_ptr(&blk_cpu_iopoll);
 	local_irq_disable();
 
 	while (!list_empty(list)) {
@@ -133,6 +144,7 @@ static void __latent_entropy irq_poll_softirq(void)
 		__raise_softirq_irqoff(IRQ_POLL_SOFTIRQ);
 
 	local_irq_enable();
+	local_unlock_nested_bh(&blk_cpu_iopoll_lock);
 }
 
 /**
-- 
2.53.0

