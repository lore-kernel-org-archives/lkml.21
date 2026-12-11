Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796986596;
	b=TYYjrpb7V0ut0IRVrWIxg6iKGZcEdesxlsSM7+Yc9OY0sNs+KHxN5s37OdQVsqqdtCjL
	 3S4zyb4CzFNxEO4bd5l/cLpt9B6i9gFkYy+G/45o3jFf0tIr9cwwqTu17T7txGfLk6HEA
	 sdu9CBBbLzxMHUj544UD4wO13PGxmHvaxOSlM46UgPWuV2+PeLTZG0oNuNRkqxSTfHRBU
	 UKLqSuPmUeMwYw4mW43NDYqhxMbIWERkfA6n5n+pNupkcP4rIHr0UOLNzhRAadL7aiMrX
	 64Xvg7+JEgJEcRYz203z49R151cHAE1bBxsn+NQ64LdO5HI4X1Pa71P7SyiQvkaxhJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V3Z618YSPJvccTsVmGSDUmoVY+tb1hz9l5mHiChUpHk=;
	b=hLuBZDGzdtkPe+yMk35D4QuDqG1cIlhVgeTEVstccl2uViXZ5rCc6ORIsmic/7RfZeOL
	 qu2dyDPbIT4E1h6krcG9GyftacF08OhUpES0KPHKYO6t/WtQ8X3lRo04uPR/dF4yGrYIQ
	 RKLkRIoVGAQg/Ndclei3uPoYPRMVoQCkZyKVgWXJ1HEQTkMpu2UTQHz/1qi1OQxNNMsHe
	 ZKVLBEVMcUX145nGynBSGriwFdmIsRAaeeTXB2wLrqOHfHItxUdU4wj7VsuuLadoB5uDr
	 MugdrfMcoyS/AZZVI7KpXeYMGCYBqyPLJ+YvQSep/sGzNopnsY0VodEGWvXYlSa53tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=D5Iq9FZP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81949606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81949606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=D5Iq9FZP
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so510444a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:56:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796986595; cv=none;
        d=google.com; s=arc-20260327;
        b=CjlkDtKSwtKjKxSw+VAjncVE3eX0r+cYdMUSSs8j8v7dpd4IHYpqUkVeokodhK2nZx
         sC+eYJ7PAbRMKti3mu3guDOU7yp3c5SXiI9W1fs/yoPWzj6uWIKLCHnewBt1qkEptEOq
         1GpofEPG/zQpUhyPVdaYXoXhlZN2H9HdmNsHVlo31MJqbqzHpHkKo5rUHkENu2Cy/giG
         yDw3WcOTMwnQrX0to64my/QJH3at7hpSoC+EzcM+2Eic5cvccKca6xqfcEVOos+Hjhjo
         vfReSpDGsS2CVkdOTtxiy1/fuqcqHyD238qj4iaMtp8CX9eOC3Z1SMkOHlUEpWDYOZlp
         IQyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V3Z618YSPJvccTsVmGSDUmoVY+tb1hz9l5mHiChUpHk=;
        fh=RsvPN/fQsEWfEmV6yU4v59zatZPYwYVyARdJ2HPJAEA=;
        b=FR/JW2BFr4fB7G+E+nvQTRUBKkl/85/wvJtJUNt6UmAO6xfshIMY9jruSbcRNx5Wir
         LlT288ANyhsM0vnBhKlXgMQYZQPjGTIfg8spsZxyUQmHvTFAaRqURZfmyKdtyO10BrJy
         XzQZjGDsZ8XsLep5GA48Y4hy/3i9obRYYE3Ao3+oyeN1pRLr93FJQaTiOX3fe/WvXhl9
         PtbvR/1xKPQMOPn7EwACMIVjBGaK6n3EC52UpME8GNQjLDqQDpN28qWJjwVSx44cypO0
         BUKxwziFoyJH+xEQxejj9DzVmdAd1f9/gFm+U5i3XxPy7yVT1I9Ghms8KXcEK5uPb2yX
         H5lw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796986595; x=1797591395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V3Z618YSPJvccTsVmGSDUmoVY+tb1hz9l5mHiChUpHk=;
        b=D5Iq9FZPwMrqYtl1KagqoPJ/3JJxfN6OXx6vQDNU4ZMIhZQ8D3A5H2Pu5HGb1MTu6h
         fStu/2CHulT28BWfMWuADhcBedg6wd92QIw4ZomyL+C5+UEqYN+AVSgAcZngu+YBnqsR
         Y/+fFrtLudBUhbXB2pLc0j2B09LdWr6C2VOs0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986595; x=1797591395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3Z618YSPJvccTsVmGSDUmoVY+tb1hz9l5mHiChUpHk=;
        b=UYHAudELq7k6cvDRZTOrsAHbFbxBDfJwbE2ThxK041jcAJZkh6F7ob4oIaRjsyAFkn
         EirggnK1dlHoC1x8dG4owAoxV6R8Q1o9BnTR49AWHtRkTx6mu/b/DvzHz6zTIpdaRaF5
         sxPmhQ+UYiXAekmltvAHsbjkfpUgV8bmE+NwCxOQ/1nYPv51T92UUVhGA1MKLFp2CyFI
         0TAUxZWmtVSH6JJA4b1jX1I/RT6RS3JPm4AinZlmyKUYipttN/ZBlkDvc6EGrxZJanyC
         qwQJl/LfS/Hk5i/jKIRJfTCvHjfF9YeGfw6ZzxehOPNNfS7+h7pdB5JlK5zlnZWGLgth
         BSDA==
X-Forwarded-Encrypted: i=1; AL+hErHehnj8+P2Y5NgpIakLLFUOeYW4nMpkmJBTijC6uZiNHwPyxRU88MG1KJqNAfsmbTZJuJhjxpmq2arvCL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH73mAKRkR3bkcoQ32h+/3vKFI/TKj5v+bTXvB3g8ilNDgP/mYs
	1OGJdgj8hznBFoujI3NrophjPPKDAYTQOLnqXF+P4C1jSplwlWO1CXJ8oIVGga/ADRocRhwdVKp
	h3goitLsIwwHQxrDQrBzEKk+cxq57TTBiQcQjZ2ArMyS0sw50NylF/KIZbsUL1A==
X-Gm-Gg: AZFdTZdVRiCdR42GN9K9KfZtWURs42kU+xSTkKwYHqRHooewCfXx3Yx1hLR603rmuvT
	DR3Xo1z/lq8O3QFFyrIZYuGoQqaHVpDxZq7vreS5ytAIqKZ2lUhVTH2SGKIUEa8Qz6A90zjetH3
	zMwQJX8RySqoExnjVVzVoWHLEDlstdhH93nCFRPXZ4CXMFiHKtjnU0fgxm5gAYPe8CwYkaQzdkl
	TcPD64N0u8lC9UoBIadi4jFNeVwnmhMPBFCE8A08HbpDN6mxWEsweqHAuISfWhFF5DP4zAJ9h51
	zvlAIgB+C9SDrFPUy7qPJHASuuszy2wtbQXl1YdKdaAsh9o99dI4Bj4dtL/U2OieD28wYgM9OvU
	kMT+PmrY3LfP7Z/qcP1daPIAenPn79UYVVlm27i/+voRNmgltDaG1GP1zsVf2+aujT1jYojTujX
	M1YK2F1rT8+vzUvov458kqrohWnsS2Gn5xpRYlmvEQoMKt3aa0iC27L2r5viummVdV8AqDygB2v
	3EW/VyX
X-Received: by 2002:a17:90b:1cc3:b0:3b3:a1fc:136e with SMTP id
 98e67ed59e1d1-3b8ba861fa0mr1780694a91.58.1796986594609; Fri, 11 Dec 2026
 02:56:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-R0QC.v2.r0.20261210030600-1@mojatatu.com> <sashiko-outbox-262843@kernel.org>
In-Reply-To: <sashiko-outbox-262843@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Fri, 11 Dec 2026 05:56:22 -0500
X-Gm-Features: Aa3M54o_9U-coK1eiFkVp6gF9ZP6bhW7vKWNd1yQozqYwSHDIDDY6pxblmARgkM
Message-ID: <CAM0EoMkghqJMcdG+iW4U-_QpacDAzGKrFkv2N2-X7v+21d0sbA@mail.gmail.com>
Subject: Re: [PATCH net v2] net/sched: sch_frag: guard against same-CPU re-entrancy
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:07=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential

summary: none of these issues are compelling enough for me to resend

> issues to consider:
> - [Low] net/sched: sch_fragment() can embed state in stack dst_entry
>   without per-CPU lock

yes - the dst is reachable but: replacing the scratch + lock with a
dst-anchored state machine reworks the re-entrancy model. That could
be a net-next cleanup i.e not a regression fix.

> - [Low] net/sched: stack bloat and duplicated lock logic in recursive
>   sch_fragment()

agreed, it would shrink the stack copy and turn the field-by-field
copies into one assignment, but it is only a cleanup (with no behavior
change), not wort a respin

> - [Low] net/sched: unconditional sch_frag_copy_state() on non-nested
>   sch_fragment() path

True, those two copies are unneeded on the non-nested path. Harmless
either way, and noted with the same cleanup.

> - [Low] net/sched: duplicated locking and redundant this_cpu_ptr() in
>   sch_fragment()

sure, it is redundant but the proposal you make adds nothing on the
correctness of the fix

cheers,
jamal

>
> commit 2e6a85c6e4eb64ae7f52e76631a7a94cf3e7c917
> Author: Jamal Hadi Salim <jhs@mojatatu.com>
>
> net/sched: sch_frag: guard against same-CPU re-entrancy
>
> This commit records the owning task in sch_frag_data_storage so that
> same-CPU re-entrancy into sch_fragment() skips re-acquiring bh_lock and
> instead saves and restores the per-CPU scratch state on the stack.
>
> Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang=
@tencent.com/
>
> > diff --git a/net/sched/sch_frag.c b/net/sched/sch_frag.c
> > index 75ee527509196..31590401ecb31 100644
> > --- a/net/sched/sch_frag.c
> > +++ b/net/sched/sch_frag.c
> > @@ -17,6 +17,7 @@ struct sch_frag_data {
> >       unsigned int l2_len;
> >       u8 l2_data[VLAN_ETH_HLEN];
> >       int (*xmit)(struct sk_buff *skb);
> > +     struct task_struct *owner;
> >       local_lock_t bh_lock;
> >  };
>
> [Severity: Low]
> Can sch_fragment() avoid per-CPU storage and locking altogether by
> embedding the per-packet state alongside the stack dst_entry?
>
> sch_fragment() already allocates sch_frag_rt on the stack and attaches
> its dst_entry via skb_dst_set_noref().  Both ip_do_fragment() and
> ip6_fragment() copy that dst to every fragment in ip_copy_metadata() and
> ip6_copy_metadata() before invoking sch_frag_xmit().
>
> Wrapping the packet-local fields with a union of dst_entry, rtable, and
> rt6_info on the stack lets sch_frag_xmit() recover its state with
> container_of(skb_dst(skb), ...) before __skb_dst_copy() overwrites
> skb->_skb_refdst, removing the per-CPU scratch, bh_lock, and copies.
>
> [ ... ]
>
> > @@ -75,6 +76,19 @@ static void sch_frag_prepare_frag(struct sk_buff *sk=
b,
> >       skb_pull(skb, hlen);
> >  }
> >
> > +static void sch_frag_copy_state(struct sch_frag_data *to,
> > +                             const struct sch_frag_data *from)
> > +{
> > +     to->dst =3D from->dst;
> > +     to->cb =3D from->cb;
> > +     to->inner_protocol =3D from->inner_protocol;
> > +     to->vlan_tci =3D from->vlan_tci;
> > +     to->vlan_proto =3D from->vlan_proto;
> > +     to->l2_len =3D from->l2_len;
> > +     memcpy(to->l2_data, from->l2_data, sizeof(to->l2_data));
> > +     to->xmit =3D from->xmit;
> > +}
>
> [Severity: Low]
> Should the per-packet fields live in a separate sub-struct instead of
> allocating a full struct sch_frag_data on the stack in sch_fragment()?
>
> sch_fragment() puts a full saved struct, including unused owner and
> bh_lock fields, on the stack in both branches.  Under CONFIG_PREEMPT_RT
> or CONFIG_DEBUG_LOCK_ALLOC this bloats each frame up to MIRRED_NEST_LIMIT
> (4), and CONFIG_INIT_STACK_ALL_ZERO zeros those dead fields every call.
>
> Moving the eight scratch fields into a nested state sub-struct also
> replaces the manual field-by-field copies in sch_frag_copy_state() with a
> plain struct assignment, avoiding missed fields if new ones are added.
>
> [ ... ]
>
> > @@ -98,9 +112,20 @@ static int sch_fragment(struct net *net, struct sk_=
buff *skb,
> >
> >       if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IP)) {
> >               struct rtable sch_frag_rt =3D { 0 };
> > +             struct sch_frag_data *data;
> > +             struct sch_frag_data saved;
> >               unsigned long orig_dst;
> > +             bool nested;
> > +
> > +             data =3D this_cpu_ptr(&sch_frag_data_storage);
> > +             nested =3D READ_ONCE(data->owner) =3D=3D current;
> > +             if (!nested) {
> > +                     __local_lock_nested_bh(&data->bh_lock);
> > +                     data =3D this_cpu_ptr(&sch_frag_data_storage);
> > +                     WRITE_ONCE(data->owner, current);
> > +             }
>
> [Severity: Low]
> Why does this re-fetch data with this_cpu_ptr() after taking bh_lock and
> switch to the internal __local_lock_nested_bh() helper?
>
> sch_fragment() runs with BH disabled, so the task cannot migrate across
> __local_lock_nested_bh(&data->bh_lock) and the second this_cpu_ptr() is
> dead code (and if migration were possible, unlocking data->bh_lock later
> would unlock the wrong CPU's lock).
>
> Because sch_frag_data_storage is a DEFINE_PER_CPU variable, this can keep
> using the public local_lock_nested_bh() and local_unlock_nested_bh()
> wrappers.  The lock, owner, save/restore, and unlock sequence is also
> duplicated verbatim in the ETH_P_IPV6 branch and could be factored out.
>
> > -             local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
> > +             sch_frag_copy_state(&saved, data);
> >               sch_frag_prepare_frag(skb, xmit);
>
> [ ... ]
>
> >               ret =3D ip_do_fragment(net, skb->sk, skb, sch_frag_xmit);
> > -             local_unlock_nested_bh(&sch_frag_data_storage.bh_lock);
> > +             sch_frag_copy_state(data, &saved);
>
> [Severity: Low]
> Is sch_frag_copy_state() needed when nested is false?
>
> On the common non-nested path in both the IPv4 and IPv6 branches,
> sch_frag_data_storage holds stale values that sch_frag_prepare_frag()
> overwrites and nothing reads after unlock.  Guarding both copies with
> if (nested) avoids two unnecessary copies per packet.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/QDISC-R0QC.v2.r0.=
20261210030600-1@mojatatu.com?part=3D1
