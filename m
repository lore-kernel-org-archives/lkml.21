Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798512542;
	b=zLJwULWxxzTOr+No4FwMYv4gCTDMkXeZS/W5BnCepyljN0ev6vIdlSDuEcktI1v8sKBH
	 Wo0NDH3IiN0S+oD1IKEdpmGk5Re35ygrsndOoH3d8t1d4TaLxlBkAeEwpTbGn/7gm3NbB
	 9rcZV/6z5JB23h3/t4V3VFFoa3GlgGJ+8W/S/b/z/yMW3mZKiHKG4WgE7Cv0gFdjwdG6F
	 t+N2BWlueFqSZPyIAwbibNDoO/x0cezk/jpCTJsO0W3AsytDItu1ug/UqChQR1jQ5wWUU
	 qYFbaV3jzB0WF5FYwPFrxZm6VC8xP3tZCs0zGP3ocWareqWMo/RxbvRvtH/OUWKKGXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:From:Mime-Version:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=088Lun1C9egGX8/k6nOT/gn1DOcz2MUvPcp2STqAol8=;
	b=V9FvnLPFGRcV4m3xhFuadpNnctIeO6XGtqZEJ22dIBFapldUHNcYDd+iWSe7voiM9Zu6
	 9Wj66M1xFuIwTpZE6hG+di6Z90pFsRnYRwd3meFLoDn/1r9ibmj78qBaiV0TDEA0j7qVs
	 XhhDcXmAtAPlY0Chs4TiDqVrw4GDMkLMFr8yRQShSbMHTTvw8jg1UDx1JMdWdzsKWF+oY
	 nlbuwGcvKYrQed3jhoYg2B6AwXm1wnvOJrmIrPbXMPkYbiHc6jZM5dk57v5ReGnPnx3jP
	 mRBJOQTI2OxJ6EP2/CRntImVBBpUXusuZ3OANjgD7BqpmN7sGHl6/2+sCgxB/FLrLww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BOuoPqIl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D075D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D075D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BOuoPqIl
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8fd3018cbso49970787b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:49:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798512541; cv=none;
        d=google.com; s=arc-20260327;
        b=UZzUZlwvSmq0pkY7sqtAc4dlLvo5IyCdv3FV/woRexXz7SLoplfpndbaQOuUJs74EI
         C4GUDBK8o1gyZso9HJ4s4nMelIjil22G0i3orrawSV31KXOxPYvMsnIkhVIJ0sp4ExaU
         yMm40udH5DT3/ubkbG19GLXaml5KTwyWesDMjP3EcHlQVEre2kLnvs+YcgVjaFJfDthb
         1ahxJTLwOIScKvM9kX9uATZv7zgCYJOqHzqFbumfikkXbbIe5KdpMRT5G2L7v/d/8XBZ
         U1YW6PnlkikCgR3dfZKFRqzL7UI5HUP3ArkTQTa9/nGKdlb5OU/Tpepr1u7cA+CNrEj/
         BVbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :mime-version:from:in-reply-to:dkim-signature;
        bh=088Lun1C9egGX8/k6nOT/gn1DOcz2MUvPcp2STqAol8=;
        fh=SgwqFCx9dPwnGQ5Jc8oNMxkFEyA0A9WHumcw6noraT8=;
        b=Vs78+N7/axft0PAVJ9pxP38tVV0m5SHnnOmAT+euPq7ALNSLMtOujxpyOPC1KgPg1/
         5K68PHzzIxkCHg4o92kC5nJsgclzC17kaOWSkuQ6bMOWaKTKPdICgoFKMIyYhgvVGnim
         IkADBdaJjbcGyuV/qBs3mYcCTppZs5Qry7bqr0IaDMOL3QM1ry+4DWJfbjiR9oa/BNuP
         CIFCvSdmPD97ET02O/COVoDtAMqtV+RxKDHJfIdlKWJwZmaI89L3rg+ht+n3GdbmAyRA
         htiS5sQKF7v15H1dOt1lO3xKyEypdhiF6RdrCBRUY5ryuK+Q+ByJsdirjZOFjWCrxQZf
         xCEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798512541; x=1799117341; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:from:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=088Lun1C9egGX8/k6nOT/gn1DOcz2MUvPcp2STqAol8=;
        b=BOuoPqIl654ZnhhXCsQn+LCj+MhGfoLC4WCVr6XDYeFbZlwx0xiowfajCngIANLVb4
         FUu2/gVuOmy46LlyIFXwbJ44g0DOmNYOSIY99b6wgz1Y5CmTXEF/Fva5K/rXGy9M8HEg
         zQq5M3waZUq2kJFeMQvjbcfHyOj6JzYjq0rKUGYzviICCS0FRr107NG40fABcitGdNgl
         S6ba2fIIPc6ONrt6qoNaUZLjhypXLLMjQ0BUnt4MLtg94fVrM7iYGnXJyYz1lhvav20F
         W02GFWqIJoMnmKRZXZbHM7DaKLdXeVFpJ+jEda0fvBMkD8npD8bFH0uaigUr3oQeP37r
         pGGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512541; x=1799117341;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:from:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=088Lun1C9egGX8/k6nOT/gn1DOcz2MUvPcp2STqAol8=;
        b=HBmGTmkyuw2WZ/NeI1GvXTa1FEAIqET+kSzCC9w8kaWs9DAA+4RH7CPrTO/UEj/KRj
         +QT5UY4J6S5XGsg4ENCF95XlSiHrpZ5rlLRnTMIxz7m9u15Iz/yVFYYRjBx7jmHIRih1
         ixqDqZg7DB3p5Ea6LamNrzJ7BIqWb5grVG9Yo9v7Z4gfzkQP3/pz/JGlpNucszFlE/+0
         KdgKiR0rv6YItu5ulnAAggeOqgQjTM5yEbusYgxpYL51LBAxHPeudlsbJ08dVM441xu6
         aNXBDRQpirVGb5x2x8OixCp+x1ITR4NzsDOjFbOCkGvr12oeAlCkHMJQAhlHrN2cKCZw
         UnBA==
X-Forwarded-Encrypted: i=1; AL+hErGpN3WrOxAmVXx3UA6uwUuq5ziAtbGpdxBXeiYcmkKj01pNk7D6nhKK1UCiEqJtkNu16Y6RkNpHeq4wjn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE18bVUT2Suby5ujNLyTZDigy1vaTRvnTQkpv7uD5LMIohodbVe
	Gb9E9BLYKHO+SU47kIX4XVrXpFxJnND1RKF8DiaNRVYSWTMi6MfWIqlzVC8ibXeMNKyaNPTv1D3
	RbLiiVZS2GGIthlFrOPRe0u4lnQOzwk8fS04US89uCw==
X-Gm-Gg: AZFdTZdgR4UHplEFQmcdNFJxYPbuow1Q3yMqFM21plIPCY/VTkyPM3SGs3f18/b/JIM
	EsqFCb187FjJR8VyR5acXECPgiGDRwedl6tN3yg8xpSzySXhG4yHZbQ7AOCvnJwAzSxh1s63YDI
	lmgLz0aQc06/O11ton3HFxnqrlXDtB/U2Jg418cwxyukj3YJyn8nkAWrMQwoBCQnZQDlXcy9u9V
	SMs1e68b2KXq/bdADXLL8fEbz6ha8qNFlaQl1gs16qW5vJO4rkrb5ZQ3uKdrxdindOGZorYkmPY
	jnMU1waqF//DpL1+Z2Olkz4Ds/fXeNqn9qdrUsMAqtcEylSbRHcoJIFF5CzNRGIGgNpSssBt3KA
	6ERF7huhb6d2/gipMvOf9ZctHJ1M6JI+zMnO1wz3ANR8oZcKZZFsv2mH7dQ8=
X-Received: by 2002:a05:690c:a85c:20b0:8b8:d680:ffbe with SMTP id
 00721157ae682-8b919399903mr43621647b3.68.1798512540930; Mon, 28 Dec 2026
 18:49:00 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 02:48:58 +0000
In-Reply-To: <20261228192412.GJ2550@sol>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
 <20261228085016.2822-9-zhangzhanpeng.jasper@bytedance.com>
 <20261228184053.GG2550@sol> <20261228185941.GH2550@sol> <20261228192412.GJ2550@sol>
Date: Tue, 29 Dec 2026 02:48:58 +0000
X-Gm-Features: Aa3M54rIQj4gguLLRIC9fOCTw5dRJHhSIVqSBFQ39_vl6A5SBNtbFw-0GlddaZw
Message-ID: <CACnXVnc6VkKjKYSsR=rB==dqgiYWhzMr60MjwZf2Nu32PiCsog@mail.gmail.com>
Subject: Re: [RFC PATCH 2/5] lib/crypto: riscv/chacha: Use Zbb for
 single-block ChaCha20
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto <linux-crypto@vger.kernel.org>, Jason@zx2c4.com, ardb <ardb@kernel.org>, 
	linux-riscv <linux-riscv@lists.infradead.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, pjw <pjw@kernel.org>, 
	palmer <palmer@dabbelt.com>, aou <aou@eecs.berkeley.edu>, alex <alex@ghiti.fr>, 
	tytso <tytso@mit.edu>, herbert <herbert@gondor.apana.org.au>, yuanzhu@bytedance.com, 
	cuiyunhui@bytedance.com, davem <davem@davemloft.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Eric,

> Looks like this is already being worked on at
> https://lore.kernel.org/linux-riscv/20251210-profiles-v1-0-315a6ff2ca5a@g=
mail.com/
> See patches 6 and 10 in particular.
>
> Please help with that. =C2=A0It is not worth considering temporary
> workarounds.

Thanks for your advice and pointing me to Charlie's series.
I missed it when preparing this RFC.

I agree that enabling Zbb in -march is a better approach. The
benefits would extend well beyond the crypto code.

Regards,
Zhanpeng
