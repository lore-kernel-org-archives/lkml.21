Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531378;
	b=LzwHpHdUy4eSXSHt8/LJpTMv4Ln6QMES480wQoAEzaDGvCxUwADSb88OLjM4IMiBZHaC
	 VeLoAHIJ6I0VbaWJa4pEHi+uq8iMx2UbpoO0IobDd7ajr8xYprabPvIwvv89pXsa6snDc
	 JpQA6CP+jHflD3Wa67WwstwSKOwbrhxLZZQ1rTkNT/YBSCUZZYOhelwBN8/SCXDT7yNk2
	 sYTDIWHRKSgwj8YgOCICE6GXhBpGTXA4Lr1jjFs5DBh7/tCMW9nGor1ZscCIlogo2xzEg
	 VFNZo2FZfGIMaiUJ5mhQdydi9KeZ69UwXSdmHjw+LYSwfft8pg2V/R7+7fDKfqs0B2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=;
	b=FO2rf89XhYpD/k8J/DuUq9sAhDUjrdFuyXAqnZe5eL5umDoRvI+fMoW/9sqFF+cVsTlM
	 HVlXa/jXRIuJuO5iIvalQs9rpVUhHo5rLqvD6rvIZnHXhZ//JKkeeliAKkb1QH/dfbYEf
	 RVO1L6OM8lLPbBQLBprC1hbq8paKZvG+WqVUd+td+mEbkd4zxsdox/bt9LjToqNkVL1vl
	 9tUqYZA4n7upecBVhzun0af+r7mxeaEsOzFS36dtt+5Kad2agbbO6UkFpPdLlOvg6RjYX
	 TvPts2VpsRqpB6+n0SN7lkelZs3wWUXKSn4txi/rcfYVJ5mQRA1BgS981nYaqaR2IBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pPMZ+f6W;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0A1606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0A1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pPMZ+f6W
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so669178f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797531376; x=1798136176; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=;
        b=pPMZ+f6WUJ+1amfVE0IpRQu1AQeqH11y+LDcGMr6p6m6Ale9Xf9Nu+0/x7FZy7FxUT
         wuUoAXwkQ7oAN7pz2dZX+uxwvmUQoTvIQPv4fFmkNwXIgV5DtR+c/hYg9AgPeuX7I2US
         maUgk7Ea2tNY5ILsJcJikV0cuytuSDzgEUM/TMfjybXnxb9CjgkLA5V52lP6MEyy45pB
         pKXLw3M4ZhZ0m+1tnNw4BQ5xooQk7reGwu6wJI+5tGIYmC4pFdhcoOB9hv1pIn79qFIm
         +Q0YRRKJk3zQo2EXXaYnCJWZqkod0zrkvGSin23p9Dwg/W9xHoJ+2NbS8Jj+jIh6XHkt
         Uo2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531377; x=1798136177;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=;
        b=DwuARSLDahviROWAk/fCbWVk6cCBREJ1alHyzKks0Pz6dGfGCTKq4z4wXyMCmWLAQw
         wFLaVcXhHuFVb8+xusTq8GYKIE8E4KhZpL1BFvxcIclbUK9m/C4JwbAvHzqgIECpUFPZ
         U7l3N7ZOz7CG5U4HkXswgqDJ7+KpUXfY0hxMTeMeI/vGNsQxJUTWmj/gn/7Yypka5GuR
         uRFGr+4HlnPi+5g6f90bpRtfFTTwE6SY9QAeAk+kJceRAOaMpfRYmcpd2cjbmq67Satz
         m6HZFNZaZTBpSOC6LzBBlgAxrIF4sVwyq5NWy+HJHYYQXjxtTJvWMS+E6XbhGrfm6Hzl
         Ba1w==
X-Forwarded-Encrypted: i=1; AL+hErGHCslnKuRr6UisCNpqW/cXqvpq7C56lUSNskOadcgqobfRC9SDEgKy4Ye5Bl7jH2md1Wg1R8JqVtpDnL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd925sQcdmXfOt/mYIh2xosmWtbOgsrSRzT1zH+pD3kopoipi5
	2Mq0yX780wVj+A9hgahU+24Ruj5BYtPskjq1w+DfNHWKvBeB6Zil7fXpZ++vVKUWZJE=
X-Gm-Gg: AZFdTZf4SMAiP1ekTQdRm4AD6e02co4worog6wEW1MKsLEUrq7sIpT3IrlqfJyeBZdw
	NvPWN50SW0yJrzcrRjFioyAqOQwnCpzQG01qT5kuX735Qa042yA22BjTQeqo5zGlKS5vrK+JoMB
	17fRLzizhgREDFbIjPSUirmVrrr5CwkWr6lNzeqsJtYzcBaElWkIRVqOvJluGIYpPHUuXeTugY8
	FnsIJebDkYzEv77a0A6IWDxLfFmMMFx/BQeAbX6wyaqKstFwwc6aBzUs+5RlBDhEEO4uiLnqdb1
	+gjCqTJsZXuqgA/IoaADInzeffkH/i2gQ19JcNukguEU5UP6mH+ZzwygLS1AcKUfWtDzAd9oAq0
	pILOvA57pcDLLA71Zp0M81RRxPVan34N3e9c0r9HU/xfDua+AmhypgY3ZNiWqpOGcb0cEC9rS2n
	VQyzlzeqBIz63U0GWnypss/hbF80JMFxM3LXbwVN2RINguspChs6V7Kd7dhE2D8NGIBsd7Z8pWD
	Q/woQYBF5v8rT/mAztasivYs6VM4Frq4HVof0ufkkgxV+0z2tZyfzxPfXFFWf83l34/nOihrxin
	GkhVgAX67JJy+AFKezgIJ7ncy+rCKrOPm5SmCqThTKF1iXmTpWjcR1I=
X-Received: by 2002:a05:6000:2012:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ec1a883bc5mr4921030f8f.1.1797531376644;
        Thu, 17 Dec 2026 10:16:16 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm14128589f8f.41.2026.12.17.10.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:16:16 -0800 (PST)
Message-ID: <5aa613dc64c9086d37faef1380fd03c321a2ba9e.camel@linaro.org>
Subject: Re: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending
 bits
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
Date: Thu, 17 Dec 2026 18:16:55 +0000
In-Reply-To: <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
	 <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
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

On Wed, 2026-12-16 at 13:43 +0200, Tudor Ambarus wrote:
> > -static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
> > +static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>
> nit: now that it returns the bits, acpm_tmu_get_and_clear_pending_irq()
> would say so

Good point, I've renamed it to acpm_tmu_get_and_clear_pending_irq() for v5.

> >      ret =3D ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
> >                  sensor->group->id);
> > @@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acp=
m_tmu_sensor *sensor)
> >          dev_err_ratelimited(priv->dev,
> >                      "Sensor %u: failed to clear IRQ (%d)\n",
> >                      sensor->group->id, ret);
> > -        return false;
> > +        return 0;
>
> nit: if the clear fails, the bits are still pending, but returning 0
> makes the handler return IRQ_NONE. The level IRQ refires and retries,
> which is fine for a one-off failure, but repeated failures get the
> line disabled as spurious.

Right =E2=80=94 that preserves the existing `return false` behaviour, and f=
or a
level-triggered interrupt (IRQ_TYPE_LEVEL_HIGH) I think it is what we
want here: a transient clear failure refires and recovers, whereas if
ACPM permanently fails to clear the interrupt, returning IRQ_HANDLED
would defeat the spurious-IRQ detector and leave the threaded handler
spinning forever.

> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Collected for v5, thank you!

Cheers,
Andre'
