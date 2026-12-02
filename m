Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230236;
	b=gttBbQSoXOAPdBFaGkR035wwW4wpgissWTiGsHzfMCqro98VpE6dqItSp1GeXVVJ3Ebz
	 vtnyWc2+6VXQzatipVHhWN3MJe2f+EuIUU2T+4izPn8kZyCogO04eEjH15QJu94jwLd28
	 LYyCj+ymrrXcm/S4EQscwZuzTBVRkDWwaqXzctTndowd3WFgnAc74m6lHozffPysdDeIN
	 M7lrsGQ6Dgj8h1/VXcGV6doyoWUHwKEmmIx+LzYUenfWHEg1oQLpyqX+2zH6IPROMJfHf
	 bl2/1gB7EZiyMHmikgRjD5x25WiSD9nwo/C3OOn8+P7AvRO7r+NSqxVAktEwYzQqjGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
	b=kzjpNZ7S9CmNMShCDgNril8pUpcSvE/BpWO6j0tOTYzjGVawQFsye79YH5Dnd4hZG0t1
	 ovK8HnteiHrpm2ipkHSC/82tiXBeJlCQYmik7ePEZRyF4IG9oRctZXmXLX3OIsWeEQbFL
	 tFlqtxB8glW0y52CAhh4hxsISKeu5Wz39L9R5s3eLo/CIFlBBoBXtTFP0i/9j3ZeWrcdk
	 7MB1Nt1bhmREiT/TnDUh+CP9gff7tEr6+rv8kBwhTyr1yxSAZMMgIr+qukqGZ0IMcyGyX
	 A/2kZe1khiHbDEt4eelJAQ4sCUk1FPKLW5HAF+gk49ZQ4GOfxs7KjMY9V1bgBzCbH2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5u9m7EZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BC1606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74BC1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5u9m7EZ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3863db981d4so18274885eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:50:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230236; cv=none;
        d=google.com; s=arc-20260327;
        b=BFvJxuCcdZbxXKS6I9DD8/kc7BSMLvaCxgOJ236DIHxBwpoA6BqRXkC2w0EPEb5FI7
         oLVyWcqphek9gh4fpeL1aXhNJ8vtH8BB4m0nyd+vXkMCmwLZyGx/gOJZfpPMP31x1JQW
         VXRhDmbblvKTfIL3BoV3g00Faj7yejmetAfSVdm2d32LW/jvCkTEMtoX+l6qKi6gnV6E
         m5fzsRohUIoIYFMbFlsBdBX2OgzJUwOfLGbOU+e5cY5LzBAU5nbtCrolnw8M5Bn3EeQo
         T9xTqspruNEbhwZApkAHIc5nXMYm5x7lxXcnQza5Stu8XC1yOqHUl2+uag3AmqjoKyke
         3ISw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
        fh=TJM/v1g6Oi2N7oIjCxOT0pqlDTPdb9IrqXRClq/pB3w=;
        b=Y6IdGuaLqMlKVCrMk9Ans7QWfAB0HtHNUFs0/Dr/0fYIeGBvYJtuxgR5T7Ya2ztOOw
         KRIlHMAmeUtTDEOQnwkItYnI5nJkNdGyIK4WyMgCS6tsh16obGR0gDWedJ/EDeNCP4dq
         VzM+403BdC93NnyTzPAOeor6zRaiBfCqaNRbYbLoFmrGDWX5n32cfEvA4HkXUm4T0+Ox
         p9UguvdaoDmOUz/A5Ljr0qAcPmn7cWU6JXf/NzsuZSGBwxi76HgQGqVw7EmFgQkA3nhw
         mg9U/oBAM0yXF0EzMJplFzdF1yNOJ5+EK5tx+S3AZQcr2djBmcUtXez36xBjLJnC8/wB
         3mMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230235; x=1796835035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
        b=l5u9m7EZaX7x2nEJRv1VsjuBW/fzvlAJh+JnRGZ4RJ2LY0bCBgTHDs22fH4KAc/MeS
         LCXe87O5omnjYNnMfNOh4BaqjjiCHDZ6QUAC9C5gYQI1rWMlaygdVIUoAIgLzY0T7aiP
         xc1cDi3AUgYvLLOAp7oU720uHb5ShmBBH/oWd0Zbk9e+X+ZICWtSEPYLDMRQGSSqC7dp
         nOsGA5nz4TbuKhiqnl3Z+kxiTn820R4JriE10PSoae3AkBrl1ZaNan2q1eFOF4XEDvoQ
         vBj3vWUOr0cheioEGY3C0X9/GY3He9Be/xs9aFwSXtMEhQfEsqhJ+aNgeDr/mNrx0pc/
         +UoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230235; x=1796835035;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
        b=TYNVo7XOTYzBH7sH8zKVaQ28mP4/rzgThT3ba+sDkH4PfxmIZ4DQSc5zwSzCaK1kBP
         0Fmd+x/nYsPdvTay/7tlk3reECRYfiDxXHSLuNtLzzkAu2JLLQMwWKXWWpw5qhUK+oc9
         KH0cdQlN35xteIGpkGinGQUgAC21pfGKhrcwh+DAX1x3hQJaakFwkJQ1VgFm+N0heSPk
         I1LV89wRue5kpMg3Y/BBlJVk94TetMGmQe/YXPFyGKUo48Zw8MIn6l32XKNIkpmcEtZZ
         04YlgGAy/hcSdMbEY770hT86CpbzzgiIM1cHU077QlH/updxJgqNUDMDPqQFLm8NBVwg
         YLDQ==
X-Forwarded-Encrypted: i=1; AL+hErGUKeubZjHK8mDXOZgLepQ1dW9YZNt9bs0Gz2ljzIujcZGyfIuk2aP1fxuhokiwgRCCPkZ+/+Yr4ZiBee0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+y7RriTAhdRybys9qiNBkB0ZNj2RVDM3HLeWShea7HqGNqB4Yi
	8QBizTNkAx1poj607O3u3yp/3AurI+vCDW2IlU0PLFX+zdyjxqecK3kOeyqa91/it5GW5CxwTgW
	eJN2qyjMi53fgw85CR28eUePOdiNccHY=
X-Gm-Gg: AZFdTZcJhoEOYdnG0hXzZ2yP+t3zweDyJ2KHD0mo0uX4uds/8Ieb/oR8O16usIvH4kH
	CAMncKRuuQ/muifuoF56XjaWMHlSjW9kr/qMxpGKSJ2osh7Li2auEZS3UDuhg5vxvTFBhaXf9SY
	79f4s9FmInbikj/42OwKh4bvOHlq3Tb1n7x7gHSATto5HRxTrI4YRsh4HeGCNWpAQrhEkO9ARtW
	cX3Ysm+yTNvzsr597FtvCADaxHXvHBQuHHKZsQAupKOtM8AP4ql9LehrY6Vm4TGwRMETPNxbLw6
	YIpbVe81JmMlP+SQfDWAmQt8ka2OAi9GhR1t6m3f4KwtSMSxuOYS3OVbfcNVlsE3hpSOzlX0a9V
	zsBlB1LHl3sNEGnM5uMIt4YMleZ/asvJfJa2qyDU+iPDlxsT2fDRvE7aOH93tM+Q943NJV765J7
	QHZDjyj0KX5CSk5dapZcAMfRvyUL+ZDbKzHFPR773YH0nHOpAwlmQ=
X-Received: by 2002:a05:7301:6408:b0:383:1bfc:f1c0 with SMTP id
 5a478bee46e88-38570f27a56mr38022341eec.32.1796230235411; Wed, 02 Dec 2026
 08:50:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115090520.102216-1-clamor95@gmail.com> <20261115090520.102216-2-clamor95@gmail.com>
 <0670d537-0f9a-43dd-9d48-90272f04f1e2@sirena.org.uk> <20261126122936.GH38590@joneslee-macbookpro.roam.internal>
 <c0bc9e91-fe8d-4c0c-a6c0-f7c8d4d086a9@sirena.org.uk> <CAPVz0n3tpcEteSfU+51_FeJaYYMwz522h968nWHSw2gz6+336g@mail.gmail.com>
 <20261202161150.GH43081@kernel.org>
In-Reply-To: <20261202161150.GH43081@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:50:24 +0200
X-Gm-Features: Aa3M54rWs7Cg8xQ9D6ZbkhsJfQDDY5emvCueqMX5YKSSjkoeq3-0E5nbN5mTltU
Message-ID: <CAPVz0n3k=N4aZGQdQXU+Y=WYAJ4Gu4-saLVQ2EF72TCWN2eJmw@mail.gmail.com>
Subject: Re: [PATCH v6 1/3] regulator: dt-bindings: maxim,max8907: Document
 LED support
To: Lee Jones <lee@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-leds@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:11=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
>
> > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
15:24 Mark Brown <broonie@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Thu, Nov 26, 2026 at 12:29:36PM +0000, Lee Jones wrote:
> > > > On Sun, 15 Nov 2026, Mark Brown wrote:
> > > >
> > > > > On Sun, Nov 15, 2026 at 11:05:18AM +0200, Svyatoslav Ryhel wrote:
> > > > > > The Maxim MAX8907 PMIC supports a single LED; document it.
> > > > >
> > > > > Acked-by: Mark Brown <broonie@kernel.org>
> > > >
> > > > You should just apply this, I think.
> > >
> > > Well, it doesn't apply so...  :/
> >
> > Obviously, Lee did not pick up
> > https://lore.kernel.org/lkml/20261123150224.199601-1-clamor95@gmail.com=
/
>
> No, it's still in my review queue.
>
> Why are you sending patches based on other sets which haven't been merged=
 yet?
>

Because I don't have all the time of the Universe to wait till you
check and return previous patchset. I am not hurrying you nor asking
to accelerate, but mainlining of asus-ec for example took 10 month.

I have clearly state that this series depends on
https://lore.kernel.org/lkml/20261123150224.199601-1-clamor95@gmail.com/
in the series description.

All patches in this series and in ADC series for max8907 are built in
a way that ADC and LEDs drivers can be applied independently, others
should go via mfd. But you asked to apply schema separately hence all
this discussion popped up.

> Let's put this one on hold then.
>
> --
> Lee Jones
