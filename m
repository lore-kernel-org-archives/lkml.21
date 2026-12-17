Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493910;
	b=QI4kcLYVIp6n5WqjY4yrMC2c/+J7ove+kKZiRi7Td/0BGKWA2bqBhPO10mXIV28/5toa
	 Xr8zzcQm93obAw2Q6EEObMx18DesBeGC7sKHHSYeqfG7j41+WZbvgmy/kPHn76uHTscLt
	 c3F6GP6HEF6gyBc60efY4RxtDdpokCiHGDRU8CE6CytAcuNi3zVnFuyNeasBtHVUzWouI
	 WBXQ9YSQe2VbFRkyCVSBSAzsmKHS5BOrFKNX+K8MrZE00VF/NKMcrzZ1kahWX3u96d6BM
	 bbRiDj9bxDXCNhMRstPg5YKp8lpG1x0DfMroz+R1RP50z0zWk8TnKYpaOjqRHkv+ejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=;
	b=zy9356ZbyGn4j5jOl45hJAVlyRO6617M81Lzp5ContmMVVG6JyIHJeVSET2wmISVCSJ3
	 7cqWs5w/6NVYHJrhGyhACNZy/nAy9yQ+Lj1u8GpAZJO3BCnk6wLLxnHZ2me+INuBUFk3p
	 wCj71ufdoMU9eUwKwzmaWvcEqcyvcnc9OHZwyKLPYbCMEsL4bSTpLNuUZG7aWxnJTHo7/
	 pOlsM1y91VcnrmDoPfAxwEkrUkOZw4w/l4od4qbIPtUXxuxX7jFggaNVE7HFZGosS3/vp
	 02wNmDP/WZ1bVeM3q1TyWMAUJQYPD9WkcpCx7cSMIdrewa8v8Vo5DiNg7was+3+a2Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kYB3w2DI;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3E1606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kYB3w2DI
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86621a2b50bso250175a34.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797493908; x=1798098708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=;
        b=kYB3w2DIzRsG0HqcUHbw46nTiJTpmrldkB5uApDM2jjZzwVvftz/RW5dVAsry+lQmc
         Q1PySNUUl0S4fgy5qNSSkoTAhw+6o4+x/6niEhfKoXRYeB0w/H6c6qZTTDvDaDTENfJt
         LbVyV9X0SuHjeWtXLtQzaQP9ZwZI/aAFh79Pg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493908; x=1798098708;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=;
        b=OapC8sQPLGmiDGNF+Ao4eEVYDK6bk50PNGq9jaRaehX7xrVyUjCktzLIM0lIuzWNW1
         08q3uV372EWtRsw7X7RnJtc2+HiXU5d4nKFykcTC6C0sYlthq4Srbc1L39CIf0YT4Obi
         kY6M9gKP/3xsT7ByCVt4bhw3TfDzLd8M0c5xHoj055qp4HEWFenioRc9ireynVH655Q7
         mz5/xCmDFcBAV278I3WMK2GC7+elWnH3bwp+Z2jR3ni9i8GzA0DdjHC2tFagdlmwTzS5
         AaSWe1hbSHTukFwtH0fWoU5y9ey3dy76q12A3zQGR1ghPQ29r3BAuIx7nYRlRyseSI34
         KTTQ==
X-Forwarded-Encrypted: i=1; AL+hErGP6mJvF1MapfkTr3p7c5Iqp6MdYmnZCE3t8rmVnY0aOGUMh1pj/c7IQUtF37Sc9fOR8wsVv/mTCduBOrc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVHELb2n62AJTLhinSyIXj6nGSkdggFfoLGZM6n7cAIGx34ZgU
	lUhkWJBmfiVmcm6I/PYKNtdDs+eVZkJ95zXpDlAr6eeWqLHrlGcX8FGAsdCm8Cb68Z+feBgk7fr
	gmIo=
X-Gm-Gg: AZFdTZc2GVtGsCP4GQmJ8dohoe7JGBDfT8rDa5H8sEe5k4WtHR4gJGvgZnep4BKv0b7
	kb/p3cpta2wc4QOfd6LaHFYha/nKNykNLWPuKQ3ET5tY2p4ZSU7LI0VgldI1s6gZsVOoYF3PLz7
	Eg2eyJzb7rrBsggjCOsK3sz2RfPFr9STTS2Io5FmlpP1CgZIZiUaCf2aWobo+LRMAWPJRtPdeGB
	gGqoMAj2PjP59uGrstCdVfYvvq/OShrGYszi2VHBGj5nQ/0madQtMfSRiCJzi+zChm+pBBhMRHR
	OJgj7fVYbVi1uu76jXVdKrJRqLiQQU6JvTSNWP4yXIn9IyuIZqfjkNcD1rxcXI+rL2/6McqkK8E
	72ayS0dWsfzRNNSR5j2HEn9XiIB6dHBS4F+IjHouJwq81rMUOY2nDItIdX/nHWOjjGPGGmJoc9R
	IO06xtjk07MuSFcZdEi+kVW7n4Zx5ISmUKTAMchl5XPjzjZG/xmJ7Qz7OjHeoO+R+RE6CFhIngy
	T8pwzUF5GjAoLz3DF2MyoZIMCeKlfNJV4T25CBupNq2oIuMoU306/BOj8SELpJw7V13UHlf/QCZ
	ja3j7pTlYXKce4XV+jr2DYeQMdK6npDex1Br6VXGgBk37RDfgcvkdaCAEJFCD8CA06y4DY1PMNf
	KtnRKdDBevA==
X-Received: by 2002:a05:6830:34a8:b0:862:cae6:db61 with SMTP id 46e09a7af769-866304b33cbmr691296a34.20.1797493908530;
        Wed, 16 Dec 2026 23:51:48 -0800 (PST)
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com. [209.85.160.45])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865962017b2sm8155078a34.25.2026.12.16.23.51.48
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:51:48 -0800 (PST)
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-483a66818edso286222fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:51:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEDIxfG6U3XEzlSkfVuQJLtm80MX+L2YLSZJ6qvCe7VEyfqAcWtBHMnKHsMDRljSv4Hko81e5jfEkpgDBI=@vger.kernel.org
X-Received: by 2002:a05:7301:5781:b0:38a:5166:88f5 with SMTP id
 5a478bee46e88-38a72632852mr1229517eec.28.1797493482450; Wed, 16 Dec 2026
 23:44:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh> <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
In-Reply-To: <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
From: Fei Shao <fshao@chromium.org>
Date: Thu, 17 Dec 2026 15:44:02 +0800
X-Gmail-Original-Message-ID: <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
X-Gm-Features: Aa3M54qSn26bqxpa9OVXhV6EhLF__TqSiQJW7LhDDdY3EJK99m3dIXllA4ODfco
Message-ID: <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jisheng Zhang <jszhang@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:32=E2=80=AFAM James Hilliard
<james.hilliard1@gmail.com> wrote:
>
> On Wed, Dec 16, 2026 at 9:17=E2=80=AFAM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > > > Yeah, frankly I'm just ignoring these as it seems like nothing is b=
eing
> > > > tested locally and they are using us for a CI service for some reas=
on.
> > >
> > > I have been testing with local sashiko runs as well, but it doesn't
> > > seem to always match up well with the public version running on the
> > > list, that could be due to different model configurations though.
> >
> > Perhaps, also due to not good enough testing?
>
> There are currently a very large amount of correctness issues that
> sashiko and other tools flag in this subsystem, fixing them all at the
> same time is obviously not feasible.
>
> I can easily find more bugs that need fixing, the hard part is finding
> a good boundary for scoping fixes so that they are reviewable and
> so that they don't trigger Sashiko for pre-existing issues that should
> be addressed separately.
>
> > > > Perhaps a LLM gone rogue?
> > >
> > > You asked me to combine many of the patches into a single series whic=
h
> > > seems to have made the sashiko bot more prone to picking up additiona=
l
> > > pre-existing issues in surrounding code. I had kept patches split up =
before
> > > to narrow the scope of the issues sashiko picks up.
> >
> > Putting things in a series shouldn't have messed with sashiko, as the
> > underlying issue is still there.
>
> I looked into how Sashiko handles this. While it reviews each patch
> individually, it uses the state of the tree before the entire series
> as its baseline for determining whether an issue is pre-existing. So
> in practice it actually does mess with sashiko in a very significant way
> that's somewhat non-obvious.
>
> Sashiko has some rules to try and prevent flagging pre-existing
> issues but AFAIU when I put patches in a series Sashiko then effectively
> widens the scope of the regression analysis for each individual patch to
> effectively everything the entire series, even when the patches are not
> particularly related. This may not seem like it should be a big differenc=
e
> but in practice it is as Sashiko is so good at identifying bugs.
>
> This widening of the scope is particularly problematic here due to there
> being many pre-existing issues in this subsystem and also many existing
> issues even in other subsystems(i.e DMA subsystem) that then get
> flagged when the regression analysis for each patch is actually being
> done against the changes in the entire series.
>
> > The point is you are "churning" out patches faster than we can review
> > them, which implies that you are not actually testing them and they are
> > being created by a llm, not a person :(
>
> Avoiding this is exactly why I was isolating patches as much as possible
> and not putting many of them in a series originally. It's significantly m=
ore
> difficult to avoid Sashiko related churn when unrelated bug fixes are put
> into a series due to how Sashiko works. It also greatly increases the
> quantity of patches on the mailing list since I'm then re-spinning an ent=
ire
> series even if I'm just fixing one issue in one specific patch.
>
> I actually was the one who added support to Sashiko for b4 dependency
> resolution to make it easier to keep unrelated bug fixes more narrowly
> scoped while still allowing for stacking of further changes that touch co=
de
> which has pre-existing bugs on top of smaller isolated independent fixes.
>
> I don't know why you wanted me to combine the patches here into a series
> when they didn't conflict and were addressing different correctness bugs.
>
> I had carefully designed my original fix scoping and patch splits to isol=
ate
> fixes and make them easier to review, combining them all like you asked
> kind of broke a lot of that.

Just my 2 cents.

I don't think it's a binary choice between "sending 10+ individual
patches" and "grouping them all into a single series". Scattered small
patches are harder to track, while larger series are harder to review.
There can be a balance, for example by grouping them into 3-4 smaller
series where the patches are more closely related, and sending one
series every few days (or even once a week) to avoid flooding people's
inboxes. That also gives some time to fully test each series on real
hardware in between, so maintainers can be more confident the changes
won't break existing devices.

Humans are not LLMs and have smaller context windows and less time.
What we can do is help maintainers review and apply patches more
efficiently. Making their lives easier also means your patches are
more likely to be accepted sooner, which is a win-win.

Regards,
Fei
