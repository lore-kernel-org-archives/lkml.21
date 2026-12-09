Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816880;
	b=ZdVltgKd6/5kGVZom/Yalhj2lyjNgKiCmlqXNnrRr5RLmKOh6A6u1WOvyckloC6+wK/K
	 m/2smMDSEPXiC+8A/qSCzRoMbruzT+53FgLJxaHwcAkFZ5ASeC6ogMyY7Ry7JJOZl3NiJ
	 soC5+6QIcxxDRdZMt1UylpGHaR9iWMDijXm4/mb+x5sq/xkUxTmJubF6usGkEYdQQJnMt
	 7m7KhDFtgK64UYo4pgjPZVQxTh5+KLIZZtxKjBN1PCBvklLobGK7qWZehJWeaSDJIov28
	 U4XDnaF9YoXURy6fLT+hrwtFDda0OuxyhVomCslbx293V7fHHEC3Rg9lPxkhiKTS9+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sHQaIVeux3JXmjxLB6FQtmgkDIPueasUo05JNveusj0=;
	b=C33QOWe4Z0CC7KpEWy7V4XeKfSMfpVlNfE0KEvcZmrEHLVxU+df8XNZWwTdyOE3kxjGx
	 1nTTmm/Hop1ShgBSYBLqCpYvi2OWlXy6BZAtQ9PwqtObCKPwmsTqZW1GBROA1XLCLiKsQ
	 OSkvq89XSUdtncpugI7KIx8V7EogPhR0X7AjSHsfjjMjYoqFmWWg5t2t7UHw0LnBGzi/G
	 F3fCeQ9TXFOPt+bMXAomu7n9nZlbPF4WLEYIFwxLMaV04OQNGDi7vDPpSpYguJF2XSi0P
	 4Psf4nCEaf3CewoZzbJpe96bwKkhCpZgeYLI/Dg+m5KBxfd/bi8ZcDg7wt6m0wUMEeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZ7TrNfb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49792606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49792606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZ7TrNfb
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67da62357acso1028595d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:47:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796816878; cv=none;
        d=google.com; s=arc-20260327;
        b=iMZqjQ5OsMlyJIuiFM42A74WnSRQuriVabDC/5DodW1zepBNxW7QQuNilU+sQ46j1p
         iLVKiKunOIE18kmwHn1MArokaTTkmONOp/hf0rXVRIwTYGjRy4WoqWg8mro7E5mjz+UT
         YDQYRPq43KebBKh1w9u7Cp2odHtl5ieBRdlDtVVYoic3j29mvpMOeNwcwYv34zhfe3jK
         B4CH4KWtGXWO/LYC+qhOB8bQX+p+oXWCBoQtywVsxW6ZD2kvhSUceYCpfMEClvmCggQ8
         wAPjrUPR2V5oG3YOcRls7PfsQNYexLOzjXGY0VizKFeLnstwBa3ctxRXcsiCNO4PbRLZ
         5zCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sHQaIVeux3JXmjxLB6FQtmgkDIPueasUo05JNveusj0=;
        fh=psTfIJVWkl1nrXW8MIJ1Jix2MnRbUndh/ViitE+2E1I=;
        b=d0dAUEmva5+ZCAMuQJnh9kgvTl5pOwJXWjsdwGO3nNdgCJWw6/ImOdgHnAaiJ+SY7U
         DBLbwYv+gzHWSXwzSnrbSyA6IG7VD0zoY3m6F3PgSQ9/rjYE20g0G3HLbl2c5vYGqUpD
         oM17QizgPOHidjBzB18kslLo5xXI66Fkue6Qne1RapPC2zESORE1oKIpxSG7X4tx0F3d
         TMuaUzrXppN+awFmQnmkGY++YfsAuZnxOBurtn0JlBktrtbqRrdN8A1xIdUREgE2KeKE
         4Jmb/bsXaZ7H8Rt4UqqfXF32F8R+3wpd2MPeaNBYyaOAuVZWzKaswV2KqSqoz+EKrShn
         qF5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816878; x=1797421678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sHQaIVeux3JXmjxLB6FQtmgkDIPueasUo05JNveusj0=;
        b=YZ7TrNfbPEcH+nZUHsFVBY+I0PxyG41APcRuegD/wtH+FX0yDh8FmlTcf7XovylyYJ
         Q5+BdpPpczFDJua86UNkOLuUfTVElEAVq7AZ1UmZEHvVCBGWgwzVn2WWKpgC2A1xD8V5
         Jk1x3JLv4NTrx2Clk8uHHUMmhNGti5NzyRyfw+F+0M32Hn8pE42axSi3IwApIopOcpPi
         I3YMTClqv6n95SOFOZyVUTEywP88ud8FpVbwrVslTJTa3iSRLGOObC8Oqbw730BsmQnQ
         WolXRXSbgq3MmhvjqAXU2LNlQq5jbKXmIE7J6IAh58wZ2qQ6WyhyuCjUhtSpM41RvW8k
         TV/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816878; x=1797421678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sHQaIVeux3JXmjxLB6FQtmgkDIPueasUo05JNveusj0=;
        b=lLsXOT3gLdDe07gOe6vcq6p5+0wuD/SkWFK0WHay62cbOqk0hRSUpVydV1zHQhmWJZ
         QVnVtedr0x7e8cdRfbeLxtlVCfaC+4Sp0QsAZrErY3guMYQQazLt/1SaFzjpQ7DyVPmF
         RDPHpygjpjqHhaZa/1sv13xUTVlGXnduiyJMc+d9FmaNu20CLZkY4Fq+VlLXkRjrDOui
         gckmpfSJs4Zv3jr7ZTPifsSomEHlEingz9864Q7u+if9H2LKcaOV8Bdm7i/vIaNG4m0E
         ybpZM2KbZqG3mGu3tqPq+OX4tHKb0aGnjgSVhxfh0DL4J4w7eBPgahlR/WhmKExP/+yZ
         0jjA==
X-Forwarded-Encrypted: i=1; AL+hErHy3IjaQGwq2vyAWYYcHDbOVy4ScLCxvrDLU4iwOBG59sgRxR4qysraS9G+QEP2rGCd+eK7CGruEakSIvo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oGkK9VArjmCbXMD5KDgPK2AgOGn2onhK/TkyXYZ81hDMEnK+M
	y4IQgS/N/DTFnwkXBBzmowovqDcMzVFkUy3E0P6iJ3rjr5vlA9tnVt5kjbJuLMzDBa5OxrhE5L7
	obSpcPH8JRyL1Azy+lVi4Ik4wVblvETI=
X-Gm-Gg: AZFdTZduIJ6sflfwKr1Yl+zaUF4uVt4mUpfniUaH3XdIvxwgZDgjGgM0jvxBlsaLssR
	QI1C6V8/fF54nSpaMs9P0mQexMcJgcXSnlZuTcrmlbBAb8pdMzmjhW/liGoLvudvdba6q8L9Ftl
	IqKJ2gvRVcAOAQzSLmAsVoKPunoBcAfUYUtKm/UMIEQvB+E9Q9VFNKt+/DwxD0TB+UC5cNPclc2
	7kZduV0t6Fi3stSBn5QfRD2Tl7xMFmxlKS3DAW2pKH/EyS+nHzbqyhpseu465+M2xhBCpiQFM1I
	rvS+/y+FaReBdCVhOj53HNzcdA6WMRi3DssKB4kcEfJwewFqvW6WVJz8D1aUIU7BJMrIF73ButD
	wlVFncoRUPTx427O/kxYScVTyhuKiI+nvt1vcbtaOPxCt3vm9euBTN6iXA2xvYOGeg/U=
X-Received: by 2002:a05:690e:a47:b0:67d:b5fe:1ce1 with SMTP id
 956f58d0204a3-6802da9b0f6mr1065434d50.20.1796816878013; Wed, 09 Dec 2026
 03:47:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123024119.16154-1-laoar.shao@gmail.com> <axfQ_IkoyYU8FPwa@pathway.suse.cz>
In-Reply-To: <axfQ_IkoyYU8FPwa@pathway.suse.cz>
From: Yafang Shao <laoar.shao@gmail.com>
Date: Wed, 9 Dec 2026 19:47:21 +0800
X-Gm-Features: Aa3M54qfkNRsn011EVj9UB3ObIPgE8311ZO9IBfM0jnXhOuh5XSs1RrxRgbJb_M
Message-ID: <CALOAHbCCG+rvRBCX=2HJ8GPQ+wyEyyOwxthpvqZtFe+xqvoWrA@mail.gmail.com>
Subject: Re: [PATCH v2] livepatch: Avoid blocking tasklist_lock too long
To: Petr Mladek <pmladek@suse.com>
Cc: jpoimboe@kernel.org, mbenes@suse.cz, joe.lawrence@redhat.com, 
	song@kernel.org, live-patching@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 5:42=E2=80=AFPM Petr Mladek <pmladek@suse.com> wrote=
:
>
> On Mon 2026-11-23 10:41:19, Yafang Shao wrote:

[...]

>
> IMHO, the above backtraces and times are not that interesting.

I will drop them.

>
> > =3D=3D=3D [2026-11-15 15:18:08] klp scan held tasklist_lock(read) ~ 350=
4145 us (comm=3Dkworker/8:2)
> >
> >         klp_transition_work_fn+36
> >         process_one_work+492
> >         worker_thread+83
> >         kthread+235
> >         ret_from_fork+31
>
> This part should be enough to show the problem. It shows that the
> tasklist_lock gets blocked for 3.5s.

I will simplify it.

>
> >
> >   crash> p klp_signals_cnt
> >   klp_signals_cnt =3D $1 =3D 1
> >
> > The latency budget of our redis workload is 50 ms, while the clone() ca=
ll
> > observed during the livepatch transition took ~79 ms.
>
>
> > Environment used for the reproduction
> > ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >
> >   server: 256C AMD EPYC server
> >   tasks: 1000~2000
> >   number of patched functions: around 80
> >
> > Solution
> > =3D=3D=3D=3D=3D=3D=3D=3D
> >
> > The redis application can work around this issue by removing the clone(=
)
> > from its data flush path, but I believe we should improve this in the
> > kernel if we can.
>
> Use the imperative mood, please. It should be enough to make a
> statement that blocking tasklist_lock for 3.5s is bad.

will change

>
> > In 2025, we discussed completely replacing tasklist_lock with RCU [1], =
but
> > Petr pointed out that it is far more complicated than we expected [2], =
so
> > we ended up abandoning that idea.
> >
> > We still have a more lightweight way to partially replace this heavy
> > tasklist_lock with RCU, as Josh suggested [3]:
> >
> >   : Maybe klp_try_complete_transition() could iterate the tasks in two
> >   : passes?  The first pass would use rcu_read_lock().  Then if all tas=
ks
> >   : appear to be patched, try again with tasklist_lock.
>
> Please, describe why it is not enough to replace tasklist_lock with
> RCU in an imperative language. And that it is solved by the two
> phasses.
>
> It is great to add links to the older discussion. But the basic
> facts should be mentioned/summarized in the commit message.

will change

>
> > This patch implements that suggestion.
> >
> > Verification
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > I verified this solution on my test server:
>
> Imperative style: The solution has been verified on:

will change

>
> >   server: 64C AMD virtual server
> >   tasks: ~2000 processes with ~8000 threads, ~30 running
> >   number of patched functions: 200
> >
> > - Before this patch
> >   the maximum clone() latency during the livepatch transition exceeded
> >   500 ms.
> >
> > - After this patch
> >   the maximum clone() latency during the livepatch transition is below
> >   20 ms, which is within the range expected by the redis side.
> >
> > Link: https://github.com/redis/redis [0]
> > Link: https://lore.kernel.org/all/20250227024733.16989-1-laoar.shao@gma=
il.com/ [1]
> > Link: https://lore.kernel.org/all/Z8CRXxfI24E9_IHC@pathway.suse.cz/ [2]
> > Link: https://lore.kernel.org/all/20250213013603.i6uxtjvc3qxlsqwc@jpoim=
boe/ [3]
> > Suggested-by: Josh Poimboeuf <jpoimboe@kernel.org>
> > Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
>
> > --- a/kernel/livepatch/transition.c
> > +++ b/kernel/livepatch/transition.c
> > @@ -681,17 +707,25 @@ void klp_copy_process(struct task_struct *child)
> >        * the thread flag was copied in setup_thread_stack earlier. Brin=
g
> >        * the task flag up to date with the parent here.
> >        *
>
> I would add here something like:
>
> <proposal>
>          * Note that a _running_ task can get migrated only by itself.
>          * It can be migrated by another context only under "rq" lock.
>          * So that the disabled preemption is enough to see consistent
>          * values here. And no extra memory barriers are needed.
> </proposal>

will add it.

>
> See below why.
>
> > -      * The operation is serialized against all klp_*_transition()
> > -      * operations by the tasklist_lock. The only exceptions are
> > -      * klp_update_patch_state(current) and __klp_sched_try_switch(), =
but we
> > -      * cannot race with them because we are current.
> > +      * Disabling preemption explicitly is only needed on CONFIG_PREEM=
PT_RT:
> > +      * there tasklist_lock is a sleeping lock, so write_lock_irq() do=
esn't
> > +      * disables preemption. Without it we could be preempted between =
the two
> > +      * reads below and the RCU pass could switch us, tearing the
> > +      * flag/patch_state pair. On !CONFIG_PREEMPT_RT the spinning
> > +      * tasklist_lock already disables preemption, so this is a no-op.
>
> My first reaction was that this did not make much sense. The disabled
> preemption is not enough to serialize a code against rcu_read_lock
> in general.
>
> I had to consult this with Gemini ;-)
>
> Of course, I missed the basic premise. The task can be migrated by
> another context only when it is not running... It was not mentioned
> anywhere in this patch and the touched code.
>
> Also I was curious whether we might need some memory barriers here.
> Then I realized that they are provided by the "rq" lock.
>
> This is why I suggest to add the comment above.

Thanks for the detailed explanation.

--=20
Regards
Yafang
