Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693073;
	b=cQaSdl/xFkYQNV/agWaNM9e4KlsY3C44YINfrVw8r9HtwIzSqToNpFq85n/IqDkNpIbm
	 YTGstrcrb4/Edgll9zbrYRaJOX8pbN8I2E/xJguZHmaKV7yi9FJUb5fcuu+fCD+av4jGU
	 vTOA6QIKLmNgV/OWoivv29heMMiLJjhnhEd55CYAqonHSBuWu98Lpx9z27OvGflnZxnq4
	 Nj9HfvaEMIDEZVaeu+bls83kzTv9UxKWsrqRnuFjFs4+h3Ljux1x0qW6h6DUVR/8uJQYP
	 lPI/sEHXKB6dfr72EVdhJD3wdlRQYY9fMlOZMwII26EHCF0wxfgla0qr3CcHYWCbvfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Izt461sluhB1yz6Tww9KagXFr3a/YYW9/gbyfM0Hq3M=;
	b=kpkjA1esTFxJJPTl52TwEa/ejRoj8EcNHvuVIvuPdNnGZFUui8Q+zjKqD3KZeKnOtUGf
	 hbpFr2qVrSDxJYDzi7zMQifVuAaKylYXzIE+aPRRiGTIxxYAnREWOt/RYUOtQGq5HKVib
	 x3ENv90nmnsiDmwGErZ3eBu6Qw7lXKgiG8rbmTtrQcTKAL+ng46LjI3NRDGmhVmQVPxUe
	 JxmONYEbE788vNQRP5E0Kcc9GYkv6os2rr0OhU+s4ModJ3zR7/1TNx+yd/eBQlx93SKrY
	 j1YAFP3sK0RuBJgiywk6tMOZyyyrmyI53Nd8T0XQizmFDPu97UEm4qhEim7/1f0KaTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnFIGgAn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47741606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47741606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnFIGgAn
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso35666985e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:24:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796693071; cv=none;
        d=google.com; s=arc-20260327;
        b=N5dRr3/QI8mzwIJz8DyGbkXQUz5jis7BGBV6La2Amle3EIu73zLnnRPLV2ndoipqCb
         +fOiq0dkYzuw5ICoZeHOjyizi4NJ/CUBhQ++j1Wmqboe3Zes2Ypm+GBmaVCnTGUZQAHg
         uMSmDcd98CU19ZVgRzYKpInUPQWKsjsBEDpaehdhNzZTJX5M6N0wxn0iM3dhUQfMYAoz
         sys7QhCXc1GOpsYyn3ETLvkBAFjxtapBuSIiG2eiS3P4KjWPBMy7HoEo9OqGDVZ9KXYJ
         9c4fHqrTkL6/gsj1Wn1IfRA/y8m65nqtq9ZDTik7xYYP+jMZXRBZiAxFuNaTHuWxfMvx
         w5qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Izt461sluhB1yz6Tww9KagXFr3a/YYW9/gbyfM0Hq3M=;
        fh=5hN4Th4VPJ6cVxt3MvNU33T3vg9toVRYofWryyX2/aY=;
        b=NJT+gUlFymrgLMIHwsbmLFXSPJ8YFGvwkXIhXtUFJj1xEPf+At8DALwueFN3U0QHy/
         1NttQ9nppgRa2GN6jimSGtnhtWaB8hlRaQXY0QTPFufnaRQr+uoyvP1wUMOYpiVmaeru
         z/LDbJauRCjYE9blJ9jaOgRsacCvonl/22f+brs9IoZqrlJqk+J4W0JUdEfjxxAvHULx
         nIChjf/MsYOUb3oMEjCHMvNXSWtP8r849Ur+7fvxTdAFTYLbNyOEytnfngWV6uOLI4/O
         TL6oPQh8pp010xdqN5Jn+SxeVPlG/51+B/gMGL9hwDxeHJraUqv/MaDz1/VxOlnhPJrD
         27ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796693071; x=1797297871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Izt461sluhB1yz6Tww9KagXFr3a/YYW9/gbyfM0Hq3M=;
        b=ZnFIGgAni+5oli9ZKzSphC81JtEpwVa4e5bRO7FwG+rVzp3LpL3uamJqc+lMaHejTr
         W3OQEEJiq77M5vJ3G2iXV9/XM7aiCGPX+CEeTDODjWHmIGmG2fgj0k2XWqjkKwTds4Jv
         zySvRCAgCK4CqK+jJofzRlBnBxtU60yDDV7ObRQ+Gto68UXUmey7QM+COTqAROI/wo0R
         /POdYkysTh+PdE8DXkaGtshnjn6mFe5wheI3ZaKiqmsD8BGh2ewOd1REpDIXGKmPJoXC
         EkT1yfAtNuViFO1hK2Xj/Zk3wHbrbgoKM3/7yqQtAj2avweyrvNbiD4f9HQBH8StEmDh
         6pwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796693071; x=1797297871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Izt461sluhB1yz6Tww9KagXFr3a/YYW9/gbyfM0Hq3M=;
        b=NcZENz3VwpaAg+hFKKCz+EACZ0A8xsbUtKtio+EDjUlNJkpDkmk0DpBZ4T6G/sSLAT
         4tryCpxyfTV8Sq5nO9RHlNAtsR9KmilNmdfvLRECHBaguxRKX440MPK34ql1aRRtz1XT
         KkzEVHgcash6/4+NP/ULIogc7i2+I2emp8nZIWmSmgktyXh6D5pCB3PUuUubB0V7OtyH
         NXxo3Rvu9rwxaGinkejPt9icQJJ2j/4IhvXHxf7p/Bnf1sgwVNNei9ibvnEObJ3iF/u3
         YKmh2Q+wQOwyZLcA8Obk6+JgrNPyC6SMag66mEyIOs/kq6Kga/VFM36CplxL/iwb/1ui
         yJcw==
X-Forwarded-Encrypted: i=1; AL+hErGsAVDkdSGDSUq2hLSBwPdwGi9+3mG+oJ3E0fLdhkHc92Sk9adKeRsnKDKRTN76i6SDGwEjVHRivbEGHAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DDEnWMV3gzVdxxL+qU8SAQ+aJXA1JoVslRv2LT5kZ0RxLE0uy
	a6nl4F3J220CjvgvlZVqWnL7mV4AljsDmbNsee2svrxDfeqatMuNU5MGjsHG0cck1IIdEEYgW9W
	vtHN//gcDXgpQkzno5xLVxRxjH8vC5C8=
X-Gm-Gg: AZFdTZeIj8Uff+YxXcUBdd6muaouyzMqjFVBhdT1SSLbZ4B64ugzxQulakVL3w3z+WE
	o4UHye31VbeB2gITBF0ewvk9F0/HVSFuQHLFJOy/7skfmlSVhIfwJkWDjldYVoMg5FHIfXTw8gH
	rtEJh6knGJd3vGYLdvAF6d5eojBk5AVOC6tOUwrfriF6kNRIrxIPMBSgvR5hWPMs9Z6cqlzEdz3
	7s5UdFCttsaAu6o8xnG1jgUDGG5Gi4F7d0/88dhmmB5VBdDB6AZGhTTbpsNBwryXke9dhSknSg4
	qo6mrV58Izko4gu/tZfF67FCDnkYEmjwL3AZjjiLQfvIllNCbPMO02L+wdlyNLscNPX/McGrUUe
	rsAvDW8BwhSRVnl/1jdypBUq7ZCrZ/BwWHql9yUkbdMqam1pakUtW6GXx3j5JWmCqPphLcgVd7O
	nM7mhcY6/5fF0DV7FDBg==
X-Received: by 2002:a05:600c:4595:b0:4a1:e00b:a10b with SMTP id
 5b1f17b1804b1-4bbeb851335mr228819865e9.7.1796693070639; Mon, 07 Dec 2026
 17:24:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-4-kunwu.chan@gmail.com> <3586a02b-90b6-4327-a7a1-b570e4b9bf99@paulmck-laptop>
In-Reply-To: <3586a02b-90b6-4327-a7a1-b570e4b9bf99@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Tue, 8 Dec 2026 09:24:19 +0800
X-Gm-Features: Aa3M54rJ4dHUSdOPvFA2DL6X3cs1o_r5sLTzBqY9FN4gp_P2GNjYyczmAZg2yaI
Message-ID: <CAN_Opa9vK8V2CeVLK7L7RDcoFKsrgqgV3biv9OT7KA-8tDrn7Q@mail.gmail.com>
Subject: Re: [PATCH 03/17] srcu: Try idle expedited GPs in the caller
To: paulmck@kernel.org
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com, 
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org, 
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org, 
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org, 
	shuah@kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:45=E2=80=AFAM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Wed, Dec 02, 2026 at 12:18:01AM +0800, Kunwu Chan wrote:
> > Avoid the completion callback round trip for expedited GPs that can
> > finish in the caller. If the cookie is already complete after taking
> > the locks, return. When starting a GP, scan each retired rank once
> > and use normal GP completion. The fastpath preserves the guarantee
> > that a cookie obtained before synchronize_srcu_expedited() polls
> > complete after it returns.
> >
> > Disable preemption before taking either mutex. On a scan miss, queue
> > irq_work before unlocking because the fallback callback may need a
> > later GP.
> >
> > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
>
> This generally looks good, but could you please take a look at Sashiko's
> feedback for this patch?
>

Thanks Paul, I'll take a look.

> https://sashiko.dev/#/patchset/20261201161815.1637481-1-kunwu.chan%40gmai=
l.com
>
>                                                         Thanx, Paul
>
> > ---
> >  kernel/rcu/srcutree.c | 113 +++++++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 112 insertions(+), 1 deletion(-)
> >
> > diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
> > index 16b1a6b677e1..d7773825e814 100644
> > --- a/kernel/rcu/srcutree.c
> > +++ b/kernel/rcu/srcutree.c
> > @@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_idx(struc=
t srcu_struct *ssp, int idx, u
> >       return sum;
> >  }
> >
> > +/*
> > + * Check the inactive rank once under srcu_gp_mutex. Retirement limits
> > + * late increments for the wrap bound in srcu_readers_active_idx_check=
().
> > + * Reject SLOWGP even without PROVE_RCU.
> > + */
> > +static bool srcu_readers_inactive_check(struct srcu_struct *ssp)
> > +{
> > +     int idx =3D !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
> > +     unsigned long rdm;
> > +     unsigned long unlocks;
> > +
> > +     lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
> > +     unlocks =3D srcu_readers_unlock_idx(ssp, idx, &rdm);
> > +     if (rdm & SRCU_READ_FLAVOR_SLOWGP)
> > +             return false;
> > +     smp_mb(); /* A, pairs with the readers' B and C. */
> > +     return srcu_readers_lock_idx(ssp, idx, false, unlocks);
> > +}
> > +
> >  /*
> >   * Return true if the number of pre-existing readers is determined to
> >   * be zero.
> > @@ -1693,8 +1712,96 @@ void call_srcu(struct srcu_struct *ssp, struct r=
cu_head *rhp,
> >  EXPORT_SYMBOL_GPL(call_srcu);
> >
> >  /*
> > - * Helper function for synchronize_srcu() and synchronize_srcu_expedit=
ed().
> > + * Try one reader-free GP without waiting for mutexes or readers.
> > + * Take both mutexes before GP start to exclude an older callback tail=
.
> > + * Disable preemption across both mutexes to keep the GP moving.
> >   */
> > +static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
> > +{
> > +     unsigned long cookie, flags;
> > +     int cpu;
> > +     int ss_state;
> > +     struct srcu_usage *sup =3D ssp->srcu_sup;
> > +
> > +     if (!srcu_init_done || rcu_scheduler_active !=3D RCU_SCHEDULER_RU=
NNING ||
> > +         (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP=
))
> > +             return false;
> > +
> > +     /* Pending callbacks are a hint to use the worker. */
> > +     for_each_possible_cpu(cpu)
> > +             if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu=
_cblist))
> > +                     return false;
> > +
> > +     /* Reader hint. Ordered scans follow GP start. */
> > +     if (srcu_readers_active(ssp))
> > +             return false;
> > +     cookie =3D get_state_synchronize_srcu(ssp);
> > +
> > +     preempt_disable();
> > +     if (!mutex_trylock(&sup->srcu_gp_mutex))
> > +             goto out_preempt;
> > +     if (!mutex_trylock(&sup->srcu_cb_mutex))
> > +             goto out_gp;
> > +     raw_spin_lock_irqsave_rcu_node(sup, flags);
> > +     if (poll_state_synchronize_srcu(ssp, cookie)) {
> > +             raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +             mutex_unlock(&sup->srcu_cb_mutex);
> > +             mutex_unlock(&sup->srcu_gp_mutex);
> > +             preempt_enable();
> > +             return true;
> > +     }
> > +
> > +     ss_state =3D smp_load_acquire(&sup->srcu_size_state); /* See init=
_srcu_struct_nodes(). */
> > +     /* Keep per-CPU sequence maintenance in the normal driver. */
> > +     if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) !=3D SRCU_STATE_ID=
LE ||
> > +         ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
> > +         !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
> > +         (ss_state !=3D SRCU_SIZE_SMALL && ss_state !=3D SRCU_SIZE_BIG=
)) {
> > +             raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +             goto out_cb;
> > +     }
> > +
> > +     smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_=
funnel_gp_start(). */
> > +     WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
> > +     srcu_gp_start(ssp);
> > +     raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +
> > +     /* Match the scan and flip order in srcu_advance_state(). */
> > +     if (!srcu_readers_inactive_check(ssp))
> > +             goto out_reschedule;
> > +
> > +     srcu_flip(ssp);
> > +     raw_spin_lock_irqsave_rcu_node(sup, flags);
> > +     rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
> > +     sup->srcu_n_exp_nodelay =3D 0;
> > +     raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +
> > +     if (!srcu_readers_inactive_check(ssp))
> > +             goto out_reschedule;
> > +
> > +     /*
> > +      * Contention can set ALLOC during a SMALL GP. Both states queue
> > +      * callbacks on the boot CPU. Leave allocation to the worker.
> > +      */
> > +     __srcu_gp_end(ssp, false, ss_state);
> > +     preempt_enable();
> > +     return poll_state_synchronize_srcu(ssp, cookie);
> > +
> > +out_reschedule:
> > +     /*
> > +      * Hand off this GP before unlocking. The caller's callback
> > +      * may need another GP.
> > +      */
> > +     irq_work_queue(&sup->irq_work);
> > +out_cb:
> > +     mutex_unlock(&sup->srcu_cb_mutex);
> > +out_gp:
> > +     mutex_unlock(&sup->srcu_gp_mutex);
> > +out_preempt:
> > +     preempt_enable();
> > +     return false;
> > +}
> > +
> >  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
> >  {
> >       struct rcu_synchronize rcu;
> > @@ -1716,6 +1823,10 @@ static void __synchronize_srcu(struct srcu_struc=
t *ssp, bool do_norm)
> >       }
> >       might_sleep();
> >       check_init_srcu_struct(ssp, false);
> > +
> > +     if (!do_norm && srcu_expedited_fastpath(ssp))
> > +             return;
> > +
> >       init_completion(&rcu.completion);
> >       init_rcu_head_on_stack(&rcu.head);
> >       __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> > --
> > 2.43.0
> >
