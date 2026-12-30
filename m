Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798630060;
	b=yE7DKioTB7R+psOoHPgWR4E+Vke1KQrYMxyFeFvCCCRjcAksDzJSdix8vPxeGU2tf0/g
	 aQcBSYgpWk+xy4HXfrbKgvtllDHlNOcbUFTvhM4UcXm/D9YdLO0JdOYs7ICzSDRuf+jJj
	 pzmd6kYcbMF3WTm8T+7kPqgXnE5/uREhifWXjUUu1RCXHeSy7WVVNnXoa3erp0lD5jhSY
	 yuqPUWUEe7VvXTHQkA4Oq5rxpIZRHGXa9Uy0Tc0i59vw44PY8IcpWmUDcqcVVP0+1ToSt
	 ysXYxeyS+wxh0OtOoTXrynuudy9lBS9+4QiyES9LJvCdwlPt1G9Drgu5AHGupyV9P+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rJFFlj43g+xMnVmL5huZshj7s+nSoIZYYFEgd5Zt+Xw=;
	b=Y6OeWc1dPVoCRVpjb4QtPEGBjxI0oYRoc/A2mnXj2RwpHVOci28knarq53xzBu9TA9Sg
	 2BrNn3uA/G8T9dM6JDXnF+wJ7NdusDwOQpObwL1dv5ar2cdkBzTuyadKJtItKFm7Wa/nt
	 XH1dHRXx2hscBcgkY56zcWexRyMNA0DOzaXtDl+hdnAcIFKvSCUghab8DczYPmtkTKLny
	 olwlOrDiua7vgCG1oC/DJqCd5mSqsjUOqHaIebzkQqXXNoTlgWsW7Hyz1IwILiIP4JWDG
	 XuC9So4Gi900+TtKfI10p4zSHxV26UkYWNZQ9TCJ+nb9+KnvOgcmYT72oe7fVjsbXMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=jppnbZX3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6A2606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A6A2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=jppnbZX3
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-6820c83584cso5998460d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:27:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798630058; cv=none;
        d=google.com; s=arc-20260327;
        b=bJT6Ai5oPluAb906VHkPk8V97GfAQagXMjuLRSCM3lYspZ7bOiBdqFyGRQ3SdcDWUs
         TIoWv23BqLvBwlLs3QKxxhHtzOmmZeonyUSzn2TbSXIow646S4hZMht4BsAQBaIF13Ot
         DKVl39N2YknBRe/UUjVRUQeqFudRYaLSAMO/6K8BFefvjcS//kLPi/zikXFjbWKGRxZ0
         Bj/BO/eYFeWZ0mZmb/0oIbHGCQKrZHH2dDVjXMa4zorHT/ZuapDP0bOnK8AXHmb2bJLM
         QHENr1k5NfcFicCCD2Zf8smZPQDjMic7tuaYiO/pvU9cnaw02cA3viB4wtR5sHzBsTyE
         EI0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rJFFlj43g+xMnVmL5huZshj7s+nSoIZYYFEgd5Zt+Xw=;
        fh=As5z1rSO1apEFNs+sPfjrLv0w6F0ZzgLm3Zw0Nu81a0=;
        b=A/r4tV30qfXQSlUHmtLESLV4mxTaszKTrK2Y34FQdZJ0xORAGl1M4HY0J00/fDZrqm
         4J2C6G6NKpwgiSAkyLfVveAyPV0L/Jd8quGfU4XXdW7PLm0ex9w5MEmpoNTw39iKHCVL
         kKWZvyCqxevipnxcyYMSUjOJIMMj2j61zcUW/dBdQhmEbR8zEde0u2SGJf7HZMNj+OBE
         sQ96ZBgJ4eP5eKu0jWeWKbWAfQcxZclFZT3XsVsxKFyxWckqDfbDGs+NUY9i61uXWC4h
         0mFIDlzYxgiC5l/MMG2bixdb86fv+kdS2WkuvRPt0/sYHw4ZRLI+SV16HkZi+fk7Eu8p
         ry6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798630058; x=1799234858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rJFFlj43g+xMnVmL5huZshj7s+nSoIZYYFEgd5Zt+Xw=;
        b=jppnbZX3uCXzgJ/ujHErCEHnl70jr9IptpxL4heoY/ae9P3Hx+6OmT+S1QOrlgU2h0
         Pnsjs3ROl+47uvBlAIXyu7fsLzRFHJSTx0UxEqpnEixLzmh0AcBQIJP9JFMiYuqbKWtw
         qAk4me7s3o1gK6EMNGJOQLquEs/9PdyzoWkV8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630058; x=1799234858;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJFFlj43g+xMnVmL5huZshj7s+nSoIZYYFEgd5Zt+Xw=;
        b=nM7+B0g97Uyvowt03uVuM2P1Nsn3iDenZ+kz94ghVB2T6n+csfB1kvDqTDrfPL5toU
         e3vQMRpcaav8ALtXeZnw8zWeS+OLA7zDedTpwY//gPQ4C0mE6R7Xf9ep1PAnGWPillVl
         yE7ezQRW+YMA4BeB82OUP9KqfEXUUAboPPCyBZRZ3ycPZhW4OwFiTnKCIGg79CSSs8MY
         Cg/TaHTSgneQIqUSzcx/Tf3WnRpSe6ic1MVsBPIKCpaG7Wo+ql90Tu2YG2nIkTGIDEFY
         kiNVwW2SFvMdcQuJig3gmU46fZ1wgb4lhEGhMf0kfvEAq99kSNEifsY3el7engb9dFQf
         n0CA==
X-Forwarded-Encrypted: i=1; AL+hErHfX9v85Dl9CqUOyVBprBUY2TsKzSIzXTt2AbnrOhFpoaraMyc2tkUbpnCkIgiq+jHWqwYaSC/9hJahnWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqVVshLQ4mogGCDVdP7n/jDFzRnI2Rz7CsGwRIkYz/XwsnURZt
	yczrHyBAgPjeuVnNEkCWAvMY2bcc8FnjqyuT/A7+J4+SIRj53mT6SVHo0TcBS7kydxcuGU0dJWQ
	1uZmJvNbMlZDBNjbJwGTSE6EjzPkFso5EXEShZOvr
X-Gm-Gg: AZFdTZdkT5ncoKu0r8FPlsk9D/Ez66iJy5c4kKjcDvfFmrBQzsoWLKgrHOc7OZDO9su
	fHHQZ8PCWt2KzxQd8FgdP/1ytB8Qmai+VKeow9P7VbWkMO5/OBnYBZJ2psmGkzx2SPOyVoYukl/
	o+Zx9KaYz/Yj1Df2wo0XtuzFqnRCPUmUAe3h+o8jM+fTza0PFfGJTno4bAq3pNNhOYG4vO2EDQ2
	8CT61NgqE/z93nN2j/z62a1KkeOmHgsmg7GbB5hf/EMbp0172uXxhLj3Zzpl2BoAJiBu6nEOlaX
	VLhdA/bVSHXc/cYr1b2HAQ5VvLpxyswQHDlvDbO1D//XV4l/fKo3laIt61Lax7h7kJXE4gWhcQr
	7BqOU7DP2lUeHnXog62Hwq3D5KMhZ+tl2ePVU433QfCkHxkPfqWGK9ODxqj0SyVLdQYive3kvVn
	aTrrj5AfScquZIMZI=
X-Received: by 2002:a05:690e:169b:b0:67b:f57b:e85e with SMTP id
 956f58d0204a3-6820eba402dmr5905672d50.144.1798630058003; Wed, 30 Dec 2026
 03:27:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_C04E4758648883DD6AED07A946AC726B350A@qq.com> <tencent_E25F16C4E231B7D2FBB7AAC6AB3B5A0ED308@qq.com>
In-Reply-To: <tencent_E25F16C4E231B7D2FBB7AAC6AB3B5A0ED308@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Wed, 30 Dec 2026 08:27:27 -0300
X-Gm-Features: Aa3M54qJxCzJ9fyBOdanseoG6tc7KbU9pKlw-PVR9TY2465Yx_iLW77KKC4LyJM
Message-ID: <CA+NMeC_19jtfTfnFfQus-yjcxj8wFAqx=NV1VHrMcLyT520rCA@mail.gmail.com>
Subject: Re: [PATCH net v4 1/2] net/sched: sch_qfq: handle reentrant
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

On Tue, Dec 29, 2026 at 11:45=E2=80=AFAM Hao Chen <pikaball@foxmail.com> wr=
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
> NULL, and defer qdisc_qlen_dec() until after agg_dequeue() succeeds.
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

 Reviewed-by: Victor Nogueira <victor@mojatatu.com>
