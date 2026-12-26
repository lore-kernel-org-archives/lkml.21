Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798312365;
	b=bB6gPtO+pK0NgXql4VyxC7f6bbMQbQbg5d1rqKKHy7vlawo2dewd8qai67Dr76qRYSrr
	 8FC9yHf0G697K9c/MBOfK82TzSRkr1ZJmXMwc9YRxyryu2xeLgIlvag27A3szy0xaP7oS
	 f20YoXC6oOsMPn3jYIjYxXEVu2KYP+nYHASL4bxdNr3HP0a7cwb9M8s6NZC74FhZUBicJ
	 cfcgZaf/uxTfXT28DKHaZM7eNjQDvYkqXr/H36tDX1CYWdktQPYNF5KnsVv4u3i3GEM/q
	 +Gyu4LU2NHxMRnu471LUHttOBr8DEgrdXXR0vc8hnv4v3pBxOYEU/PNNHnNKb1gmYFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=il8BewDbPGr6mpB2RG04iwW++4N4L691Anh+hLgWVzY=;
	b=0tTKTeE2gA1pOXhB4CNZquL/eK2sZTvnhKD6sulqwGrnInd1IdWlHo1AxtFmy/SBs7u9
	 HWefZkdPAdIFvkijBqpFH0B89pLh6k7v5QWV8bPGv/bHNCeY4+bkNpbFNSLTZzDdl4Wir
	 SDYHYqu0wwWOl4zblv22D+08cg18zlWYQjqM+NV0QZoLstucVgKz+SjTk7aoEuIXPZuCp
	 U3fKmghAdFYW1honNaHEQVTL07KiALo+FQm7s/NFEQ9JLm2iMTeg0g0HHpG7w34QsTRW1
	 bWJe5ATH8gszuYWx+pn3gG23hVuWAf2o/0WiMH/AKrLqRKoKJ+dh3jI+IDkaAaJQ9LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=w3DFj6bR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C459606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 19:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C459606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=w3DFj6bR
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-682570df1feso135071d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:12:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798312364; cv=none;
        d=google.com; s=arc-20260327;
        b=HR4KELe++V1/WOqA/MkU70sj8T4axJyHUMbyleJH1f0d14PKh612wwU/cSkwmR2uKo
         LjDkqpoqRvtqjggdlbXmb9c8+Sxkkd4Et607lq40sgnHcxkqn1QmoH3gKRoW0/PCYpw3
         9UDY84xvUdt2eUQQ6YnNDJ4aFXWU8IUZA0dOPGHMObg6o8YVP+qT0fXa9DPopEhMY0og
         qm8Wp4PrhUXoP+TMxAH4hBAkhbHtMLuTfZQJ9H3giPeqbCv48kkyPcR0i860VeXQQGfe
         7WS8aKUdrKNwtVt2EMSZ6n2bx1Zk1sq5MAK5PBWA8/YgjPIWKX7r3xT4f+9ffTeJUDnN
         huiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=il8BewDbPGr6mpB2RG04iwW++4N4L691Anh+hLgWVzY=;
        fh=7FcGrI+rlsmIo3e1ZZ0rsX5VASOSdoZjGA95I1+e7FM=;
        b=I5ViIhxaqcU7ecH15tHB6d9zp2JgKNP7KlKAyqP4XrhVN2jucDgjhtEPYrAvSOSkdR
         +faVmKqbOzTL9KzD3Gpm9+YW/1wIPyJQlpN5KHOGWK8JgVGCNdXfkiks6PtA0xBb+jDN
         EPJ/L34d+0Ckl8IAodRh1eaFIaDhKLk0uN+ssC9ia3thdy70oZjd1c9mlEYbACKsof/1
         nG3SoXtIzfh1vw1yOAg9HColf3mAzjw13a5g0rHEWkcVDeR9OLY3yAfaIf6TNrvZp71s
         +iDM0+Z9ijZ+5jctnWP4PBPEUXPx1jTV4MuTt7/J7p14PXiDecDt3u6Dtw6BSfvGYWGg
         UcFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798312364; x=1798917164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=il8BewDbPGr6mpB2RG04iwW++4N4L691Anh+hLgWVzY=;
        b=w3DFj6bRGnfqympoJRMyxS93XuGAU/S2XA17tZlPaIfpdIj+uHvfMgi7JXVDc+EuIR
         8t69q+8CKthcsHL8BpbQdL1sP4twDvzDuCbV6uOcfqMZ/yjdzOHy/Dto1AIuO0IBpt54
         pHgYpgu9aM0HRtaGPLrmhTjB3WTM85psR9UL8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312364; x=1798917164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=il8BewDbPGr6mpB2RG04iwW++4N4L691Anh+hLgWVzY=;
        b=UEJBcvt82KUlqPOOPHxw4bASfgdBZPe/xFALG8RwH4wpONMlfN1BzINBhlvhfe+RcS
         aBsS/iMJlz6Ov8up4BWI76jwxTArTByxQkpRrAmiqQ0jKLQutB2EcSLkL6O/mFXvI2Eq
         E3B96Ts6VsVv2C8oSGpC1hhOO8vRP9/4LU12x4s5r774p7+4YnCE8XKfjhULnzjr3B2e
         cWhyIqkFW7M7EFKQ3R0sCG3RIiJdp38yXdsF//yswRS4AT1830kY4xJR6HpPsjaIdvhD
         CNu0XxPjDUpECApB9CVhjoMCxu7OzwkIc9S6MTHhUqienQPNwqpLSIBPQKMsnIBZfFjT
         k2jw==
X-Forwarded-Encrypted: i=1; AL+hErGgef8oXIJHQGc/efk28WGRLuDWbtXw+j9djjdk+dfmmEKR+5QDaj2PMrxb/Tbp6nQsHe4On3p+AAYgu/M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXTOelQ6ZrVWoQwpQ4EqfsdCMP1SdodHIPo50j7P3lTBcxHBKv
	nUtxGRlckqALvshB1KGQISVsLwAe9poJvmOR79z3fnc1AGFgfolqnPm89QMEr6sDErPFIdTbbud
	TokLCxaHbcI8QqQ7PkVZFLFGqA6FkFrJHA28VM1O1pdCc79R1H8jIsQEz
X-Gm-Gg: AZFdTZfgqpDmuOZnMzalETRk4EBuZODtkENu5Tp0MOUiZ1EVZW0r2ftFgJB+tup7HOO
	OlpTnmIdu8/o3E0JCmFSTR8Zy7U9kcuigIbr133pfzjTKCeVsjEGtIIZ4jKf6Kwn0CuknCIkcPG
	7IXGxDy9cG1Q+tNKhId+VcFebcrIiWnu3yLga0Qq5r18+hxfLw9jotDo/1tpSfstGs24bzMNXuY
	90DtfuwXWGobNbeYzcM+yXxlG5GzbiFvJCgXGX9cn8rfWKarHyViFLs6cVIR15IuJQ6Rf+A3yBc
	YumyQjV1sPII4K13SAc7SlMW28+dbOmv+mnKu/Cp3wP1sT3b+6mfAMrjuClPdssTIMtL2gJ8d1Z
	4/XNyNnLrwllbT9XdzSiLdOQBIfoEEjWmxoGifZAdU55RrH+vcD/7AAmtyggo+ohTPYDjYyQteM
	LwTQx9h5qiFL9YhdPLkA==
X-Received: by 2002:a05:690e:4009:b0:682:bf1:d303 with SMTP id
 956f58d0204a3-6820ebc1c50mr5808525d50.103.1798312363998; Sat, 26 Dec 2026
 11:12:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com> <tencent_C7DE5AEC3BAA62AC7268FD4E1B5854891F0A@qq.com>
In-Reply-To: <tencent_C7DE5AEC3BAA62AC7268FD4E1B5854891F0A@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Sat, 26 Dec 2026 16:12:33 -0300
X-Gm-Features: Aa3M54raVA70vqZb114BJtfCk7k4udv_k13ImA9US6vXMk_YDEbgGcX4fY3Jyc8
Message-ID: <CA+NMeC9W9nxJUbPS0m3VfZb_jGiKjvmOEETX8n11PM_EhYRY=w@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] net/sched: sch_qfq: handle reentrant
 qlen_notify in qfq_dequeue()
To: pikaball <pikaball@foxmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 10:33=E2=80=AFAM pikaball <pikaball@foxmail.com> wr=
ote:
>
> qfq_dequeue() caches q->in_serv_agg in a local pointer before calling
> qfq_peek_skb(), which invokes the active child qdisc's ->peek()
> callback. A child qdisc may drop its last queued packet during ->peek()
> (for instance sch_netem feeding a zero-limit child qdisc) and call
> qdisc_tree_reduce_backlog(), synchronously re-entering
> qfq_qlen_notify() -> qfq_deactivate_class() -> qfq_deactivate_agg().
>
> When that occurs for the last active class of the current in-service
> aggregate, qfq_deactivate_agg() already charges it and selects a new
> q->in_serv_agg via qfq_choose_next_agg(), unlinking that newly chosen
> aggregate from its group slot with hlist_del() (setting pprev to
> LIST_POISON2) and advancing grp->S.
>
> Once qfq_peek_skb() returns NULL (len =3D=3D 0), qfq_dequeue() continues
> with its stale local in_serv_agg pointer and invokes
> qfq_choose_next_agg() a second time:
>
> 1. If another aggregate is eligible, the second qfq_choose_next_agg()
>    overwrites q->in_serv_agg and strands the previously chosen
>    aggregate: it still holds active queued packets, is no longer
>    q->in_serv_agg, and has already been unlinked with LIST_POISON1/2.
>    Subsequent class deletion, qdisc replacement/deletion, qdisc reset,
>    or netns teardown enters qfq_slot_remove() and faults in hlist_del()
>    on LIST_POISON2:
>
>   [    5.827915] Oops: general protection fault, probably for non-canonic=
al address 0xfbd59c0000000024: 0000 [#1] PREEMPT SMP KASAN NOPTI
>   [    5.830230] KASAN: maybe wild-memory-access in range [0xdead00000000=
0120-0xdead000000000127]
>   [    5.832782] RIP: 0010:qfq_deactivate_agg+0x1a3/0xc40
>   [    5.842289]  <TASK>
>   [    5.842538]  qfq_qlen_notify+0x1b8/0x260
>   [    5.843489]  qdisc_tree_reduce_backlog+0x13f/0x440
>   [    5.844013]  qfq_delete_class+0x24a/0x530
>   [    5.845912]  tc_ctl_tclass+0xf5e/0x1230
>   [    5.851647]  rtnetlink_rcv_msg+0x37a/0xab0
>
> 2. If no further aggregate is eligible on the second call,
>    qfq_choose_next_agg() returns NULL and qfq_peek_skb(NULL, ...)
>    dereferences a NULL pointer.
>
> Reload q->in_serv_agg and retry whenever q->in_serv_agg changes or the
> peeked class becomes inactive across qfq_peek_skb() (bounded because
> each deactivation removes an active class and reduces sch->q.qlen).
> If qfq_choose_next_agg() still returns NULL, warn with
> DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) and return NULL.
>
> Discovered by an AI code review agent and reproduced in QEMU (KASAN) on
> an unmodified kernel without error injection using the two tdc cases
> added in the follow-up patch (a root qfq qdisc on dummy with class 1:1
> hosting netem delay -> pfifo limit 0 and one or two delayed peer
> classes).
>
> Before this patch, tdc case 7e31 triggers a NULL pointer dereference in
> qfq_dequeue() and tdc case 7e32 triggers a LIST_POISON2 GPF in
> qfq_deactivate_agg(). After this patch (built with W=3D1, KASAN, and
> CONFIG_DEBUG_NET), all 13 non-scapy qfq.json tdc tests including 7e31
> and 7e32 pass cleanly without warnings.
>
> Fixes: 462dbc9101ac ("pkt_sched: QFQ Plus: fair-queueing service at DRR c=
ost")
> Cc: stable@vger.kernel.org
> Signed-off-by: pikaball <pikaball@foxmail.com>
> [...]

Looking at this again, I see a case that still causes an oops...

It's essentially the same idea behind your reproducer, but on
agg_dequeue's peek instead.
It needs a qfq as the child. Something like the setup below:

tbf 1: (root, rate 8kbit)
 |
qfq 2:
 |
 +-- class 2:1 (weight 1)
 |    |
 |   qfq 3:
 |    |
 |    +-- class 3:1 (weight 1)
 |    |    |
 |    |   netem 4: (delay 100ms)
 |    |    |
 |    |   bfifo 5: (limit 500)
 |    |
 |    +-- class 3:2 (weight 10)
 |         |
 |        pfifo (default)
 |
 +-- class 2:2 (weight 10)
      |
     pfifo (default)

Now say the inner qfq has two packets left, A and B, both in the netem
class, and B is larger than the bfifo limit, so it gets rejected:

outer qfq_dequeue()
  agg_dequeue()
    qdisc_peek_len()
      inner qfq_dequeue()
        qdisc_qlen_dec()                qlen 2 -> 1
        agg_dequeue()                   takes A
          qdisc_peek_len()
            netem drops B               qlen 1 -> 0
              outer qfq_qlen_notify()   class and agg deactivated
      A is requeued in gso_skb          qlen 0 -> 1
      returns the length of A
    list_move_tail()

If the deficit is smaller than the length of A, list_move_tail() puts
the class back on agg->active, but agg is no longer in service or in a
group slot.
After that cl_is_active() is true, so new packets don't schedule the
class and it stalls. Deleting its child qdisc then calls hlist_del()
on agg a second time and causes the same oops you reported.

To be clear, the idea behind your patch looks fine and is not the one
introducing this issue, but since you are already touching this area
you could fix this one as well.
What fixes it, on top of your patch, is decrementing the qlen after
agg_dequeue returns a packet:

skb =3D agg_dequeue(in_serv_agg, cl, len);
if (!skb)
        return NULL;

qdisc_qlen_dec(sch);

That way, the inner qlen doesn't reach 0 while it still holds A, so
the outer class isn't deactivated by mistake. hfsc_dequeue() already
does it in this order. WDYT?

cheers,
Victor
