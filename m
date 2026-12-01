Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116836;
	b=o3S2S5x2yRvVcM0Y6JpQvUwrpV1cY14mbXyoAh/lsbZ1D6SJZXqUgind/zlzZ+xhnCSo
	 VJGo8gifVGa27wbysRGa5SSjijQjuNjPcgP2BocO6VmGmSPQfaI43l61P8pQQOV+7Cxc8
	 t/9aG0rd2dz/9L3plb5RurjOKiwyTmQl7/OTuOY7kl+97g5lbN7fQzBLjb4zKmDvo5dHv
	 e92HUEq/kkvMdID2rN+8pkoMwdGKMPUER1sxbCof7iJ6t4P9PlXKHwklA+4LdEmCFZt/K
	 MCdIXjv3Wvi5xC2TuYvPpQaNVCjp2hlxdc9/8okfKluA7rsZb7xOmjMepS1rcsRis1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116836;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=+HTjXX2iWPcMY39VdUYwt/i2rfqrA9KYKnmTG0NdLsE=;
	b=KUIs7KB3BYpS2wMc4+4JgFZnFXJcJuFkHdaqWbFjAv04gavh9jM0pXNkdYJefFWPiujv
	 Z20mN7pmonrvBxK7O9XI75TTLU97rJC714j9KPCs4sHHh+e33ePsaOUh47rUhuANrAHcE
	 6R54oJJ/u7OE6Mcimvw0Qd2mf9Ko3C9jThT/IYW9jZA5mRVapPtSYdkCOvlJ3fz3iyiVq
	 3CuR+cYeA1smtvJkVExaEa9XM4i0CcaGcVywGSkRZ69gsZJ+gHNpWwbf8Nt8jWsDotuiP
	 Ghz7ytGMj/gIBA8vK55hCc/yrRcp9cpV/eT2y940DCZdNN1BzSE8gU8qqI89LuQCV3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IQ2TGCDK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q1DuavnX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78204606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78204606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IQ2TGCDK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q1DuavnX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796116834;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+HTjXX2iWPcMY39VdUYwt/i2rfqrA9KYKnmTG0NdLsE=;
	b=IQ2TGCDKJGVnmP/1kmncgz6YI3OJNKPpPlngd1MGIit4nJ6wxUPyOsTBHwEWCwWr7SmYv9
	oTVUVBtf/+4VfsRfNJx1Q1Xx2/9u51i19ZdQf1zZjTL8qysZMSQF6w/kleuG2ugFbq6HzD
	9T399S9Ec4QkX/yHe7L6d+WT4YSByso=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-682-WcvwK0hfM9aBl1FG9nK9eg-1; Tue, 1 Dec 2026 09:20:33 +0000
X-MC-Unique: WcvwK0hfM9aBl1FG9nK9eg-1
X-Mimecast-MFC-AGG-ID: WcvwK0hfM9aBl1FG9nK9eg_1796116832
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3adfb744fe7so6150451fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:20:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796116831; cv=none;
        d=google.com; s=arc-20260327;
        b=ctAkaWml8hzjwh3WRYjjy64PfVh55PA/w4eqNav+ikND5A5AymJft3WPwkeG8gr+p/
         Lr5F1VuAJGte32TQmz4iKk5RDUJekWSsX+EXibVT9UZOt1QpuzQwuNRh7/bVECYyYX23
         FxJCZsB5ArbaGPXoFQf0EXCpQO62ZB3BMXQU2x9oeqrA5DsrEaZDtUq7kcWt1heVo8Ud
         lw1YacsxwcwMUumqyHWpA9rVkxoPxc/7NB8ITIeIhwblkpUxMJL3eQwYsR9fXxsQQ7do
         6Fc5WIi1Ov3GrLZnqVR6C+9IFMOsY0Atn3B0V+x9vmxnLrSvmBy4m5+BlOf2J7FSLgX4
         pUUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+HTjXX2iWPcMY39VdUYwt/i2rfqrA9KYKnmTG0NdLsE=;
        fh=tbRKAxftN7BBKFfdTR0spc63FEjUWDuOCxVtpIsp1dc=;
        b=U6HZa9SpJyRFQDuX+2NsqLWTj8mU3OFmVzBMo9uf7p+ezbvg0yGsAh0lrdYJG0sWpD
         aAjRNtjEOQcbsKD5U2+Riv0klx3V7p96FIitUGUT8eU2nMiw2HBsUALzgG/pyjbkKFcz
         x27cI6WxYyQWjf8sa7xdtJzwmNHkcc5wtskJmgYJNH2BdaXTwqzBvVnjMOh3RQfOIdJ3
         bympo9jIBL9GT/aes7aWC6lrqiiiCAXfbqNv6fc5ow7pPD5E5CWimCUQ2uEi+r1ggY0Y
         gpSUUaaWW7iXvhTkoy2Z+zNWDD0ZNQPpRoIqGnnl4sHgtgJB5lz/3l8MQvN6/vtuOHQB
         n7Aw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796116831; x=1796721631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+HTjXX2iWPcMY39VdUYwt/i2rfqrA9KYKnmTG0NdLsE=;
        b=q1DuavnX2GqtuSrcTttCeKG+y5Hw1U2vzf7V1UTS7w0n6jSclcMh4jjmwlvEEeuYj+
         k52GL5sstW4lSOCIG8LfQdBOrT1M9LLeu1smC3AAtI47TJXEMgOUP4FYsiucdlCCHZe5
         fLctdUpctmiezsKcRcSaO+KYyTOm4HrOQCYTFo9izAP0FkHXyL4YyjsmGjtyXORnpomI
         Ukkq2q5WFt9ZtY51D5Edo8HXkg06lkYEGadozG7gl8+NJVnIRttsPV4PqLsFrJr5+H4X
         oq9+ETSSBt1lkpYLG9Tp5j2ZA/28ESpYl9Mu++36KCH9fd31T5tqTZ/aD7HELcYwNfEk
         TBGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116831; x=1796721631;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+HTjXX2iWPcMY39VdUYwt/i2rfqrA9KYKnmTG0NdLsE=;
        b=YHUk/BcDYRm2VX2hvCUvjzFCKOQfZL1nVvnwqx8o9x9XNi5mJryck+KGXePJvuABf6
         fIzA7Qe4L7rGssBPcoPO/nuqVM8edqowzGPXBGTbrTXRMllC5t+QzoHqoZAxB027cze6
         WgFF86oYXAjnK0oOvhz6lMSVhcQNp8kxKEK2eYs9kCFgNfBIxW1SEtnOfnITkORVDlIW
         aisDDGPVDZXOi4ljXAfxrIGDHDK3HJdrUlc3URn6aFInCoeNXq+zsdbF1Qpv8yXEGPJZ
         j98MgWL8oGIdRFwHX6E8M9xIqYvNvgAaFNZ0mPVyI3EWVpvRwNYeNU2vVVkUWY334thi
         rLgg==
X-Forwarded-Encrypted: i=1; AL+hErFlCdWeCaQhJZkck/JbVvuTT4DdH55oLSJnbfI6kSOomuoqAX82mm2Usu3G931w3pNGqFtIveKZ7mJ6oJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z804HeVyoe1qGO5nN41FG75gNaAbyTaaTetg5+Cx6ZpRapTjgou
	DjOIcrTDW1KPDENwylL7D4QTyvoTps7F8fWNYPkuaGx/+zkv8HRWYdtPKcMJRrJOy/LiOxSYcTe
	1ar7Su6ki6zfaBzLJBQM81OfrD+KdNVICoxpbHXe+s6odg2YMnPHlUh6dg2ltsuB6Iyo9612ugc
	+f40pc9phOLd4YdbHuIzifA3SQs1czX4g5JhD3DNYL
X-Gm-Gg: AZFdTZfdEl6zl/G4y9SRvXp0lebvOwSMLMqiZFafi3uqUJ+XXzP2Jq9DSIlPvCMBZmM
	SS8X/G4jR+gz4i570ijDGh23t5p0j5v0g3KiwH6C/9cq/sPWc2Xsd94K7E4TTbbWkjvyrYa+PXm
	VNw/REE055h9SvX58iHjJbEXfEEIiLyTb5lW7kqgU/d4mKEDUc7VIKQ9qM
X-Received: by 2002:a05:651c:a110:20b0:3ae:1073:570 with SMTP id 38308e7fff4ca-3ae7f7cdcf9mr78694491fa.0.1796116831433;
        Tue, 01 Dec 2026 01:20:31 -0800 (PST)
X-Received: by 2002:a05:651c:a110:20b0:3ae:1073:570 with SMTP id
 38308e7fff4ca-3ae7f7cdcf9mr78694201fa.0.1796116830307; Tue, 01 Dec 2026
 01:20:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261015113738.435986-1-juhee.kang@redhat.com>
 <a626dba9-6aa2-4cf9-883d-8c6f94770d6c@oss.nxp.com> <CANBgpCxKYVExEgpS-8PqWqHvXV1nkF+1CzekQKnHGsTJCq7WKA@mail.gmail.com>
In-Reply-To: <CANBgpCxKYVExEgpS-8PqWqHvXV1nkF+1CzekQKnHGsTJCq7WKA@mail.gmail.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Tue, 1 Dec 2026 10:20:18 +0100
X-Gm-Features: Aa3M54rh7QVbbNwyPhvnnZAR8gDPHmX3gYTsK0Su87a706M2wK5hPsVdH473_Jc
Message-ID: <CALE0LRtFNdL=4rvRUU7sMFJQw-9bSUtBH_T2yZdGwTY2p7MDFQ@mail.gmail.com>
Subject: Re: [PATCH v2] clocksource/drivers/nxp-stm: Register sched_clock once
To: Juhee Kang <juhee.kang@redhat.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	NXP S32 Linux Team <s32@nxp.com>, Dustin Black <dblack@redhat.com>, stable@vger.kernel.org, 
	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Nov 11, 2026 at 3:20=E2=80=AFPM Juhee Kang <juhee.kang@redhat.com> =
wrote:
>
> Hi Daniel,
>
> Just following up on this v2. Ghennadi reviewed and tested the patch.
> Could you take a look when you have a chance and let me know
> if anything else is needed?
>

I tested this patch on an S32G board and confirmed that it
successfully resolves the timestamp jump issue.

Tested-by: Enric Balletbo i Serra <eballetbo@kernel.org>

Best regards,
  Enric

> Thanks.
>
> On Thu, Oct 15, 2026 at 8:40=E2=80=AFPM Ghennadi Procopciuc
> <ghennadi.procopciuc@oss.nxp.com> wrote:
> >
> > On 10/15/2026 2:37 PM, Juhee Kang wrote:
> > > [You don't often get email from juhee.kang@redhat.com. Learn why this=
 is important at https://aka.ms/LearnAboutSenderIdentification ]
> > >
> > > Each probe updates stm_sched_clock before calling sched_clock_registe=
r()
> > > again. The call then subtracts the counter value saved during the
> > > previous registration from the new STM's counter. If the new counter =
is
> > > smaller, the subtraction wraps and the timestamp jumps forward.
> > > (e.g. from 0.4 to 32.9 seconds below)
> > >
> > >   [    0.403653] sched_clock: 32 bits at 132MHz, resolution 7ns, wrap=
s every 16243448316ns
> > >   [    0.404056] clocksource: timer@40120000: mask: 0xffffffff max_cy=
cles: 0xffffffff, max_idle_ns: 14456668980 ns
> > >   [   32.890509] sched_clock: 32 bits at 132MHz, resolution 7ns, wrap=
s every 16243448316ns
> > >   [   32.890882] clocksource: timer@40124000: mask: 0xffffffff max_cy=
cles: 0xffffffff, max_idle_ns: 14456668980 ns
> > >
> > > To fix this, register sched_clock once at the end of the first
> > > successful probe. Clocksource and per-CPU clockevent registration
> > > remain unchanged.
> > >
> > > Fixes: cec32ac75827 ("clocksource/drivers/nxp-timer: Add the System T=
imer Module for the s32gx platforms")
> > > Reported-by: Dustin Black <dblack@redhat.com>
> > > Signed-off-by: Juhee Kang <juhee.kang@redhat.com>
> > > Reviewed-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
> > > ---
> > > Changes in v2:
> > >   - add the comment
> > > ---
> > >  drivers/clocksource/timer-nxp-stm.c | 13 +++++++++----
> > >  1 file changed, 9 insertions(+), 4 deletions(-)
> > >
> > > diff --git a/drivers/clocksource/timer-nxp-stm.c b/drivers/clocksourc=
e/timer-nxp-stm.c
> > > index 6fe098a4a33f..23b2d44e4b78 100644
> > > --- a/drivers/clocksource/timer-nxp-stm.c
> > > +++ b/drivers/clocksource/timer-nxp-stm.c
> > > @@ -211,10 +211,6 @@ static int nxp_stm_clocksource_init(struct devic=
e *dev, struct stm_timer *stm_ti
> > >         if (ret)
> > >                 return ret;
> > >
> > > -       stm_sched_clock =3D stm_timer;
> > > -
> > > -       sched_clock_register(nxp_stm_read_sched_clock, 32, stm_timer-=
>rate);
> > > -
> > >         dev_dbg(dev, "Registered clocksource %s\n", name);
> > >
> > >         return 0;
> > > @@ -473,6 +469,15 @@ static int nxp_stm_timer_probe(struct platform_d=
evice *pdev)
> > >                         return ret;
> > >         }
> > >
> > > +       /*
> > > +        * STM counters run independently at the same rate. Use the f=
irst
> > > +        * probed instance for sched_clock to avoid timestamp jumps.
> > > +        */
> > > +       if (!stm_sched_clock) {
> > > +               stm_sched_clock =3D stm_timer;
> > > +               sched_clock_register(nxp_stm_read_sched_clock, 32, st=
m_timer->rate);
> > > +       }
> > > +
> > >         return 0;
> > >  }
> > >
> > > --
> > > 2.55.0
> >
> > Thank you for addressing this issue!
> >
> > Tested-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
> >
> > --
> > Regards,
> > Ghennadi
> >
>
>
