Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670352;
	b=q2DV58jaiBC7BN1JY+Ub5QU/cfNA+GdCiLphYqNvAn2khZHh9qgbl61ssJquiXKtzHJg
	 cRwS/maIn+AI5ztM/maB6juDt6PZQTQLBLbkAWUM9ZmaNQYV/9OxtZFGcxPtVV31e2Dv4
	 kMYnWSL+ctXtx0d5gmigJ/J0Gyhy1Lnv7StdYGLD9RRXbogQqpFR3jrUy+InVU8wX5sUo
	 QMmTa79gGYMle9y4evZHTbwQ6kK9HL0V7B+2W/nP60ACMrU9e0mUdhpeZeD03IFhoMyQA
	 axMaFMSKJKce1sGdjLhiAck/kPh0flquq/5VBDYQauy+qYTFzGQXO1PrJsVGQK51LYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=;
	b=q2UvpXfsEbkCgFbCXy6XIMnooQ/BKmaRySW1GtwhDcAH6rrSrM+Fhng49+dGyMvzz/hx
	 84xzQkKDyrD1VlNw2wV2uxtkS/WMpYzFGTvY79rR0LNxBiECUnG16xcG6ahERlwYRltP9
	 PgiT9M+IZ564/oTJUMAglbhERaQCsOroomfQnqeM8z91mlP19xZEhIMVwSXo8oT53akt9
	 q81zPyVLvpEICUXEe3/dw3GDJjYMcC9Jn7uZGExzKES1SBndNDeObkDu9yFYi2pm7WNYL
	 bkRphEHcSnmmoILX+wjX7A9t6o4qrwOZwdIsMxECVJksBsSOuEXojKXPL+9ab0FJf0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rvyvYzju;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93257606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93257606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rvyvYzju
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3126220f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796670350; x=1797275150; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=;
        b=rvyvYzjum4l6wFPrz+Zbr9wPThzvp1bCdNJnL5Ljmi0j/fJlG3bhDGbCNs6/RJcfss
         gXl1HTYOYyQu+RI+eBKKBVejMF7XWaOiua233lQqlswK400s68n3SUygECr6j4Z1sAg4
         oU4cvDEgFVKs6RK8TPinFxcVwVrkNZZiIrqOXm95W57tMM/7xRH4BgBk8k4gTMbPeiSe
         wCT09Y8J2sOintKl6zjazsrF9T3Cg0TB8Kv437Tue+8zQyeSs4mFD2XrR0iTD9pVIPJJ
         XxY0fBp9Q2KO88PboEqD3XTSDCMcX+0SptGmK53qN6j+KXboM23T6OSOLNZYpSm78vGy
         Eq/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670350; x=1797275150;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=;
        b=TwfYEOkU3zOm+xiglu4cRipJPZ+J7j1/SN0ycnDrB2MERbgdvEJEzdbayDla28Qy7w
         4Z0DDao+qR/mbTKulT8B255fBD+cGi1IbyorG/c8Edey7iknwjKOAUxTMbcD8NtEE/lt
         y2w97qOppOlT9OQylqxb+IO03hrRruDTaOOtP9xoyM17aHPjmOl/UlOsEmwUVk4Qe39k
         iQFr3kNpDqDIGxmcOoZIOkeatERM/hGQr7eyRRHuiM80pxgU6Nixl0Brq0Ke4h8luxYC
         dB1D7NaP+Y1uvFrRpdSPVHLaV8JvIXIxluFtYwrnwv8nrG1onkPjzNOtJyDIyfy396NP
         X5NA==
X-Forwarded-Encrypted: i=1; AL+hErHb/+IjoZMVxnLcHcWr893mMyjBTDS7txy1TGxxkdHONetXP2pIic8TqMpAzK8fEJksbVx7mEzMTLJFnk8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcPtMjTOeBR26Zlv/lDXRN86mfCTf8ZNbdpIeIKZTtGjJBJIUv
	KJBzTrgkGwB+fap+2qZH1cHhUZQy32VGmFV+1NaJRS0eRh9igrAJAZzB/lyaFrFiPJw=
X-Gm-Gg: AZFdTZfgH8a+DoRyOe5igOZpBaV01Luoey1mklME5ulBiSneKG9TK0YctALK2ZSNc/e
	ZgHmuTRzO3gGj5F4tr1cEevq98VV9mAQqCkIdJxd8lKvEiL7+KUeQTgoWU0dVJD9jlgaTCL6Gj8
	fxIwfIrgAusF/Ml55wCx8Jre3czqCJ79rZS9OqBlX58jc1JNXeXkKVdcYNxujQt8VKPXJIoikCT
	CbJVmiiv44Nv+Ds/ueek9kNFU47lwTNjRBp7s3NpqgYY4rEzGuMFBmqB+dTpxC7ohUGXtd/49TT
	tV2+iH3CH7ltXap6jAYS2wV19tVfZ/UgttV2vtMP45koXwdDh18MCP4Km0fHJhlp80bANAPi0yK
	UfsTUgNwEb5Mh5E/V+/Da4D7vrySxdtrsjnLkbPl9Ckwa5hegEOyeag4EO881FiPR1wQ6swLbDV
	6Vb2G+37T0o1zGZSApKDnq3b2LU6fRFGSxEYuUETmn/xJ8Gp5LPS5gtMiGRmAqYhQyr+HNtgEDq
	qUttZhF1OwDOAXb4tiYBwyXuVC8f/YC6GSaniuJaXBiJuNReqlG/HfiCF96oXCnFGgaRHGjhXqB
	UMFH4qbZ7/NZk+XfKTk/0ztEoma5aFx7pQbcrAEHVQoQGNSpNNQuTT5ANptdgvDdcnZNr1cnXGW
	Cc1Lwlw2kWa9Lw14So6thcB5qO0LGUKq36ipHIr3QFyQZ/U0xzddy4RCT2LaUp37GLMZAU/o1sx
	Zpzl8nZg==
X-Received: by 2002:adf:ea86:0:b0:48d:f996:1814 with SMTP id ffacd0b85a97d-4d1ec81dedfmr19977482f8f.57.1796670349505;
        Mon, 07 Dec 2026 11:05:49 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dd8da3e9cfsm612437f8f.32.2026.12.07.11.05.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:05:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 19:05:47 +0000
Message-Id: <DNEQHF7AJ4YJ.33UJRY0P7MJON@linaro.org>
Cc: "Christian Loehle" <christian.loehle@arm.com>,
 <linux-samsung-soc@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-pm@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH v3 5/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, "Tudor
 Ambarus" <tudor.ambarus@linaro.org>, "Krzysztof Kozlowski"
 <krzk@kernel.org>, "Peter Griffin" <peter.griffin@linaro.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, "Bartlomiej Zolnierkiewicz"
 <bzolnier@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, "Daniel
 Lezcano" <daniel.lezcano@kernel.org>, "Zhang Rui" <rui.zhang@intel.com>,
 "Lukasz Luba" <lukasz.luba@arm.com>, "Alexey Klimov"
 <alexey.klimov@linaro.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>
X-Mailer: aerc 0.21.0
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
 <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>

On Mon Dec 7, 2026 at 4:53 PM GMT, Andr=C3=A9 Draszik wrote:
> The driver raises a continuous stream of interrupts whenever a thermal
> zone is inside its [low, high] trip window or at or above its hot trip.
> On Pixel 6, 8 s of load on the two Cortex-X1 cores under power_allocator
> cause up to 2650 TMU interrupts, each of which makes the thermal core
> evaluate the zone again.
>
> Three properties of the hardware and the firmware cause this:
>
> 1. ACPM_TMU_INTEN enables both the rising (BIT(i)) and the falling
>    (BIT(i + 16)) comparator of each slot i in the mask, with
>    FALL[i] =3D threshold[i] - hysteresis[i] and a default hysteresis of
>    5 K. With low in slot 0 and high in slot 1, both RISE[0] (at low)
>    and FALL[1] (at high - 5 K) sit inside the window and fire
>    repeatedly while the zone operates there.
> 2. All three GS101 CPU sensor groups consist of several probes (5, 2
>    and 2). In 3315 logged ACPM_TMU_READ_TEMP replies,

>    the firmware always returned the maximum across the group's probes,

How did you find this information? Is it from ACPM spec?
Just wondering.


>    while each
>    probe has its own INTPEND register on the shared IRQ line and
>    ACPM_TMU_INTEN applies one mask to the whole group. A cooler probe
>    can therefore fire a falling interrupt at low while the reported
>    zone temperature remains above low: even in a single-slot test
>    (RISE[0] =3D high, FALL[0] =3D low), the zone read 2-10 K above low
>    (81-101 =C2=B0C) right after 32 of 35 sampled FALL[0] interrupts.
> 3. The firmware always sets BIT(8) in the interrupt enable register,
>    whatever mask is requested. BIT(8) was only seen pending around the
>    slot 7 threshold (zone readings of 98-105 =C2=B0C with the threshold a=
t
>    100 =C2=B0C), where it fires repeatedly. thermal_zone_device_update()
>    runs for any pending bit.
>
> Use slot 0 alone for the window: program RISE[0] =3D high (rounded up wit=
h
> DIV_ROUND_UP() so fractional-degree thresholds do not fire immediately
> at the truncated degree) and set hysteresis[0] =3D high via
> set_hysteresis(). The firmware then parks FALL[0] at its lowest code
> (0x0a4, roughly 10 =C2=B0C extrapolated from 30-100 =C2=B0C; behaviour wi=
th
> probes colder than ~10 =C2=B0C is untested). Give slot 7 the hot trip's
> hysteresis, and unused slots 0 K so their falling comparators do not
> wrap to the highest code. Notify the thermal core only if RISE[0]
> (BIT(0)) is pending, so that neither BIT(8) nor the parked FALL[0] wake
> it.
>
> Consequently, .set_trips() ignores low and relies on polling to detect
> cooling below low. Zones with polling-delay =3D <0> therefore need a
> passive lowest trip with non-zero polling-delay-passive (satisfied by
> gs101-tmu.dtsi), and while such a zone is not polled, the thermal core
> does not learn that it cooled below low.
> "thermal/drivers/samsung: acpm-tmu: honour low if unpolled" addresses
> that.
>
> This does not stop the BIT(8) interrupts themselves: while a zone sits
> at its hot trip, every probe still raises BIT(8) each time it rises
> above the slot 7 threshold. With the hot trip lowered to 85 =C2=B0C and b=
oth
> Cortex-X1 cores loaded, that is about 100 interrupts per second. The
> handler clears BIT(8) and notifies the thermal core only if RISE[0] is
> pending as well.
>
> Stopping the interrupts also removes the sub-poll sampling that
> step_wise relies on: with this patch alone, step_wise lets the big
> cluster run into the hot trip, where the BIT(8) interrupts take over.
> "thermal/drivers/samsung: acpm-tmu: add .get_trend()" addresses that.
>
> Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
> cell. Columns are TMU interrupts, peak temperature of the big cluster
> zone and the throughput of a busy loop on the two Cortex-X1 cores in
> million iterations per second.
>
> Both Cortex-X1 cores loaded for 8 s:
>
>           step_wise                    power_allocator
>   before  22-37  99-100 =C2=B0C  1.14-1.18  312-1471 83-84 =C2=B0C 0.51-0=
.69
>   after   85-232 101-102 =C2=B0C 0.87-1.10  28       82-83 =C2=B0C 0.50-0=
.51

This is confusing. The first column should show number of IRQs and commit
title says "fix IRQ storm". The "after" line shows higher number of IRQs,
so does it make situation worse than "IRQ storm"?

Apart from that, it seems that "after" line has higher or the same
temperatures and worse throughput. The 0.87 vs 1.18 and for
the power_allocator it is 0.50 vs 0.69 -- quite huge loss of
throughput.
Therefore, the patch more bad things rather that "good" things?
At least all of that is confusing, please clarify. Maybe there is some
unclear trade-off somewhere.


> All eight cores loaded for 60 s under step_wise,
> after: 3700-4450 interrupts, 104-105 =C2=B0C, 0.64-0.66 M iter/s.

And "before"?

> Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver=
 GS101")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/thermal/samsung/acpm-tmu.c | 91 +++++++++++++++++++++++++-------=
------
>  1 file changed, 61 insertions(+), 30 deletions(-)

[..]

Best regards,
Alexey
