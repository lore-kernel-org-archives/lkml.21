Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959536;
	b=MnJrklSlZJwn9+XZIxTLqCnNWGTdlFXM1ofeXKZT5hASHGTTZe+b6qkNyZ6PgW1hw9Nc
	 URNHOAtHqMmlMx65XJscURTqU3MM2ndwCHwTqUfjsNxO2FIs8ALa6RAH7Px5IKUnHVanx
	 ldWzoj76JXMjZFKkeaVdbMj1Ue6YAr4ulvX0fZh67L46lE/gjrVEiB5Eu6zWEiX96B/l2
	 nvj3+Vo5Mz883zs+Mtcoc4zhOgdKyuKEOLmjAP82up7RvzaCEIrBEWiMEc7MD1oVolGET
	 zr+EtRCBIaWPkub2xHPm/l8NItCbcTSeF8IjlJ+RzmszKmt9a9caJmGFcxABOItteZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
	b=N74HGj+hcSrn9TDsjQ3pfD8NRuOr1XHTC8fjRazBdqIpliYPPmFQcC8o2FwoaPmZJBnF
	 rLztPHpI4EFOvdiKpvzc8h1XTfe5JjeXl736v6/7qVPyCt9K3Ze1V70NxsJKAnbWUj/Me
	 hPjaovr10FiSU6p+89sRL2Y5CbHaHVHfMBSjyVM0iymcsSQCNM8k3ulF6JKKwkER1l4jI
	 EEAVH5/QlmPPr2q5WwxRziwiWL/4LkeLQzXJxXu/xbnLzSDbhyWjp8P77xvk1xCJqQCoF
	 vDtmH6dGSyouNmtELydMyyPrAZqYCG5SNdIHWu9OvbL8T6iEVb4hs6y1vZcYSrlu3hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CufCONjV;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FD8606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02FD8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CufCONjV
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f13c94e364so197762f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797959534; x=1798564334; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
        b=CufCONjVIblYr2SrUYrjT7Qvr4B03I2gB7sxlm8UfxaTbmXBuvK4m+FAw2+i/tyMmS
         bJR6efkE85TVJG2gDribkq5TyhkyPsM+66TdqU6LCkX9uE7NaQdVIRn2mVaxpf8CwQRH
         feJRTokqbZWe5uEnno5VT1lq1Ry56r2HT41dgEW9iW9igL8MmJfROz0A7xkSsJPraEdy
         o0cmmrh1v/UVG515lfjOm5UjK9CnfuRSAH3vNlgPckoL4INnjPZAf6DleA8n/6nAdarL
         tCfQSYW1FGdId3S8RiNJbKM8gkg3cB4stpbNJKabJVqr5vh5VYxEg5osOSvKXtnpnNQx
         K6Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959534; x=1798564334;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
        b=d4QVOAFG7VPP5ZNdXHgTdHTTOgqJIqZdNZty5UWt3eiTvZSL3whFJAGO+idN4d6IiR
         yLfySQtE/Hn6u2KyozjhH3zzY2LWEtI8GucU32+EH7bdT+cr/Z8bFyWL+nCyOP2PxZKL
         YNEHBop3LKkSbTzEhUas3EA3UBOJyaSQvunC03PbtdjiBvxMcDVOw1qgfyJ0P9RPkWxT
         h0J6M48YLpqJg3UtdswoLX4j/KLK9FvMi5DCoBvzfyT5Vb1o6Jim2QO38kpuFnR8U7gS
         5iNsACqoIGRs8fZBcBfy4qd7smoyjfNaT2wMoJ6fhZKVn8IEYtCI2YlgYJ4+720fGOSs
         ajTQ==
X-Forwarded-Encrypted: i=1; AL+hErHuSDNyX7yOh4kppIAdC4gCRc148BvtmK+Bp/cz/4mz+ILYMkAFi6vt0b2Ara84qzTmgubt/EfPjm/r4Jw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUCF2w2TZ7klzHYHH3EY/4ytx/0KzQHJRmxfgKDrOkzuk9LJcj
	X7GWQ77HrR1BXmlGzh3on7Hp+I21LmLFAAndE/rz8pjXJxvTpEbzOFAU6yA4kABniPQ4swJXBGO
	MZQy/F0E=
X-Gm-Gg: AZFdTZfb0qqWYaDAB5QPmNdoS5DhTLmaAif1Ni/PGUuyhEbhI8KpnowZWcR2WNMCf0s
	OB2A/Yr0LwOuivEyHvUrbw7O1wqy6ec2a5hB+2fTp26Qq+gqaz9iU1SLEI+5tELIhU8EyVK8AMF
	kIeG88/lrPEQtAbcgoz6vreI963dcBnRC2PVzXYdvhgZBLpPFzk1TvBUHmobegwO2R+sssAKvQH
	RCieLzpSBsUQgOzF2XrSkXZqPoCnZqTm71n2jqT2FN7gXONNwVVh5wczme/xR9Wk7R/4zIzw7xD
	H66fW5TYYShfena2sWOpCsqRS9fn4IKOGsYiwxez/8njKRNSIJEVIT8dkG4uFsHnIF8kGFwIv8G
	I31wBn3N5avSHPBNTojxrnkTdR8WUb9Coap8XhdYEy+c4s4N0/Uuag0mHMKVuBW2sq6Mmx/NzMd
	4R75/BHJ2U7YAFYL5ua1fAXLgwo2y4bsLD3d7wW6Ropg9X3rBLHzDUzALjV+pBXbqhXdIvdnp3P
	JalmCm43+WWevV2HpWIY9P4xyNvEI6n8OwaGc9jFkEVyWSZTtuAgReQ57c5n1VPxHWXNLVhK/7H
	J1W/RezMoEsckJtn2wAgLJXhWvRWwmb2Acm5IVWW5s5JaE6wHPgowho=
X-Received: by 2002:a05:600d:18:b0:4bd:d53c:a399 with SMTP id 5b1f17b1804b1-4bdd53ca3b2mr17239525e9.27.1797959534315;
        Tue, 22 Dec 2026 09:12:14 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm21039249f8f.38.2026.12.22.09.12.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:12:13 -0800 (PST)
Message-ID: <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org,
 broonie@kernel.org, 	lgirdwood@gmail.com, robh@kernel.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Tue, 22 Dec 2026 17:12:59 +0000
In-Reply-To: <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
		 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
	 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
	 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jiang,

On Tue, 2026-12-22 at 08:09 -0800, Jiang Tianyou wrote:
> The chip does have an interrupt. The Samsung driver maps one source,
> IRLED_END, to INT1 bit 5 [1]. The regulator driver doesn't use that
> event. The binding describes the interrupt line, but the only child
> I register in this series is the regulator.
>
> I'd leave the line unrequested until there's a consumer for the LED
> event. In particular, the parent shouldn't disable the line during
> suspend when it hasn't registered an IRQ chip.
>
> In my held local v5 draft INT1 (0x01) is marked precious in
> s2mpb02_regmap_config so incidental reads don't clear pending status.
> I haven't written INT1M (0x02) yet because its reset default and
> interaction with the flash LED block haven't been tested on hardware;
> would you prefer masking INT1M at probe until an LED child is added?

I'd prefer adding a regmap_irq_chip for S2MPB02 in sec-irq.c to match
the other Samsung PMICs rather than special-casing it together with
S2DOS05 (which has no interrupt support at all).

Both S2MPU02 (regulator child only) and S2MPG11 (no child consuming a
PMIC IRQ) already register their regmap_irq_chip in sec-irq.c even
without an active consumer. That way:

- With 'interrupts' in DT: regmap_add_irq_chip() masks the
  interrupts in INT1M at probe and avoids potential spurious
  interrupts.
  For the remaining undocumented bits in INT1/INT1M, you can add an
  _UNUSED entry covering the rest of the register (similar to
  S2MPG10_COMMON_IRQ_UNUSED / S2MPG11_COMMON_IRQ_UNUSED) so all 8
  bits get masked.
- Without 'interrupts' in DT: sec_irq_init() already returns NULL
  without requesting an IRQ (and with your patch 1, suspend/resume
  won't touch it).
- Future child drivers (like the flash LED) get the IRQ domain
  without needing another MFD change.

Marking INT1 (0x01) as precious in s2mpb02_regmap_config (and INT1M
as non-volatile if cached) does make sense.

Cheers,
A.

