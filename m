Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044990;
	b=r9FCXZcF4XnVVgWHvQMDNeqo3mwsL6kI3RhnVY1EqXHucRsBMZ6ux5Z8e2PjnHtZvrFN
	 cUn88fclWVhCzlwMBHsDeTjvypoVjDs1oh6k/Sru86aD5ac1s7culsKqwOV/cPB/w8NFx
	 F8G2/k+w+eLYv/lhW4SZtnYpll5GSvgGJg/Ji25FqTDiePOPD/LRHTvmaZru+SkeXHes+
	 0ba6KUncbAOBnBitM0DVZQcBV+U6mdrm+eXbFpcE64suKSeuevu+MGFXnuEFZutA6Vuym
	 3NaW2WzlMEgmiskktAYNhwAmI/D01JRHGOJNTSOq4qVGLnVPb8R/CYPcvxmIp3kDBvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/X1e/2SStPzP1B3uktYR+H4bQBICgsLTtf5O30BVE1I=;
	b=VCWSD43bR/hi8Mg7MXsg5YHpPDP/IacjcQmza77WXAApCbEw6LDt0vBMGltyTNJzc39b
	 qjJ6IetEq0aG48ztttz4nyMFRhPVQWGD0TGdmrVdcrsx2UDy5FA2eD+gE3z6X6HV08YFj
	 UAJMSE8TY7ZEN5YOrHxHSFUEim6aC5gnM5CBnXNnMcyQSfxqChjBx+fOomJ8PbAeNvID/
	 2Js0kk7OV8dYJD//JdFC/57KJYtgfJM+uMde92FYLkFdBp/x/eeaNZYcNiiBi6yh7sxRP
	 oYiwAJ2SyEHJ7OUdywQ9/kVHQBn+9GZ8jdeIxKbX93SRY5BGXz88SyB0Qc2WPl6A4nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlbixtuJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4978A606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4978A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlbixtuJ
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b921092397so1161747b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:56:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798044988; cv=none;
        d=google.com; s=arc-20260327;
        b=Ny+Xv3foSQJO/NIAt9QuaKZZv/elc2gtS7j1OQ8w8CCclhl8ivEeqh8hyG0mdTuqQz
         PwP1i+l5E0VzlWwAB+VZt9XaQnB3/v9YW6vSG3j0TVv1FZbrg2mJmCnrNyrRuqglUJR1
         O5RIS0inOsSopVi7YQONtkvEsqzEg0lw5JbXu2+xLqKQOjR+J9QJXE0bY5KrkzWsPcX1
         hqkZcOJdPWiOvUR3DRkTkrTeNbO7s1vjOz1FFGeQBNkSgf1s4keNl8Sv9Xe9imhs288p
         ffHj8EioVHlLJ/QjRieqWMBoDbvWsgSxL8DW0AMFjdI1Eu/pH9gh1CeMi/7h8gwP7pJw
         Cb+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/X1e/2SStPzP1B3uktYR+H4bQBICgsLTtf5O30BVE1I=;
        fh=V8ezivqCr7XBBU+IwV7ETJqVhMsqAX8FULHZaMtIoHY=;
        b=jjJizDusicJcAcBQdOpSKQ9pBHtMLx6QfepTfWel3eAf8TsaL6JrpOmZZHmQJlvA6F
         4cx0vf6zrqBaCv75c1YJyLB2DBTl+ECIisSd4NJFswJg+XMobNHUY9GBOrA0Id1YIUA6
         Qrvs1QHy9U1SOsa18QPB8Xl06DBoHgQoAFK5Vz1cSrlIc0/S83bdZ/DrnS2HP3sCVIKC
         LTzzPIxXjI2hUz7TsvdLRpE1BK21Ya/wXjQP5T0pNwpuwQBhUgq1cF5/4jNRe3DatCiW
         9PbggnYyQbNyV6/xjOpD3GgT+1oOmHTQohJ75T/ksagwADjgxxmc2jqD2nHyzcBKpH+H
         QVgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798044988; x=1798649788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/X1e/2SStPzP1B3uktYR+H4bQBICgsLTtf5O30BVE1I=;
        b=nlbixtuJpbn8dy2nrwHgu+iZsvxFfnAn8Ll9MYJF5qDWczwJxhe/Zwmt03/LHSx5T1
         43pOS/iH2be/wcTjkprYel/Y9dXAge9jiOyF+AQNdVpc/g8s0+SfWBy/p55PuirQ5bM1
         CoPGnccySQLZL7FVxLD3q2POgmExkvDXBLXs62EHd6srs2uT/Wz4NSZ0NMUhHMmAayYa
         tQo3quEP3q2WvjQ6boOAsjUfMIPrsCkLRBxmeXmEpJam08crY4wyGFgoMG9D0HVfOwMF
         4VXaZQH4jZ9T87V4w3d0Vk9mckx8rJ0EHbzwytKAX4B74U5nhsFwIpjf31JAm1v0rO8p
         pQaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798044988; x=1798649788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/X1e/2SStPzP1B3uktYR+H4bQBICgsLTtf5O30BVE1I=;
        b=NgqEwtY+ibtQabF1pWk7I1SRImVc4FNGcRvvHeTaFenDsxHkcnJ7G43LQhiyp9I3nE
         bBvWCTVH1VQ5dLrYajBAww8WsuZokdUqAdh1dIF/Wzd7HlQG1yFD5dV08Fl3bd2Fxt1o
         NSQrAf/atqN4I2OhCeZ5TyvXLLGMJYOj92S+J/dvXnvmxMSJeopatTDHnPGoelKsDKIN
         W7pPKms3jqeYhnhQL1+WJKowY291nbJaY0xbCU17N+O78SqCNoWTSpwCgTJX2Cya2Jxg
         SEwyUZuPU1isb06wHFh/jNP1L7clIL8P8XfRLvCcrtkmdNm+V4oHYr6kjwZ7jJybp0R3
         lm1g==
X-Forwarded-Encrypted: i=1; AL+hErEVGFd3hNeBjhszPBKdaEdiA3bXyvS2wN+dIL+LRC9/pWau8+139v8/N9xp4ssF9X1tiVznPm31Ylfkn+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgg02lS7hLAEBgbpOjuOlXxBo1ckcP1PZcJ9+jbCPTzteY6lKr
	eFSa2HTypqeOAHGb9AvgsEJQXyzIYI+pObPJeFhFoiFpKwhe4xcFDkzPWYkzt9Sve9OXfNoOE3U
	SjOtqW3JQVvnDempBeMorr+l4EDhndiY=
X-Gm-Gg: AZFdTZdk5Hm5WVH97ggkT21u22+QTja3nZTnbDB3xngAtQu3T9XRVKEmqEGfU33b3pW
	MSmsToHHrOUe+/UUvCL4exHPp8oXik3tWWNPoI6RRI4dYH3qzKN+DKOE7CElUrHkNLHgFqRTwy0
	UBhOtksJYbMTDsta4n6AXGLZbjFQJYIbVEdcg7KpbrBoA8EpW2IXAVqFE0eZp/mLllm/Ipztx5F
	s0tOrcLBDnE4KJBPn0FGmU54Y167MP68OVZ20/c7MdtLrqsgwRqqt7jXeaNLOBiVyCZql3jNgH8
	+YWOqvWP2sv5UGpvf2pLoUCHPLdPGu6VtJ0QTKPPKUgD6GiV5KATqI4GXBp7fWrG74Ev9d0KtGw
	E8WzIqidfryvkFHjILOkJLe9E/B8BZ2TzKtLr/RIzwiXcdfYLV2rbDNCEsceN+YGBPEEz90u82J
	oqRmCxxw==
X-Received: by 2002:a05:690c:a20a:10b0:8b9:19ff:355d with SMTP id
 00721157ae682-8b919ff36f1mr10919847b3.70.1798044988015; Wed, 23 Dec 2026
 08:56:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219081937.720847-1-l1za0.sec@gmail.com> <ayr5VmdfX23zpobN@kernel.org>
 <CAAwbnpfy7H6x0ZSpE6bGr3-fD6KWk+Z5BxiwYSLu4ZmHqzR73A@mail.gmail.com>
 <ayvxZYWqiM_gV4GK@kernel.org> <ayvxpTCxC6f7Onhx@kernel.org> <ayvyR6vufmwkMiyb@kernel.org>
In-Reply-To: <ayvyR6vufmwkMiyb@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Wed, 23 Dec 2026 08:56:16 -0800
X-Gm-Features: Aa3M54oF2d2-iJR_hz9qUJ1dsoiXBTucJZHiaQ7r-CeeqC7RAQLaRH5Odov_2os
Message-ID: <CAAwbnpcb5ziEZ1p4ae2wKX_+qxBi=td-sB4xjO-gAWa_1t2SvA@mail.gmail.com>
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com, 
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jarkko,

Got it, sorry about that.

I checked your table against myself the code and it is right.
The last enable_irq() is from the next wait. It only gets the depth down
to 1, so the IRQ is still off. That wait times out, disable_irq() puts
it back to 2, and it just stays stuck like that.

With the patch we undo the extra disable right away, so depth is back
to 1 before the next wait and enable_irq() really turns the IRQ on.
disable_irq() already waits for the handler to finish, so it's safe to
check intrs after it. I think the patch is correct.

Sorry again and thanks a lot for looking into this, we learned a lot from i=
t.

Yihe


On Wed, Dec 23, 2026 at 8:09=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Wed, Dec 23, 2026 at 06:07:05PM +0200, Jarkko Sakkinen wrote:
> > On Wed, Dec 23, 2026 at 06:06:01PM +0200, Jarkko Sakkinen wrote:
> > > On Wed, Dec 23, 2026 at 10:46:01PM +0800, Li Zao wrote:
> > > > On Wed, Dec 23, 2026 at 6:27=E2=80=AFAM Jarkko Sakkinen <jarkko@ker=
nel.org> wrote:
> > > > >
> > > > > On Sat, Dec 19, 2026 at 04:19:37PM +0800, l1za0.sec@gmail.com wro=
te:
> > > > > > From: Haocheng Yu <l1za0.sec@gmail.com>
> > > > > >
> > > > > > An interrupt can arrive after the wait expires but before disab=
le_irq().
> > > > > > The handler also disables the IRQ, leaving its disable depth at=
 two.
> > > > > > After synchronizing with the handler, detect this race and bala=
nce the
> > > > > > extra disable so future commands can enable interrupts.
> > > > > >
> > > > > > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > > > > > Fixes: 705c4ed06433 ("tpm: tpm_i2c_nuvoton: disable IRQ on wait=
 timeout")
> > > > > > Cc: stable@vger.kernel.org
> > > > > > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> > > > >
> > > > > I checked this through in detail because your resource manager ch=
ange
> > > > > was unconsidered.
> > > > >
> > > > > I think this holds but this would help:
> > > > >
> > > > >   Caller                       IRQ                    IRQ depth
> > > > >
> > > > >   enable_irq()                                        0
> > > > >   Wait expires                                        0
> > > > >                                priv->intrs++          0
> > > > >                                disable_irq_nosync()   1
> > > > >   disable_irq()                                       2
> > > > >   enable_irq()                                        1
> > > > >
> > > > > Also, check that I got it right at first. Did not spend enormous
> > > > > amount of time so mistakes are possible.
> > > > >
> > > > > > ---
> > > > > > diff --git a/drivers/char/tpm/tpm_i2c_nuvoton.c b/drivers/char/=
tpm/tpm_i2c_nuvoton.c
> > > > > > --- a/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > > > > +++ b/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > > > > @@ -184,6 +184,10 @@
> > > > > >                       return 0;
> > > > > >
> > > > > >               disable_irq(priv->irq);
> > > > > > +             if (priv->intrs !=3D cur_intrs) {
> > > > > > +                     enable_irq(priv->irq);
> > > > > > +                     return 0;
> > > > > > +             }
> > > > > >               if (rc < 0)
> > > > > >                       return rc;
> > > > > >       } else {
> > > > > >
> > > > > > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > > > > > --
> > > > > > 2.43.0
> > > > >
> > > > >
> > > > > Br, Jarkko
> > > >
> > > > Thanks for checking this. I agree with your analysis.
> > > >
> > > > I added a deterministic runtime reproducer and testing notes to ver=
ify the fix.
> > >
> > > Please keep these to your own.
> >
> > Because it is totally irelevant piece of information.
> >
> > I'm never gonna run it or read it or do anything else with it.
>
> I.e., please find backing for your rationale from your own brains.
> These LLM slop reproduceers are only code pollution. That was the
> whole point.
>
> Same goes for AI model you used, Debian version that LLM and QEMU
> etc.
>
> Br, Jarkko
