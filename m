Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797518323;
	b=LU1iIr5T4P63e2NCNj+z4tiXxzO98E2kL+IbWSNSVW4xOdPkOCEF1uWasEGxN5oSXeMh
	 /64I1GpDLQx8z7wAA6kwvl327hZvil6QJXG5MRqmAP+aHDYBK6/RZ0vdvaTsjMXwttlXc
	 nsyN3KPgw6nv7hYGzi/zzHPIYb2CkItwURZj6zHOX8YnnEEG3pMdxrIV1XojwI2S6mW8g
	 jofgwLqyxprBaRoCHtWW7+EacKrTk7JmOHbSzjnror1XCATcCsr8PiNuM2Fc0s9P2k3qh
	 McvUOEIS+XEUNwwRdLfAQTQzFgcnFFCFK/+c3kI1XX2kgehC0Xhfjo6SJiJKw5IaokQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
	b=VEfuotzXUPFa22+7wvovgvBZpO7S9zhWmNADn0v1nxsZMLku1J2RaJCtv6HmciFLQS7U
	 lzWaSOakpkckI2byLXRbOJ7DAYs1D8KUdGTocDfVR8hdIAHa0ETzrBqLvtmSvRiwNC5L1
	 E032CNr3nmAMRcrSEuEZ8zLxh32Vd2Qt7Zs2e7sU9atoTzp5I5Iw6gG/lHgiIDsLo05lW
	 /tf+XTujSi46iwN2I9hrXZUPb8mvtP+nI4fK/oXLFjA9bF8bFUbXqHLMen1I6pmNlqRLK
	 jq4Zg+7M2I6vYB0MJyWaijE70nNWFXUKCWNe8JD2GfxIjZZu9JErisMCycp/iprjM6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgMWo66p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4FD606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A4FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgMWo66p
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so1120531a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:38:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518322; cv=none;
        d=google.com; s=arc-20260327;
        b=F8HrtuFhxYCkV1nxswg0866NPYrnvpQK7XPfy3pb2a/xvqmW5ga8iS8aBpEVa/vxCK
         CV2yD+rkRSNDmpY/GM75b4IkMsPwqsvzPzyl8NYg8g1rdgeTisCT0RpCOw6Cxb79Z9Aj
         0gFZs6+Lz5iWXz15cvfp3VqGWkg4bBSo929n2LnL8rtWKa4cA7O4GT2JYmsoh7aJny5U
         9xbOCjEIyfckHYnBnSCRInRlYFbZA/BO+Df7JRSdieihjJJIt1YGISksQI1ZYSXJTt8L
         fU5OVpuFvIT57Vhz+cKLV8lP/JQODD+5iZiENYb7csl3gILpDi1kpcOHIj+fU5+kOr2t
         Xk5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
        fh=OKg5n7f6Um25bfqUCHECqDc77Jo559YRrMDrrBlkBuc=;
        b=JEjWlrrfGhmDtLmiAhTVCq3GmcRt78oyscK5NBTbnsJ1jKf5PtyFUtkypTrJGsH6Sa
         yJ12VpeFIpOqrDUEIuA0SXZDBnU9K9SHxncpFrj7iaUVk3Ep80HIUp5YVlQaU3J9mESj
         YtW7AC3TCzfm39QnjqOHeBUWSMtviltD8PmXvnkqfHoJr9Kvpi93KFjNJj8D1/Yw6do7
         HotUbKxRq8qeIiilQciA1VwS4PzVQuAXR06+GEa9/LM9OsAW6h45lmNghkNe9uipZ8Ny
         rjfq7FQF17zNlnG+UYejZU/WTxt8GG7YqQrdfQ0OsqLexoz4u8pdC5TsU4APY4Nmhody
         sq9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518322; x=1798123122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
        b=XgMWo66pwPvYyNpoHM6aW1Ty4MdGPl+4tw1L5bQYgLpFR2CVWKoXZG3n29n6rTqShW
         gMxhzlj+ky+t+36nv+bW6+cEYdopj8OoXiJO60h/eC05cJRFKNsZFC0MQ7ELIVvLqwT5
         X8mquWeGTlBnAM02RCwyDFpedlJag11gU7zILnfrQoWPGd1LcAbatcedqA1M/TOhBxhR
         //aWPFNf8McqIJu+L6D2uDDTo9vG0s1yKcLHgM1vzlkXSRUCAZY8AZVQgjaQNqHtbnQF
         A1RPDwNjcmGv0+CHdOKbjjoktqeK8LKEWFVP9Lmi9+Pw9btPvYlwyzZYlG5XN/V1NttL
         /UXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518322; x=1798123122;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
        b=n/z2uiNeaulGbL7aHrsQ/s+KCGeAD2ztqgzBckjpgrYiCe7dvFHU8KkKF7XHRYhtSy
         kywW8IXVMOU8b55fFAq3g7Hojirfm7K4SrqXsTehZdqXUTT+1qAAHKXSDAN1PE+mmuKX
         QuxH4HL176pn4peDp8pCmFtu/LKvumkz6QZzJ6dNfDQn3PZ7cM5tU82EQpnl7sNjS///
         yjP3FNJ/7TWXn9PPFL1K9SNB9qVcZlRey8+HWNteLANgyy6poyNXnA3AYN1zrn49bWof
         cu9wRtnNdo5c+dH0t4J3n9Ht4P2JYenG/ss4K7C9xPRTsYPZmeNJBnKw8mXmG55otMx5
         qd+g==
X-Forwarded-Encrypted: i=1; AL+hErEvg1AGy+6oIFfxFFRLUb0CnAr47uoSNBgjGhRzgfP/3SRGAuat6hiNzj23TsC0so0RFkWoPNeyip+sF00=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpxtU8ZVv60v2JZ7rNJEZrnNlQCUV/E6Wesue6qlIXiJ/IUycZ
	bywE0uILZ5lKhQ72kfMKMMM7avjwgphtPvtkV7TdtSopjZmLFfHmiz1kYJZz0kMqEGV0ePmdiuO
	bnpDXsJGT0yJPY9jS2rN4lEyg/52VlNg=
X-Gm-Gg: AZFdTZe/kiaQ6ekK/qm3X2UyG6+ygZmV+jPemuD2UtKSxtFYe3OUN1FQJ6T4P7nRyqx
	mtQur8gCUz4nCC1ZFpJ2ZzTOHAgupCSbPaindCHpub1qXL0evvxIrqR+pGwzoJ4XMwmsls4iXmI
	pcdZZcbxxXL05a4UG+jeJZDvwZYk/aUuE+blFfqRpceMc+zsMBuAFdDHYaUzLPuPjlkfIAyZJ1p
	4Ut+JGPymA/bw0VBk3bqfUeHZLWZr/c8xGrMD2DyLgUTbFyWBtnpuLkbsKkJ7T481X7MWYrzhsT
	UQHNOM1aCExkbMC4NnxJjx/kJ5HaVgcPVpyYAx81pkQHnBjmOFhEG+jU4cSzIhs1kCjC/moEldw
	wZfn5RhrvRJcKVVH0vrgpE4xt/D5I9GlB0oAoBItPwXJVD2U0YkE2z5vmRkJ1oBCqKOxvXJwZT6
	ItttZ5JOXi+kHKRo1xygQ=
X-Received: by 2002:a05:6402:270a:b0:6bb:d5d7:8c50 with SMTP id
 4fb4d7f45d1cf-6cb35866284mr1342919a12.7.1797518321290; Thu, 17 Dec 2026
 06:38:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
 <20261215141210.617139-6-jerrysteve1101@gmail.com> <20261215161023.2055073-3-weihong.guan@gmail.com>
 <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk> <20261215170405.2073856-1-weihong.guan@gmail.com>
In-Reply-To: <20261215170405.2073856-1-weihong.guan@gmail.com>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Thu, 17 Dec 2026 22:38:28 +0800
X-Gm-Features: Aa3M54qBcpegJBxsfRih90nB2SqLDdmxsyc0YRQIqUO53MmQ32yGFRgn58yG-D8
Message-ID: <CADOC9A-rHXKKRtWV+it_4CRqdZRXH2eEPypOo6B439EmGZDzgg@mail.gmail.com>
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage
 range support
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Weihong,

Weihong Guan <weihong.guan@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8816=
=E6=97=A5=E5=91=A8=E4=B8=89 01:04=E5=86=99=E9=81=93=EF=BC=9A
>
> On Tue, Dec 15, 2026 at 10:12:06PM +0800, Jun Yan wrote:
> > +     if (option3 & SC8886_OTG_RANGE_LOW)
> > +             return field * SC8886_OTG_VOLT_STEP_UV;
> > +
> > +     return SC8886_OTG_VOLT_OFFSET_UV +
> > +            field * SC8886_OTG_VOLT_STEP_UV;
>
> Hi Jun,
>
> On the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators node, OTG
> never used), with nothing in Linux writing the OTG registers, OTG_VOLT
> (0x06) is 0x0000 and ChargeOption3 (0x34) is 0x0030. The range bit is
> clear, so this returns SC8886_OTG_VOLT_OFFSET_UV + 0 steps, and
> microvolts reads 1.28 V (1280000).
>
> That is below both SC8886 ranges (minimums 3.00 V low, 4.28 V high).
> With "ti,bq25703a" the same register reads as 4.48 V, the bq25703a
> minimum. What does the datasheet say the output is for OTG_VOLT values
> below the selected range's minimum? If it clamps, the getter could
> report that; if not, probe may want to program a valid value. I haven't
> enabled OTG to measure it. Here it only shows in sysfs: no consumer, no
> constraints.
>

You're correct. The SC8886 datasheet states:

    OTG voltage ranges from 3000mV to 20800mV, with 8mV resolution.
    Any OTG voltage command which is not among 3000mV to 20800mV
    is ignored.

When the range bit is clear and OTG_VOLT (0x06) is 0x0000,
we should return 0V in this case.

> Thanks,
> Weihong

Regards,
Jun
