Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615495;
	b=eI0f6I50N964aSLOknqrgaEt3QFMMRemkJAJPJR0BRL2+87QqdCu2yVhIdUGvLmjlVmR
	 c06LdzHjSKzbTA2e4J16poDO9aiajI+SCCgLrbhFsI2Y1gujKXpCvhyDPioP9vmTCr/qj
	 EwE4LCpp/oAl2s3ahZrKrgVpjSgqllpDA/BDf5GQ835L6eq6nqtnkANtXNREqdNw9CIKz
	 FAnA8hQtfnX/WbPDOLZXuD0PWBHmEPxAk5tQrnmIRs+wQXMoBuweu9rr6qkYSbWlqIuqs
	 w7bve5ZGLJZfk2WsYqPBKhJmseHAS/q3LQiul/0KG6sMnrO0HuVXwVZuMtIzir8AL4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GfIPvxXiTaYAC64wTPpeRU6wAjIEE8yzAoeJWfi1W5o=;
	b=4n1TTs8cuQITbHgE3ofWxejRKO2E3zGmgQxAupdo/riESosXVmZruHHgZ4MwUkcd6SWG
	 J3CrX9noF7/tSdwN2mR0r1aL60u5nrPjX07Rlxd4ggJsO6ZFylhxu9iVT8gawcrK3pwX/
	 3zjNHEL5tw06TkBUIVcfeMkC6uuqmFIlhfEzRKUOy8YIj5OSg73ZYZFjoD+cZNpDJpvWt
	 Vxfe7n4+Gf3ebqSdVOkLgE8/9N77a/kc0xhghF4b+3nd30ukBiRwkKoed1NR5w1fEyYOv
	 RuS+y0j8aYiWyprW3lM/isICFm2Lh0jLw52V/rawoqcAsyW1+8cWQ+Szpa3FWGueu+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="gs+p/ML+";
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB89606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gs+p/ML+
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949dc497896so299301385a.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796615493; x=1797220293; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GfIPvxXiTaYAC64wTPpeRU6wAjIEE8yzAoeJWfi1W5o=;
        b=gs+p/ML+3Jn2mKX94uzAgxR4aHwYeSkQTW/UXYK+4ZAWMbzxGCWY3U5u3gxg3MuvZK
         ePU4Q4wyCWd1dhE6ko73yjyvjNfXwxwDeqLMnC8MqhbLlaJ6CfkLY+B8rCarMTVaQYwq
         TtkIYpo1ZaXefdzfdr58NsosbY0+lsKtxgmeP5kKOdDfN0338OvsiitcdalNUDjTCqat
         8RE8Ffe14uk4NGhkPlHsgYvbJtCmqn/9r5fVMmuDGFD+ECjWcqOmicN5LsConOmsQ3uW
         1Poi0UuskgS2bsr0yeb6JdvILXsCd6A2BZW8dlCDSY/IJyvZwVoh7DPoWr1d66ihc7J9
         HmpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615493; x=1797220293;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GfIPvxXiTaYAC64wTPpeRU6wAjIEE8yzAoeJWfi1W5o=;
        b=0IDFNAT5o66oHXyCVDu+hNP8qQQemBEdqSHxSxspNKuxQe9fmpD/YERqMKIQnkdK91
         GuMxRRr1DWU1jUs/ZVPpbPznZIa61lny/s/z/MG9nvwgegQTILuaArW3iMtmEHdUywAZ
         3ZaJ4LonB6FlEsDYgYSTc8Q1WeKldlyLwqdfeV8mzSM7svwDL5QGpnppGJqVYDHj4aoX
         JkxebRPR69bhIpAhHpz+SJ3R3LKm7HiafBEM9fwLr9Bvtpbb/80VGX+CFM3O52VWO2iN
         05FierS6DqmC6rUe42PPH046F3bgjy7D+9FMsKn7bcmyAeuxw1aArW8w/XwgXiGgmXQ8
         Wyjw==
X-Forwarded-Encrypted: i=1; AL+hErEatlCZkXsS2xhtWd/HPTzK9FSnU58EubO+Ba59PD2XWjcokioXaYfkqDjC520RYBEVHD93vEArAT7yboQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d880Bn6lxuP9PlzKrDZIUa/H7RyN9cCYmhkBYA3TRKXwve1PJ
	vbbnTp6FkGLZL+VhpnEDXFxeQ5J6xlmaSifu2Yva7cDPUvR/aUyBnPQPuJ4rNnzUgQEuRodkC5I
	cuxL1bYIS0g==
X-Received: from qkhb23.prod.google.com ([2002:a05:620a:4f7:b0:946:957c:ad24])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2607:b0:93e:78b7:fa4e
 with SMTP id af79cd13be357-94a827d84c2mr1298727585a.37.1796615493219; Sun, 06
 Dec 2026 19:51:33 -0800 (PST)
Date: Sun, 06 Dec 2026 22:51:32 -0500
In-Reply-To: <20261112075445.3555341-1-piyus@iiitd.ac.in>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261112075445.3555341-1-piyus@iiitd.ac.in>
Message-ID: <willemb.24906a6726805@google.com>
Subject: Re: [PATCH net] net/sched: act_csum: bound the IPv6 jumbo payload length
From: willemb@google.com
To: Piyus Kedia <piyus@iiitd.ac.in>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	netdev@vger.kernel.org
Cc: davem@davemloft.net, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	linux-kernel@vger.kernel.org, Piyus Kedia <piyus@iiitd.ac.in>, 
	Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Piyus Kedia wrote:
> tcf_csum_ipv6_hopopts() takes the payload length out of a hop-by-hop
> jumbo option and stores it unchecked:

> 	case IPV6_TLV_JUMBO:
> 		optlen = xh[off + 1] + 2;
> 		if (optlen != 6 || len < 6 || (off & 3) != 2)
> 			/* wrong jumbo option length/alignment */
> 			return 0;
> 		*pl = ntohl(*(__be32 *)(xh + off + 2));

> tcf_csum_ipv6() then hands ipl = *pl + sizeof(struct ipv6hdr) to the
> per-protocol handlers as the extent of the packet, so a 32-bit value
> chosen by whoever built the header reaches the length they read.

> Both guards downstream fail on such a value.  In
> tcf_csum_skb_nextlayer(), ipl + ntkoff is an unsigned int plus an int, so
> an ipl just under 2^32 wraps to a small number and pskb_may_pull()
> succeeds without pulling anything, while ipl < hl stays false precisely
> because ipl is huge.  tcf_csum_ipv6_udp()'s UDPLITE arm then admits any
> 16-bit length, since ul <= ipl - ihl compares against ~4.29e9, and
> csum_partial() reads that many bytes off the end of the skb.  (The plain
> UDP arm is not affected: it requires ul == ipl - ihl.)

> With payload_len 0xFFFFFFCA, a UDPLITE header claiming 60000 bytes and a
> 704-byte skb, KASAN reports:

>    BUG: KASAN: slab-out-of-bounds in csum_partial+0x103/0x1f0  
> lib/checksum.c:119
>    Read of size 4 at addr ffff8880259642c0 by task syz-executor/13111
>     tcf_csum_ipv6_udp+0x19e/0x250 net/sched/act_csum.c
>     tcf_csum_ipv6+0x63c/0x780 net/sched/act_csum.c:549
>     tcf_csum_act+0x34d/0x480 net/sched/act_csum.c:601
>     tcf_action_exec+0x109/0x390 net/sched/act_api.c:1161
>     tcf_classify+0x13d/0x440 net/sched/cls_api.c:1875
>     tc_run+0x31a/0x460 net/core/dev.c:4491
>     __dev_queue_xmit+0x1a7e/0x2390 net/core/dev.c:4890
>     ip6_output+0x280/0x400 net/ipv6/ip6_output.c:248
>     rawv6_send_hdrinc+0xb90/0x1170 net/ipv6/raw.c:663
>     rawv6_sendmsg+0x10d3/0x1260 net/ipv6/raw.c:908
>    The buggy address belongs to the object at ffff888025964000
>     which belongs to the cache skbuff_small_head of size 704
>    The buggy address is located 0 bytes to the right of
>     allocated 704-byte region [ffff888025964000, ffff8880259642c0)

> The packet is generated locally through a raw AF_INET6 socket with
> IPV6_HDRINCL and leaves an Ethernet device, so skb_network_offset() is
> non-zero and the sum above wraps.  Reaching it needs a clsact qdisc with
> a csum action carrying TCA_CSUM_UPDATE_FLAG_UDPLITE, which is
> CAP_NET_ADMIN in the network namespace - reachable by an unprivileged
> user through a user namespace.  The folded checksum of the out-of-bounds
> bytes is written into the packet and transmitted.

> Bound the length the way nf_ip6_check_hbh_len() already does for the same
> option: a jumbogram carries payload_len 0 and more than IPV6_MAXPLEN
> bytes, and the length it claims must be backed by the skb.  Once *pl is
> bounded, ipl cannot exceed skb->len, the sum in
> tcf_csum_skb_nextlayer() no longer wraps, and the UDPLITE comparison is a
> real bound again.

> Per Documentation/process/generated-content.rst: the out-of-bounds read
> was found by an AI-driven fuzzing harness, developed
> jointly by Kapil Vaswani and myself, which exercised the csum action
> under KASAN on x86_64.  The root-cause analysis, this changelog and the
> patch were written with the assistance of a large language model,
> and reviewed by hand; the before/after testing below
> the --- was run by us.

> Fixes: eb4d40654505 ("net/sched: add ACT_CSUM action to update packets  
> checksums")
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> ---
> Tested on 7.3.1 with KASAN, in a single-VM qemu rig, same .config and
> same image before and after; only net/sched/act_csum.o and the relink  
> differ
> (kernel build #2 unpatched, #3 patched):

>                jumbo length  payload_len   before            after
>    variant A   0xFFFFFFCA    16            KASAN, VM lost    ok, exit 0
>    variant B   0xFFFFFFCA    0             KASAN, VM lost    ok, exit 0
>    control     none (PadN)   16            not run           ok

>    before, variant A: Read of size 4 at addr ffff888024cb6340, task 11851
>    before, variant B: Read of size 4 at addr ffff88805fe8e9c0, task 9555

> Both faulting runs reach csum_partial() through the trace above.  After  
> the
> patch both programs run to completion with every setup step succeeding and
> all four sendto() calls accepted, so the packets do travel the egress path
> and the action simply refuses the length:

>    ntkoff=14 pl=0xffffffca ipl=0xfffffff2 ipl+ntkoff=0x00000000 \
>        ipl-ihl=0xffffffc2 ul=60000

> The control is the same program with the jumbo option replaced by a PadN  
> and
> a UDP-Lite length of 8, which is inside the packet.  It was run on the
> patched kernel only, since what it is there to show is that the patch did
> not break the path: the walker still accepts an ordinary hop-by-hop option
> and csum_partial() still runs over the 8 bytes the packet really has.   
> Only
> an unbacked jumbo length is rejected.

> Reproducer: not included here.  This bug was found with AI assistance,  
> which
> Documentation/process/security-bugs.rst says to treat as public; the same
> paragraph says not to post the reproducer publicly.  It is a short shell
> script plus a ~40-line C sender, tested, and available on request.

> Conditions it needs: a clsact qdisc with a csum action carrying
> TCA_CSUM_UPDATE_FLAG_UDPLITE, on an Ethernet-type device, with the packet
> locally generated so that skb_network_offset() is 14 and the sum in
> tcf_csum_skb_nextlayer() can wrap.  CAP_NET_ADMIN in the network  
> namespace,
> which CONFIG_USER_NS makes reachable by an unprivileged user.

>   net/sched/act_csum.c | 25 +++++++++++++++++++++----
>   1 file changed, 21 insertions(+), 4 deletions(-)

Commit f544de87c3ee ("net/sched: act_csum: reject over-long packets
before adding the offset") has already landed in net and conflicts with
the tcf_csum_skb_nextlayer() change here. Please rebase on current net
and repost only what remains needed (targeting net if a concrete bug such
as pl + sizeof(*ip6h) wrap still triggers, or net-next for stricter RFC
2675 jumbo validation).

pw-bot: cr
