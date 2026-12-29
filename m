Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798583219;
	b=XNCP1cJ/l6GaEldaLE3c42tABBtV3TO64xwhV6srQEknHTSvSpB0qGcsArcgsfT/NGbH
	 vliX/QbrylGlV+8e16A6gny8uV+aYJkymGUUCBbEgtuUvCdYE2hTIVdlecnLF0zxz2Qyk
	 QSlejj1p3V5Y12VkqlnWqMHYj4rxrHEjaIqi+wL4vOlPuNA4MwKzGYbODeX+x5z31JMN2
	 1gEWS37Np4b47TsvaqDdvMD4AsAiC8bfgXK2QZfL5gE9yOqLop05lRlxqLuhHZq1o5nOk
	 SsvXMRTL6QiQhlYqBjl98482ElOghYkTUiM6lfIoFjg0Q7qTehEMjvrFJLMXuFHdTOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=czMjO35YLAuqiOSnUZLbryvAv5UDhH0HFoCehuuCzBo=;
	b=W8eLdRVACFl6R6Z2ARU4boai4lEXaWzaHT6hSBkWWekheHnK3AAKAvxJta6Nlka6W8Ey
	 M2n2J4mC7SLcC1fus+857IuU3wv1MxJpR7uioMQ3bExgTzoOsjLf8g266DrDeSUU6V2Zp
	 s6JHJ+rzUKs21/shHgKpv8NWb2jGptZZnSBZU3Na69SEuAnMiFBJPffb9nipBFwSPVr7r
	 p/ZQn73ycb6Hz0OeA7jEFkRI93MKYVmOCF+kpphf8lzQUJsujf+D5lUExI07WrZkTF2Yz
	 n6wsenl0E1651VecfeoCknXQL7aafZo0KSrGE3rWRd3aYqOiJyqkCHXQ9hL48jpw4Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rn6LGqCT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA6A606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA6A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rn6LGqCT
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so9343889a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:26:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798583218; cv=none;
        d=google.com; s=arc-20260327;
        b=mY5uN8/LVM9Qfw4mmwQHwpaMe0AzEh0vQJbt2mzLijtMzX6b0v8AvtOWCCRIPaOPaF
         CGERWxWfCgCZfKyHf8723GAlpKuSr0knNy+LnAfxxw2jz31SUTHtx+gELmQLIBGKMjA2
         4CZYWY4Ly8SGVwwh09nmYyIjBaA2ik6vqGbq5h6+tf0R0QSbvv1woMB+H9bXmq679sEd
         zdv70+M0Y5JQ9EL34xgNWBje7FJwfUZrvK5h8mATQuccqny1chjdE7ViH6xhEYV2w1/d
         kWG53zNLXa5jObW2tlx8G695F1vLyP5DdOR0hQl+Ln31uBzRfirRezjmbDNZKO2+wO9b
         f9DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=czMjO35YLAuqiOSnUZLbryvAv5UDhH0HFoCehuuCzBo=;
        fh=P/PlMPN587GQO/SOPk87M9TmzhWgDnmPMY+IcmOrdmY=;
        b=BcGm8oqVKieYlMLlkEMy2tkLTRUx2Jco4/Ywl44aLne6BL1CzenLu+XZGwz/QyLCCu
         Ll2lV2sCivqB2yRp6uDHBa52GS6L90Ln7uZCuCBi1vDsERx/rgXkJ9AwSeLmNWT8dgWO
         FM3doVXvHgMLjFpeGTcPCb8yXCYQRBopL/eiPiH0N1ZQ8ugpwUrt5igNH8r/lQ6yfhcr
         JU/B/e3Jspq5OyqZMUjkiOs5ztDRkb7C/Jaz7bmwfNVgPoKYfcq6MXXIxeU7OXqi2tfW
         VO2jr2ZHbpDtcBsz4Pm4UC99QIutPlIWNu+kwoMTKTMr0e0KsCbq8NduwnKiHMGroEr3
         yL5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583218; x=1799188018; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czMjO35YLAuqiOSnUZLbryvAv5UDhH0HFoCehuuCzBo=;
        b=Rn6LGqCTkBWPUD+MZQv7vCnX8B1aH9Za4irkZDRj5nCnvWWdKG8+rd8vPHSG9+DjvH
         G0t9LG9R1A/V9Z7nUTDKdTwD9jb6WHQMQ/aQcRLAQTO5nfiM7lzHp081TE+HYIohCkxt
         kHp0Y8sHPTfWGYiGXVVdOckfXcVXoZbjIS5DaUz6ZpV6VDqolvMX+5Z0rPtIArsHCAed
         60cnJ/R73CGutCElUmOg8TET5c3G/HCcHK6/v1xO5OPmHFNHDd+rWdwajRIDh0ollG9q
         JBMqv7W0ZowvpbUpLgX/qOlYVMA9LPsdgsGztVZXRsCXFnq8GcKb14tqkcQcooOayLYg
         jyYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583218; x=1799188018;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=czMjO35YLAuqiOSnUZLbryvAv5UDhH0HFoCehuuCzBo=;
        b=CWm21NwF3/Pblq0vTGsVWq2VXKw/4KZapXmLoQFXgpbbLJO0UbvnuM4omwlkIbV+fq
         wMAcIjPndxsbhSBQFhYOGJApIRdCcqenP6TzU1GQeIpb/pufRwldwwJ7s5wylDI/EKxZ
         kUmObgM1UbE96HIUo0WCRFarD9NBg50RPHzh9yD8t7D1BPvXmOOQvuBrRlu8BGvGRlNu
         jM5auaLzzu3CWUprnfxB2Di2HaW89JmIjEy5XSG19/fCwOV/ID5nEzbF6gxNz3Z/huqM
         b8fL2BkhiPE0M6EN4dEmeEnf6H+O6mi3D7C9fCQ/mvlPS+842FnlU12gTrQP1GxRDmht
         DWQw==
X-Forwarded-Encrypted: i=1; AL+hErGj063aK0Qgn9Zqh1AYBxZ12/N/eL/vEb2PSnldbQMbEdlLXdnAZp4xHDyVULHqy/+/we9Y7oY8ijchj+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUMwKT/kOxwjsa8OD/vwBbDcmuy+MNXBGSB9TyPbzjjneZ02Kp
	wXuKrDyRkUII1naCP7fmiwry4B10kWo2umJx5ETjrIqHT1XfPJhXETDqPDq9Gh2xWmpXQ9IYFj2
	CXLQmXXDeLh798JYAbMeU07gLFMLqJSU=
X-Gm-Gg: AZFdTZcY2Q4PRAVEorHUu0fZg4sDx6f14qb4bv5geDp6hSHsMJ7Y2ZCNawl5hQ3cpKe
	tl8tYVoesDzeZEyLNGyoW4IVc1ehAbiQhyOmjM3w7kHCvTStV676F/UywCYqnWzRimTaOhVO4N0
	IJ3EULvtkPfYfvhROz1Ujf72z+x+II301R5YQ0AiOmXLe/0nAs6PVVI35vLhyQ3wevncBne2PYh
	AbKRAS/577UKavtd1W2RT9WB5EANCv+5xQsN+4WwLuiMqPZz3+p74GhqF+3+JnAxIWMjxBjSB+g
	MmIZg/EcvHim74TgUF7LWbUVh1YKXFwnciQgye14Kv/u/VTnsN+PNdUVmERXAtFAbnUvvFX0CrF
	5oQ1ZcViERatTJnvAVN7esCODjAYRBUMp0aXzZG+KQEL7R7q87ugcvO+HLxWPv2IgNLzxo+yaDx
	TOzb5z0mnKmS0AC/Q=
X-Received: by 2002:a05:6402:3991:b0:6bb:6ef:49e with SMTP id
 4fb4d7f45d1cf-6d2ffda3506mr10927821a12.39.1798583217671; Tue, 29 Dec 2026
 14:26:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
 <e84831c7-96a4-4410-956b-27012342bd7f@yahoo.com> <CAJq09z6Bw23C7TckoUTo6LJ8BYzEu6Rr9YHMLnL=HPHY+MSr3Q@mail.gmail.com>
 <8420d72b-d98b-4233-ad6b-43a974f9eb7a@yahoo.com>
In-Reply-To: <8420d72b-d98b-4233-ad6b-43a974f9eb7a@yahoo.com>
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Tue, 29 Dec 2026 19:26:42 -0300
X-Gm-Features: Aa3M54pk92sgy-1emVz6SkTMdE6K7S9SaKYb6ocf9caXadrAkFr1Wy-KhUmYkjg
Message-ID: <CAJq09z6TnqK1m5og1ep+sq5ePbDAGiMa_nJN+Y6iM5FGBu8iKQ@mail.gmail.com>
Subject: Re: [PATCH net-next v25 02/15] net: dsa: realtek: rtl8365mb: add chip
 family infrastructure
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, maxime.chevallier@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com, 
	kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com, 
	contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

> > I still don't think rtl8365mb_is_d() is the right abstraction.
> > rtl8365mb_get_family_info() and rtl8365mb_get_family() are fine,
> > whereas every rtl8365mb_is_d() call risks becoming churn/deprecation bait
> > as soon as a family E device shows up.
> >
> > I'd also double-check every family conditional to make sure we aren't
> > forcing a shared helper where a per-family function (or op) would be
> > cleaner. Some of the places mentioned in the commit message changelog
> > already point
> > in that direction.
> >
> > Where a small per-family difference is needed, I prefer switch over
> > boolean helpers so grouping families stays obvious:
> >
>
> Right now only two families (C and D) are supported in the driver, so a
> simple boolean check keeps the diff smaller and easier to follow across the
> already tested patches. Converting those call sites to switch
> (rtl8365mb_get_family(priv)) is completely mechanical and can be easily
> done whenever a third family is actually introduced. Unless you consider
> this a blocker for landing the series, I would prefer to keep
> rtl8365mb_is_d() for now to avoid unnecessary churn at v25.

It is not much churn since only patches 7, 10, and 12 use it, and as
you noted, the change is purely mechanical. I'll rebase my RTL8367R
port once this series is merged.

I really don't like assuming !family_D == family_C. I'd really like
this changed before merging. And normally you introduce a helper like
this only when it is actually needed, rather than adding it
prematurely.

> > Also, I've lost count of how many times I started reviewing this series and
> > had to stop because a new version arrived. Large, fast-moving revisions
> > make it hard to keep track of open feedback and force restarting from
> > scratch. Splitting this into smaller series (or standalone patches where
> > possible) would go a long way toward landing things with less churn.
> >
> I understand how frustrating the rapid respins have been, and I appreciate
> your patience. However, since this series is already at v25, thoroughly
> tested on real hardware, and very close to being ready, I would prefer to
> keep it as a single 15-patch series and see it through to completion rather
> than splitting it up and starting the review cycle over again. Functional
> support for the new chip family only becomes usable once the final patch
> enables it, so keeping the series together makes testing and history
> cleaner.
> I will not send v26 until after January 4th, so v25 will remain stable
> while you review the remaining patches. If you have any further comments on
> the rest of the series before then, I will incorporate them into v26.

I'm trying to help get this series merged. The larger the series, the
harder it is to review, and the higher the chance of needing more
respins. Both slow down the review process. Even Sashiko might miss
things on a series this large and be less consistent, flagging
different problems in the same code across runs.

Best regards,

Luiz
