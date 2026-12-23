Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798031565;
	b=WZL09hH/Xhhohmxwn7USJ9JAz0o8nzeSezxs78XTMmzJFNEJZIEzCNgvzargTE8pTVsU
	 qfgX36bWBtmJAlITtkzJk7dSLqg9JzGd/bZjK8bNFwYSL7OU9gfS7BbVwPMoiqSjepsrr
	 1AaYjmsIMTJvcyrWRpXumjDVaQLOs/WQdTPsqmIMeDSBVefcXPCJXTmawledKjtK3cbrc
	 TzK++i4tVhsVxfCNnygoFG8EgPzrNljKrvdGHaBf5Wj88Npe35x+ycmkyoW8aQRZJSDj3
	 c4p9/B4jOs2xP0pZkkVcJjXvUlhO0GKcv3AdLPc3vMYN/WkTWxW/sqvqFFb3hspSBpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
	b=fxDQo/TNP/lXIizEzLYVQ9qDR4FfcFx164xy1au907f1nDK69Hx4gTPb1SBGP4jDouMo
	 xcfWVfXG6fSZCsJN7lfIK8ea8rE02ZAAC/x5Nj/QY5uYYE/gbq0MfTBxw18u04dVlTNQU
	 f/7V+k2+vVHJYfSUAKaCJulXjHEGt/XcMucjl67nXRdhnWp7+fZy2Qmcw/gsnIkWdrQwz
	 VEKlfRvZdcaJFdkcTbAte7Fj0tyZfWD4zB/inWzLLb9IBTYMd23MqabKM8fGsvAzJWmH7
	 tnRBu40tElgAy74BLjZD/Bc2xXylXXLUHhOnI9FVOCkCNOVdeWnaTaxSIx4bYtyPpIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nqcakzj2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93639606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93639606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nqcakzj2
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-86656924352so432774a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:12:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798031564; cv=none;
        d=google.com; s=arc-20260327;
        b=qqHfiPnDhvjp0opk+Hf5buR918+g7i0qd9kXSzFeuL6Gzyf4fCnpTmE/OWC8n+1KiU
         HGJHstonQfd/K0sKhqXrxoZpqRSdXhj43tuhuTTjOxceXWCnBNm1UPiW4a2XNQES329O
         TVLUjjNFsP6kxmoT3q1NHmXcQjmxaXWFH48Mu7FQmabOHpAKC8rdwAG+aPPagWJjg79y
         Kc6Qs1C/qw+jBEUbhaCtDgBb0DSq9fbVdWCni4cG1oBtuXchoHS14/GHQCkga7Pdqb3e
         mHjCvsbFmVDXUBwCqK9x0c9YMlwhEYpVPqoUx/pzaMEqBNPkZ62PCKxMVvdSdOeWVJCK
         h7lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        fh=EwozsxqJn9ZZApEDtmV8fyYW4IPqszRK7uUGXd8SPK8=;
        b=GNoQvdbIgJpqL+jIiQypm/3u5va342T2MyVUV9yMYHW67JjyXZOKzkffnOmWDp9+Ha
         kPQqQuiegyFhjeafSoUhE2JLCRZuRZcaYZgto7lSe7DpMRxm3UbMqAbZTW1TWleC82DC
         gMOFodastqp2zz/eUVDqV2QMyKgnHrN11Aso9g1GOJRNtFieFKwVyYj/85du4sCRGyxo
         l9rb+aw0E3CeK0PPn0l8zSota3OfBVaxKyv2UErqjZHtYpYwUeLsMMXmowG+gDM1ISJ1
         iaTePnIY/F8o+t17G7QZCKekuIqh6gdbSJ5yxy+2Kov2wdPR9QhJdpcuZyJkqeACqd5o
         wRMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031564; x=1798636364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        b=Nqcakzj2/1i3cGG+ShCdL/Uw0rc2U7mcV2xRGHeKcY2Db53mrD+JZPDm5QkEFkZLvs
         hVimrCaMk4kgQ6t0uhiyd1SfIYHqcWEX29IAOr/w7n70PK1lVa4DHNCef7ytv2cfOBp7
         x4M4TT4ZEiggTQihcutFWw6vn5a/i0L1OfoHUJbG2iG3aNJ8utdBKBG46Go8feEM/UqE
         TOAHuon+WhDmt6qFcpohbrok7TBSoEicF4biSoAkXYd6ufcIjftqVLuWySmVl4GEZtKO
         1NEYG0yVZLZBTFI/CG7tZ4JzEAzqncv4NtgunGx4cMhYeHVMbiYCfpMsJ392k6YnW3sj
         wmXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031564; x=1798636364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        b=xYr0lStlBCfnVOeDYSjMMA/5FNoobyUpm5PKO3DUfrfYKFAg4MOsitheiwkipvSTfU
         wIvLOBjyy11YVQ23/b+KctecKzdTtoLmIW97xbi5uChsKnlri9me+OdHN1RdDRs/6Xsg
         pBXnvIdd3O7kBm3dk7bi6VrISYQtjRtUqQTlKhjZlyDY/utJHJ17OTZiT8NXl+8b2m0P
         RDbeLsXmTcEW4ZYWY4y5okYf8LjXnY5jtowV7l3gJ98n1I7Yo/Mynsjv63w3vhNJ5IHv
         VFnoJlu/+3A++9JgvAs23obVhEfVyutqy9B/SQWSFqZhC2syhj9mzRGAL85UawnvG7Bi
         ZmCw==
X-Forwarded-Encrypted: i=1; AL+hErHZjw6VfAalxqLqJbnwh9oOQCY2mFWTnyZf1fQZLzdr+IKpvHnH6uFbnz9QZIGGGKxIRKlc+iSwbh5x2Gc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0hcQaXSWs0dIeIAC4/YZr5kLzE+8yu4inCMRqi5XenfJbHi6D
	f+9AHl1NDyOL60rcAtJcl7hgwTAGDaoU4A4/6dMqGPlmwHYYEUqsUtQchz6iOBDcUGTt2HuJZpz
	GIckh+JoH9mflyRdY8jTh2QaEdeZjLGU=
X-Gm-Gg: AZFdTZdSQ2cDjwLG8uHxDIaJ7OGMaVRRLwBUOW90VKgtpleALalodeE0V4j2sM+9L/U
	HzN9E/LKcNf3EdXCNGMCWr4/CHnn8Gnn9Ws7UnTpb9ErK/+dpvhJZsbUQOk6wMybZmFPUFmRlYw
	qtGeN3MeisDIOMdZFYskjpE0K9tdW8IQNnKPUGDu5eGt8Dc6+E4a+RvO8V2dOYpHw4v5QMU4Fvy
	AuHL/15/yQfYUYIB7H2ISz+eHTvUCC0WMCAsbbdqRkF8pfNsHWnVimHsGDRcLSM1Ds/T1k9XY7z
	wK70wUnnKABHkkkLDyyQVLj7uj5D2/gSYXPtiPdTzzyvUzjumAgHmiZkXwrTiFj2ewinREvdFbz
	3shwQB3ume232gKxcUwhMTj/5G2cZJJZfdTQ1VV5cKznKjX0sMmNFzZpQ
X-Received: by 2002:a05:6820:341c:20b0:717:da:ba2f with SMTP id
 006d021491bc7-73ac62a34abmr3321929eaf.49.1798031564482; Wed, 23 Dec 2026
 05:12:44 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 05:12:44 -0800
In-Reply-To: <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
		 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
	 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
	 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com> <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Wed, 23 Dec 2026 05:12:44 -0800
X-Gm-Features: Aa3M54qQmCWQkQ1wxMvOFkOQiGb6Ckl4vwVd20NrOVN49HubTZcekJv9-ImBV5s
Message-ID: <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
To: andre.draszik@linaro.org
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org, 
	broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andr=C3=A9,

On Tue, 2026-12-22 at 17:12 +0000, Andr=C3=A9 Draszik wrote:
> I'd prefer adding a regmap_irq_chip for S2MPB02 in sec-irq.c to match
> the other Samsung PMICs rather than special-casing it together with
> S2DOS05 (which has no interrupt support at all).
>
> Both S2MPU02 (regulator child only) and S2MPG11 (no child consuming a
> PMIC IRQ) already register their regmap_irq_chip in sec-irq.c even
> without an active consumer. That way:
>
> - With 'interrupts' in DT: regmap_add_irq_chip() masks the
>   interrupts in INT1M at probe and avoids potential spurious
>   interrupts.
>   For the remaining undocumented bits in INT1/INT1M, you can add an
>   _UNUSED entry covering the rest of the register (similar to
>   S2MPG10_COMMON_IRQ_UNUSED / S2MPG11_COMMON_IRQ_UNUSED) so all 8
>   bits get masked.
> - Without 'interrupts' in DT: sec_irq_init() already returns NULL
>   without requesting an IRQ (and with your patch 1, suspend/resume
>   won't touch it).
> - Future child drivers (like the flash LED) get the IRQ domain
>   without needing another MFD change.
>
> Marking INT1 (0x01) as precious in s2mpb02_regmap_config (and INT1M
> as non-volatile if cached) does make sense.

That makes sense, and I have updated my local v5 draft accordingly:
adding s2mpb02_irq_chip in sec-irq.c with S2MPB02_IRQ_IRLED_END
(BIT(5)) and S2MPB02_IRQ_UNUSED (GENMASK(7, 6) | GENMASK(4, 0)),
marking INT1 (0x01) precious, and keeping INT1M (0x02) non-volatile
under REGCACHE_FLAT_S.

I also checked INT1M on an SM-G9209 (Exynos7420) board: its boot
value is 0xdf (bit 5 unmasked, matching the remaining 7 bits), and
masking it to 0xff works cleanly without affecting the regulator rails.

One small detail: since INT1 is clear-on-read in Samsung's vendor
driver (so ack_base is omitted), would you prefer setting
.init_ack_masked =3D true on s2mpb02_irq_chip so regmap_add_irq_chip()
performs one initial read of INT1 to clear any bootloader-latched
status, or keeping it omitted to match s2mpg10/s2mpg11?

I'll hold v5 until the rest of the review comments settle so we don't
reroll too quickly.

Best regards,
Jiang Tianyou
