Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795980198;
	b=NiYi4Y/dOhJyPrga7ksVVVx2y0C27VNgDET0CnQohXUJonbH0Wbwo0zUob7HGEgtVvfJ
	 Hgp6dW6SA2yFHyLm0D+SoCfL1M5ErG3/wCfJsOW4sOLrn0iiFNglh/TZYs/DIeOyLt2tt
	 uoIC/e7fRJnGVcb+DdIW2H68vrq/PZxD5nqa6NcWB0TCIt12ds4nKXQAx3WygBnCZy0Hv
	 P1CO+jKgWA+KcDiQyrUXSt0D3bBLOvPLIRJHBhrzHeWKrL02loV74Ap08XF+Pa1TGBRlo
	 A1+k4QzSwoPLkbkiJ4ndUh8XtokvcJOIvYq5B1sHSXpTcV4HK0LjapMbyT/mB4JAhnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J/kFtZRnGumH2CbT9nxvLDaU5bqGiwghP0U3TzGendQ=;
	b=J9ZuZI8yYfq56H6U9a2uPDVzpIwHPheFq74nHwqqtYEaemAn2mLxHccomm6gTmvY1dNl
	 n5L9QZM/c+zcJBxfwc/GL7OAKeHo8E2J0eCzV9Wd9Qz88pvKdBfOssCvExB0K+E+LaV73
	 jO99050Ry27x1QwozuPjTfDldnaOQFmBV/wLtwU69YSa1/gdqmz/H0yNR7cFRaF5LFCdq
	 bCudP0DYbUnvhZGMXx1mk3++73HdgYHF0GR9CPTdlDoPDEj16vzgqN6slAu8N6pY3PLzy
	 EVhImi+2Bazg7T9rR4MCccKbDcjUp3igiojduPM2NqRPHYTwjdNU6wbNtLkcVI4aVTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0V5vptA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D24606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D24606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0V5vptA
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4d543b6b6so55582757b3.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795980197; cv=none;
        d=google.com; s=arc-20260327;
        b=qaeSvdnAp4D+CcIP7oTj9TNbZyqdAH0yOvB4DrAGH7d5DdSpCdyMR0Oi7ETu740bQc
         J/U9Nr38qPe5twnsGhz5yY+cQDiwLnQNOlVX5lPwAXL3q7MlcfRq6k29WRxoX809vhL3
         62yC+2wi55sZsH4izk16asybbiJc0u1vhNHONFktqjQ9eZLQTe2lpQsQguITs0njGDa3
         fMt5yxejcaJUtdqqE1MetogoRAcY+pmSu7R1zBRNAfyle6+tIxsAOunKoQC2s8ObwQHy
         RbqyeS5WsFnPrBcujG5xljtxKqwHFymNjfP0N+yc4fvVvhptpmSifmypAzlEakQnRiki
         S+KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J/kFtZRnGumH2CbT9nxvLDaU5bqGiwghP0U3TzGendQ=;
        fh=WR8S6+1+RY69f91ck5lXAVflEgUUmc/jHqCeIgQVE8I=;
        b=ROJnvzyeYwbUGbb+Qy/FwScBZR4VGsFzr0h8FpDQc9vCwYvsgnnB4039nnnpwTiCiL
         a3VyKIA33/z58UL8OGN05v+OidAf3N/HghimQICtVIIRdEZOJ/zxWHGvlq8i/hyM9CU9
         o8nxlqsMtzHyIJyPee0Kh/ewrv3MSNEpowhCExcYyQ87YpH13Et+MHBlcK76UohnmR1l
         28DUpbtosVdwhLNIOdeORVTDSlBQrhEQXKnfBDR/u2brIRwxIslM34KQSy80yvhiWi8/
         yTr88Y8w71HR8uM38MdWI3LHO+EMpel0UeOp/UAOMzYQHHG45kNzAt+BBUh749AfD+Cg
         upUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980197; x=1796584997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J/kFtZRnGumH2CbT9nxvLDaU5bqGiwghP0U3TzGendQ=;
        b=n0V5vptAQchMY1zLOgAiXMq+LDQr86w1BTjen3P847J4pzHhrJPlL8bMz8NlIIEMc9
         492YFvstBPSNsU42AzzNcwmEGxDGmIbzA889tlLWPavzWhxyRSisWsmJFL7BjzjtbUqI
         U1mLDMQBuNtaAzENNIEC9hWbFJM93nd2HbHl/YFy5ExyoAEdg7zkaKcuXMUgEMWq1rjA
         Uz7HhO91W0RXfwAkLeETzx+rMpqa3aR2Y8OEgPGK52+1Y9adSukTwsistyw41EdzaBNZ
         0e8Jpbhr4FsX8cSDB8oI64/eXxjqn39/atZZXBEvyAQuCi/GAyYczz9ICKcPy4ouW5/p
         Wq6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980197; x=1796584997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/kFtZRnGumH2CbT9nxvLDaU5bqGiwghP0U3TzGendQ=;
        b=C8+rvbAlchRoa7dTx1cXTdr8tFQy36T4QE07311HmFgoX7Wa/RljuDRNnoo6KvkQ+g
         hjMSjbSwtrSsXxYoOizsZEVnlzUIaG4cWcLMrFfkyTMVhMahOSm9B9Th92GaxV4LDnmJ
         iW69HxbML6O0c1bqfS3hf9TiqUgFQ0aCspnC4Bh7TRCJ62h9kkSsu+/KS7bLfbd9ut9e
         aqYmkUbTE/HQG9LoCLDCbuhrOxmpAbXUFjga96GLgjeVR11bcmBXuTONspw+SQqChwOB
         6kFqckne5VqTYy2lLlWI6n3q8mO6OJsiexlkQE69UXaBEK5jXZ4jKHsMhFasVgG9xDNF
         prKg==
X-Forwarded-Encrypted: i=1; AL+hErHRWXE3XFTRYwwS7iep+LDjTB3nhq8H2VbCwBK1MTxsGKkpwDX9ABf2B3pGPq5wxaB+KXutaVFhMo6m2mM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9XnmNL96TYA/YyuizH1WVt/Qc8X2dFMHBO9O+wDpasX479+6f
	kg0HrltQ1918YY1DIzGX+pRbRyGBefoTzLbVuSLP1RbnhNfoaWApVNDhCnvfTuqoQOb/sp2irts
	6BWjF16UROjWlV/bkGgTbMtrklV+QXsQ=
X-Gm-Gg: AZFdTZcWuZPjrvjqYRjsMuUeiXfdg6YGcG+4odvcaef8TerM7SoKfwaEetZahZepwG7
	XiSRvO47I2l7J4CynR6iQk7NRcZbs4lOp6aaSHolqvT250PBgrW62M6xoK8JcPOie/vIKJ4jmZ3
	bUvycH6MjEfWBdu64MZQMSLV6MmeCYxuRfPrNsSzq0qZtrYs0WD7merM27ZSsUuUz6R667NEcsA
	2TiXbxHe8iLymQXPkKQ2x30yx0j/N8+9wdHGBhBkAtcWEjVuE+D0OMKJynpQuKqudWJjJYowhNV
	nXjHHhIKnVKExWhPOcxhR6sSC1w/vq0G1jBOvPMVaCbgimhO547e45qxDv7ZE9H78suiILyfJGW
	nMFbK4+KFNFJzGq4TdJQcr790uhjcUJJtWDUDFdKzUFIH6ALsyDjbTYWshFD5A394a3YqufkiX7
	HM3VcRhrSLIMKD78wyULRcPx5BhYinNqh5B9pLo5KCBkFRxwY=
X-Received: by 2002:a05:690c:300d:b0:8b4:deb1:4aee with SMTP id
 00721157ae682-8b52031b632mr114201967b3.14.1795980197324; Sun, 29 Nov 2026
 11:23:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109165805.31160-1-architanant5@gmail.com> <20261115001322.0cc599be@jic23-hlaptop>
In-Reply-To: <20261115001322.0cc599be@jic23-hlaptop>
From: Archit Anant <architanant5@gmail.com>
Date: Mon, 30 Nov 2026 00:53:05 +0530
X-Gm-Features: Aa3M54pdqt5JfRw3vhwHn-KXMz9wLV6W6iOzB5HAe7k73W5ut7QzSpwExr-hoK8
Message-ID: <CADJHxWA-gz0bgvaaUf5-honUN9X27jHk3cC__FEehWJDShS2rg@mail.gmail.com>
Subject: Re: [PATCH v6 06/11] iio: adc: ti-ads1015: Remove ads1015_set_power_state()
To: Jonathan Cameron <jic23@kernel.org>
Cc: dlechner@baylibre.com, andy@kernel.org, nuno.sa@analog.com, 
	u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, joshua.crofts1@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 15, 2026 at 5:43=E2=80=AFAM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Mon,  9 Nov 2026 22:28:00 +0530
> Archit Anant <architanant5@gmail.com> wrote:
>
> > Remove the unnecessary ads1015_set_power_state() helper and
> > use runtime PM helpers directly at the call sites.
> >
> > Use PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND() to manage the
> > runtime PM reference in __ads1015_read_info_raw(), ensuring
> > it is automatically released on function exit, including
> > error paths.
> >
> > For event configuration and buffer operations, retain
> > explicit reference management as the runtime PM reference
> > must remain held beyond the lifetime of the respective
> > function.
> >
> > Mark the device as last busy before putting it into
> > autosuspend.
>
> Glad you called this out as otherwise I might have not noticed.
> See comment below.  How this works changed a while back.
>
> >
> > Suggested-by: Jonathan Cameron <jic23@kernel.org>
> > Signed-off-by: Archit Anant <architanant5@gmail.com>
>
> >  static int ads1015_buffer_postdisable(struct iio_dev *indio_dev)
> >  {
> > -     return ads1015_set_power_state(iio_priv(indio_dev), false);
> > +     struct ads1015_data *data =3D iio_priv(indio_dev);
> > +     struct device *dev =3D regmap_get_device(data->regmap);
> > +
> > +     pm_runtime_mark_last_busy(dev);
>
> Take a look at what upstream pm_runtime_put_autosuspend() does.

Oh. I see pm_runtime_put_autosuspend() now handles the last access
update itself. I'll get rid of the pm_runtime_mark_last_busy() calls.

>
> > +     pm_runtime_put_autosuspend(dev);
> > +
> > +     return 0;
> >  }
> >
> >  static const struct iio_buffer_setup_ops ads1015_buffer_setup_ops =3D =
{
>


--=20
Sincerely,
Archit Anant
