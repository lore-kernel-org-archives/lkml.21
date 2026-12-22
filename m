Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927605;
	b=ZV3wFKRzMZIdlxNSZGagI3zrT5I3bd1HKBFyYPk4lJsz1AY9ifYM3rlYTH3fekaI8bZl
	 2g2SOlVSCEF8/Boi8Uvv5CmDjqDk8h2qynNJ8stJHFIC3Y4+dTkhamRvE4MTosdAvHzyi
	 TuNQH/kr1hJ3vJrUhhGJ+pRVrnAXV6MaxbQ4FNoK+XLLAuAB1P/rVcusxFJAjp4NvvD/K
	 5jpP8Owt2nWJplo0oEeeGtpuBf23NCH6+vZ2MOivw0CHyRr9bz9Zbc5nJbSeJbSK4VHod
	 /cBuDfSLcxw+4IyjWiduT5A1s5hf7g5IxpLQ0wORqAo5v9poMcr32Gpb7sdZyMyPAmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J8IyckZSVyRZL9cnj8ukrQMlKFdwG3rdhzQK1ZKuX54=;
	b=nqRwzhPD67fmYqSxVT8uTgrmwrBYDwN2QYACsmuhutYZih++IXU5g4MAULfqHOf/ZV0r
	 Hev5EFXREtWM/uXiaj/aNSVm69f3MPwQFBywDsxw6aNGjBECiOGxOffe7/BlnQkXFhwzw
	 6mIQTGrkTYZECAkXLYBRC72tU8IifqqcsCMuDp3Cefc2NQwfhyeZh8I3hzapMKYu76g25
	 scRW6OOHEdqh0vyIQ+H6le19S9WUrkuvGYggtqIpht/fsQoWkmN8CWvriaUV8nl+/Tlhg
	 xbfnerEK1Ah8OTgfv3TKLs9y7dt+mv6lShNPk613qVsdgCQr3uT3m1OEzaYRgElpYig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4yX21b6;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC46606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4yX21b6
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3bbad9b8468so168512a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797927605; x=1798532405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8IyckZSVyRZL9cnj8ukrQMlKFdwG3rdhzQK1ZKuX54=;
        b=m4yX21b6BBDYg/bfCzZHG/c9//u8VQISsXUIyNdMrXW9QBbP4IRN7I2NR2Jj+5GOd4
         AVJOsd/kIks6VYC3I51KWZxvjyvYbVuAdGKvTJsVDL8m8LbXFRoUloNRkwA5fl31Bftt
         lzuJm2b8yH9GQRmADKAESmzMWxDxnnnaO/rQ3Lb9h8s5AJ1QFuxmD61gQ2Ei2k6wHPPO
         c+YAmWskraMLXTZH0KEMY92aIpfj2QDnnq8rAqfPVL36ukUKf9s9s9elVzTsdXIrvE8b
         muO+sQ9V2sMvKWv6d9wWh6wOab0nf84g1z/9GpQXhfCSGo4N6OG/iZMjhQTNnrbQazfU
         tKbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927605; x=1798532405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8IyckZSVyRZL9cnj8ukrQMlKFdwG3rdhzQK1ZKuX54=;
        b=noiAKfs49r66LWbFT42iV8M1iguu71mDO3bsiQNi23TrQQLR9CLZebXuuu0bj26z0H
         HtuxI0fuvg8zw3saR1eC43W5y8wfCAMiXiU18NQlKTzU5MdeepB8ocK30MF/SZLFY2dk
         8vUFhyr3iHQwhQGjt2WKv/cqt+5HlcCtzo9ugmCG8uJbISR6ENzia2BJ79p7Zv3M4WLf
         9HGMurDAMwSvzaeNIxVWc7mzZkv2o6skVwAt/4Lz5ml53pAkBmGCCkyMfiUSUcuJZPiq
         S7C7pozzNpgEwpTCo+UneudbaSK9UQo3JUDCBVM0X8vNjYsrBBv+xw0pDcuuxpnhSig/
         M3bg==
X-Forwarded-Encrypted: i=1; AL+hErGVDWp0l/5LDvngGPT8W73peaTuJi3nP1UYJOoQhXMx5ogYBvKICjVpT/gW1wpi5Rj7aQ2oEx+15+wfLRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4Vp1D/YcAmNruM0xZSc/ulCVTvAdqmCaJL5e3tAn59r+Rg+RQ
	KE4rBzDFCi/uH0LkGEleoN5x5m2qKKN5g8RZzUgV9brGElE0j+8NPshH
X-Gm-Gg: AZFdTZfWY9Nbatlcx6Wi3OPDvMUUqY7/QzJm0xDdMe/CGGWWjqj+rq5hCTyYk6embDY
	qWMnLh2VmAi1X20Pm6IK73/ZaKyUZeXalx61yra0QWjlS6U24SEi3P2rEn237IcQhm00GJ2cSRu
	909tcM6PEzTZImNkI0YFEod/9GmQ3pPNEjOv3xas6bhJQsCDdBXuyqglzXCjKSH7wm1uSdCKDgG
	5Oxx/1IvallaTYA+PHDncjAA2zPeWnbi0sbjNEsK7hrf+ks+6S/OwVcasN8wfWGIOetVyhPOvP7
	8Yl4IdoLUxpWL0gRATmgjRUxTpIbMfvM/CF9l/dgWZGpG/uw1WlXhrH+KwyJLc/osWDNwWHW/fX
	pTFkeXNsxRY+TL2E7cKJxHxGh77fX6y//W2srft/OG6mfwbThpSsS1cdypnzEt5F40FG2fQYFwB
	MapKTVEFTRZiQgXC79AuPeftwEcg7EBQZ1+1yH+/vvyuONILv/3329dHxvRLkPZ7EGcYBlxRkDe
	R0xfPPkDl5QF2c7Qobr//PUujcMB41wY5zoY0Tl5p3AygI74GK27QouT4K4rqrDGGkW0kTfGRtv
	77lwQSFn/SSJX8N5LMuqYIqyQR1renWARHbHGsskH8MFCNzjIDK6OQqeY7vMUqZHF7S02Z18dIr
	ICDvVC9bORGYHkiUp73Qi+gsGlrrJb+ihsC8oDqjR0Os5ECSSpJrUvlclH2RXGUVclavB7Nu7
X-Received: by 2002:a17:90b:1b10:b0:3bb:7761:f250 with SMTP id 98e67ed59e1d1-3bbbb7b3d29mr1182707a91.28.1797927604148;
        Tue, 22 Dec 2026 00:20:04 -0800 (PST)
Received: from r2fuzz.b903.lab ([36.112.162.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm7702679b3a.52.2026.12.22.00.20.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:20:03 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>,
	Eric Dumazet <edumazet@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] net/sched: act_mirred: skb_assert_len() warning on zero-length skb after MAC header pull to L3 device
Date: Tue, 22 Dec 2026 16:19:56 +0800
Message-Id: <20261222081956.832098-1-cucdylandeng@gmail.com>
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

Hi Jamal, Jiri, Victor, Eric, David, Jakub, Paolo, and netdev developers,

We found a reproducible skb_assert_len() warning in __dev_queue_xmit()
(include/linux/skbuff.h:2746 via net/core/dev.c:5001) triggered by
tcf_mirred_to_dev() when mirroring or redirecting an egress packet that
contains only a MAC header to a non-MAC (L3) device such as ip6tnl0.
This reproduces deterministically with a single 14-byte AF_PACKET frame
on unmodified mainline 7.4.0-rc6-g07aa4b02beee (Not tainted, zero fault
injection), and was also observed on 7.4.0-rc6-next-20261211.

Root Cause Analysis (Mainline 7.4.0-rc6-g07aa4b02beee)
------------------------------------------------------

In tcf_mirred_to_dev() (net/sched/act_mirred.c:305-317):

    expects_nh = want_ingress || !m_mac_header_xmit;
    at_nh = skb->data == skb_network_header(skb);
    if (at_nh != expects_nh) {
        mac_len = at_ingress ? skb->mac_len :
                  skb_network_offset(skb);
        if (expects_nh) {
            /* target device/action expect data at nh */
            skb_pull_rcsum(skb_to_send, mac_len);
        } else {
            /* target device/action expect data at mac */
            skb_push_rcsum(skb_to_send, mac_len);
        }
    }

1. A 14-byte AF_PACKET SOCK_RAW frame transmitted on lo passes the first
   __dev_queue_xmit(lo) call because skb->len == 14 (> 0) and
   skb_network_offset(skb) == 14 (ETH_HLEN).
2. When act_mirred mirrors or redirects that egress packet to an L3
   tunnel device (e.g., ip6tnl0, where m_mac_header_xmit == false and
   therefore expects_nh == true), skb_pull_rcsum(skb_to_send, mac_len)
   strips all 14 bytes, leaving skb_to_send->len == 0.
3. tcf_mirred_to_dev() does not check that skb_to_send->len remains
   non-zero (or that mac_len < skb->len and within headlen) before
   calling tcf_mirred_forward(), so the empty skb enters
   __dev_queue_xmit(ip6tnl0) and triggers skb_assert_len().

By contrast, BPF's equivalent __bpf_redirect_no_mac()
(net/core/filter.c:2188-2196) already checks
`if (unlikely(skb->len <= mlen))` and drops the packet with -ERANGE
(following commit 07ec7b502800, "bpf: make sure skb->len != 0 when
redirecting to a tunneling device").

Note that in addition to triggering skb_assert_len() when mac_len ==
skb->len, skb_pull_rcsum() (net/core/skbuff.c:4756) executes
BUG_ON(len > skb->len) and __skb_pull() (include/linux/skbuff.h:2834)
executes BUG() if skb->len < skb->data_len (non-linear skb).

Reproduction (Mainline 7.4.0-rc6-g07aa4b02beee, Not tainted)
----------------------------------------------------------

With CONFIG_DEBUG_NET, CONFIG_PACKET, CONFIG_IPV6_TUNNEL,
CONFIG_NET_SCH_DRR, CONFIG_NET_CLS_MATCHALL, and CONFIG_NET_ACT_MIRRED
enabled:

    ip netns add test_mirred_len
    ip -n test_mirred_len link set lo up
    ip -n test_mirred_len link set ip6tnl0 up
    tc -n test_mirred_len qdisc add dev lo root handle 1: drr
    tc -n test_mirred_len filter add dev lo parent 1: protocol all \
        prio 1 matchall action mirred egress mirror dev ip6tnl0

    # Inside netns test_mirred_len, send a 14-byte AF_PACKET SOCK_RAW
    # frame on lo (ifindex 1):
    ip netns exec test_mirred_len python3 -c \
        'import socket as s; s.socket(s.AF_PACKET, s.SOCK_RAW, s.htons(3)).sendto(b"\x00"*14, ("lo", 3))'

This triggers immediately on unmodified mainline 7.4.0-rc6-g07aa4b02beee
(reproduced with our C reproducer calling sendto() with a 14-byte
ETH_HLEN buffer):

[   11.397192] skb_assert_len
[   11.397196] WARNING: include/linux/skbuff.h:2746 at __dev_queue_xmit+0x908/0x3010, CPU#2: repro_case40/364
[   11.403693] Modules linked in:
[   11.404898] CPU: 2 UID: 0 PID: 364 Comm: repro_case40 Not tainted 7.4.0-rc6-g07aa4b02beee #2 PREEMPT(full)
[   11.408313] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   11.411219] RIP: 0010:__dev_queue_xmit (include/linux/skbuff.h:2746 net/core/dev.c:5001)
[   11.443546] Call Trace:
[   11.444532]  <TASK>
[   11.465074]  tcf_mirred_to_dev (net/sched/act_mirred.c:242 net/sched/act_mirred.c:237 net/sched/act_mirred.c:328)
[   11.468487]  tcf_mirred_act (net/sched/act_mirred.c:489)
[   11.483844]  tcf_action_exec (include/net/tc_wrapper.h:59 net/sched/act_api.c:1175 net/sched/act_api.c:1149)
[   11.484996]  __tcf_classify.constprop.0 (include/net/tc_wrapper.h:198 net/sched/cls_api.c:1779)
[   11.487251]  tcf_classify (net/sched/cls_api.c:1828)
[   11.496727]  drr_enqueue (include/net/pkt_cls.h:164 net/sched/sch_drr.c:316 net/sched/sch_drr.c:345)
[   11.502697]  dev_qdisc_enqueue (net/core/dev.c:4386)
[   11.504339]  __dev_queue_xmit (net/core/dev.c:4501 net/core/dev.c:5060)
[   11.521463]  packet_sendmsg (net/packet/af_packet.c:3177 net/packet/af_packet.c:3209)
[   11.543348]  __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
[   11.553605]  __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284 net/socket.c:2284)
[   11.559198]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   11.560795]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   11.589364]  </TASK>
[   11.590348] ---[ end trace 0000000000000000 ]---
[   11.592277] skb len=0 data_len=0 headroom=16 headlen=0 tailroom=304
               end-tail=304 mac=(16,0) mac_len=0 net=(16,-1) trans=-1
               shinfo(txflags=0 nr_frags=0 gso(size=0 type=0 segs=0))
               csum(0x0 start=0 offset=0 ip_summed=0 complete_sw=0 valid=0 level=0)
               hash(0x0 sw=0 l4=0) proto=0x0000 pkttype=0 iif=1
               priority=0x0 mark=0x0 alloc_cpu=2 vlan_all=0x0
               encapsulation=0 inner(proto=0x0000, mac=0, net=0, trans=0)
[   11.592294] dev name=ip6tnl0 feat=0x0000000e401d4869

(On 7.4.0-rc6-next-20261211 we hit the same warning through
sch_frag_xmit_hook() at net/sched/sch_frag.c:156 before
__dev_queue_xmit(ip6tnl0).)

Fix Discussion
--------------

In tcf_mirred_to_dev(), before pulling mac_len in the
`expects_nh && !at_nh` branch (mirroring __bpf_redirect_no_mac()),
validate that `mac_len` is valid and that pulling it leaves non-zero
data (e.g., reject with `err_cant_do` if `mac_len < 0 || skb->len <= mac_len`,
or drop the cloned skb if checked after skb_clone() so no skb is leaked
when `skb_to_send != skb`), and ensure the pull is safe on non-linear
skbs via `pskb_may_pull()` before `skb_pull_rcsum()`.

Note also that if a zero-length check is placed before skb_clone()
(lines 292-298), it avoids allocating a clone only to drop it.

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
