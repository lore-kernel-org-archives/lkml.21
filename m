Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576331;
	b=p7Bhx/T4AIG5d8E6gkdvMzi5nMNI9MvZFshbwH9HM/2IdqAM309m3kpECuvXRNVYy7Tr
	 hfKJkf/HqxBNiyvcOSgNQDna2Kd1fbSOI6/65vDp2ih44tcTD7xbA3EPr6bWPFWmlnwqH
	 m9h//P9Lv/35PrqjYbDQbk1gDXcs9CpHQjd6W++7tjvoMc1UEgECYs44wb3kDUayrDjU6
	 xpWmgFOug/e7n0Z+XUFFHa0w4H96Z76qvOhYG2fOvRAG7mhi8tMT747Y9YyeJMVIp4VqO
	 lFXM8KjC3SgimVLPifkIRDqUzaSe70wtHTeqPrsFkUlKRorHPi114q1CXTqSU8xvY2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576331;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=BAfCrxxaVzFkYfOUIjZC1XPmYGxkZknqi5zR2Cb0JHU=;
	b=IqNChYq+nb7SpieLfj431ov87W3AAeKY/C5ZvoV/mRxtWGhH+7etbD5e1nbp737yai12
	 JPx8aieGR+chFZX72BIC+TL4wm1B+EPQSBASJHQUIBLBNKLFAEq6Ce1LUoJ5Db/1DVnMi
	 euSmEyZNrOKyItgyNQJKVjmPmXfmG/I3I4leouQchPG5k7uAP90/sRpYb79HnESPQwSz4
	 d16/fYq5W5OT7uofMq2MRZzX6TN3gqagZVvbjmhCe2M3E+SAqWqarJ3PzMWh17CerF8y9
	 FpxpnDxVRB5L6/xAMquZRTMfgEKpyec/wwzh2OcfHqCKBpcul+BOjpBz2aaPapzVbvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ol4LvBbS;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFE7D606A31F;
	Tue, 29 Dec 2026 20:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ol4LvBbS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=BAfCr
	xxaVzFkYfOUIjZC1XPmYGxkZknqi5zR2Cb0JHU=; b=ol4LvBbSeoMkO6foaBtZz
	RNls1DqtAUpfkTcJUwzvuGZlBrHSo+BCk/0JIYnOlEUI0AwraoFb+d3NGMF/djdE
	W0daOQQhDZq7A/CS1QQOG4cO/qbLtH+rkYDAqQXve+YegjWV6NurSsh1DXevyxmb
	ZPANY81GjVUiyDf5jbGOTk=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQDXW7e2GDRrHTdYAA--.5436S2;
	Wed, 30 Dec 2026 04:31:51 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Vlad Buslov <vladbu@nvidia.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net_sched: gen_estimator: avoid stats lock deadlock when stopping old timer
Date: Wed, 30 Dec 2026 04:31:48 +0800
Message-ID: <20261229203148.96035-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:yAQGZQDXW7e2GDRrHTdYAA--.5436S2
X-Coremail-Antispam: 1UD129KBjvJXoWxurWkKw18KrW5ZrW5urykZrb_yoW5tF43pF
	Wvk3W7tr18Zr1xtr48Ja4qvrWFqrs7Zr15Wr4kKwnI9F4rtw1avF1xKr4Y9F13uFs7XF17
	Aw47t3sIka4UJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Sb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6F1l42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r
	4UYxBIdaVFxhVjvjDU0xZFpf9x07b72NNUUUUU=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQYQCWszurdG6gAAsn

gen_new_estimator() holds the caller-supplied lock with spin_lock_bh()
while calling timer_delete_sync(&old->timer). When an existing rate
estimator is replaced, such as via tcf_police_init() ->
gen_replace_estimator() passing &police->tcf_lock, est_timer() may
already be running on another CPU and waiting in est_fetch_counters()
for the same spinlock (e->stats_lock). Waiting synchronously for
old->timer under lock deadlocks.

Copy the previous estimator rates under old->seq using the seqcount
reader loop, publish the new estimator pointer, and release lock before
shutting down old->timer with timer_shutdown_sync() and freeing old via
RCU. Using timer_shutdown_sync() matches gen_kill_estimator() and
permanently disarms old->timer before kfree_rcu().

This potential deadlock was noted in an earlier public review comment on
netdev and independently confirmed with a static concurrency/deadlock
analysis tool and manual review of net/core/gen_estimator.c and
net/sched/act_police.c. It has not been observed organically under
production workloads; it was reproduced in a 5-vCPU SMP QEMU VM
(CONFIG_PROVE_LOCKING=y) using an out-of-tree kernel test module with a
kprobe delay on est_timer() while gen_replace_estimator() ran on another
CPU, triggering a lockdep circular locking dependency warning between
&ctx->tcf_lock (e->stats_lock) and &est->timer followed by a hang.

Tested with W=1 and sparse (C=1) builds, checkpatch.pl --strict, and
5-vCPU SMP QEMU (CONFIG_PROVE_LOCKING=y) concurrency regression runs via
the kernel test module verifying both concurrent replacement without
deadlock or lockdep warnings and pre/post-replacement avbps/avpps value
preservation (tc kselftests were not run in this minimal initramfs VM).

Link: https://lore.kernel.org/r/179161061024.434549.7317813587026825277@kernel.org
Fixes: 51a9f5ae6539 ("net: core: protect rate estimator statistics pointer with lock")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 net/core/gen_estimator.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/core/gen_estimator.c b/net/core/gen_estimator.c
index c34e58c6c3e6..1c4700c4da0a 100644
--- a/net/core/gen_estimator.c
+++ b/net/core/gen_estimator.c
@@ -139,6 +139,7 @@ int gen_new_estimator(struct gnet_stats_basic_sync *bstats,
 	struct gnet_estimator *parm = nla_data(opt);
 	struct net_rate_estimator *old, *est;
 	struct gnet_stats_basic_sync b;
+	unsigned int seq;
 	int intvl_log;
 
 	if (nla_len(opt) < sizeof(*parm))
@@ -179,9 +180,11 @@ int gen_new_estimator(struct gnet_stats_basic_sync *bstats,
 		spin_lock_bh(lock);
 	old = rcu_dereference_protected(*rate_est, 1);
 	if (old) {
-		timer_delete_sync(&old->timer);
-		est->avbps = old->avbps;
-		est->avpps = old->avpps;
+		do {
+			seq = read_seqcount_begin(&old->seq);
+			est->avbps = old->avbps;
+			est->avpps = old->avpps;
+		} while (read_seqcount_retry(&old->seq, seq));
 	}
 
 	est->next_jiffies = jiffies + ((HZ/4) << intvl_log);
@@ -191,8 +194,10 @@ int gen_new_estimator(struct gnet_stats_basic_sync *bstats,
 	rcu_assign_pointer(*rate_est, est);
 	if (lock)
 		spin_unlock_bh(lock);
-	if (old)
+	if (old) {
+		timer_shutdown_sync(&old->timer);
 		kfree_rcu(old, rcu);
+	}
 	return 0;
 }
 EXPORT_SYMBOL(gen_new_estimator);
-- 
2.25.1

