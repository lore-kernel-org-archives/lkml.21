Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356627;
	b=ML67MQPlRZukr6ehL8rZdr155S7kVAR2O/hbsyRsWcStN+sc24zwfMIb0abT4hVdxNr5
	 4mEe+apYcuzOUYi4ossrnxUnR2ASCynKc3bQl2SrhoimCxdr+4yMmI2a0TZAbQmsK7mDG
	 VCMDtxQELfCZ7tygvi46i8a6ega81jB2PNJDabxcYPOGK1VtVnC2s0G0QitxxivQHm1cW
	 ej9xnDDvSTZlInZnh1j/se17jbbH6fi1Bhbtjk/GjAOllkLGpbLq+Vt3vAkgbXPCnZGxh
	 ZYTqOULFsJMaMA3gMYSZYoXWRTDRq+Ix5/v6SixvCx8EIR6On0M3n+ieBn05kwgK/dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=;
	b=30qCUMZnBdJNsF7ZciQcVne4mHov+T9HpoB79RZxyCe8lbA3GrvlEyiyxRQ//0snGCjl
	 fqdnJmwi5ZVfmkK/xgkzo7US/Gg7dXOobEju95UDGbXESqzg3egk27q+EsmFMvHtjAHOo
	 rUVNq3tpnrOrDlEfY1ohmNclOxtw8Cl8C1gAbo/37jyObaFX5UyCEjpjjqnoc8KzMEZbV
	 Eri7eYsMJmFZZwRcTiB8giLRhP01geF6ENAXZYsd7x4mc8GCGxgQ2pObczYZVB9RcKj0/
	 1xfD3WdtnV9uSzlm9mugMBrZ8mTWG0OpDiDcTbGG5UyyLaKIDhXM1H46I+osvrOrCpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qkT2awlC;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A62606A33E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A62606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qkT2awlC
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-49d05d51553so8149475e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797356625; x=1797961425; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=;
        b=qkT2awlCX+gAhEv8wZBhQwYoHNmdxFIClRQWGNSh3wdVhzoYLo9BqQKrw8H6sTcF+T
         2Azc2Ka08A/lEmPynmh88t0BApkPrpbMU5BJ/m8ou/RwhnUruBhma4hDDcH2W0ahQ/iP
         aMDOQfLYTN8hCdpAJJP8Mw2KH2jTI0HeweLas9qSvIxD/2mh0kJfZTQJt/f9jNFrKyCy
         IowR30DOXPm/6g1L31uoKlU2ndJ5qhBBm2FdZ+jcDXpGaNAIY0ipI72mjmg16BVY2b8g
         qCRE5aM1PrHU/Daj/kivPA6mSZ6QXyJnVMLj4K4pr+jgo+bOZxNKQ9xWRMZyT9vWLxkf
         uqUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356625; x=1797961425;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=;
        b=WeIFGaM+zZ9IUFyxmUtyu/QkhyV8zzNJhnhbD4nWickkMMSgutjDwRXRPNE/MvRrV9
         PdB8nu3d9qkY4uuIv94QFPLErO7vXKL0YFUP/fZFfc0DLE4ZEeEP8HdadsRDVpAOqx/P
         eIqCWHrh40d9dYnzEGbnMALC+7a7irGtnfD1uzlQY/Td4NdSwKr41bTloQjTvhk+Vjuc
         9LUNB/5WKjZqmvB39OaRIxXbkgEgj1/teaF9motrfD0UWKAy0E2Lww9EJn/0SgiZSaJh
         p/KjNRaS6kDOvpO3SiE041Tdk5jMV4bf2FJMcOLolsySu4D2pw84Uus/XxOLcv00GOKk
         prOQ==
X-Forwarded-Encrypted: i=1; AL+hErHJptk4QgKQKc8sLW+3noBodjJOy2WregTILdIVehF+XpLeZ+8botTiLNr1k9U3kq2qbruSlt5tbrlmsdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB9BTfoAtQvW9HNas8LVuBjE33NvBJ0ZoOA6DHazK+WLkNdJZd
	e889vzVS1vGZWYAh2RT6qr2SZD+mLwrrBR6yMwBwVqW/iO5FMSX9PC93IlLeHc7ZNT8=
X-Gm-Gg: AZFdTZff1UGjrMH6vVYqf/aqv7uCyAsFWdyOPcVcuhb41Hmijs3Z/yA/Jjq4n5AQ3zH
	TRjIdcpKk+jFO/Ckt696iS3u75O4IAIL3tjh9Gsx7Djsrmav2c85rwVbR4FIx0gjBd7xDPtOTJL
	n/XGNOGG7cdcXssjySQ+j9Ky2d3u8cs1RB7cIrx0wGOTz5whrzfDpFwz07uLGX1jc2MQYqTTPkQ
	/PNBWDdYEbLmyeKE5wbYOA/QJ0R+QKqGczsJEqP1Q9sxAhROyQ79m1lTkzoMQAi6xsfSlXxDeCW
	yidiKmuxmVLNAofkJXioEkgnkxBq6U++inxarAIv0UtTTrR1wzBtdKAw8Vua313fWss3p56xW76
	l7XmYBPxMPeHi9qfT81VKhpnqxyEalHU/cRxBznApConZPyo/UJ6oXMOhfcXnxE9bVEyyG6lY54
	+WTyVpGyHnAbDsy3QIRPa4RG72jVF4Of23ugYUAD+VmW1VB3l9lKjdko1wKlsH2kNRMcw7K/yUv
	sYqxJyP5XTbGUeSWGCswbFomQJR/3cb+rIkI5VaVx3jLl1B56ghGwH0Dxzu0WivRQWR2S4LcBto
	zrBHr08JMQKHWdgV7W8H+yCcinQmz5P2dahrjuoN27yMbW519Lu8KF8=
X-Received: by 2002:a05:600c:540f:b0:4bd:46dd:e650 with SMTP id 5b1f17b1804b1-4bd46dde6f3mr157213125e9.1.1797356625059;
        Tue, 15 Dec 2026 09:43:45 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm65675455e9.1.2026.12.15.09.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:43:44 -0800 (PST)
Message-ID: <a619809a450218bd8119e0db2d11b83817764e52.camel@linaro.org>
Subject: Re: [PATCH v4 2/7] firmware: samsung: acpm: add TMU set_hysteresis
 op
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski	
 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar	
 <alim.akhtar@samsung.com>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki"	 <rafael@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui	 <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Alexey Klimov	 <alexey.klimov@linaro.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, Juan Yescas
	 <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 17:44:20 +0000
In-Reply-To: <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
	 <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Tudor,

On Tue, 2026-12-15 at 15:41 +0200, Tudor Ambarus wrote:
>=20
>=20
> On 12/15/26 2:57 PM, Andr=C3=A9 Draszik wrote:
> > +static int acpm_tmu_set_data(struct acpm_handle *handle,
> > +			=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int acpm_chan_id, u8 type, u8 tz,
> > +			=C2=A0=C2=A0=C2=A0=C2=A0 const u8 *data, size_t len)
>=20
> nit: const u8 data[8] would match the ops prototypes.

Updated in v5.

>=20
> Fine by me to go via the thermal tree, but I guess it's
> Krzysztof to decide:
>=20
> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Thanks,
Andre'
