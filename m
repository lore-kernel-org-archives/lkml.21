Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798484590;
	b=IKHbbJrOyBJwWPHlBB1+tGHY3/mWhlNE/Xx2JKYjModQfHGajkU8/hMmwfv7KDTm3jLc
	 OIRzK91cj+004U57ind9nq2jyAZANgcC1pbi/u8F1mU4Q0BYj3Ag8EPS8KWr11nOt68RB
	 NxxLpiTgdtngUnZ6IRXQTso5yO0yShnVe3zkA4r2cFS09YHfge3I/OOKocQj1FA5CnwaH
	 TkJw8FraoREn7g3Doxw6Dp4SUN6nj7OfQ3kCvfBLQuzVgJ0hqie++9Mb7g+hGswuXVAEd
	 Pew22ozHBOO5ixTbwEX36Cap7iLzpDsqrnxxi684TsETGKpL9bCP6T5Q+Gir7SXmK2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MwjSkASXvQgqQ/5isQir3b4L+7QotFbawVtUbf4pvX0=;
	b=anFlw2Svy0AInAgLHIZIfboKO5WXmtaNUFbbBa/GgPbgDJSMiTgUX2E1Guj7Y7hqC2ex
	 /fhrbk2v02twpWSwHOHupi9fERBGjR3TkYQSLHXmyl8TR57cWXkG1fVGTU+hFgMIInW7l
	 eTBcwrdwNHhq98MhajqRuMoY0ZzyYMHjOrQTe41iBrJXgwKHVbhBseL9KSoV3g1UUo/SU
	 eIhfTpuwKw3/MaJRYCtvbBDWEQduqNuAeR9Rgc4i8mCUYWcaBQu3Z1I3EbntiN3TeVKMc
	 DBE5Vwr7U1a4ZlX+AiVrU055dCt+ry/uNTuREXHZk+doHvHiZOAAFrcb/4sdJlki4Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=FiB1OWnn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CDB606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CDB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=FiB1OWnn
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so7792440a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:03:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798484588; cv=none;
        d=google.com; s=arc-20260327;
        b=KQP0Wmq4r4bhJmvWNyv+P5ldbVgRXoQGs9lG9WDefvcPA1n+shj7WpfAfLAODMGd4U
         il/YT2hkLjie1bzKfemfy+BGfuVoobkmdwfnBQyqN3zsPs1ca8ikdXYf13KfEKQORgKy
         f5PTlzlq7N9qc2tIbiacVWMWyrTe8E1B6fxcfUk403CXZPyVyjVSu9Sa1mgSHoOyoRIt
         kcJlBBN2/yPbtaUbbb7Ji3Emi+4Q8O9z2cGXVHt13+qfoqzJ3NpzXDNNrEhwgvRHCllP
         FzszGabVfyPSgATHWpYq/G2xx7FQ4dJ7aNP6B2ZD7rQ3jejKr2LH+A0MV1W44glhynxM
         jSJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MwjSkASXvQgqQ/5isQir3b4L+7QotFbawVtUbf4pvX0=;
        fh=T9yotPf8h5eteYTkGbzEo/3nT6mjionMf8QFJ9pMDfA=;
        b=shrBHNshPBbw9uOS1dO7Zoa1g7h4Ri6zCPX9y++ro3HV+3xfx0bGBqorCN/lqYID8f
         rQXTSgFfzra181VRkSZ7SSe1QuFjNt2vIb9xSjI5sL7efDMJTA6mpqWJwDvUzirJrBtI
         wjOXBpOJI5OVLBf42VAyfSTZMyR4ytW6CcU0wriGEk545NIbExI3/vd/6BG2gW+iNHAh
         Xp4ifkxJCcKEV25e4wESZy0c2uChMigCGDO10ImKGLVZcnAi2s0yy7pXPK4ParcPeCPa
         IodEB7gQfgs7iABzaI0MJQijiTr3k8WXpyskWCIm6pTDumVXI3GOTIGzSZTUm76CSsUu
         k3QQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798484588; x=1799089388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MwjSkASXvQgqQ/5isQir3b4L+7QotFbawVtUbf4pvX0=;
        b=FiB1OWnnVZzE0u4FHe2R/QHXach8C5nZpMV0qRhpibKYsvxbDlZjpgK63ZeVz5y3yR
         XKQghK5YnokVUGSDfV9y1Gt72lu6tIf6/UbWJFBm2r3I2QQtAbKbh0lmqu0Lv6k19UiK
         7vwqM6qDjQYeW2/dKH86ku7H9BzoFzKBVsdDA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484588; x=1799089388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MwjSkASXvQgqQ/5isQir3b4L+7QotFbawVtUbf4pvX0=;
        b=VPW1fW8Ow4yGwWSfXHHcZq+0C7K+877AY0l18Jjoe55D92FHZCo34LPAbONqryATTY
         W23vaFEgfawFpNuF0+FP12mRzAOs5u6h723Qs/1FQZUAHxHqBPBigKgXhuWKJHxlFMXy
         y2KhpF4s7eFjSFLAgH8QNEtAIJx4GF1K+HZTGBCx0IZ5Utucq3gU8qOLKW9bAZZDdLIP
         /3C8dcqtGuLoPZayQvrnKv5Ww9EzxvNfWDyelWRD3mGvYu+GtjIl117hUtMqXc6WQVE7
         02SU1iJpJ8dZMgvcDsZPxksW/CM0VaatRVIUa4KTF2tSDc/ibzTIwpv0ReY6bkEmBlkR
         jZnw==
X-Forwarded-Encrypted: i=1; AL+hErGQyxFzaSG9d5OWpDUeYvvJoWR5saEVjBM5Ly8/rj5zV4JYZ99gOqUInVQMkBfHyv8axKpgSf8ANzshx3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3uIzvBVE8JcFyJPZbJoHgXvra4Y00LLpapNACxH//l3YTLKZl
	F9J459rAV/mmpYXl8lw05DVyGmlxOu/WQzCnWJc8q368b9CqmOG9AiV5Q6tpLIp9+Dh50n9n0Zy
	H94G2AwYP98hHPPnOzdIye5QbFokfxoz6LzwpS34x
X-Gm-Gg: AZFdTZdW5nJyhgoSDgR7v/W7IVZL/ISz1mR3Qer60dlGb0+OSEPGnPw2Yb53OFMu084
	xJ10YXoCCOEt/2xwsvsFMhgFub97DdNJ1hQabjE1wptge3QUoC2+uX0Ir+Luofs4DEkPdWSuVg5
	zgT9R3gCEV5SLdtjo4HoNimrac+fCkjYxTOe/i5puh4Vl6hq1sC6q/dnYr5cpBHfnVxNuidoMDu
	B20dvVEa1OtJUk+ALaA5q8XHIEfTweBsWmh9zMEeGoDrCVa/u1aZzMgHK8H5Cnqt3fgeWNHz5aU
	i9x4ykmCPc81E3yif8QrNfVYtiTc5ygymF+YNPWu0KTEuEdhCXXX5FNDQTY1jZdGMoCZLj8cvVT
	96yaVa7jurQWVf0W6/tpX9YJROx5dhR3aUNSO30eDsSBcmYLF01/KHIxaENeC52ZCQwtoaRvX
X-Received: by 2002:a05:6402:42c2:b0:6d4:6572:508 with SMTP id
 4fb4d7f45d1cf-6d999d37dd2mr4882738a12.20.1798484587835; Mon, 28 Dec 2026
 11:03:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_6C12AC5A69314DAF5A28897FDC1AEEC3AA0A@qq.com> <tencent_78FF54D56AB548AB681ACDC25C1CECD66405@qq.com>
In-Reply-To: <tencent_78FF54D56AB548AB681ACDC25C1CECD66405@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Mon, 28 Dec 2026 16:02:54 -0300
X-Gm-Features: Aa3M54qeOBCVafiW0X_X53iWpEYEWQd9Zbq8L_CHc-SI4-1Cd0FUyOQkDspHFCo
Message-ID: <CA+NMeC99z7po46a=Rhw6uA8S684NEKTQKxTd-iv5VXHeNW9tMg@mail.gmail.com>
Subject: Re: [PATCH net v3 1/2] net/sched: sch_qfq: handle reentrant
 qlen_notify in qfq_dequeue()
To: Hao Chen <pikaball@foxmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 11:28=E2=80=AFAM Hao Chen <pikaball@foxmail.com> wr=
ote:
>
> qfq_dequeue() caches q->in_serv_agg before calling qfq_peek_skb(). If
> the active child qdisc drops its last packet during ->peek() (e.g.
> sch_netem feeding a zero-limit child) and calls
> qdisc_tree_reduce_backlog(), qfq_qlen_notify() synchronously deactivates
> the class and aggregate and already selects a new q->in_serv_agg via
> qfq_choose_next_agg().
>
> When qfq_peek_skb() returns NULL, qfq_dequeue() continues with its stale
> in_serv_agg pointer and calls qfq_choose_next_agg() a second time:
>
> 1. If another aggregate is eligible, it overwrites q->in_serv_agg and
>    strands the previously chosen aggregate (already unlinked with
>    LIST_POISON2). Later class or qdisc deletion enters qfq_slot_remove()
>    and faults in hlist_del():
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
> 2. If no aggregate is left, qfq_choose_next_agg() returns NULL and
>    qfq_peek_skb(NULL, ...) dereferences NULL.
>
> A similar issue exists for nested qfq because qdisc_qlen_dec() runs
> before agg_dequeue(): if inner agg_dequeue()'s qdisc_peek_len() drops
> the last remaining packet, inner q.qlen transiently hits 0 before the
> dequeued packet is placed in gso_skb. That prematurely deactivates the
> outer class and aggregate before outer agg_dequeue() moves the class
> back onto agg->active, causing the same LIST_POISON2 fault on teardown.
>
> Retry from the top of qfq_dequeue() if q->in_serv_agg changes or the
> peeked class becomes inactive across qfq_peek_skb(), warn with
> DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) if qfq_choose_next_agg() returns
> NULL, defer qdisc_qlen_dec() until after agg_dequeue() succeeds, and
> update agg->budget and q->V before agg_dequeue()'s qdisc_peek_len()
> (rechecking cl_is_active() before list_move_tail()) so any reentrant
> deactivation sees up-to-date service accounting.
>
> Discovered by an AI code review agent. Reproduced and tested in QEMU
> (KASAN, CONFIG_DEBUG_NET) on an unmodified kernel without error
> injection using the tdc tests in the next patch (all qfq.json non-scapy
> cases pass).
>
> Fixes: 462dbc9101ac ("pkt_sched: QFQ Plus: fair-queueing service at DRR c=
ost")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hao Chen <pikaball@foxmail.com>
> [...]
> diff --git a/net/sched/sch_qfq.c b/net/sched/sch_qfq.c
> index 3e2b40b..fe2b71a 100644
> --- a/net/sched/sch_qfq.c
> +++ b/net/sched/sch_qfq.c

Aside from the 2 issues below, the patch looks good to me.

> [...]
> @@ -1002,10 +1003,20 @@ static struct sk_buff *agg_dequeue(struct qfq_agg=
regate *agg,
>                 return NULL;
>
>         cl->deficit -=3D (int) len;
> +       /* If lmax is lowered, through qfq_change_class, for a class
> +        * owning pending packets with larger size than the new value
> +        * of lmax, then the following condition may hold.
> +        */
> +       if (unlikely(agg->budget < len))
> +               agg->budget =3D 0;
> +       else
> +               agg->budget -=3D len;
> +       q->V +=3D (u64)len * q->iwsum;

Moving the budget and V updates here fixes the accounting in the case
reported by Sashiko. However I think it belongs in a separate patch.
It's still an issue, but it's not a regression from your patch, it
only hits an arcane corner case and causes no crash. I recommend that
you drop this part from the patch and send it after this one is
merged.

>         if (cl->qdisc->q.qlen =3D=3D 0) /* no more packets, remove from l=
ist */
>                 list_del_init(&cl->alist);
> -       else if (cl->deficit < qdisc_peek_len(cl->qdisc)) {
> +       else if (cl->deficit < qdisc_peek_len(cl->qdisc) &&
> +                cl_is_active(cl)) {

I believe that the cl_is_active check is dead code since you are
decrementing the qlen only after agg_dequeue returns: if the peek
deactivates the class, the child is empty, so qdisc_peek_len() returns
0 and we never get to list_move_tail().

cheers,
Victor
