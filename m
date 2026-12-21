Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848838;
	b=Kn5ojQi0+ANadknjD1iUTyT8nePmq3OUYvJr7lbI3Hmp8j8wCB+xP6wKNN2qhvHvMVA+
	 0/V1N0x6EHXPDnrSsLFxznRTG9DThN0NL+DZe/IR+WJ0ffGzCbCw4ZqsuOdlJYO85Ihon
	 BlOMzX8NYw/TYxp0YFkwRU0mcuJogSzHdjRVwpV2m5OQ6S6ukYdkNcn/c4T5D9tHPih5n
	 DkPjOJs9dJVSjsNev43tJiG9iOMHWIkbiIGmOB5Q5jl8PJ5/PqxnlflvXQ4uFY3Lx/QtV
	 Hal3APS7L1P9xUzpa7YIIIBjSgo3wW5vdzIcOJjcNQS3ycZA6sRMo3VCLq9bjwnpcCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=S/h2FLeTN16iyIpFgBN8EvsdJ/drBqHXzOCYP5midtQ=;
	b=l18rQZ7ekj1C1bcUs76KECXH0jT6oVZEOcg1+q+a9WxzR/nZsDUNEeFINuZIQaJKUFLq
	 nN6a9Fd8HRasqKe5Jvdyt+tn5RuH7dvQqUlkRjrBqO/VDf4DyKuYkWGuW1aV0vmP8QOlN
	 suLN2ZqSmeLoRDWrQgdUtEYlBU6S+8PgEwC/oNUZyhPEVP50wTmIibHEVWIqcLabQ7pdI
	 PlevFg5ccoTJ9bUaxlfbReJjzM1Ij/5fM7rk3xO9KZqxC4MXMutll6G28AjEWNw0yY/GQ
	 mf0VCGU3IorzwK05LuRDkW6Mt4yQ7cb4sCw52fU84Xd4HUaIZ+7l2RemAjNBdP0LCIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hHZAk+mG;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AE3606A682
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52AE3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hHZAk+mG
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so528416f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797848837; x=1798453637; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S/h2FLeTN16iyIpFgBN8EvsdJ/drBqHXzOCYP5midtQ=;
        b=hHZAk+mGerrb5wBgN7lhRsrvKAk0Tr0Ziy8Ls7Nz+azUWKFuuSEcu7SwNMUNyqS/yL
         xu+sBsf0wmSdxxa8aaph5hn0ZXNqVSEU0wtK/U2isDgZ0A/dVz0mMgRCezo+3TQ31mjl
         InvgXeKUn+Fz8bET8kJ9MpElLEhmfnHSiGigqqRqYLNpDJ/OHt34Z3oy+yOV5nqmKsIM
         54taDwbPX9/j4AZ8EtW+oy+2x8qhItYZ/iPzTiYsojmYSlzHL58Ovx4wA3PVKiZGldg8
         zEbYmpGmpF63rGVJRBD0miweSZ6Sisuc5D/XRuS+42h7AZHLUau/eW90KLK0kvkKsu6x
         MbAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848837; x=1798453637;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S/h2FLeTN16iyIpFgBN8EvsdJ/drBqHXzOCYP5midtQ=;
        b=a14nq/FVrozRMt7tn5FKUpHB03QMAX3TaUHkoaYG4a+L70LwovKYPsWr6gZ2tle4p+
         W9TIzsBP/toIi1kbJDW42UNbj/9NxNAE/WcVHjQx19uNg1GVEi/z/MxGi5XmVwZnF04y
         QHiWkEGNM15VQh2xuzvDLFqa9FsOoNLc6i2QjZOUWnRQDnXTPafZ9e5e1Y3zWWD9jyCn
         H8k3mfYC5leJXyRuFm8dftU8d5oPcE7ja+qlqAmJeqXnwww3aOwDckkihj33m5nPBJNC
         eHLC2dkZC2h7RtYivrV+yec14OR7ZiKCQ3Y6duH8brxnBZcLCUrgBpIHcvrn+FjV3J7s
         +zjA==
X-Forwarded-Encrypted: i=1; AL+hErFZMgsHY9rioY5795grsK3a7piPnHLUjzs+Xk+Ubh5ofZwcUfSysHCvuz0CcvU5HzH760iLFsE2Ag3aC4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNDw4YJeBEZf+eIcx+Q+1ZeB8xuGmqEWMIz8VqEVlDc2csotrH
	1d2pfb4+hOXHZFggpO5kVGuCZqCvU/kl6nfrTbKgND68NF2ul7E+6OvmC1GtI0daduQ=
X-Gm-Gg: AZFdTZeA0QBX8VGmj80eHEUFC8xfnAL56LPgT34Y0FisEYEA/wQ/LRowaoA+rWxHMRy
	3YDb7uaHf7tktpAQ2TJNYinp8qItJGy1buk+fGcUO6rDrQWQrUiKgIFoQDZgrcwQytMzvvZ+9Mz
	Mg3v4zp6p9d0yzu7Ad9Af/LlLf/qldL6wEk1tcmBpLGZ1a3opUEHK1f2ytOi/+ZZMOYmENRa+oJ
	V1rEI75a0ISWFCtqSDDpogpFVYe7SG+uB5ZZ2nko3QH1KhTFjIxrL4P2TOCssMWO6PF4ifOSuQv
	FwWEfkzEa3ZvtOzzvCn4EPmXtAOO8IYKGsnVFIx39xx0VXLBC1yXpov+zX2M3+q+7kt5JEh3Vu4
	iRvbFUum7j/tfS0x/ijEE5KUUCPp7gnQgeXlaPUfQvSlVtPPB8ds81DXKyLrouMLGNu/aswz0N7
	7W6YOkvCVmaLSJ/5XOXt+L8TSPZiEZU1YAg/SmQltSB7EVk0Pt8lHZ3kD1LN+BPifRRfvHDAESC
	Fc65i+cQXtfzHUmkDKB3FMx7SCQJnxPDm0NdcJgXaT+k3haKb4gWWE8O/FQd6SMmgvr32vrzV0C
	P3lq+C02J8IxpQQLgfiagDnE6BzMEGy1Qq71cBaQYl8GGuNqFuah05ZH2r6yANe164Ww7dTk/H2
	h
X-Received: by 2002:a05:600c:a307:b0:4bd:c9a2:a631 with SMTP id 5b1f17b1804b1-4bdc9a2abbdmr12073895e9.24.1797848836692;
        Mon, 21 Dec 2026 02:27:16 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm112754225e9.2.2026.12.21.02.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:27:16 -0800 (PST)
Message-ID: <c91a95313bcbfc6e4dfb172fe69d9e192ce4ab76.camel@linaro.org>
Subject: Re: [PATCH 2/5] power: supply: max17042_battery: Report cycle_count
 in full cycles
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 10:28:03 +0000
In-Reply-To: <20261221-b4-max17042-v1-2-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
	 <20261221-b4-max17042-v1-2-90ae61a26cc5@enser.io>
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

Hi Erik,

On Mon, 2026-12-21 at 07:48 +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
>=20
> The Cycles register (0x17) counts in percent of a full cycle: one full
> charge plus one full discharge adds 100 (1 % per LSB in the MAX17042
> and MAX17047 datasheets). The driver reports the raw register, but the
> cycle_count ABI is in whole cycles, so userspace reads a count 100
> times too high.
>=20
> On a Samsung Galaxy Tab S7+ (MAX77705 gauge, handled as a MAX17047),
> the register rose from 30 to 89 between 2026-11-02 and 2026-11-05, one
> LSB for every 2 % the state of charge moved. Over the same time, the
> gauge's own current, integrated, came to about 0.65 cycles of the
> 9385 mAh design capacity.
>=20
> Report the register divided by 100. A pack with less than one full
> cycle reads 0.
>=20
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.
>=20
> Signed-off-by: Erik Peterson <emcp@enser.io>

Missing Fixes:

> ---
> =C2=A0drivers/power/supply/max17042_battery.c | 3 ++-
> =C2=A01 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supp=
ly/max17042_battery.c
> index 71f2e82833fb..3acf09b3e298 100644
> --- a/drivers/power/supply/max17042_battery.c
> +++ b/drivers/power/supply/max17042_battery.c
> @@ -310,7 +310,8 @@ static int max17042_get_property(struct power_supply =
*psy,
> =C2=A0=09=09if (ret < 0)
> =C2=A0=09=09=09return ret;
> =C2=A0
> -=09=09val->intval =3D data;
> +=09=09/* Cycles counts in percent of a full cycle. */
> +=09=09val->intval =3D data / 100;

For MAX77759, both your description and implementation also apply.

Cheers,
Andre'

> =C2=A0=09=09break;
> =C2=A0=09case POWER_SUPPLY_PROP_VOLTAGE_MAX:
> =C2=A0=09=09ret =3D regmap_read(map, MAX17042_MinMaxVolt, &data);
