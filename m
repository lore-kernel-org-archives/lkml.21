Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797749707;
	b=EGD6hZFFj42VFbTlBg5biv8SK2l0ENGUK8bAuXUAavYClAGtOkRpa9DjCjNlZlPvsSL/
	 FIDOdbFZ0uCPatraCTseY3oo0zOTbPpORl/Lwre2Eji/exxg1ZWxYzKDuLJshmHohVAyv
	 YxnydwZ++6s3zTl8ZVg7qMxSt7YxQIfxa4GRvQwdcx1yQ+CTqgorFB5+MMSe8Cm+O/dSK
	 7LbwA/c6rFgOFKIxpSN6bRCe6G2JnmnDvryDUCU8jcZRHb1xCkXzQsv6tRDYJcZ3z3eJ3
	 KXJfyhUJ37uhHcUBH2xmnZ0CJcHUEtbN7z/Y63qtJaWBihkvVOAHUJCmT1rNL6sZTZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797749707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=34f50VUaTgjEo69EOsNqlX0dIr9Lqgn1v+B+CzxLgRo=;
	b=4S147cD2x1cm5YquAdFlIFqFfRR0naWcjo7/Us4vvj1Ne7LSvG//jltosNvymk8ar1/v
	 zXQ6R5mhy7eHjZh6NTXU5r407jNQ35N62gNOIp0lj5Oqq8l1pwvAUrAvaBr/iMHffQB9e
	 3xf/m5mePC5n8VP/cTqsNvv3OfS4BlLWIZ1quLKvG+I+u8hmtYy1+MQQrC/dsU/qIF400
	 fh03V36ThBQQjtgCswtTQC3RpMck+Y8XaE314uFof48v3nyU6wMTXQkM+jqoSaYvXApGL
	 AkB7NcmlCOLfomClc8AF0T93RIgLZH+OLgd/lCdz/1VlRoFGFKvCjAwjGlfQe2TJbkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esowjTTp;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73C6606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C73C6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esowjTTp
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so1273920a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797749706; x=1798354506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=34f50VUaTgjEo69EOsNqlX0dIr9Lqgn1v+B+CzxLgRo=;
        b=esowjTTpFDGna1tp7zTm4Bq7x3k0dLvxj8/uTpEQippoziIBhd0la76KvCti0oWcQc
         ErZPA83pw/YNwc+ho9pkKtTCifefK3+Tk+6CxTCRVbjyZ/jFt57LEabI1pa6/botxTOS
         gjU2qLUNdE7kiQ3BfkjO2bi0+mfHn3WcTq0y82ERy8a1FYtmJeDAi+uBBr6BLAcrFGal
         7r2z+wtvcqCDQLRKfhC746iVKwVIkvYDrL9MOKh1K6oDhzDJaRifK421Sqc2IIuntYG2
         Y6HieSz1yW78aaCziw8TiONlAt4ApgrBL/1ZSneDe04EHJwz4/iJhPYvojkNLFleouoU
         0o2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797749706; x=1798354506;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=34f50VUaTgjEo69EOsNqlX0dIr9Lqgn1v+B+CzxLgRo=;
        b=l3/Zq2uj7p85NMBgS9I3/XfCDzQn8wvD/YXHyMYdLbZntgFTKQ6EPe5j68H5Q4P0zm
         bevQESmYVrdoXqnpLfmdR9NugbgV+EAX877JjFOgjvxPA6BeDm51PsMHuMSoikqy4u8j
         S+hLla2MvNEV4CXwNZS3d3wdGTs36ZhfZeNAj172aFLK9ROmYTXOPnDZfuvrzR4EigIG
         LHJUZt/8xo9A7vQZChMeKKekHDPH+caqicV8SFBLyxM8ZDUBmE5h4M+yCzdVfLfWJTdi
         Hd8+wdDAfh8CG7wNcFSVz0lNZUEa7Luv7gP9GXjuwCRtHzLIBSkJd0akHIfIR9VHU2ZL
         Go4w==
X-Forwarded-Encrypted: i=1; AL+hErE2uxvOwBaiSe96Ylhp7UO/BfHpiNi3KjSkznSTW9PrGq1Mu0gLoIz2SsaQeoCZ2gEdioMomkwD/1zTcRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGym77wHcfuGZdO4D7Vz8u7BgqHVt53FtKLSqT0iJ7P1qf4YxUS
	9H+GUx52/dpYMuw5B89G2SSUxhGm2fSWCRCI3jSA7Glb8g5AEOby9TEG
X-Gm-Gg: AZFdTZcotQRfCLbAbg7U/i3hADQfvt8qAXEy7h30vbv/dgIZieKs/8zigS1NTRnOOiH
	OEejLg2bj4eW+rTYbyO8Q6f5JA1l/tltxJY86jDNu08TP2ApBW6qNbLqjGi5MJa4oiDWcLTkj4j
	MxbpABWhuH5MMrlYnkTLMwByjv+GPvZft+cp65ojTDpNYQDN4IwZggExleP5aJ1P1ldho+NpDZv
	BQiPVyRhs/++ysuGXis7coCGg+rqE4CmSpmU829Zij/jvAm+mxcjFI6zwF5hYkPbHqGZv47Yq5h
	1IESPIaUDmY5vIn1dJtpY6YKoePK/X9CHGkwu6QhLP8AAwxSnsmeCY7BZdORJG6cILOwTtVeqeN
	2O3tL4V9vqvH+KR+Pfs5bEpDNZafltpazQG8VEbnvukeKFIoKA2Lz86Qrf51wSthnOW0m+4jqbn
	3a5LJhl3JBwaNvZ7KeWTqJ7q8HgktaGKRN/ROg/bNeqCkHMjq5+V/BatSzMvwWd2K0kbW6/u9f5
	3xc1iyusBzWLtpkP2mgq7SZGBPp8TwfW8vqpp7xl2XhCb2vgLJAuJxPUMRUVaC4xWaeHDZe4Njl
	VxVusCO3BckDdSur+9YM1gjVSa/Vv7Si7zk1y6IN1TqGS5Z6S6aS/RDTmctrf35Ogl8fU+UtcbB
	8CCgBLzhNQX47MebFNhffZptEl2IzsYmOzNhVeWb6XJsg3+hjc8agfzOKg1rD/bFwbXR7eaGx
X-Received: by 2002:a17:90b:2e0f:b0:3b9:4b17:bee1 with SMTP id 98e67ed59e1d1-3b9b421cf1bmr2645382a91.25.1797749705390;
        Sat, 19 Dec 2026 22:55:05 -0800 (PST)
Received: from r2fuzz.b903.lab ([36.112.162.225])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52d22fsm21157945ad.75.2026.12.19.22.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 22:55:04 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Eric Dumazet <edumazet@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] net: spinlock recursion deadlock in __dev_xmit_skb() via act_mirred and tunnel underlay
Date: Sun, 20 Dec 2026 14:54:56 +0800
Message-Id: <20261220065456.714076-1-cucdylandeng@gmail.com>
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

Hi Eric, David, Jakub, Paolo, Jamal, Jiri, Victor, and netdev developers,

We found a reproducible spinlock recursion deadlock in __dev_xmit_skb()
(net/core/dev.c:4459) on unmodified mainline 7.4.0-rc6-g07aa4b02beee
(also observed on 7.4.0-rc6-next-20261211). With CONFIG_DEBUG_SPINLOCK=y
this immediately triggers "BUG: spinlock recursion"; without debug
spinlocks it results in a hard CPU lockup/deadlock in softirq-disabled
(BH-off) context.

This appears to be a regression from commit 178ca30889a1
(Revert "net/sched: Fix mirred deadlock on device recursion"), which
removed the per-Qdisc q->owner recursion guard from __dev_xmit_skb()
after commit fe946a751d9b ("net/sched: act_mirred: add loop detection")
moved loop tracking into tcf_mirred_act() (xmit->sched_mirred_dev[]).

Root Cause Analysis (Mainline 7.4.0-rc6-g07aa4b02beee)
------------------------------------------------------

1. __dev_xmit_skb() no longer guards against same-CPU re-entry into
   root_lock (net/core/dev.c:4441-4510):

    first_n = READ_ONCE(q->defer_list.first);
    do {
        ...
        skb->ll_node.next = first_n;
    } while (!try_cmpxchg(&q->defer_list.first, &first_n, &skb->ll_node));

    if (first_n)
        return NET_XMIT_SUCCESS;

    spin_lock(root_lock);
    ll_list = llist_del_all(&q->defer_list);
    ...
    llist_for_each_entry_safe(skb, next, ll_list, ll_node) {
        ...
        rc = dev_qdisc_enqueue(skb, q, &to_free, txq);
        count++;
    }

   Because llist_del_all(&q->defer_list) (line 4461) empties
   q->defer_list before calling dev_qdisc_enqueue() (line 4501), any
   recursive __dev_queue_xmit() back onto the same Qdisc on the same
   CPU observes first_n == NULL and calls spin_lock(root_lock)
   (line 4459) on a lock it already holds.

2. act_mirred's sched_mirred_dev[] loop detection cannot catch indirect
   re-entry through tunnel/stacked devices:

   When a classful egress qdisc (e.g., drr) on dummy0 holds root_lock
   during dev_qdisc_enqueue() -> drr_enqueue() -> tcf_classify() ->
   tcf_mirred_act() and mirrors/redirects to a geneve device (geneve0)
   whose underlay route points back to dummy0:
   - act_mirred runs only once, with target dev = geneve0 (!= dummy0).
   - geneve_xmit() -> iptunnel_xmit() -> ip_output() ->
     ip_finish_output2() -> dev_queue_xmit(dummy0) re-enters
     __dev_xmit_skb() on dummy0 without invoking act_mirred again.
   - __dev_xmit_skb() attempts to re-acquire dummy0's root_lock and
     deadlocks immediately.

3. Secondary gap in tcf_mirred_act() (net/sched/act_mirred.c:457-485):

   In the non-blockid path (lines 475-485), sched_mirred_dev[] records
   only the target dev and never skb->dev (and the blockid path stores
   NULL at line 459). As a result, even a pure 2-hop egress mirred loop
   between two classful devices (dummy0 -> dummy1 -> dummy0) re-enters
   dummy0's root_lock and triggers the same "BUG: spinlock recursion"
   before loop detection fires. (Commit 1d856251a009 ("net/sched:
   act_mirred: fix loop detection") fixed only the direct self-loop
   ethx:egress -> ethx:egress.)

Reproduction (Mainline 7.4.0-rc6-g07aa4b02beee, Not tainted)
----------------------------------------------------------

No fault injection is required. With CONFIG_NET_SCH_DRR,
CONFIG_NET_CLS_MATCHALL, CONFIG_NET_ACT_MIRRED, CONFIG_DUMMY,
CONFIG_GENEVE, and CONFIG_DEBUG_SPINLOCK enabled, run in a fresh netns
and send a single UDP packet to 10.10.0.2:12345:

    ip netns add test_mirred
    ip -n test_mirred link add dummy0 type dummy
    ip -n test_mirred link set dummy0 up
    ip -n test_mirred addr add 10.10.0.1/24 dev dummy0
    ip -n test_mirred neigh add 10.10.0.2 lladdr 02:00:00:00:00:02 \
        dev dummy0 nud permanent
    ip -n test_mirred link add geneve0 type geneve id 42 remote 10.10.0.2
    ip -n test_mirred link set geneve0 up
    tc -n test_mirred qdisc add dev dummy0 root handle 1: drr
    tc -n test_mirred filter add dev dummy0 parent 1: protocol ip prio 1 \
        matchall action mirred egress mirror dev geneve0

    ip netns exec test_mirred python3 -c \
        'import socket; socket.socket(2, 2).sendto(b"x", ("10.10.0.2", 12345))'

The single sendto() triggers immediately on unmodified mainline
7.4.0-rc6-g07aa4b02beee:

[   12.245499] BUG: spinlock recursion on CPU#0, repro_case38/283
[   12.245513]  lock: 0xff1100000d60c918, .magic: dead4ead, .owner: repro_case38/283, .owner_cpu: 0
[   12.245547] CPU: 0 UID: 0 PID: 283 Comm: repro_case38 Not tainted 7.4.0-rc6-g07aa4b02beee #1 PREEMPT(full)
[   12.245552] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   12.245570] Call Trace:
[   12.245605]  <TASK>
[   12.245607]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
[   12.246008]  do_raw_spin_lock (kernel/locking/spinlock_debug.c:87 kernel/locking/spinlock_debug.c:115)
[   12.246126]  __dev_queue_xmit (include/linux/spinlock.h:347 net/core/dev.c:4459 net/core/dev.c:5060)
[   12.246126]  ip_finish_output2 (include/linux/netdevice.h:3485 include/net/neighbour.h:538 include/net/neighbour.h:552 net/ipv4/ip_output.c:236)
[   12.246126]  ip_output (net/ipv4/ip_output.c:443 net/ipv4/ip_output.c:324 include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
[   12.246126]  iptunnel_xmit (net/ipv4/ip_tunnel_core.c:97 (discriminator 4))
[   12.246126]  geneve_xmit (drivers/net/geneve.c:1492 drivers/net/geneve.c:1626)
[   12.246126]  dev_hard_start_xmit (include/linux/netdevice.h:5457 include/linux/netdevice.h:5466 net/core/dev.c:4070 net/core/dev.c:4086)
[   12.246126]  __dev_queue_xmit (net/core/dev.c:5102)
[   12.246126]  tcf_mirred_to_dev (net/sched/act_mirred.c:242 net/sched/act_mirred.c:237 net/sched/act_mirred.c:328)
[   12.246126]  tcf_mirred_act (net/sched/act_mirred.c:489)
[   12.246126]  tcf_action_exec (include/net/tc_wrapper.h:59 net/sched/act_api.c:1175 net/sched/act_api.c:1149)
[   12.246126]  __tcf_classify.constprop.0 (include/net/tc_wrapper.h:198 net/sched/cls_api.c:1779)
[   12.246126]  tcf_classify (net/sched/cls_api.c:1828)
[   12.246126]  drr_enqueue (include/net/pkt_cls.h:164 net/sched/sch_drr.c:316 net/sched/sch_drr.c:345)
[   12.246126]  dev_qdisc_enqueue (net/core/dev.c:4386)
[   12.246126]  __dev_queue_xmit (net/core/dev.c:4501 net/core/dev.c:5060)
[   12.246126]  ip_finish_output2 (include/linux/netdevice.h:3485 include/net/neighbour.h:538 include/net/neighbour.h:552 net/ipv4/ip_output.c:236)
[   12.246126]  ip_output (net/ipv4/ip_output.c:443 net/ipv4/ip_output.c:324 include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
[   12.246126]  ip_send_skb (include/net/dst.h:471 net/ipv4/ip_output.c:131 net/ipv4/ip_output.c:1528)
[   12.246126]  udp_send_skb (net/ipv4/udp.c:1199)
[   12.246126]  udp_sendmsg (net/ipv4/udp.c:1481)
[   12.246126]  __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
[   12.246126]  __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284 net/socket.c:2284)
[   12.246126]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   12.246126]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   12.246126]  </TASK>

(On 7.4.0-rc6-next-20261211 we also hit the same recursion path via
sch_frag_xmit_hook() at net/sched/sch_frag.c:156 before geneve_xmit().)

The secondary 2-hop pure act_mirred loop also reproduces immediately on
unmodified mainline 7.4.0-rc6-g07aa4b02beee (Not tainted):

    ip netns add test_2hop
    ip -n test_2hop link add dummy0 type dummy
    ip -n test_2hop link add dummy1 type dummy
    ip -n test_2hop link set dummy0 up
    ip -n test_2hop link set dummy1 up
    ip -n test_2hop addr add 10.20.0.1/24 dev dummy0
    ip -n test_2hop neigh add 10.20.0.2 lladdr 02:00:00:00:00:02 \
        dev dummy0 nud permanent
    tc -n test_2hop qdisc add dev dummy0 root handle 1: drr
    tc -n test_2hop filter add dev dummy0 parent 1: protocol ip prio 1 \
        matchall action mirred egress mirror dev dummy1
    tc -n test_2hop qdisc add dev dummy1 root handle 1: drr
    tc -n test_2hop filter add dev dummy1 parent 1: protocol ip prio 1 \
        matchall action mirred egress mirror dev dummy0
    ip netns exec test_2hop python3 -c \
        'import socket; socket.socket(2, 2).sendto(b"x", ("10.20.0.2", 12345))'

Which hits:
  BUG: spinlock recursion on CPU#1, repro_case38/288
  ip_finish_output2 -> __dev_queue_xmit -> dev_qdisc_enqueue ->
  drr_enqueue -> tcf_mirred_act -> tcf_mirred_to_dev ->
  __dev_queue_xmit -> dev_qdisc_enqueue -> drr_enqueue ->
  tcf_mirred_act -> tcf_mirred_to_dev -> __dev_queue_xmit ->
  do_raw_spin_lock

Fix Discussion
--------------

Because commit 178ca30889a1 removed q->owner assuming act_mirred alone
could detect all loops back to a locked Qdisc, fixing only
sched_mirred_dev[] (e.g., also recording skb->dev and blockcast ports)
would address the 2-hop mirred loop, but would not catch indirect
re-entry via tunnels/stacked devices such as geneve, vxlan, or other
actions/classifiers invoked from ->enqueue().

Options include:
- Restoring a per-Qdisc recursion guard (such as q->owner or a similar
  same-CPU ownership check around dev_qdisc_enqueue() in
  __dev_xmit_skb(), returning NET_XMIT_DROP with
  SKB_DROP_REASON_TC_RECLASSIFY_LOOP), which catches all re-entrant
  paths regardless of the intermediate device or action; or
- Tracking the active Qdisc lock / deferring egress tcf_mirred_forward()
  via a per-CPU queue when invoked from inside dev_qdisc_enqueue().

We also checked net.git HEAD a970e67a3d50 and net-next.git HEAD
37637ba8d441; neither tree contains a fix for this path.

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
