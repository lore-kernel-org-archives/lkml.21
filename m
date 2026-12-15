Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300442;
	b=tYA3E9Wo8UwW2iRA3fEIAnHoN7rUtBkRMv3Hb77OZuUWXA4Z36JoUJ2BGsSULMqe9Oyy
	 G+LN91RyXNAPPwTaXQlK0QaNAKve4mPt3h4WDEoZHp86zX11Mao60MTUCjLMZc8P1kpZ5
	 KLqzUziF2+2X2Npi24lQxVlkDvvG3XL/P9BCO7yG5n4xL2x3T7UDe4+VO78mJy0QM1w5F
	 W9Q66jQbVZWjiEIZNeM580uwQaAkJ0MdarYLzLpvKMFJoQuihi/1UYrH61Sl0rARXlV5Z
	 3O4iFlqe3OSJw2Gq0RojZhb7K2xJs/zZEwEkrst1GYPdy9jxMHkvCjfmhipQp+dIHpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=l9nKTd5ZLQiI7pbVWdl1bzbbDHgELRwhhrYCvKTy2S4=;
	b=kXKyD8ECiX/WxqxzDC7LCp2efOr+Im1AvVelMV12SL1IEHKdfy1U+kraP0Fmxok8iDMW
	 wwVJP98f1L/CSWcuGTmR+IEh5GIsBmvfPbKIm81WDEmbolElIOJYrn6ftJC39jMLW75+i
	 LUbTufa+8fGU7H7wyGjgEHUGUPYpBCCyasgkco+FZLMHeQnhOv1qByXGnrKCY1aGdA/vT
	 K9te/U4a55Ib+qmdion+d7suWhU8M4w1+FiYK/PyxrbFdn7l5p/5LQSMvB5XYJhBsLmfs
	 tBVJkFTt2zjJvqXjh4I9XAEDFS2vhAAo0udJBAeGjPNavhl2vdpcDBqRzkjPWRalYPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCPRilu9;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3C8606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C3C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCPRilu9
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f045b921caso1477765ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797300441; x=1797905241; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l9nKTd5ZLQiI7pbVWdl1bzbbDHgELRwhhrYCvKTy2S4=;
        b=QCPRilu9zMML2yX6XjuDJHj9Ntb5fqqnsFkJFwvWmhqUm+5mWRuWslVf8DfSw+yEcf
         9vBawQiac8I5AvaI89K/+HM+qD37xqRfeKLOKHv94L5JhV8ePH4owQWb73hpkDwuv0z6
         6Z/WGPXq95Sgw8c9fItVGT72sVp0agnal8S0sIQIQ8raP1+95mopM5yjT2dTBH14JvFL
         mwc80DxbT2sbeAB/B5MNSopcD8vz1CnJCrIhUXyFKIlN5iEQA0wYbqGBebZrZXjMzsV0
         tHkvxCOdEX9jXCV3+1Jryv86URD/ysh4OO/rnAFSv9ZvLHL7jO3WRVTmPYkKtd4yd7yD
         25gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300441; x=1797905241;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l9nKTd5ZLQiI7pbVWdl1bzbbDHgELRwhhrYCvKTy2S4=;
        b=Ma405QxBViglWkw/CW6ETm009xGINQyEfRad07F7Kt3852zBvLVATt5re/B8Zd+qB+
         koFSaq6iitJawmXTEy5Rf95LQZbNs8utLnWzZzanPv8K7VU2cC0wkiy7gadBo93yG0Pq
         IBFKT/EjWGnZxBxyG7FSwNQWrb4z+Xp1GgNvDyBwm0PWfsY/ka/iYs6XP5Y4alALtCWA
         TfDvmMTqSbXSXFGhIayRZdBLaJrrMijoImuW+8Dod5iN/OUJ2jn8ICtZz9OLTVbjRRBh
         DH3b4S8ZdBemnnik7hgWKCStvPzoZ/DfBErL9c1NDB4zIxhXXdWDOYEPeWPTRCDfunbo
         HpYg==
X-Forwarded-Encrypted: i=1; AL+hErFZeajDwCQp40URtGxCDyyUtDdRutpEDVPmfbFZ+Fr713ska/zsvnIE5bNr+1THCu9Eu5Z5YJxlJgL3Pcw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/Y8Yk0yLs5uxykviRaTggz+6VFifV2fNcxB8U4xFO3Pw5fXzS
	Gn87nu8iFePjkHnDMB89QGekoUxuD0JoICTCFPlm+evqn/7QxeIuv4NE
X-Gm-Gg: AZFdTZere3fhG/HpjC2u0VUu0cOeChika2sPBrftN4j+CablIgrScPs+f1YguQwGgsh
	GiqxyK0u4UCFJ3tY9IGtW6QOmZ/IFjFYQIDUJg/2upQJz7swGg8WDAHJ2Z9+4Ykney00K588Iv/
	zx7QZn0jaM6wV8UweIrbSEzH+/AUDEW7Tnc5Q+wncxNZuYqmQTm1aaXkFLimmQT3YcUxGQFxuLT
	OtCUwvxv4UH4ad41/+HYgSCEOYHLZIi0G+b0WW7jG5DgzW3FX+Eh5xr5fdifPL6c5jz3m8bsITJ
	O/T2sXZZN2o4EtK7gXKsN8Gzaq/qzV1jFXjrEOd5X7rvtpPXS2MLh2SO0K7HVjIgtPMJ49yDwBv
	xe/WlkiBTLadVGt1Erevt5ug84U88Hhf/sduB17kKHmkHtERjakkFx1mG74h+54xLA9ajFBj7h5
	8l6E6ObSkq2xSfctH+6ISOU4vKviS4raA+r66TZqYQUIZ95nXH7uYh462ZIqSuR3hnJhWsi4xD7
	+eFzb9k4pm9vcS+17QSa7eyqprr1OyalEnfq4pTs9AFn/9Cex15umRWiuuHwwxTkjEde63VIL0u
	KNmrWj4ajFr3AkZ1rb3hEZv9Rcyk/36NdtoM5NtQ13kFpdy4UaOkxYJzajYOZOXgPm4b9JvyUYc
	wlye2cDZT0YC+P3jnxdbwwEA=
X-Received: by 2002:a17:902:d2ca:b0:2f1:950d:f7d1 with SMTP id d9443c01a7336-2f4a8e483cemr65909255ad.0.1797300441316;
        Mon, 14 Dec 2026 18:07:21 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc41f3sm2169965ad.59.2026.12.14.18.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:07:20 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Dan Carpenter <dan@pereq.eu>, Dan Carpenter <error27@gmail.com>, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] regulator: qcom-labibb: unwind failed OCP IRQ setup
Date: Tue, 15 Dec 2026 10:07:18 +0800
Message-ID: <179730043802.1585171.5132603990452092294@gmail.com>
In-Reply-To: <64f2d219-3050-4b3f-859b-72f59231503d@oss.qualcomm.com>
References: <20261201070615.3115855-1-shunsheng1218@gmail.com> <64f2d219-3050-4b3f-859b-72f59231503d@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 14, 2026 at 12:19:37PM +0100, Konrad Dybcio wrote:
> > +	/* IRQ polarities - LAB: trigger-low, IBB: trigger-high */
> > +	switch (vreg->type) {
> > +	case QCOM_LAB_TYPE:
> > +		irq_flags |= IRQF_TRIGGER_LOW;
> > +		break;
> > +	case QCOM_IBB_TYPE:
> > +		irq_flags |= IRQF_TRIGGER_HIGH;
> > +		break;
> > +	default:
>
> I guess we can drop this entire hunk (as a preciding patch) to trust
> the trigger type provided by the fw

Will split that out as patch 1/2.  Before I send v2, could you clarify
two details I noticed in the driver and DTS?

1. qcom_labibb_set_ocp() also manually writes REG_LABIBB_INT_SET_TYPE
   and REG_LABIBB_INT_POLARITY_{HIGH,LOW} (0x11..0x13), which are the
   same QPNPINT registers that spmi-pmic-arb's qpnpint_irq_set_type()
   programs from DT once IRQF_TRIGGER_* is dropped.  Should patch 1/2
   keep or drop that manual polarity setup in qcom_labibb_set_ocp()?

2. pmi8998.dtsi defines ibb "ocp" as IRQ_TYPE_LEVEL_HIGH, whereas
   pmi8950.dtsi (and qcom-labibb-regulator.yaml) uses IRQ_TYPE_LEVEL_LOW.
   Does LEVEL_LOW on pmi8950 IBB match the hardware design?

For v2 I'll also review the changes directly and trim the comments and
commit message.

Thanks,
Yaohan
