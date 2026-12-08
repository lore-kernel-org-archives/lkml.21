Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714455;
	b=nn7gnsqcDEg6joR3J+JUv8dGLidlwW4JczvLUyF5epK5OHN3aFwfsKjeFhvg5u/4MeQU
	 S33DddZyp2+d7fJCZgb6mYvc8uoR2+4R+/O1n5e42b+7MDXjAd6Op/EdA5mAc3XHAnuU+
	 hAkU8GHtXSu4pH9CHDUj5TMqtontJ9tcSwmzOdYAhMY+IivUNq5MNmSyXTob56dYwpUDL
	 IhDDLr4Clkm0yyQ241KdYgTOlS5+BS443ym66Zp/UrKDd9HOVpPtUZ2pbXrfietT40Vmt
	 Yws8cLb8myK/PUKQDJQfTkePGRe0VrDfMDIv74Z/gYPdwMdo4hB3K0eAaHK0VqOIQYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tsgAkoazatUhd//JIgsd/vlMEIE8AZ8weqxVO5G7QqQ=;
	b=zkQ/UUZiPGCW1A6U8BCUxEPZbMBf8vLtrx5xRi9u2XGFivPxIAMBME7+shdwQ5iBLxYx
	 ZTHTkrJU9QER6gwWN8/YP5URX+/k4/8wak3FR1vt5ciKklSew+MAfYI+JLSoX56TstAkG
	 DSJ4qYugvjBhQEkh5bmeugWZCJjVn6xZbyVP8nlb2mexwXXBnIDtJl1lEyB3vw5KHZUlT
	 t3holrfk/PoORue06FWwR2vXkqW6nUMz9zOeadcVxkjCLeHCVy6yo89/1JcmC2A57c01H
	 ZoXKvRKGSfstu/dAqQoQSHATXANbxs7iqy0e3XsjZ7eJ5nG06G+QqY733SvduX3USeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeZqTfQj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62957606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62957606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeZqTfQj
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so6247325e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:20:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796714453; cv=none;
        d=google.com; s=arc-20260327;
        b=H3IwqCZS2fnJgCs3gutLSS0aLaIoM3H2VlcL8NnB+kahQa3d+jvU5L1n3SfKG+nnCX
         CYEuRbv41SNBPJBcnaDQehmEvqgP8wWWMIxzTD6jQKnLfD7K00XW9evsekob6HqjiqvZ
         ag7eLQEQfbyjeUf1H9D4z+KFsTAjHQfWgyg2E0sQoi3JQoISIMUwiov5QZ1uDNX9869M
         2WtzJRf4sVAraJMrhP/9GMkrPFCZ+OYtcUx/8HgLJSppEftvn1EcSxSfyRkaW3MGWyD1
         lLJUsAvZHAaWOxbLnar2YNRNCHnNsT8Ja4QEsSw78x7Mp6vx33GUAGDoVw+LsQidnY8p
         ljjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tsgAkoazatUhd//JIgsd/vlMEIE8AZ8weqxVO5G7QqQ=;
        fh=gfgOXDlAC7ZL8tVRpak+AS6giTh+NbnK+FSbzcKAht8=;
        b=JM3vSUZY01gj4XRp3yxGjRS5TRHhYf6R329SwK0raei7tyZgIicVxK8ZmMdc7ph0pl
         pq3DAXCL2j21nHRiPbIJGTMMYbn3sNdwZo/wnw905ZN7fpu6UfBWVNKsK+ZgfoFulCD/
         hOGMsQya9/E9J/n/pFllbGLF25R//eetPZIzNIr2AGARPCFz+nl2HzJYDXD4gXEYxI/r
         7bByZVOmr9E0RdLOymywW4k9qbNTyFF4hRugwwCpb4Vzxrm081USFeGq0UZcsCxNZYlu
         CX2LSKw9VZGTt0q6sYlJYMIld56qXrgt4Qz66jAlb4bCxjpioakMwBNotaHOEYXsIJFJ
         zvKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714453; x=1797319253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tsgAkoazatUhd//JIgsd/vlMEIE8AZ8weqxVO5G7QqQ=;
        b=eeZqTfQj9hzQfwX6wXgbeJWLhuMUbvSkhQjq3WpFSxtFSvLrcKUPBFmvf8EDnrqR5d
         3fE9h3+MSHVgAgjtMbaL8Mzvd75P/QcU7owcw8XJyCmx/kKLlzDQLRhWiQGLq6hiVZuk
         7B+VsDacf/r3qH1Y6ih6rbbsw3tII/c+zCgZi/jW1jldrs00jtuqY7dYmGFFHCYGbd5P
         frd9kx1O+q1kSCYTa+uYi5TBh5y3y7dOPq99EKrBl/1UK1P5FqzSFonNNeFXB6rkZgu3
         d+qIOi33ykKklbF0UQf7UnvRvSwMZi0bizFwunO0zxujUa4ntXHVErQuFuSg60zkWDzf
         IBpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714453; x=1797319253;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tsgAkoazatUhd//JIgsd/vlMEIE8AZ8weqxVO5G7QqQ=;
        b=jMwA7iuYjjUtvnf4kIx93K76cS2sdCXM+2DDDqRqWjx5CXy0s6KOnj0M7TFt9p7B1A
         O7IQvsnN2bjms0RdVSq/gcNo1a9gPmcivGcHVheXjxfLRK7pF0Aqd07C/lZa3qc9b18B
         6pRL+KLmaI1n8gURlW+FjU77uLXj/TAfzKXRWerj6W0rqbs6159aZM5BhLBQXHqF39DQ
         suD6eG0aFAtZd8BUYEBAN/CaNBaGfac/Mc/VO/tsv+eyI7YhOA7fTD7gNkbznMagE+YN
         r6RDwPBV2HQFq3vrN/4cZdgEiItPpc+KrYEzrmsV7ZjyavrgKq4E5kEZZIGzIW3MDiwG
         82KQ==
X-Forwarded-Encrypted: i=1; AL+hErG3EmkwurPZpHoeqtxP3CBYSrwmCPJXdVm+M/gu1nwy9d+ybDCUu7lCCXGQrjR/nKyhTx7pIYcY9DPMdjY=@vger.kernel.org
X-Gm-Message-State: APuU4Z99npxiMPDdgil+rfI28vlkDWK/+2sFx5AvOYofc3u2OBkEOAxn
	3r2Bsp0cT6sPZET4cRsVRB8lMMFv1VuzMpJ1XxFivjgwpWRe9BKt9R/2PLD5cvWVoQitrK8LDcj
	+v3NiyqOMvGN4oWXgzrI+fG3vu5au5VM=
X-Gm-Gg: AZFdTZewkK3YMVRKA2t4mBt8jv/2gZKVNRDxZTqpsD35b6LqO3wfeQhdxqJJxf0X0Ht
	kOxG4oEmLKMIsaoW0csF9TBVtOoFAosIV3auTvTqQW5zTmpoIhK0Yq2/aca7rug6bSgcMIergul
	9uZMtF7fJiuBg1VuxQXtPkqEWz9dgf9a4yiWu/osIcERLZcj2G4YMyX4EjzbvSTH+YWwoI6Xju1
	QaOZZLhW03d9cDTb6u8TWnIoRDuOJEl6SIRPUUZNhiq5Qb8++Z8tTz1EjUm+vyQGcQs5meJ1Rfy
	MMjX9zOXpJisgaASpwMJ9sGfKH1cGNZmO/ZTenb2yeauOkp3uSe8t4B2KQpp10HzBVNtCevaRO3
	tx2o5r0kQvzQueJ1wtSOSmggSmQLoRkk6REg82kIwJM3668vhDde0h3AeJU/NPRBf2f+XhsYUVn
	qhTbqFmJbwugcyT1fKCrkK2LAo9Arv/98dFmLFiY8=
X-Received: by 2002:a05:600c:a51:b0:4a2:526b:d40f with SMTP id
 5b1f17b1804b1-4bc06b422abmr39693295e9.0.1796714452044; Mon, 07 Dec 2026
 23:20:52 -0800 (PST)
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
In-Reply-To: <74127970-f09f-4ec1-928c-299191ebc56a@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Tue, 8 Dec 2026 15:20:40 +0800
X-Gm-Features: Aa3M54qTkDNzLL6CHlHULHq7e7HmMMwb0axK16D0FCsT9Z6e0y3FTuEdPahrIUM
Message-ID: <CAN_Opa9=PsAZ0Di5DtJKFsGZieD-H05FdPGwuNmWSqi40NsvkQ@mail.gmail.com>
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

On Tue, Dec 8, 2026 at 2:55=E2=80=AFAM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Wed, Dec 02, 2026 at 12:18:09AM +0800, Kunwu Chan wrote:
> > The writer normally delays and publishes a new object between
> > expedited waits. Allow multiple waits per iteration, defaulting to
> > one. Advance the retired-object pipeline after every wait.
>
> This looks like it does what it says, but the commit log doesn't tell
> use *why* it is doing what it says.  My guess it that you are looking
> to get better test coverage on your new SRCU fastpath, but the commit
> log should explicitly state this.  Especially if my guess is wrong!  ;-)
>
> Even if my guess is correct, I am missing how this completely tests
> the interactions between the grace periods and the readers, given that
> the readers get the benefit of more than one grace period, which makes
> it less likely that a too-short-grace-period bug in the new fastpath
> would be detected.
>
> Or am I missing something subtle here?
>

I had the idle SRCU fastpath in mind. You're right about the extra
waits. After the first wait returns, the writer advances the object it
just retired, so a reader still holding it can see its pipe count reach
2. The extra waits don't retire another object.

If we keep one object replacement per burst, I'd use the following
commit log in v2.

    Exercise the idle SRCU expedited fastpath with back-to-back waits
    from the same torture writer. Add gp_exp_burst so the writer can
    issue these waits without the usual delay and object replacement
    between calls. Keep the default at one wait per iteration.

    Advance the retired-object pipeline after each wait. The current
    object's pipe count stays at zero throughout the burst. If an extra
    wait returns too early for a reader already holding that object,
    the reader can exit during a later wait without the pipe-count
    check detecting the short GP.

Would you prefer that I publish a new object before each wait in the
burst and skip only the usual writer delays? That would give each wait
a freshly retired object for readers to check.

Thanks,
Kunwu

>                                                         Thanx, Paul
>
> > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > ---
> >  Documentation/admin-guide/kernel-parameters.txt |  5 +++++
> >  kernel/rcu/rcutorture.c                         | 14 ++++++++++----
> >  2 files changed, 15 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Document=
ation/admin-guide/kernel-parameters.txt
> > index a49523c52c75..b30a473a35a6 100644
> > --- a/Documentation/admin-guide/kernel-parameters.txt
> > +++ b/Documentation/admin-guide/kernel-parameters.txt
> > @@ -6148,6 +6148,11 @@ Kernel parameters
> >       rcutorture.gp_exp=3D [KNL]
> >                       Use expedited update-side primitives, if availabl=
e.
> >
> > +     rcutorture.gp_exp_burst=3D [KNL]
> > +                     Number of consecutive synchronous expedited waits
> > +                     per writer iteration.  Defaults to one; values be=
low
> > +                     one also perform one update.
> > +
> >       rcutorture.gp_normal=3D [KNL]
> >                       Use normal (non-expedited) asynchronous
> >                       update-side primitives, if available.
> > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > index 3b01c2e5bb5a..8905abe8725e 100644
> > --- a/kernel/rcu/rcutorture.c
> > +++ b/kernel/rcu/rcutorture.c
> > @@ -102,6 +102,7 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SEC / =
HZ,
> >  torture_param(int, gp_cond_wi_exp, 128,
> >                  "Wait interval for expedited conditional grace periods=
, us (default 128 us)");
> >  torture_param(bool, gp_exp, false, "Use expedited GP wait primitives")=
;
> > +torture_param(int, gp_exp_burst, 1, "Number of consecutive expedited w=
aits (minimum 1)");
> >  torture_param(bool, gp_normal, false, "Use normal (non-expedited) GP w=
ait primitives");
> >  torture_param(bool, gp_poll, false, "Use polling GP wait primitives");
> >  torture_param(bool, gp_poll_exp, false, "Use polling expedited GP wait=
 primitives");
> > @@ -1963,8 +1964,14 @@ rcu_torture_writer(void *arg)
> >                               break;
> >                       case RTWS_EXP_SYNC:
> >                               rcu_torture_writer_state =3D RTWS_EXP_SYN=
C;
> > +                             /* Retire the old object even at shutdown=
. */
> >                               do_rtws_sync(&rand, cur_ops->exp_sync);
> >                               rcu_torture_pipe_update(old_rp);
> > +                             for (i =3D 1; i < gp_exp_burst && !tortur=
e_must_stop(); i++) {
> > +                                     cond_resched();
> > +                                     do_rtws_sync(&rand, cur_ops->exp_=
sync);
> > +                                     rcu_torture_pipe_update(NULL);
> > +                             }
> >                               break;
> >                       case RTWS_COND_GET:
> >                               rcu_torture_writer_state =3D RTWS_COND_GE=
T;
> > @@ -3531,8 +3538,7 @@ static void rcu_torture_mem_dump_obj(void)
> >  static void
> >  rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const =
char *tag)
> >  {
> > -     pr_alert("%s" TORTURE_FLAG
> > -              "--- %s: nreaders=3D%d nwriters=3D%d nfakewriters=3D%d "
> > +     pr_alert("%s%s--- %s: nreaders=3D%d nwriters=3D%d nfakewriters=3D=
%d gp_exp_burst=3D%d "
> >                "stat_interval=3D%d verbose=3D%d test_no_idle_hz=3D%d "
> >                "shuffle_interval=3D%d stutter=3D%d irqreader=3D%d "
> >                "fqs_duration=3D%d fqs_holdoff=3D%d fqs_stutter=3D%d "
> > @@ -3547,8 +3553,8 @@ rcu_torture_print_module_parms(struct rcu_torture=
_ops *cur_ops, const char *tag)
> >                "nocbs_nthreads=3D%d nocbs_toggle=3D%d "
> >                "test_nmis=3D%d nmi_calls=3D%d "
> >                "preempt_duration=3D%d preempt_interval=3D%d n_up_down=
=3D%d\n",
> > -              torture_type, tag, nrealreaders, nwriters, nrealfakewrit=
ers,
> > -              stat_interval, verbose, test_no_idle_hz, shuffle_interva=
l,
> > +              torture_type, TORTURE_FLAG, tag, nrealreaders, nwriters,=
 nrealfakewriters,
> > +              gp_exp_burst, stat_interval, verbose, test_no_idle_hz, s=
huffle_interval,
> >                stutter, irqreader, fqs_duration, fqs_holdoff, fqs_stutt=
er,
> >                test_boost, cur_ops->can_boost,
> >                test_boost_interval, test_boost_duration, test_boost_hol=
doff, shutdown_secs,
> > --
> > 2.43.0
> >
