Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750105;
	b=nfPx1SB498VHOQnzoPKyey1g7XLB4hNxq1U42IpcaCkG97KzkFiEjJDod85Bh4/WOb2k
	 AgZ7Kt7BLPY/vymJFm4QaI5Dok4Ir8U8OfpFbBqXPJTYFK98obNmBVRqSqKLxs7GMA2Si
	 t0q0SubHck8MjHtPlWJz/E1+zw7rfiWIiwUwQqzpW6/RowlP/3pt+FENz7BHv181vS1g3
	 2gHlYb4pF0mhxgPDXWSPxr3YN53y8NHcHXiEQyzjjqm0YNKveBLD3OE4fQUVsybQIltK4
	 XaugixBg9BQ8fA1DWxt7Eq1GYDNXabKoY2g2oDX3KRs8WBs4+BgralL+Tien32ldAgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0omHIplkmefR20wnm/S4k/MUNS4b05iXjS5hU+KMfpA=;
	b=MIqN6htgBAHtRG6eDwtXc1ANRqGSWSbmGAyZBbaoLC8tcs9coRFEpl72x/ZAUnK5ysip
	 FB8ey54bLe8J9ToKIe7ec+AYv1CS/1ge/pyQiYq3yi6jr5g30HJIScIIZ8MuSmKr2Lxm/
	 oaoBJpeRMk4Y3leeBPoPj0km7/j/fsr0FphfHq4KQnDhbenooc1WzfOQs+D1Rw2FWM+vr
	 cPM2r7Nkno6z3RXRe4F9eRudJuFc+61ZVtJoQ5vbtUgNf0s6iz7iWxwfm5xkK0l+k+IsJ
	 0u9qnzhVfQ323EeRvgTnkd4nA6SqBa7F/UmjipKovuoWCt9mNJl8w6sEvWcpgL/ix7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikhqF14O;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A8B606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A8B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikhqF14O
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so286518eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750104; x=1797354904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0omHIplkmefR20wnm/S4k/MUNS4b05iXjS5hU+KMfpA=;
        b=ikhqF14OqqkxU2JWUmTDtK8v87qfwbu7cOPYSLrDaJEaQnvxEpGChdoGTJNZigJYsZ
         ZU/ZAsSQ4dtqP+NxPPPhcbcpRS0v1oWrCACM1fsYfRkHRGL2Po3Hu8u2xq1eZaT+cfqR
         jH811JdHZIjBXxi6U1i9hVcQf+uW6nb5QRo4FA6T/ObdK2VVrCZXk6jYktAbiHNYXGli
         W99sSNsjw06Y8Rg6BvgxHOwzNRoKQtdy/pcx7MtS/Oy7Bl96RBvrq+XFuKe8qg3MKE9k
         MjywE76uxleDamNQkfPHVNRHoS/VHIrPV2j/E63hOO6UZALLnOnF8BKV7gSfT3vYvXKk
         9f1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750104; x=1797354904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0omHIplkmefR20wnm/S4k/MUNS4b05iXjS5hU+KMfpA=;
        b=ytZXYpRllVbYjT9FupfXMfBkFEzrZu4/VF6gL52RR4qzmQ3V+J3P0FrcCslBBLSPzG
         tqkbzbdQNi3psg8lFekfNjyAM2DB0nETeEoHptPv2HtZdLmTnJEDC/fgqstlUCgqlRtd
         1G8X19Db9RFribr7mBrD0rSiVmSIPj5MWu2hGOjhoUqBJmqa7pZcuZ5SaNs1ddPlUZ5n
         CpWjD4UArqhcdSbj+u5By6EGvrETNztr54WhC2cm4eWxkLzzmxjGWN1Jt7o1POWytQ7U
         gbieyFMVPs8XhS0bkXBncZ4Y3Sb3F7RAngQAObrVfEWBwzC1eHDcjwugN9Uj9EdcuFV8
         FKXQ==
X-Forwarded-Encrypted: i=1; AL+hErH3GYC6LmR/tjqLjbzIc5M7FtTpwV5ZcKrylAX5FBSP6/1h78dQS2gGyj2t0rSE09vSMaF8iTyF348uxMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDRobepkO/lTu40ckOu/i3O4G115MTkQ3fFlJ2OuPwOqlt/i0c
	SQEqTs21GOCXlsAH62ew9QdWVkGWXbLGey9gPZ0U0FHwWzFMchLGtrgh
X-Gm-Gg: AZFdTZddkD2bCJVezJYfL5f0l3hZ01jum0xtwzIwzAprcbQEdW3utN8jcPE18HhJ5L7
	gkY1rFjrN7/YZQl23080SOTI+L4vFqs0evYKyUxM7HKNvO+JnrXS1pX8o7IS/cnS/Ige1aTOTIw
	G6eTLUfwiEXV3HXa1x/2fLrK9Y4Gto8eBXiqcypWOXMRMX4BYBtgNmZSmkwkow5zk9CDetYhU80
	ZSBaqu1XzeGrYfvWJZHtpVLiPFoZEhFIrzvUFMp9OcagvaJQ4C+3F2nPSc78UBR4yM+/+qHimDz
	Rs3tKljBbhtYaKHQ+eSEuT2GLaEh4YCmVK3G2XYg6ZwcpetkBY6D2yzIRIU8feq2BAUsMpRq1PW
	7I3Ge/wwA75FqslWSmhgeNQBonlahu16N2uJZhXxiQjBz7EFaCqXKAomqOsr82uR5Hv5yFVbTRF
	hDCx/OYFDAWDb9uhAqUxpwfDnbZQ2OCK1oz12y8gMqNQPBG3o9+wF+JCSkKWyy0w+sk/ZWFsUr0
	LiCmhQzUt/4M3c8lly+kZtHP5Ei5HCNAeI4WcPCIXfuOhIc9qQPORLD3vPRO3AkSLi8iy4Gcotx
	eOJtN/1IThiArSHfv7H7PzYqiYC1TxedGu/332ovMyuJZBf7QTOuvvjmmhoJbIG4w/mw94vJVnk
	4CQ==
X-Received: by 2002:a05:7301:514a:b0:387:4cfd:2e29 with SMTP id 5a478bee46e88-389bc3a77f2mr147886eec.34.1796750103471;
        Tue, 08 Dec 2026 09:15:03 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm62276895eec.0.2026.12.08.09.14.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:15:02 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Cen Zhang <cenzhang@linux.microsoft.com>,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net/sched: fix rate estimator use-after-free when clearing NOLOCK
Date: Tue,  8 Dec 2026 09:12:31 -0800
Message-ID: <20261208171230.2285426-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

qdisc_create() sets up the TCA_RATE estimator before qdisc_graft() runs.
When a lockless qdisc with per-CPU stats (such as pfifo_fast) is
attached under a locked classful parent, gen_new_estimator() saves
sch->cpu_bstats in est->cpu_bstats and arms est->timer, after which
qdisc_graft() calls qdisc_clear_nolock() and frees sch->cpu_bstats.

Creating the dangling estimator needs CAP_NET_ADMIN in a user/network
namespace:

  tc qdisc add dev lo root handle 1: prio
  tc qdisc add dev lo parent 1:1 estimator 250msec 500msec pfifo_fast

est_timer() then reads the freed per-CPU stats on every tick. Because
per-CPU memory is not KASAN-instrumented, those reads stay silent until
a freed dynamic per-CPU chunk is reclaimed and unmapped, at which point
est_timer() faults in softirq context:

  BUG: unable to handle page fault for address: ffffe8ffffa5dbc0
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:gnet_stats_add_basic (net/core/gen_stats.c:139 net/core/gen_stats.c:160)
  Call Trace:
   <IRQ>
   est_fetch_counters (net/core/gen_estimator.c:69)
   est_timer (net/core/gen_estimator.c:83)
   call_timer_fn (kernel/time/timer.c:1749)
   __run_timers (kernel/time/timer.c:1800 kernel/time/timer.c:2375)
   run_timer_softirq (kernel/time/timer.c:2387)
   handle_softirqs (kernel/softirq.c:669)
   __irq_exit_rcu (kernel/softirq.c:786)
   sysvec_apic_timer_interrupt (arch/x86/kernel/apic/apic.c:1062)
   </IRQ>
  Kernel panic - not syncing: Fatal exception in interrupt

Pass the parent qdisc to qdisc_create() and clear NOLOCK right after
qdisc_alloc(), so gen_new_estimator() sees sch->cpu_bstats as NULL and
falls back to &sch->bstats. Keep the check in qdisc_graft() for stable
trees predating commit bc50835e83f6 ("net: sched: Disallow replacing of
child qdisc from one parent to another").

Found with an LLM-assisted code review (also reported earlier by Cen
Zhang) and reproduced in QEMU on an unmodified kernel. Tested with the
reproducer in QEMU; tdc selftests were not run.

Fixes: 8a53e616de29 ("net: sched: when clearing NOLOCK, clear TCQ_F_CPUSTATS, too")
Reported-by: Cen Zhang (Microsoft) <cenzhang@linux.microsoft.com>
Link: https://lore.kernel.org/netdev/20261030030453.31928-1-cenzhang@linux.microsoft.com/
Cc: stable@vger.kernel.org
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Pick up Cen Zhang's v1 and credit via Reported-by/Link.
  - Leave qdisc_clear_nolock() in qdisc_graft() for stable trees and
    defer removing it to net-next (Jamal).
  - Note the CAP_NET_ADMIN requirement and add the tc commands to the
    commit message (Jamal).

v1: https://lore.kernel.org/netdev/20261030030453.31928-1-cenzhang@linux.microsoft.com/
 net/sched/sch_api.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
index f36c41224bcc..6e3ecd1782f6 100644
--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -1327,7 +1327,7 @@ static int qdisc_block_indexes_set(struct Qdisc *sch, struct nlattr **tca,
 
 static struct Qdisc *qdisc_create(struct net_device *dev,
 				  struct netdev_queue *dev_queue,
-				  u32 parent, u32 handle,
+				  struct Qdisc *p, u32 parent, u32 handle,
 				  struct nlattr **tca, int *errp,
 				  struct netlink_ext_ack *extack)
 {
@@ -1351,6 +1351,8 @@ static struct Qdisc *qdisc_create(struct net_device *dev,
 	}
 
 	sch->parent = parent;
+	if (p && (sch->flags & TCQ_F_NOLOCK) && !(p->flags & TCQ_F_NOLOCK))
+		qdisc_clear_nolock(sch);
 
 	if (handle == TC_H_INGRESS) {
 		if (!(sch->flags & TCQ_F_INGRESS)) {
@@ -1817,7 +1819,7 @@ static int __tc_modify_qdisc(struct sk_buff *skb, struct nlmsghdr *n,
 create_n_graft2:
 	if (clid == TC_H_INGRESS) {
 		if (dev_ingress_queue(dev)) {
-			q = qdisc_create(dev, dev_ingress_queue(dev),
+			q = qdisc_create(dev, dev_ingress_queue(dev), NULL,
 					 tcm->tcm_parent, tcm->tcm_parent,
 					 tca, &err, extack);
 		} else {
@@ -1834,7 +1836,7 @@ static int __tc_modify_qdisc(struct sk_buff *skb, struct nlmsghdr *n,
 		else
 			dev_queue = netdev_get_tx_queue(dev, 0);
 
-		q = qdisc_create(dev, dev_queue,
+		q = qdisc_create(dev, dev_queue, p,
 				 tcm->tcm_parent, tcm->tcm_handle,
 				 tca, &err, extack);
 	}

base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
-- 
2.56.1

