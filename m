Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796204375;
	b=znnFS/4HuwcWfpJvkSPNVlPc/r6P2f09fnwmnYhNOZ0gxXdIXJgouLUTERt7BNzEuHXk
	 eGjOINauY/BWUt6bhPH39LFDaVIJnuwlBpnT6ZpfvYVsSV7RhTMI7dAeedriAMs48gs+6
	 IFSCe8yqPFtuJnjeCcM2sDKG/aO6vFmT/tq1rBYXFUn5IJveVeV39cZ+cYVAcI4W4AKP2
	 10Q1OpmKqOpkQ1fyMe7qqEXsk6pBSmqDUtG0EoK+YGtPVHH5S9LNZY0+mo06YzNJgM9z6
	 YLOmmFgUw7DrosRHN9bg7D1VytlyZmhDiMQGDLpQN/YCiZ5jBavmpkJKYghoF84LhXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VjPPw4IyWGqgy8gfpKMOWNS4K9CpVwkSaJ1JImxiOow=;
	b=pkSPrkipbIWKzrVFizKNJ96oignLcWnjyNMDxWl0ldNug0gl3SxSoaRgdpk8YpWGVOF+
	 D84OX8Esd/lswjHj1xgCKdXPlD3761GlUtZ6bRzZ2BPDzbQqXfPsA//ryS12Mz8CfS7ku
	 to2X+nxLB4Vm4T46EJ+UyvFIJw5IC6fiMKSy6dVQfRcmEii6H8B3Z+KdJ4Z9u2IgAEzk9
	 uhzezjlfKTLZsSNjaJzLrCcnVWylQip5WoF1CytzLR/93VhBCO7FnpylTmBHDi9bUMaSE
	 Jeq7jk2FbKFX3cXcdyBCEhXmSceUbNLeM6BrbuDM5vraEuHoUVZOV+a2hrd4YRVq8yQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uojymVo4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3704E606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3704E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uojymVo4
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10666812f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:39:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796204373; cv=none;
        d=google.com; s=arc-20260327;
        b=H+fayQVdXglgVqmg3OHL0EcSzk2qbUqX6WnfnCo69XBMzAcljNzQ65LYDQqTeGQk7a
         zxAfrhbfCS3noTG1lmVpitr+TIgVAHauaFaqrDqTbKrDtYso8eOkTmdhnRAvx9rwJpG7
         lIsCjfr/QDhGGapZiwJwLKFUBbTEpxHS4rWQrTHhEtkrquF73C7Pl8aNdLQ3mJr9xKd0
         lGOgv2gVa4AdCAc8kvJ5gKuTvzXsLRJQBSW/Ql89rVcjuu5WtHrpIMVjtJbwTfsLkSrT
         mrY+AWovcUbJqM0Mz+6uKnlrd1VcUXr9OdPDPO5UBuSLVuo76txF0L7o7jI1SNlqs/KL
         TOrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VjPPw4IyWGqgy8gfpKMOWNS4K9CpVwkSaJ1JImxiOow=;
        fh=iKacj0JtYhxZyFO2Uge4I+p6oIbPcBpR3/4yslV5foI=;
        b=bayWbshwwFQq4IUSVaxajZUkQnXA/5nQLDNNKWkE/bzhXcxYBeQ4ngmvrJlfjGz5xO
         8SQcS456m6818uFrQpflcmTHvpIo1yljkSeMsn7ELp12rkT41ENKy8urVGsMKCdnd2/8
         TTpkVINGzW1QTUaOZw8SpYf2zYPlsqxNNt84rvlgZkKXiXcLTDGn4vznub2Eh6JW/Cd8
         PupqZNv1OmyxkdYd8p2DH0NlwZaVbILerLiD10EVTc69s/npkrI28/trV1UAuIKtCB9+
         HTlKcG/X6WbAjlGFpE1BFb5MH7dteQZc040TfgSusfnYQLeMCrM/6K3E7IAzv0pktOgO
         tWhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204373; x=1796809173; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VjPPw4IyWGqgy8gfpKMOWNS4K9CpVwkSaJ1JImxiOow=;
        b=uojymVo4Kt66LnFTG1N6/HgtFRK7az7y2RzQgJFTnedufoXciau1ef9QHXwoKPaJ3z
         rC3wMeEIFjnA6TKsYrt3EUhzN44cPnNbnKjPeJwZjLT8njWLTQ5AhRCjGdA+m3bQm/BE
         ZN1gEPEC+kn22St2+HLYLHv4TwX2gzkx9+XKa0uB0BWyqiHG0zhsGbmuJAx+UH4m9xTO
         fceddR+2g2VKaHG9VguffNlTSW1mwk4tpI997YvFx9Nmc9WKRKGfpzZVyYY/7W2hGR0i
         YkoNcS6jRZSmSVSbmJ6zs1GJLGLJ7r/X6K/opTcFAi+7Qrky6ESIXJT0zeFlaIxmh8eY
         Ksmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204373; x=1796809173;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VjPPw4IyWGqgy8gfpKMOWNS4K9CpVwkSaJ1JImxiOow=;
        b=tmOZtV7OYCdX7ExNTyWRTbsPX/737UlKzymmdy7fnY2QR+RtjUI3kr9ttBRfPj5u9x
         xkTxl+vKA+IcIFuPPakf0egBIN2gF9S+jzlUHODcwpTE+ffhNSthQleZNeidfMguEObK
         N1ghmZk65gkHHYd+wbTde/4uJojB639w74D/89kpxw4RAbX/6lBPJJ3kXUQtzkl0ss6c
         pr5nkbqyX8VpFNowdBfS/o3MZspLyH0xH7VWxKdd+F7lCzIrBpTgKveyH2sx7JBeUy7l
         oD8Yl0SDoBswvVq3GUHGgdEXv6krXqLN+u/d+KzGZukEzr6Mv9upuk8CqLCecISvysFT
         agwg==
X-Forwarded-Encrypted: i=1; AL+hErEDv5Vwvfj1ap8VEkMl4qIoza7WGoFoE8uLcknBKaXFqADUccGkHZh4Q6BUqs+6a/hQBJUc4+d5MiYOrWk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5qsd+mPdOFhtC70boS0ZIQVNj+qZkV/Lztuzro5AM1iJ3Y+Vl
	ol8JpSxuRbJdT3v+kWgkj1KTByJqURZI+F0IhW9/44M2f/GMR5pLlvHLu/FnU6x2lQxBXAckZMq
	9lnkxyYardaw2ThtZxGTmiCu+2uf2bwo=
X-Gm-Gg: AZFdTZeQtRxijghBlW4jMgEYFMmGhceiHZ/WhZvWWWpiIdRm8gJeyg7YWbj0YeUSem6
	j6Z7jpukWgxOezBTb1GmcIzrsLirmT2efy8JcIncdocfJnxTkAdZvrURTLa02sN0Rcak5zN3DVm
	9gMqRSMWWSZReOpRcyGq8+Xu5qHLjMsN4PQrDGjJipw4aHfos5hyKSYmR/qE+EMo3PQOtSuoOvY
	szMPaTzCwYuUnGYP1PyGrKLVFpkn4WwuCZEy0fOI/9srGOVhe8FPHJ0R0NkMTluSsBzEdtRsSM0
	wD0rEONLOAS8eiiTpx5i7PXOR94lpENORSkFPmC47rvDAuV1JponFSnfsaDZae5nDpwmLhxwCLz
	TXBcK78mz0YqXq/obZxxxAChUTfBibxOy02td0SBKYNuIiF5/Uhy3ENdMNPE752tQG1vFibPgJy
	kjX1ykmX0TZqWg4SNIcQ==
X-Received: by 2002:a05:600c:674f:b0:4bb:56bb:1196 with SMTP id
 5b1f17b1804b1-4bb8880fb9bmr758072075e9.23.1796204371714; Wed, 02 Dec 2026
 01:39:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123135148.1146372-1-elver@google.com> <CAN_Opa_TKjDAWz8EQaw6ro=joymwurpcy-k_x=q4E6TLt6ZpUQ@mail.gmail.com>
 <CANpmjNNOVD3KVrau5KD4WzqxoMkZZoJCfdPzvjLmZsGy9zXBug@mail.gmail.com>
 <CAN_Opa9zKzSptpNOnCzaW_EK0oT=HDDVoJxy5Q0crM+6b9bR_g@mail.gmail.com>
 <awdlqAbyRyJdSVeG@elver.google.com> <CAN_Opa-Oa1-NiR9bHLkT-Z1pb+JDTj+oTKv_phVitVtwsV1EDA@mail.gmail.com>
 <CANpmjNPdrfXokReaOubYZB9+Q9tgemirCikP068Spn3rj1ACrw@mail.gmail.com>
In-Reply-To: <CANpmjNPdrfXokReaOubYZB9+Q9tgemirCikP068Spn3rj1ACrw@mail.gmail.com>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Wed, 2 Dec 2026 17:39:19 +0800
X-Gm-Features: Aa3M54qv8cqgxJtDEjbWBfhh-1u-1X8VinkSu9ml8ojUTrPwo9e6NtgaSbpoJSY
Message-ID: <CAN_Opa8chz9BJS7zDAWkfFvqVLesSYS8zTzUpP6rtJrQa2nLQQ@mail.gmail.com>
Subject: Re: [PATCH] kcsan: Detect cross-CPU races on {READ,WRITE}_ONCE_THIS_CPU()
To: Marco Elver <elver@google.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, Alexander Potapenko <glider@google.com>, 
	Boqun Feng <boqun.feng@gmail.com>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	Dmitry Vyukov <dvyukov@google.com>, linux-arch@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 9:09=E2=80=AFPM Marco Elver <elver@google.com> wrot=
e:
>
> On Thu, 26 Nov 2026 at 03:58, KunWu Chan <kunwu.chan@gmail.com> wrote:
> > On Thu, Nov 26, 2026 at 6:48=E2=80=AFAM Marco Elver <elver@google.com> =
wrote:
> > > On Wed, Nov 25, 2026 at 05:40PM +0800, KunWu Chan wrote:
> > > [...]
> > > > Makes sense to keep the test in both configurations.
> > > >
> > > > I reran the three new KUnit cases on next-20261123 with rcutorture
> > > > disabled, using the same image with interruptible watchers on and
> > > > off.  Both runs passed all three cases at all seven thread counts
> > > > (21/21 per run, no skips).
> > > >
> > > > With watchers on, I checked the console reports for both remote
> > > > cases.  The two accesses were on different CPUs in each report.
> > > > The earlier -EBUSY and remote_read failures did not reproduce.
> > > > The separate 60-second rcutorture run also completed without any
> > > > reports involving got_idle_tick or tick_nohz_handler.
> > > >
> > > > One question about the IRQ-off path.  A local NMI can still write
> > > > to the watched address while its KCSAN checks are disabled.  If
> > > > that changes the sampled value and no other access hits the
> > > > watchpoint, is an unknown-origin report expected for THIS_CPU?
> > >
> > > Yeah, but we can suppress it:
> >
> > Thanks, that addresses my NMI concern. The trade-off makes sense
> > to me.
> >
> > >
> > > diff --git a/kernel/kcsan/core.c b/kernel/kcsan/core.c
> > > index 51340bf1d4a3..b3e0c2627712 100644
> > > --- a/kernel/kcsan/core.c
> > > +++ b/kernel/kcsan/core.c
> > > @@ -689,7 +689,9 @@ kcsan_setup_watchpoint(const volatile void *ptr, =
size_t size, int type, unsigned
> > >                 kcsan_report_known_origin(ptr, size, type, ip,
> > >                                           value_change, watchpoint - =
watchpoints,
> > >                                           old, new, access_mask);
> > > -       } else if (value_change =3D=3D KCSAN_VALUE_CHANGE_TRUE) {
> > > +       } else if (value_change =3D=3D KCSAN_VALUE_CHANGE_TRUE &&
> > > +                  /* May be due to a permitted write from NMI on thi=
s CPU. */
> > > +                  !(type & KCSAN_ACCESS_THIS_CPU)) {
> > >                 /* Inferring a race, since the value should not have =
changed. */
> > >
> > >                 atomic_long_inc(&kcsan_counters[KCSAN_COUNTER_RACES_U=
NKNOWN_ORIGIN]);
> > >
> > >
> > > The downside is not detecting races with uninstrumented code, but usa=
ge
> > > of *_ONCE_THIS_CPU() is still rare, and if someone wants that coverag=
e
> > > back, we can think of something better. In general, I find the unknow=
n-
> > > origin reports not all that helpful in many cases, so my preference i=
s
> > > to just ignore those.
> > >
> > > > Tested-by: Kunwu Chan <kunwu.chan@gmail.com>
> > >
> > > Below is the complete v2 patch with the unknown-origin suppression.
> >
> > I tested v2 on next-20261123. A 60-second rcutorture run with
> > strict KCSAN completed without any reports involving got_idle_tick
> > or tick_nohz_handler.
> >
> > With rcutorture disabled, I ran the three new KUnit cases twice
> > with interruptible watchers on and twice with them off.
> > remote_write and local_noreport passed at all seven thread counts
> > in all four runs. The remote_read results were:
> >
> >   watchers on:  one run passed; threads=3D5 failed in the other
> >   watchers off: threads=3D4 failed in one run; threads=3D5 and 8
> >                 failed in the other
> >
> > I also saw intermittent remote_read failures on v1 with
> > rcutorture enabled. Have you seen this in your runs?
>
> I haven't. I suspect it's a flaky test because writers are also racing
> among each other.
>
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
>
> I'll send a final v2 with the fixes incl. to make test more robust.


Hi Marco,

The writer-vs-writer explanation matches what I saw in the console
logs -- the old test had all writers on the same global test_var,
so write/write assert reports dominated.

I ran the reworked test with rcutorture disabled, three times with
interruptible watchers on and once with them off: all three cases
passed all seven thread counts in every run, no flakes.  The
reports now pair the writer and the remote reader on the same
instance from different CPUs, with no writer-vs-writer noise.

Thanks,
Kunwu

>
> Thanks,
> -- Marco
