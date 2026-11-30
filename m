Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062256;
	b=HwERoNJnxSztV1D+8zm+Z1a8/nmJJwOVCKTkND+bKn+CeC2li0qY/tKw4mfnZeyjMnqC
	 PmYbHCSAxfRH6nkeEk52h65kR0FLsGjs1x0yxDtvrwDn4CwJD7adzO3h7iPcqBbHtCq2o
	 IIav5mcSZJTEm7znCRX4IieqJ+yP+xonjh3mKQZkLCCx51fS2vedwkCt0ddzFGvjJ2LTL
	 Z9PS4QYfqGRV14mCyUFppeEFF4grAoA4VdfsgZPKncd1NK5Tb2m3GAxZnu0ijFFfumOfo
	 sFU3Uyln0FgdQNl8f0aWJlhwtfYTXm/4BvqMMx2KGA+0+LWumiw8yrFCWKQYkZjIx+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xCLfF0C83rbfmPcOkggOY80XGEu11TIDA55rQbMvMc4=;
	b=s0a4HZhVhZXQIwE3eLonuc250AcLJBrIusjYoCm7S7E+CSSYMyTaxXYsXhrcxZnLHWHb
	 oi34/K+TmoVIZd8AYC8aKk6nDoCJPjktEdWS5VtOGaxymSa71iavEb/7Q2uoI8JPKNjbx
	 Ze0MuBMjk6sTo/dxorRsX3fPqXQ27/ofBbiqC3AHR6DJexSnAm2GJ64tRCSXIAsZihilu
	 EGEr5/ePYMy6Ft2V+SIBNn7b39R38pIYbC1Qe0P7x8A/8mpBKliA1iMeMBkXXmNZ4IhcA
	 nfgb8ekzaXRdREVoA6kR6m3rS2ctRddo88kr8GudDguVYltEURg3RDSSec+8FlbF1Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phxWZROX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B252606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B252606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phxWZROX
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so1824305666b.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:10:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062255; cv=none;
        d=google.com; s=arc-20260327;
        b=Ko7xcuZzyMdqvuGyO5leXs4JmuWKVPqiXF9CknwaTgm1mNRWt7a87i0OYfkqm+Xf8P
         9i5632nmvIGo/lmSF9idxllEBP+pBzjMo1BNp7v+TZbrosgFE5XZbaNLVNrrZ4C9GNgJ
         S4myN7XA5hS75cgurdkUaZ3HUWEcTbijZyyzRz8WjFNo3/yCOLEDffBcckrffvpuwuRp
         stTJXokB9j/li93s/okTR7UwNKH3SHAUWNmebjhGzzLZ1Pe5MmgsQ2hKTBvN2ENUvIkH
         MQZqbyRGwKImt5SvMuvyU5GZqbRuMbTaaaIviyPdyQKpKpW/+G8aEcBSWKvBLYB7oTWM
         zmUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xCLfF0C83rbfmPcOkggOY80XGEu11TIDA55rQbMvMc4=;
        fh=r20/SAnD1pDQDT2j9Efz/P5H8+PH/NrO1tnNYyPEQNY=;
        b=D06+Mc1SJAwARICKsnDHAC402Mo3zly+tbd0MbZ47cu47AEohSlqdnQwA2DZ8l1PXj
         h9m/rDJ6zPpZaODbNeLYt/kkpP0l4wv038GLxX1vQD5rZoXxVsNtHwPPBLMhYOWUFGMJ
         IxUqc+RDY2fA9AMqGIfTOGYpZIhyCZcCRWaHwjC7fF188787xvjCJFor2Xu43hxUPA6I
         Ampy48EhuBWY3lUF4Yzr8PTYBRKfSTLva7XLni/xe2BbKp2Xb06U1oT3o2BtEjPa7vxm
         AY8cu/CdgZemSJctk2BuIO62rbySFGHmY28wGqRD1gN+yXOL/4yi3G5RZVAX7FZZ7Qeh
         Sj+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062255; x=1796667055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xCLfF0C83rbfmPcOkggOY80XGEu11TIDA55rQbMvMc4=;
        b=phxWZROXvg7SukroOB8IITrvaDpIMUlo/QMVOyGAiCOuQ/WDmAfqGubIzELNcUQwyC
         6srIiiaGQTgSJ3lhRBRm4HlhRcqsQHYRHP3zl4xcgrWzP+Zaaocm4dc2qBUDKw7X9pAy
         i47ROB4NOu0DX/he+q/igtSDe53auvuwFByRAHuhNKpclZobPM8SRugIQTZcWyiIM60U
         YNGKpYG1w3kjsHxWThvH+C5GRmaT9dZLgFK8z1O6KI1YNmsBKWx59lhJivSamGZNoEjx
         EP3FbT/6MTyjYBILe6hex8CvOsGXt2fyJVet6RwO0GksChMwJeiGxX8kxuDGw8YRwC1T
         NWVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062255; x=1796667055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xCLfF0C83rbfmPcOkggOY80XGEu11TIDA55rQbMvMc4=;
        b=vvSlAQh892lumMpQh0FGqZYDPyJYztcfvBAy0pNWRedmEzTTMQ+Ml9FXkMCv+goOqT
         hTrcidM1WyM25PADx7EHeyAVS+7MOAdK8xDJZfknbp6YDdwLPjt0hPF9J1a8ao3Q0htt
         zjWdYI/hSKFe06rkq0CvGXKHo8bgZkWI7a+6c2UfZBEfOBkOsM5aEYae5OMDQfkOzUeh
         VHhRe3+cgCQ+BYMtlCQm+lD2SeK0hGm1CFk6DQVv+kNI5k5GE4vRZ+TfEA3HY7HmaMC4
         58rtZmW4bl1mnmF/yPYOBg1B1kiYA0UXWQuMujyhiIkDnHBPPugvOPpG19wEQzlM296u
         XFJg==
X-Forwarded-Encrypted: i=1; AL+hErHUDtLz2Lne/tUS/+UMLI2R1TjysKRSlnuEOS7eXyXqyrKxrPfClpahqijA7+Zut82hE+43gniVH24hSw0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aZphCly235F91r5opWWd8ZvBWsVqXA9qUN1K+sZBFj68wcqLY
	B4dPRA6V5ZDqRfoKOBP+Ha5Y68a0LCph0LweTKrfmUO97ycgATnGxgQKGNcZHqwdVSai0e6wZ+u
	CMKWD38dS8nQqPb6igJtUhsg6deG0CLk=
X-Gm-Gg: AZFdTZeA7cE40YggfQ+tGoJtMpDGbFgHZuZxjByEet/L6YrXhGxoSnTX28cELPG1OrY
	3j9TNZhJXFgGFAG+HfDvkGcMr/lSKucGZKuvXonLmXiUNJszLOA8e98zNnRNkl+gJqpH70YHDqX
	vemyZJE4bRGVqjupxFRx6yrjte/AAHepnzxe2HDI4M3EzlXp0L4vBObU0wESbllCCzy2Ql+NpwV
	MwSzWhkkJ7J8n0PsHJoXUqu14ZGZTxlk4Uq0q8/armV70InMrdxQs7qdilmWdSyoUuyWL81IH1q
	40aNB1xgij8Wk8k4W0+gMx5mjzOnLKnWdBDnE/PMtReXE6lcIBOy4MTLd4qUSiSGsq6pkvrReCQ
	kWssKHM/+SGWT6hp6X0s1mwe33WSdKFaFoVx+SDw/zO9bI+NO9bMOlxUc+avYHKWzvzBgeSBx0F
	dAIOQ+a/3oMcnM24hccezpKVWhKizWWxbcPiq35DQ04omqO5izgYqLJQ==
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2291098166b.10.1796062254682; Mon, 30 Nov 2026
 10:10:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-fix-lp5860-dotonoff-register-offset-calculation-v1-1-ec1e78842380@gmail.com>
 <179568568416.32537.15684051697969054731@kernel.org> <CAN8Q1Ed697+gdNPdb4i2-p5NG-BkRTQv7GR-vnEbvGcoSbRM9w@mail.gmail.com>
In-Reply-To: <CAN8Q1Ed697+gdNPdb4i2-p5NG-BkRTQv7GR-vnEbvGcoSbRM9w@mail.gmail.com>
From: Peter LaDow <pladow@gmail.com>
Date: Mon, 30 Nov 2026 10:10:43 -0800
X-Gm-Features: Aa3M54qdiq6wgnI9Z6rn9VQaZ-hxEXIYkOfBrFd7RiXc64rIgYHBSh0ov0biNfQ
Message-ID: <CAN8Q1EfFPgKnfEKp0OhTrU9BYDZ41G3jFGZep=L0sHQ0ts4S2A@mail.gmail.com>
Subject: Re: [PATCH] leds: lp5860: Fix DOTONOFF register offsets
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Steffen Trumtrar <s.trumtrar@pengutronix.de>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Also here, before I submit the updated patch, I have just one real
question on the last comment.

On Fri, Nov 27, 2026 at 1:57=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> > From: Peter LaDow <pladow@gmail.com>
>
> Also, please keep lines within the 100-character limit and consider
> making this comment block much more concise - we don't need to duplicate
> the entire datasheet register table and repeat the C arithmetic in
> prose.

Fair enough.  I was quite verbose.  I've removed the block comment.
and corrected the C++ style comments.

> If you must provide this level of documentation, put it in Documentation.

I don't think it necessary other than to explain the math for the
patch reviewers.  Perhaps better to put into the cover letter on why
the original code was problematic?

> >  static int lp5860_set_dot_onoff(struct lp5860_led *led, unsigned int d=
ot, bool enable)
> > >  {
> > -     unsigned int offset =3D dot / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
> > -     unsigned int mask =3D BIT(dot % LP5860_MAX_DOT_ONOFF_GROUP_NUM);
> > +     unsigned int line =3D dot / LP5860_MAX_LED_CONSTANT;
> > +     unsigned int channel =3D dot % LP5860_MAX_LED_CONSTANT;
>
> What's the difference between a line and a channel?

For the LP5860 there are 11 scanlines (line) each made of 18 channels
(current sinks).  The original code called these channels dots.

>
> > +
> > +     // Calculate the register offset.
> > +     unsigned int offset =3D line * DIV_ROUND_UP(LP5860_MAX_LED_CONSTA=
NT, LP5860_MAX_DOT_ONOFF_GROUP_NUM) +
> > +             channel / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
> > +
> > +     // The bit within the register.
> > +     unsigned int mask =3D BIT(channel % LP5860_MAX_DOT_ONOFF_GROUP_NU=
M);
> >
> These comments merely state the obvious from the variable names and can
> be dropped.  Please also keep all variable declarations together at the
> top of the function without blank lines in between, and wrap lines at
> 100 characters.

Done.

> >       if (dot > LP5860_MAX_LED)
> >               return -EINVAL;
>
> If you used AI to draft this patch, you need to teach it about the
> kernel coding guidelines.  Did you / it run checkpatch.pl?

Is this in regard to the code above? This code is already present in
the kernel (see drivers/leds/rgb/leds-lp5860-core.c#L27-L28).

I did run checkpatch.pl, it only complained about the long lines for
the comments.  Which is why I mentioned in cover letter about
exceeding the line lengths for the comments.

--=20
To love for the sake of being loved is human, but to love for the sake
of loving is angelic. -- Alphonse de Lamartine.
