Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667614;
	b=rXpVS27RFBwHckkTUXCYyY47TsJvAKaik42hGtuCdQLD/yy/zr46TJy+rG7I9oIUq9hc
	 yxcS+h29Yp+XW0NtWCMN3BvCUnoIwy5+qAFhlOl/AOyH6BRIEkRlIpGJtSk4drbqn2H/r
	 n9oPdjSXLDLn2GNUeMA21ojsfHLwm8od8TRER7L6Qp2iKdaCy2mRWvxWT/R1Z0sjNW85i
	 2dFLbnaQ+erauCCdLBFo3iGhwET7AW+apvL/tkUBbrNKlfnK5yZT6/f9/Oi7nupvb7PjT
	 iL/mL0v5+G0CMJhFdjGVqxoulw5d9ie9z40R04ASURokNWzCkjBH83b5Fpj7/lJsvDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0uNbLYzKK4HzCxaTIwvkHFuS4EE/Ti0KvfUCvvPDwPk=;
	b=Rug6ph/X5OacSAo0LBKblbVxWcttWD8DkgLjv6M9jBuUEde22qcihp/9ZYiPSRbaixg5
	 Z/gHMJl00fyjHFzAtHo7grd1xYx540u7N57LFw9+ZLT4VpFhSVzN7NSz23OpPoXupi22G
	 MJvHt7QhEhrSTJRgbeGrp76Jk4zddtIjaSlmEN4W3Jq96fuVZ317SsonrXHa4Ea4DRgCU
	 D+5KdC9p6/4jyghLYBcXED95kyYW8cGN47M2qgiPcCrF1HVXdVw/DZGjJY6dSnznx0Rpt
	 gISgk0OX2RUhbilQHyMLEvi77St2X+gnDKKkCx3KnspTUbyUUIhnYGvGHJrJXWgvEVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJLZV6k9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E84B606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E84B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJLZV6k9
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so2085725a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:20:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796667613; cv=none;
        d=google.com; s=arc-20260327;
        b=qjuxKhN2ypqNHS6j6xFi9Xhg0yuxWOhigrCodnL/lf3il/pMgpoCJsen2xwnCplf6m
         5ADWQMxrNm9X1qWrmQfNo2gJHpviuA4xU4MIV8NQNit3ckrS/AUBTcsrsf8KDaBIJepd
         43wvKmmTNOkR67gUV9U4HSYPTU7QTDLhOpDYU4MS2y/ZPn6WW4IiCiMl5rp5pcnvzVF/
         jiB6iyswLcZW7mJ9ObLRtEpIY4dFoAKkcGBx9TpG8CY1EWCiCFd4qBnvhxVGlGN+9L/N
         1AD3YcSTVTRQHrX38QjfpWR6od7LwwPrwJM95+bJTE0Ps+VlX4K4V604+hVt7dLltcKR
         Q52g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0uNbLYzKK4HzCxaTIwvkHFuS4EE/Ti0KvfUCvvPDwPk=;
        fh=13MZZChKqfIeC0V1mPIxrhOocYUGSYjBEnErrS6w5To=;
        b=BH674SWApHf7r+71Z4bgrgVJ4n+xxRvGovJJeTR7WsgTXlGOHlAKXJ79ok3oJIY5bY
         DCLQ3YUssrUyAPYzAB8RKcPjAkomDdn0ODGVWJUV88Z78NHIqQ/xtffSqUepE04UKM1Z
         QlA7Jly5cHjWcZrugttM/vTF/ygXAfBLtx3s/zJ444OhIcBjDdLVIXSpYU7l2g80Q0a2
         hdBT0JzysZgZ87gIjNrsI8xMejsDDLUh25UR+YlCeRVfp0P/4lPRyRlGRA7S3f4f5Qt8
         SB7Flx4U/+NeIv/rM+mnTvdLypB6a9EcJGIuVml4SupCwaQGYdDHLxaW793Y9SznWQzB
         akeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667613; x=1797272413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0uNbLYzKK4HzCxaTIwvkHFuS4EE/Ti0KvfUCvvPDwPk=;
        b=OJLZV6k9iopAUN6VsYa7O1XsjpKj8iSXXGeiriXrlL6fajjrQYFGXX7R8tBPJynqYo
         e4ZVuZ6210e8aBYAStMO5VtHHYuPajHmcU0SQd8Ru+QCUofCPHocQWQkzj3mgr3N/skr
         jOyIGAEFcmn8T0WyMRPlbWdZutphyrCoIRYuqHkFA01EnGXz6lgV5MlzRZcRoUeFKotx
         wYqrla61SOYvIPXEMv/C1xTUWj2dsicPUX5gMlHxGTWOO2M2CTHk930jEIHiimADYLB1
         YBHHmM/mYSRNxA3kl4fIz6RNEa9DGa6ryQ6XcLtQqp8lBo0USdR5HqkAX8EXT1B77v8m
         SoiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667613; x=1797272413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0uNbLYzKK4HzCxaTIwvkHFuS4EE/Ti0KvfUCvvPDwPk=;
        b=NJWpvxItzRdnHiRAvpm4KQ6JTcCfUBf4ofaz0goGoCcpUcOesNf8fwZ4/LM9vLW7xZ
         NYeafmTZ8P309ZCq04doa2FxOn26/dJS5nKjbHSi+kuPUGQHCU6n9vEXpxwhSXM/Ww6/
         4gUZEUeDcXyoNjYTBZvfzsq+BcOdvfwiRUPiMNJDCIObZ0KusMcQ2AsNL48JwuKG6+zV
         5ggfCg2vZOS4tezC+FdYfSDbxtxuK6H4JVd4dGbyp07l9T6iy8aqSRTHd7/ximhEgsxI
         1UaPTEjIqI09nMlrrMF99J8WFlHiC6KVmDzR0xx2IR970bnblg3S5WRQ4xhJDbPx72Tl
         hy0w==
X-Forwarded-Encrypted: i=1; AL+hErERCfmY3bGYTSMUL7g5HLFuPj/XvsAUY824ah/O9OevlzEczRgoKwgZOkR2LwxIUq+Fc/ZlJqSSrfGckHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn6nwyFw0v812eJVA+4ZiSaYGKpV1VnDP9fR+ftNljr4Df/mlv
	gT/lMyXZTBsUbH/OVir9JybMpxs1nrT+CICzY6Ju8Ulyrm6VVOmGdyqoQSSucSol7iO/BWAroCT
	dj3HAQ80pFifuVrHIAf4xQwUUUmagC8g=
X-Gm-Gg: AZFdTZcNqMxPcDU/mqPKhpAhqhaWZbXjLrGuwNQWEKJ6O2s2gEbC/chhJoDCASr0j1w
	UiYfnfM00FJhM+wxpmY5KF9TzNiLCF4sulHAHaxOEH2TUGxJouuD8bqKpG0r/rWIF9YUiA4AbYw
	SQBcZbsqSRKOG3yF5XftpDfvAr35EQLlxoyRh8Skbw0zM6i3nDy8vH5lQk/72GRTT8hcag6SLsO
	oKvTwz4/xdGQg3YxURRORoFj11TlmmVLj09MGEqzvkOOGZnygdA7SZaeLY1J9z1ajjsjcUvUSaS
	k4D7itFu6o8npKuuzvvEVD2tuuKU+81smld6VJrUy7IggJyKh5J1N45LNroBtgsoI2/5idoVW6B
	G+bhV4BOhnrOUgL+UWPrwGaO9mHsDhVzwVTmwQgi3uzfCWYpjTGHVAuWNfof/h6adnFKib1ZQIy
	qJZYSNb4eXvu5o
X-Received: by 2002:a17:90b:4c4b:b0:3b5:7d1d:8847 with SMTP id
 98e67ed59e1d1-3b5e0699794mr9924827a91.52.1796667613379; Mon, 07 Dec 2026
 10:20:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129234207.138115-1-pmazzini@gmail.com> <20261129234207.138115-3-pmazzini@gmail.com>
 <20261205014712.44844-1-pmazzini@gmail.com> <1ff26cb3-f0a6-4adc-b7ba-c8cf32c6291c@sirena.org.uk>
 <CAAxh=juJdDXqv+Ta5yWTEyoZOsu23RPQm-zVSZn8NHEE2rUfBA@mail.gmail.com> <2fd9baf3-af58-4c9d-b904-55307b74f767@sirena.org.uk>
In-Reply-To: <2fd9baf3-af58-4c9d-b904-55307b74f767@sirena.org.uk>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Mon, 7 Dec 2026 18:20:02 +0000
X-Gm-Features: Aa3M54qc-ORreFIpUUrvgZMRr9NUvb5_Neql7B79VkjwEACVejePhMJjPnWGy4M
Message-ID: <CAAxh=ju9S4J_1DJgOBuk7yX4_M1vbV2XayLixb2p9=vsDk7xYQ@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Alistair Francis <alistair@alistair23.me>, Andreas Kemnade <andreas@kemnade.info>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 02:10:31PM +0000, Mark Brown wrote:
> That's
>
>    hwmon: sy7636a: read the temperature only while the rails are on
>
> Why would I take a hwmon patch?  I have no idea why I'm even CCed on
> this series.

It depends on 5f828ac25ef9 ("regulator: sy7636a: bind to the I2C
device directly") in your for-7.5, so Guenter acked it for your tree.
Otherwise I'll send it to Guenter after 7.5-rc1.

On Mon, Dec 7, 2026 at 2:10=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> On Mon, Dec 07, 2026 at 01:23:43PM +0000, Pablo Mazzini wrote:
> > On Mon, Dec 07, 2026 at 12:15:54PM +0000, Mark Brown wrote:
> > > defconfig updates generally go through the SoC tree.
>
> > Ok, I'll resend 2/2 for the i.MX tree after 7.5-rc1. Could you take
> > 1/2?
>
> That's
>
>    hwmon: sy7636a: read the temperature only while the rails are on
>
> Why would I take a hwmon patch?  I have no idea why I'm even CCed on
> this series.
