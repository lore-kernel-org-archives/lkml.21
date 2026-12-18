Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601834;
	b=Nxb8nI//+ZNfywa/d0kwfZDvnBl4llZs68rBcdte7ir08Buzk2h/ahDBOrRuJH570cPL
	 Jj9wpV2kDfjFv+r9Kufzae1HXt0bv34ljPVwNERajwKe1kpIYdQC7em353nCGtUmpQ4t+
	 5KasBlyuHyNYJvRRh9Ihs3EaAfqES7Rq/i0scytdvZuewt8h47EEC68QbUnsVIBDcECfo
	 nAGhMtrB6l4lp81I2fZHlGQWy+INwypJkwEfru+tvJo5JIU2uI3URDi7n59DxIPZo1NYP
	 YfdHi07O8NzxNtI0bm9VEddc/JisdtOnlnWzDy3vJ4R9AAfPX//JoKvppB14Ezwq2nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=GXOFDsI2+Vw1Vw99qwVOdi3WOjKSPGKXPs4Q40alYXI=;
	b=E0juvE+mM8KbSgMPNxtMc9DzKtl3Kh/ABCaFYyn+7bPFXm25AcAsJ0S1QBxPz5U+RjyD
	 G+PzSXBhVEm9l65J2Gi7pKpHFroCQf2sUWOdeIVyae8F2d6LiY41yRVV8nZmq7GuD6yIY
	 ufHaFzExjhUsWXTguUqTiHuHC+CbKnO1i2N7au7aeHF0TwPSJ5i+mBA7IJK+jhZoaFcNX
	 zXMlU73S6LNE3Xz46SsmbmOHUfaRW4SjVCiuLwVUp6cuhtfRk/B/eyMsZKA2Yn1vkhaec
	 bG8goaWVJvjcRpsPhrQ8cJvUi2fXpIrRbee+1psPez8mKOVnNxVwIOIfmzEoIkMKEfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="pImH08J/";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B438B606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B438B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pImH08J/
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so433115f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797601832; x=1798206632; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GXOFDsI2+Vw1Vw99qwVOdi3WOjKSPGKXPs4Q40alYXI=;
        b=pImH08J/Ralo8gxH6vPEQ68hbFhodGuo2HBs7/12zU3UbcrlEE+N6DhfeH8+ud1DUV
         sU6+O7jYtizEMctyMNtkHw+cPIe/uewcbmdtfxCv2qWh7Dq3zfm8MVMPSaoDM2mGxhX/
         NVMMEMK72SsllxzBneLk9L5BaqLuo+wqkPt+QZmMNu9Hmg6HxHlusfepeLsLOe0y9UD/
         xoTUrPszyy0E85xEIn2RWuE5YgJ1Un54mnZpD3DEmcQ/6OEQA+krU8qI6PTJnUazMaGr
         WM+LnHxdw7XEav0x0FFX29beC5tmzZkPOcD5qR7aY+3wKJ3GvCDZV8h+BFPT8+Yx2yDs
         ZkSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601832; x=1798206632;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXOFDsI2+Vw1Vw99qwVOdi3WOjKSPGKXPs4Q40alYXI=;
        b=nIU9N2FqqzlNz1KHd79s3Aei0Uv324VaOKhCSpxEuUeP0e9kniKbJiKWgUlEtGfCvt
         KotInXgpNbBRVRxDxRpChNwzcMlSP02uIOJp6b8nsxgJ8Xf2n9WoD/vfqK+erBedoY6h
         jqiDYUQM10REpn6XK3svEuwcAAKUEFW/193SOyFqW2YW3Fe2ZU0jDXwIP0MwdVRKgKeP
         8mUJpzVQd1Hl3OM6P6f7PYw786XoNemEjciWcZ0IKrkn30iBV/ObRjJAPMQGD5g+lcLF
         kIiHyQ3UmdybxWPhnF98hRYorPKzKqHgjDxCv5f4cfrerDpvjQ4lGpwbr6lFpS5tB26A
         yh/w==
X-Forwarded-Encrypted: i=1; AL+hErHFVZYHBrrl94ppArwGNOSFBo1zDR/WRJcSxBnQjJLL4fufKmBwKOpL0pcSNg/bRi+SGRvWgENyNz47tDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF+WwFSJPxwqKpGk+HeFNqi79IBBDi1VktkkwZTYFMNoXz8sOq
	USQyrSFgvI9lLGC12EzOTPYFByguFRatSQcs+mQtxxhxadd04IbfAsj8tRrQJqr5dU8=
X-Gm-Gg: AZFdTZfv8w4Lj6ZVTa4d9yrhzI5oZwVRImIiRohdFXRGY9NOnQANxwb+IpO3f4K+Uo1
	dSIZAama25aofeURpVfrZxdEPArIpCf2pylPAvWvm2uay41W5Lpf50kVHg3+lu1yN8XUVjb60NX
	NEdPmyfEqRefqcrFxKy479KhRKZr5SyrIpoT2aa0HrKFZL9ipNdTZp6uPD+elgbTCP4bjtguxej
	uytbmnHfzocoTu/IPsjCbIi3DsU26J1NZ48dmkoB9M/5GV8OTTxzb+6vd/H8xCWgPwnXOIQ4AJm
	jR4CsQRiSG/gtP5FFAEynmoe1NwME3r/LbMQ5hY9DOG/HMdZZhru6ReA2lcHwdLwLgMGymp9sox
	kV4lCuQeYz6M/eWJjZGLKxOrXXtfTvDdAZa/evHYi/mmLLRTysN1iWaG9ijRyO744puf8/+907Q
	NexTzpoaBBvnwdNN0Yv7tMQtet1SIMvliqhGGiPriFfD/B1aWu6B8dENPfpGwXmpNLiULG3X6R2
	FBwJDsLjGywBKmCPvtrqIFg/RPJFAmOaQ6F6oxFhQ5FPpNWkrmP2aTDWhMRL8nHh2rpSs1aoZ1C
	S97+vcO45UzAtm41+ay3+okBXNjwQOjEL75UI/aUpDcmCES1BFRNEy0=
X-Received: by 2002:a05:600c:3acf:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd9e0f34d1mr99346185e9.4.1797601832121;
        Fri, 18 Dec 2026 05:50:32 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm35400465e9.3.2026.12.18.05.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:50:31 -0800 (PST)
Message-ID: <f02c6bef3409ced5335d356a43060c38de054c4e.camel@linaro.org>
Subject: Re: [PATCH v4 6/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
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
	linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
Date: Fri, 18 Dec 2026 13:51:12 +0000
In-Reply-To: <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
	 <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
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

Thanks for the review!

On Fri, 2026-12-18 at 09:47 +0200, Tudor Ambarus wrote:
> > probes colder than ~10 =C2=B0C is untested). Give slot 7 the hot trip's
> > hysteresis, and unused slots 0 K so their falling comparators do not
> > wrap to the highest code. The thermal core has no callback for a
> > changed hysteresis, so a new hysteresis of the hot trip takes effect
> > the next time the thresholds are programmed.
>
> The hysteresis of DT trips is read-only in sysfs (thermal_of only sets
> THERMAL_TRIP_FLAG_RW_TEMP), so the last sentence doesn't apply here and
> could go.

Right, good catch =E2=80=94 I'll drop that sentence for v5.

> Nit: FALL7 ends up at hot - hyst, the only falling comparator
> inside the operating range. That's harmless today (INTEN bit 7 is clear,
> and pending doesn't latch for disabled sources), but parking it like
> slot 0 (hysteresis[7] =3D threshold[7]) would make every slot follow the
> same rule, and would matter if bit 7 is ever set for THERM_TRIP.

I tested this suggestion (hysteresis[7] =3D thresholds[7]) on Pixel 6:
- lowering the big cluster hot trip to 58 =C2=B0C (triggering hardware thro=
ttling)
- while checking throughput while cooling back to 48-50 =C2=B0C
to make sure hardware throttle release doesn't depend on FALL[7].

Throughput recovered identically to the 5 K hysteresis case, so parking slo=
t 7
is indeed safe and also simplifies the hot-trip lookup.

I'll include that in v5.

> > RISE[0] enabled. If any threshold, hysteresis or interrupt-enable IPC
> > fails, roll back via acpm_tmu_restore_hw_state() (clearing INTEN first
>
> I wouldn't do the rollback:
> 1/ thermal_zone_set_trips returns void, the core does it at best effort.
> There's no other driver doing a rollback.
> 2/ the core has already recorded the new window when .set_trips() fails,
> so rolling back to the old one doesn't match the core either. If a
> recovery is needed then it is better suited in the thermal core.
> 3/ firmware IPC failures are exceptional, I doubt retrying would fix
> anything.
> 4/ it is unrelated to the storm, the threshold/inten path was already
> partial on IPC failure before this series
>
> I'd drop the rollback, has_hw_state, the INTEN-first ordering and the
> threshold/hysteresis copies, and keep the v3 error handling

OK. Dropping the rollback has the allows dropping ~130 lines of code and
also makes patches 6 and 7 easier to follow.

I'll switch back to the v3 error handling for v5.

Cheers,
Andre'
