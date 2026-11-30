Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029749;
	b=eOJQ1ryEeLDZDbZcsScKq5XzJtCN7JzW+AsHPpknzssz0miUv0EHsddwwTSmnhu7XbUJ
	 46gtm84Kkm8plrmhY7PkixjO2mTKAQOOGeTjpXmEI64bxhpanUifsFJCinXpNSaSxZ4Gr
	 1JIFTHCLWNxOBGfJkM/htQvZ0kvMWvepJultQYo/Cs7H2fcPfEXYviLeS0PsDCfeL9fzg
	 P81nsvJGWGizHk4NABPk5btLtts0VwwtlXqInb4oGzsJvCKpDkVLtqgQFugfUGMzSZf/8
	 ym0K/upIDrVzu5ALjZyjpLHV+/IYzfZnby3gkZcEBHkwpSNtmF82Epqm94yuq0JDGHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
	b=c6ypTjVTs3I5R1qG2TrEMsRwf8XBV3phtx8FSBjuAVaYw9hJzz+4cg0Cz+XfX1YXe35u
	 TwP25ooiG7SXODb5FybKhIJGgm2yvHI/493fK5SUHpBObhwyaWbHoR+N/G/F7rkQA/u5y
	 bCnwwQqWlmBQ4KYn/J6V3A38Fmp+znZqMwGb1jjpnU2KUWQ6iMF6SHkTgkYZWMj3dAF8v
	 xnGFncYcdgvd9bebP+oMkSJOTIq3695rf233fXWC58aIzEPKQf4sAD7wLYEiH8HJMtA24
	 XsPYfzf9RNE5qCIbV51dpSMjut4UW7xOAViec20691sAJnyZRurCV4DNQTVzJs6kwHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBLXJPiS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20834606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20834606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBLXJPiS
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386bd881d39so2837080eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:09:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029748; cv=none;
        d=google.com; s=arc-20260327;
        b=LfHN01Zoe7ryASKVYUjgZUfvgSIOAoryljSc1aWhZL+JOhQpSiBUv5UH3RtVukLidu
         2kHBeQqa0CIlB0kgLSo0HRprf9OrlRzTLIagtZrT2CgscElWVNmA2E/GoQsoPDrGDo/J
         P78Rf8YCNMzhW/gzoBWIRstj1kVaQTI4cN+P+NI/nqrDANKGxBSFVbkaE3ZDVlPBKwR9
         PytinPBMQFbbN3vrla5W1XTpi/SdjMAdaBKncvXWNqm5ePWZwFYP69gykuFBSX7cMakN
         fbnBafd/NB1LD6Fco5J4/g9cda893LbvDBjyu5Auj4YpN0mFyDYQrrw3K1udvBNHPRtf
         yfhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
        fh=OHBKVjGFs3SUh0iLauPA7ZH9oa7tszpsviCSyRx4gu4=;
        b=qo707j43Z2iSy2+zTQIzwOC71MDrDKa39yLn3lWa5fUAnwMaFISyAfBS4DJ+IF8RKZ
         cyqDyakZn6p+CLINNz+VOQpgNjX+59CgyMsSP8EAEernxXginbUKd6K1VewXUCuX4iGU
         bnmnoEx9JkhJPQQL4yBngyzUjZlBdyI5UumMTPjwoPCx7WycmGR4FOipzVmrpd2WbVtf
         mKYw9Zhf/0EaL4PyNNZ2Rog6iLqkYarZ9ZDbN0mgm3jjlzrR4C1MHNuQR/C8TaqQ5iQl
         kmksiP9fkSYLcRW9q2YsNVwpkpxJ77cU3GkyZyebzMhRSV2qivw5aT6q37U/JueIOxYl
         j5+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796029748; x=1796634548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
        b=FBLXJPiSpR13sdfUUhw781syorKkUIouZWwbDDtADffTh80EZRuTZzfAGaD1qR7ElZ
         JneUpfT1MqhrreKHcuSmpoSF72K+ECcxT0s69lRHXa7rOdGIbOghDoO/1g+maRzZGBH2
         j7cUCGQKsoFimfK6RtObl1zBh6BMy1PsqH/sXbORDtekPIYROsaThBER3cOoBf9qNVlV
         cIQA7QtloWVtFNJArwgRfzfCV0ocxO3wFsO7BYm/0MrEXWdx5i/B+wbKRYV2qRhGvbKF
         +7CHFpVdiHs4m+c6Yzfw/gTMAvx036QhW6kVYCFAfR8+MqpWcLPO+/R8YFQhfTNOZ4FU
         a7Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029748; x=1796634548;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iQq/S4JrbdG10bwaSdDfxqleka9mzsRBAjzgSe2/Azk=;
        b=q7QIydB5OrGVNhQYd8gcAq1xxLmTUYtPoswMjG1mJpzz5TV0LzHk7x7wbHxS2vhcgX
         AGtq3dOd2+lu+Ispev7gRznFB5N8oO6UOn4iZu8Q8ZUTg4KQV/OeAB5ICWXUYaKdNiPb
         QI7Qmx6+Tq2qAFu8sNn8P0JnJA055FrjwRY8vjQId6rT0WbMPTQCBpXReztnetfSdgDd
         75SMDg6vjwMRVUKXv/F7mJVmEyWWlkzWBRK6JG1eL8S0eDqJLQOJUEvjWmDjbfwbS5XI
         xYWkbhjavZf8PO3QeVopE7WUhocWe3LO757VZEIvYokOd5+oLd7hegOwlgrCKks+MpRQ
         7AzQ==
X-Forwarded-Encrypted: i=1; AL+hErGeCcvbZDCsZOlpaVyl+BJvm42yAHWHu2wHDtk1kSTBl8gha0itMk4feouTGOSyJZIm12pAz5x5SX7G6pY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tM+zlJ2jvNsCjfCnp7NJP5Sx4EwZSjH0jPx/5Rg/WIzUMIk5j
	cVC4wgPmHkbPp15J4mnMOUvxPlhp7Xo0fEtT4bF8XFJvpXgyaGyWXl40kewAB+Ncx1Xc2pQThbq
	4uc/PRgAv4sTeniYum5HanhqG/KpunbY=
X-Gm-Gg: AZFdTZdc2KcqFeN4djumC5LatzQSPNr6V2QVrfppYZ8qGVzWTkKmF9zuPtANJZ2etxa
	4vEg+lMUaTNjC/doZc6xs+pkDFFnPhxvSEfrDNITNkF4C93XIzr+2WrunxaaOl21s8qKIFr0XLR
	V88u498fXtUJGOcivELaUOaZpLgPbwCyYYy/kA/3Mo8GCZf/K7iBwCkjRm32NH/tUAWazroaZSF
	mtc0IlTanlKvf9gybA0EMeX++XTN59Ziiq8ED9uZ3miNq78UjSdCutFqDZ4YbdTSzZrbOTo4Y/Y
	ScIhL2fLan+3MSRwg2DTHNI7TBV2Ob9WapSub8nUzw8Kdb7RGRmSxOCjeGYCWaNeemwjsoFW5lK
	RnRG4kDSwMZjoXnNdIUvk0DEV+HKMSaowD5v4Hfbo/WMPlpFargkp+3QhWCaGdmbzaa2jz6ujhz
	p+68d1yPllb3fzCTB1eEfQj9DUw/zIwg==
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id
 5a478bee46e88-386bc42b660mr19899121eec.25.1796029748264; Mon, 30 Nov 2026
 01:09:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115085826.89641-1-clamor95@gmail.com> <20261115085826.89641-5-clamor95@gmail.com>
 <20261126114728.GG38590@joneslee-macbookpro.roam.internal>
 <CAPVz0n138PXP88++q4QXiao-7=nzade=e_jAdfKK0_xsEyPtFg@mail.gmail.com>
 <20261126124719.GJ38590@joneslee-macbookpro.roam.internal>
 <CAPVz0n1xgOqusgO23pXzZdaq0A-j0NyX2PvYPyzrzrqUfYM+3Q@mail.gmail.com> <CAPVz0n3UgNrS1vJnPhbaEFN1rPMyM1eBHHhVt8X+Vq_Lvc8p1w@mail.gmail.com>
In-Reply-To: <CAPVz0n3UgNrS1vJnPhbaEFN1rPMyM1eBHHhVt8X+Vq_Lvc8p1w@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 30 Nov 2026 11:08:57 +0200
X-Gm-Features: Aa3M54ri_oTcTvMJgqNsgzXMUc8eDl52AcCyXeZ0AoQXKhgf0CzxsWZ5nTaRJo8
Message-ID: <CAPVz0n2Rj2EKpKtFcf7o3LbSQfsUJjgNFjFCPvVYLqE3P+tsMg@mail.gmail.com>
Subject: Re: [PATCH v7 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>, linux-leds@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 27 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 17:0=
0 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 14=
:50 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
14:47 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
> > >
> > > > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=
=BE 13:47 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > > > >
> > > > > On Sun, 15 Nov 2026, Svyatoslav Ryhel wrote:
> > > > >
> > > > > > The AAT2870 supports a dedicated main power supply input alongs=
ide parent
> > > > > > power supply for its internal regulators.
> > > > > >
> > > > > > Add support for retrieving and managing these supply regulators
> > > > > > (vin-supply and in-ldo-supply) using the regulator framework to=
 ensure
> > > > > > proper power supply dependencies and power-up sequencing.
> > > > > >
> > > > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > > > ---
> > > > > >  drivers/mfd/aat2870-core.c            | 5 +++++
> > > > > >  drivers/regulator/aat2870-regulator.c | 1 +
> > > > >
> > > > > Is this a build dep?
> > > > >
>
> On the second look, it is a build dependency. Since prev patch
> removing platform data changes regulator macro as well. It cannot be
> applied independently.

This driver additionally needs depends on GPIOLIB_LEGACY to be dropped
on conversion. Let me know if you are ok with all current changes and
I will push update removing GPIOLIB_LEGACY.
