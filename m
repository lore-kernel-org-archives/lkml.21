Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796809156;
	b=Kg9ZBfjZi8HDVtABfCuy26yjL5vYYbK81kfXpQluNKhn8BpqNqiu9E4Sh9CDPf26dHBa
	 EkOtOaNMZVETRneSwwBBEv7SE5FfhpzJRUPaI/QkoP9aafVWSIJzZN4Fk9gVq0YA5hEbN
	 bC2rDR7c/9mZRM7gRYiXkp94yC40tpzzRVTkPNze/a0KBn/GeJemrPRMlUgOVbT3cPVrN
	 RZdh7zDWs1QP6Av8ZTE6T7f/1T5SilvE5hbIf5X4kVyT6ghkCKkY8EVUJfYUN/BOHLfL0
	 EZ/PIQQbpV5P9+Py0jQwLkhou+sUF0s9jdby6IFwOXSGbZie+PlMrGacsvgWYHOCGkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CGFo+RmexO/ZD7VkIirLSFhFCDymICVsMHYvzhNswfM=;
	b=iddpr0Nz5fwxhkAKtOrztwCmOnMojRK2lcxdmEuaHRWoeLcNpnkYbVQQZs+UfNwFenms
	 1qpBBWCeA41Huk9DTrywyBcszklWdhTlhcON1H22LP0Xg5k69EhSWkSEReX7rJ0qlEul2
	 Em1U/Bh11QXnwDkXOoLRFClcGCU5/nfo3PJTT9s2oLZDpbnIR5pTYje0giC6KPDSd+Jn3
	 GTzZKGJgICgYXefDBnxUvWYq08LityRAKokk57HO8U0z6xhwbiPRDbX0IH4Q6QVKAJG8f
	 Cr3QdESHH8al9DWRgvdbABEx7bt7xKQ1fMXxU5OovldDF6XMzpacdYE0EIGsaOQGVcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyBJquKu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13AB606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C13AB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyBJquKu
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b467581b98so3396205e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:39:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796809154; cv=none;
        d=google.com; s=arc-20260327;
        b=W7MZfrT7rmL0CtC7smfcNHJDwsQ86CTQtyXZvzzovOR0nMQ4twOiCA1gfn+AHnyq/a
         jMqEpMch/F8EL/pZdyHLn0ew+COE/ZO9HbsMC/b+cJaVev2BDEsN0wCi1OSXjNoCpRNU
         tyvTR2VKIbPdsSc38G1g21gJlAvJnvZeevPWx8JLtniDecyi/eJbTernzGev//rr4s3R
         pWfHHU8xmQO3k6KvLL/NprrW4zxRbv2X48FZnl/m8qUJFqdEm64UxpBVDngXVRl+SbZa
         itK7/aRcZhCgnwSdge1F+ep9bcZP6qo0fCWBSMKxxqNIaSr3UJdRwPjLWZ1E6EG0Qh2g
         9G5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CGFo+RmexO/ZD7VkIirLSFhFCDymICVsMHYvzhNswfM=;
        fh=Sn6D+W8inwlX/YleO/28fyZmje9x9JDvx+OX1CThLMw=;
        b=rlrLmeJaaSdqpccv4SVIaSZTyMHAmoY7fhMVKkvGs5YRKfhVC9lcdRqTEndo98DzZB
         fsJHtUAxh83oN+lqoYqYqnMY+5At/toZvZm0s++baDGrPnokDd43+J3TP9RA9+QK0iAU
         040sRhPf/9SJwTQ+D7aAerkM3KTIooZqAzNlZ8Uqmcr5RRRf8cluCgMPZ2d/xfY0DpMk
         DfeHKvl2JqTOjQdvFF0gbX40mgKjQ2uWptkaLT7VR5vgH5J7QurkiUTNVuKDvLLIzwq9
         76ruqllfhSTIgj9LmjvNOW1vHGmtfh2abRJOlD+NTPLrIqG4NFdr2z86lb8YyNMLyC1f
         JFGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809154; x=1797413954; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CGFo+RmexO/ZD7VkIirLSFhFCDymICVsMHYvzhNswfM=;
        b=dyBJquKuBDlCmLT4y6WSJMNMYdJKVmQt1DhSQLLAJapq9jAJOMvS7qpow/Dgj28CcE
         umHGgwYBE2uEGg7uTYVFkr+fkl4LuYjfAOcqsB+FAinpc/oTD2xqoIDwMUm6ZAKwnra3
         jOVuZKgn4swStdVzz5oxIwsL4H9zbqF2wv3pf4zxEqY3+V5pmIVVKmyshpO0Rat4iVgJ
         ll5kwadSObNWLe6Ev9CQA0bOFwElL2YHhjErsW3pKRb6V4P8bKwG7PENTlGxMFaZuW1l
         BkaRSD4DbaikUl8xvHdbzcxHacVg+YbkvD4RNl8pf0CJIkoU3ZN2LxbmTxLZKdL8qBbY
         Quvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809154; x=1797413954;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CGFo+RmexO/ZD7VkIirLSFhFCDymICVsMHYvzhNswfM=;
        b=rCt79WOaOdf3MphEXZgHkRIBjADeNrWAw5f3LgrxtdKZlmQbSM2QrjbBNsgK6JQNBp
         fF+Nuea0yT2dWwot66LcLuKW+uZs6ypuD6F2pwyAA813Ra5rjl74hf+5D7v1BvIOnCGA
         8KRzV5pBw0vxLCbHPruKWGyhkVqxgmrAEhXRq+OMM33APzOQtpdSnifWGYYam3653pNC
         cuH3TczpnpHT2w7eZckbkRtbNwBSZxFmNJjceQ10ujiFk5nEJSzB0RvKk6gIwioLXLD+
         rDRNfqGCmV0m4BWcggtqZUZKojmOgtuzaTliyzg7WC21e9ICHoNDRWBdEPCsBWqfot+s
         kocw==
X-Forwarded-Encrypted: i=1; AL+hErEQ82mfjJ3v48niAeC6o/BsxDvdgznTsdCQtoWfhqE1SCczrEgpF18gv9n0Fxgw5GTOpW1FiNEp6kKYbUc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0HZ8MWfqXhYd74sYVBRYV05fMNA7S8djY3w3P+YjO8X6MXaO2
	cV5p05K355roq+eQBYsMuX1VXxs7aXt0ggZ1aewoSH9GNh57pygU1jG7qmyUNpzi5mvCda1/twq
	meQ6PrD071GrjXpgTtw0eowREF+vTtu0=
X-Gm-Gg: AZFdTZcErA1rsAbUTp/hWYEl7g53bAEoBZVZ/eK/PmIB6itvk7vRi9Ej6XnICqT/kUC
	SXVkbwNjrFkNiaLgjm2tWQaffKebY+XTOLbhT8ASBd1ajH2CE/04WtAKDOS1vd/FnpsMwmAbkHe
	xykFk84424Tz6MpCVWuUtRw70qlowZavPjf6iLw4LAz1FbVDePGw23nrNvBH7UZwdsYMXvmLcbl
	za2b/ynCHdVdOdcFtnG2kit7Fz6ODDcxQLDRiaeLfNYjUKl2jKXOQmGBVBziWk5e4mvkA0BqOXa
	/4nI3Y3lxduunFji0/IHuNDIlOje7JR95/NEYMju9jcXfl9H4WqCl9bZGkEKKaJvVfZKtVeuY9u
	TlOKbD5XzNxgtf3GFaENooPbqDpIyF/DeDaAna8DWIwvxOYNhMsilbnOJ8ek7njihcq9kf2DczZ
	BPthx8ISpnFLNxtWxfiuQ7GZCtyOAq2haqanU+bWk8UWsByPCbJbTqdw==
X-Received: by 2002:a05:600c:8b10:b0:4a3:59c9:a754 with SMTP id
 5b1f17b1804b1-4bc0ed294d9mr41900095e9.22.1796809153328; Wed, 09 Dec 2026
 01:39:13 -0800 (PST)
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
 <20261201161815.1637481-12-kunwu.chan@gmail.com> <74127970-f09f-4ec1-928c-299191ebc56a@paulmck-laptop>
 <CAN_Opa9=PsAZ0Di5DtJKFsGZieD-H05FdPGwuNmWSqi40NsvkQ@mail.gmail.com> <9667be50-a523-486b-bc77-b053d8dd6d80@paulmck-laptop>
In-Reply-To: <9667be50-a523-486b-bc77-b053d8dd6d80@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Wed, 9 Dec 2026 17:39:00 +0800
X-Gm-Features: Aa3M54p7ofLpX_xbHDVr9PY2HjNZ0ebBpL2n30D965mlQ6ax_rusjtfWvtjr89s
Message-ID: <CAN_Opa-MesChhfoDQRXXodkoQf+aHgCZiAtjNPAPAgFBYfi3jg@mail.gmail.com>
Subject: Re: [PATCH 11/17] rcutorture: Add consecutive expedited waits per
 writer iteration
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

On Wed, Dec 9, 2026 at 8:43=E2=80=AFAM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Tue, Dec 08, 2026 at 03:20:40PM +0800, KunWu Chan wrote:
> > On Tue, Dec 8, 2026 at 2:55=E2=80=AFAM Paul E. McKenney <paulmck@kernel=
.org> wrote:
> > >
> > > On Wed, Dec 02, 2026 at 12:18:09AM +0800, Kunwu Chan wrote:
> > > > The writer normally delays and publishes a new object between
> > > > expedited waits. Allow multiple waits per iteration, defaulting to
> > > > one. Advance the retired-object pipeline after every wait.
> > >
> > > This looks like it does what it says, but the commit log doesn't tell
> > > use *why* it is doing what it says.  My guess it that you are looking
> > > to get better test coverage on your new SRCU fastpath, but the commit
> > > log should explicitly state this.  Especially if my guess is wrong!  =
;-)
> > >
> > > Even if my guess is correct, I am missing how this completely tests
> > > the interactions between the grace periods and the readers, given tha=
t
> > > the readers get the benefit of more than one grace period, which make=
s
> > > it less likely that a too-short-grace-period bug in the new fastpath
> > > would be detected.
> > >
> > > Or am I missing something subtle here?
> > >
> >
> > I had the idle SRCU fastpath in mind. You're right about the extra
> > waits. After the first wait returns, the writer advances the object it
> > just retired, so a reader still holding it can see its pipe count reach
> > 2. The extra waits don't retire another object.
> >
> > If we keep one object replacement per burst, I'd use the following
> > commit log in v2.
> >
> >     Exercise the idle SRCU expedited fastpath with back-to-back waits
> >     from the same torture writer. Add gp_exp_burst so the writer can
> >     issue these waits without the usual delay and object replacement
> >     between calls. Keep the default at one wait per iteration.
> >
> >     Advance the retired-object pipeline after each wait. The current
> >     object's pipe count stays at zero throughout the burst. If an extra
> >     wait returns too early for a reader already holding that object,
> >     the reader can exit during a later wait without the pipe-count
> >     check detecting the short GP.
> >
> > Would you prefer that I publish a new object before each wait in the
> > burst and skip only the usual writer delays? That would give each wait
> > a freshly retired object for readers to check.
>
> Or randomly choose the burst size, ranging from zero to the specified
> size, which would permit one run to test both extremes.

I went with that for v2. The writer still does the first wait before
adding the old object to the retirement pipeline. I kept gp_exp_burst
as the cap on the total, so with gp_exp_burst=3D64 the writer randomly
picks 0 to 63 extra waits.

In one SMALL KVM run with that setting, 133 iterations did just one
wait and 140 did all 64.

Thanks,
Kunwu

>
>                                                         Thanx, Paul
>
> > Thanks,
> > Kunwu
> >
> > >                                                         Thanx, Paul
> > >
> > > > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > > > ---
> > > >  Documentation/admin-guide/kernel-parameters.txt |  5 +++++
> > > >  kernel/rcu/rcutorture.c                         | 14 ++++++++++---=
-
> > > >  2 files changed, 15 insertions(+), 4 deletions(-)
> > > >
> > > > diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Docu=
mentation/admin-guide/kernel-parameters.txt
> > > > index a49523c52c75..b30a473a35a6 100644
> > > > --- a/Documentation/admin-guide/kernel-parameters.txt
> > > > +++ b/Documentation/admin-guide/kernel-parameters.txt
> > > > @@ -6148,6 +6148,11 @@ Kernel parameters
> > > >       rcutorture.gp_exp=3D [KNL]
> > > >                       Use expedited update-side primitives, if avai=
lable.
> > > >
> > > > +     rcutorture.gp_exp_burst=3D [KNL]
> > > > +                     Number of consecutive synchronous expedited w=
aits
> > > > +                     per writer iteration.  Defaults to one; value=
s below
> > > > +                     one also perform one update.
> > > > +
> > > >       rcutorture.gp_normal=3D [KNL]
> > > >                       Use normal (non-expedited) asynchronous
> > > >                       update-side primitives, if available.
> > > > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > > > index 3b01c2e5bb5a..8905abe8725e 100644
> > > > --- a/kernel/rcu/rcutorture.c
> > > > +++ b/kernel/rcu/rcutorture.c
> > > > @@ -102,6 +102,7 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SE=
C / HZ,
> > > >  torture_param(int, gp_cond_wi_exp, 128,
> > > >                  "Wait interval for expedited conditional grace per=
iods, us (default 128 us)");
> > > >  torture_param(bool, gp_exp, false, "Use expedited GP wait primitiv=
es");
> > > > +torture_param(int, gp_exp_burst, 1, "Number of consecutive expedit=
ed waits (minimum 1)");
> > > >  torture_param(bool, gp_normal, false, "Use normal (non-expedited) =
GP wait primitives");
> > > >  torture_param(bool, gp_poll, false, "Use polling GP wait primitive=
s");
> > > >  torture_param(bool, gp_poll_exp, false, "Use polling expedited GP =
wait primitives");
> > > > @@ -1963,8 +1964,14 @@ rcu_torture_writer(void *arg)
> > > >                               break;
> > > >                       case RTWS_EXP_SYNC:
> > > >                               rcu_torture_writer_state =3D RTWS_EXP=
_SYNC;
> > > > +                             /* Retire the old object even at shut=
down. */
> > > >                               do_rtws_sync(&rand, cur_ops->exp_sync=
);
> > > >                               rcu_torture_pipe_update(old_rp);
> > > > +                             for (i =3D 1; i < gp_exp_burst && !to=
rture_must_stop(); i++) {
> > > > +                                     cond_resched();
> > > > +                                     do_rtws_sync(&rand, cur_ops->=
exp_sync);
> > > > +                                     rcu_torture_pipe_update(NULL)=
;
> > > > +                             }
> > > >                               break;
> > > >                       case RTWS_COND_GET:
> > > >                               rcu_torture_writer_state =3D RTWS_CON=
D_GET;
> > > > @@ -3531,8 +3538,7 @@ static void rcu_torture_mem_dump_obj(void)
> > > >  static void
> > > >  rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, co=
nst char *tag)
> > > >  {
> > > > -     pr_alert("%s" TORTURE_FLAG
> > > > -              "--- %s: nreaders=3D%d nwriters=3D%d nfakewriters=3D=
%d "
> > > > +     pr_alert("%s%s--- %s: nreaders=3D%d nwriters=3D%d nfakewriter=
s=3D%d gp_exp_burst=3D%d "
> > > >                "stat_interval=3D%d verbose=3D%d test_no_idle_hz=3D%=
d "
> > > >                "shuffle_interval=3D%d stutter=3D%d irqreader=3D%d "
> > > >                "fqs_duration=3D%d fqs_holdoff=3D%d fqs_stutter=3D%d=
 "
> > > > @@ -3547,8 +3553,8 @@ rcu_torture_print_module_parms(struct rcu_tor=
ture_ops *cur_ops, const char *tag)
> > > >                "nocbs_nthreads=3D%d nocbs_toggle=3D%d "
> > > >                "test_nmis=3D%d nmi_calls=3D%d "
> > > >                "preempt_duration=3D%d preempt_interval=3D%d n_up_do=
wn=3D%d\n",
> > > > -              torture_type, tag, nrealreaders, nwriters, nrealfake=
writers,
> > > > -              stat_interval, verbose, test_no_idle_hz, shuffle_int=
erval,
> > > > +              torture_type, TORTURE_FLAG, tag, nrealreaders, nwrit=
ers, nrealfakewriters,
> > > > +              gp_exp_burst, stat_interval, verbose, test_no_idle_h=
z, shuffle_interval,
> > > >                stutter, irqreader, fqs_duration, fqs_holdoff, fqs_s=
tutter,
> > > >                test_boost, cur_ops->can_boost,
> > > >                test_boost_interval, test_boost_duration, test_boost=
_holdoff, shutdown_secs,
> > > > --
> > > > 2.43.0
> > > >
> >
