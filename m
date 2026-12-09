Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832290;
	b=HI8AMaTP5oWm5Nbhh5Iv+nwiNznxv6xU/9hx380lVkOEvCS/+uiybjlbTkuP7is4S5Nh
	 ItvvBfO/5/ZfSzImxlbhgNVtSj70Zi09kfsn20l8SqgaG8m3OOkKIG1jKQ+TjUlCatFOt
	 U+/x57PqY9wg5drcy2YBdmzUJkJWYpHT5RX79blLB7Grd3wdgbCrrEGm8ffEnFefEdq4c
	 K3WBDqiaA+9MNRyBIDrCiG62x9e19TUBGkujqeW3I0Kpt2FttEQDkoo7tABup6msEfR73
	 OVCUJR2U1BzC+7kTLqNBt2EpebQ7JhiKlPIvIG0pTzZuPeNDi5yoFMHje7HcAuCJP1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PndgAeKe4qRs3Re/7gc8qmwjVJg/fKP5nXxCKIzf3Ks=;
	b=Q+QjKBAxIkY6aQ3vnymdu8ysMZoqzT0P5euuXS7+lsk8eqdNh174wWQc3hQGrDNfWyJt
	 wFyfobbC7bYzsweF981AYeMg3PTXqZY8QzJGWlI1OL6bQ+2iKDf8pgKRozsqP4oc0+LGP
	 PyVkK6MNSfe6Yfav5YEBSG4yFjfgAFMx2pEae7aid9PYImSfyIP70jm2jTFdcd63O1YZs
	 2Dii7HLUzFCFtp3QHO0yHiG21xde/g3qF+CASjZPeUQl2XGKMtaaeoJEscaKIAgfLg/aw
	 sDbwR/yV0UD+R/3frZ2fbcwUX4ttVTU+dC+AJzomEEF6PmLqoUXhbLfkZGv03bVFJ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9VTQkpN;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F476606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F476606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9VTQkpN
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so158118666b.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832288; x=1797437088; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PndgAeKe4qRs3Re/7gc8qmwjVJg/fKP5nXxCKIzf3Ks=;
        b=X9VTQkpN1p0dpfr0IdEyFdoaHksXiLAA5TkedAH6Gv72KA/OYRSHjUm+CRxKmhdz0U
         jRYxiMD2Ela6Sl4YgFVWoGu+uJ/01vgG7bFvCx7Isye80kgHszoL0GwEvLTp1pHyIVH/
         z3K7an+l/RZq2sd5hvSM9BrU+eypd3wj1SmFsxqpj7rb5klCyUwwiv7/g4e+8FXjHXhT
         AbBxmZtQvhHdInOXkEaJy4EPSkoLYoUSmKKMj+IcGCocoNNDieVvZXeNRYYboDzsD8hk
         Zumec3aMGqnQTTqKfoQSpBZEFLRLR3mfSjZwZ7qnKM/qwev0G/YRg2eyVfA0IKTiTz5F
         Q2TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832288; x=1797437088;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PndgAeKe4qRs3Re/7gc8qmwjVJg/fKP5nXxCKIzf3Ks=;
        b=gO7dHPaPktCUX0D1hjuRL4PmbM7SsNlmjNXu9CRERP6u1KwrLP63ll1hZQCTqW2aBx
         Ze04spY/Z890bLsft1ZLSsPWAnlA3Vf7dB/Cg8sLSHOj7JB36ttkvUUDB/o4cH4NTci8
         fohfDeo7h20OlLMKvU5eL0P3Mee8eELUIbYNZHmKcgW5+qJsjT5bC3wx/I4uNlaLPK9x
         V9IfOU/OpkqNLmXjdlaTU3Hbq0kJ20tSRIb0Dl1ELesGbPbqirv6Z7ts77YPCK3fkIk9
         ddZY2uwYjiXovVyc7i1I+YxLx4hsZbBtnLwsgCr//gigbk+pnUdqAsWoX38K+qHq10Ff
         aSaQ==
X-Forwarded-Encrypted: i=1; AL+hErHbHI3M3FhUwHwDehUPT/cHHvPbR4ZzZa6dWUxOx3QZEb16OCwnSO2Km56+w49ITavI5ZeL/35MOxX/vzY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zWZ5oq4xEKwQxvUl4F6KJo+HNQyN43MgHUuXQUb8HMq9V9Y8S
	+RDl8tZ2C5E96CW+Li2yMeMZmjaNn2tPG4ClJb96fZ6/PTKbZdKpJp0/
X-Gm-Gg: AZFdTZc4mBHqhx4E//Q3Scho9DtkVexYIaOPuqa6eh+/OKgt6DyyerMbg7XH2NOZHIG
	qlBT34v5w91VJrEIiRw/1u3EkfKc7qxe2KotSxfFhjVte0SndkmkKcJXj7vMDxhjZBg7NV79svx
	sxBJiLmkgwBfcpGr1XpzB5GhLF6XfbFOL9Wd/YyaYEfrZeZ3bYVAle/qAzVsMxStuNlMhq5AG32
	f6YI6QiOuJevzmoVdm+cU0VxT758s/plcgU7fyDPhVt6vIsqiT73zZy4YboaButHYU5npP/Qpa0
	IYM4e+9AbWBXBCXlm+5MSjpEZ5BtdIzOgVGTIT3VYregAgoXMFFDh7N3V+SsKjPMw2pz3NS1QUE
	bcfraz1ZiZWa6WNc5OWXwNDgoniWEfRiaF8Ct51ktWkkuqghpivuwDKg45PWFN+twCJeH8b9A2C
	8rWagVbQZM5bM6Ik52iqbTp8GnfoMKMqtFAgwlRMbU6+JSMljyMAuKx8p9mR/gS9uXEgqJCcCpx
	7wj1c7ns+j8ET+sxETZNH4Eq/ZSn8Jg6o18Rb0hzD8iHnXq6iTm4lYzns/fikTobTNjO0E+7pvk
	U1MhS8Dorw0sl75FXcE+zCNVMFTMRuhW/mpIaf/HWy+I34NRq83u6RcbbbdI/bGKUDUQQptzfeC
	7vn1nS78nLPSPrFXz8Q1etWGvG6BbKw==
X-Received: by 2002:a17:907:7f88:b0:c49:8fa2:4a22 with SMTP id a640c23a62f3a-c55965d1cdfmr248056266b.41.1796832287867;
        Wed, 09 Dec 2026 08:04:47 -0800 (PST)
Received: from ehlo.thunderbird.net ([178.137.12.150])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7dc6sm91972166b.36.2026.12.09.08.04.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:04:47 -0800 (PST)
Date: Wed, 09 Dec 2026 18:04:42 +0200
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>
CC: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v1 0/6] mfd: max8907: for Lee
User-Agent: K-9 Mail for Android
In-Reply-To: <20261209151852.GL12361@kernel.org>
References: <20261127164044.285910-1-clamor95@gmail.com> <20261209151852.GL12361@kernel.org>
Message-ID: <7A07CF6E-2914-4BDB-9B84-9CED991139F7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

9 =D0=B3=D1=80=D1=83=D0=B4=D0=BD=D1=8F 2026=E2=80=AF=D1=80=2E 17:18:52 GMT+=
02:00, Lee Jones <lee@kernel=2Eorg> =D0=BF=D0=B8=D1=88=D0=B5:
>On Fri, 27 Nov 2026, Svyatoslav Ryhel wrote:
>
>> These are all MFD related patches collected from my MAX8907 related
>> patchsets=2E
>>=20
>> Svyatoslav Ryhel (6):
>>   mfd: max8907: Remove platform_data based probing
>>   mfd: max8907: Switch to resource-managed versions of helpers
>>   mfd: max8907: Convert to use device managed poweroff handler
>>   mfd: max8907: Add restart handler
>>   mfd: max8907: Add ADC client support
>>   mfd: max8907: Add ADC cell
>>=20
>>  drivers/mfd/max8907=2Ec                 | 243 +++++++++++++++---------=
--
>>  drivers/regulator/max8907-regulator=2Ec |   8 +-
>>  include/linux/mfd/max8907=2Eh           |  57 +++++-
>>  3 files changed, 193 insertions(+), 115 deletions(-)
>
>Contains a Regulator commit and still does not apply to my tree=2E
>

"Regulator commit" is a build dependency, hence it cannot be separated and=
 picked independently (if Mark pickes commit removing pdata for regulator a=
fter you pick mfd change, missing pdata will cause kernel build to fail)=2E

Send a link to the tree you are going to apply, I will rebase and adjust e=
verything to that branch specifically=2E

>Why separate the Lee/Mark sets if you're still going cross sub-system?
>

