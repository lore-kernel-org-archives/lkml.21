Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797457967;
	b=DN97piAV5wgtzZz6xdEQl471mlR9doVStwrVa3iVwtZr5KBhrDDLu03+JalbTr1PzTaV
	 OvVQ3jKSoqqrMe0oQz6ZKzEr6+6i8WzARAVMo4EKRB7AzqmXGa+TsxaIUnJbEmmT0KK6n
	 Bh8VlxSpSXtQOanSBfaYwxYi1NQ5DMIEZx+VeIdNGjdK9pvstw5Czg07KAP2x1AVzqyeE
	 LfhfnT8XlAUBVqGXFsCFwi7uyRXApun8qJp5wM0w+ugoBmmNwPwLHeKE3bPO0ONBqLlni
	 JyPrHz/DhEfS9n71VId7+RUPp1nr76CmxAYzlx+dTjFebwfH3le4T6ixsmKF430hqSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mK9EbPJAacAyfGUtMRJfP1vQ2EXg+73Y8rXy8VWEPUU=;
	b=i5mpcWqYBLWmCzHQVC4k3/DsaYMtEUjLb0OqqV55ezc5tOmO+bytqtc+LL+BPnaIJqX8
	 +Coc+o53dKtfa2/8YcpKPXR1FjCw8bSghR4YSlfkn+VuqNLE0EI7BFg6NPfboDfNbRcVq
	 g8JgTo/Q0Thl0xWjCC2HLr57uVIVLUZMnTZlYdDxpsHJh5LvOlBBBGd/oPl1sgjmGVHMz
	 x5TNAQvTUb3K/lVi5WU7pWExk+2JZ+6pWnnwS+Wu6y0J4sqMmOW5TBg+pPYAE6T3YV6vX
	 7mEze0mNW/E4CPzAUZ8ZjVBTIiCeB1KOaSQUsUwu50BmC9oYOxOiXSM6oMTq49k9pew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfKgcDq6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECB9606A333
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EECB9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfKgcDq6
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b03b687d6fso1186051fa.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:52:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797457965; cv=none;
        d=google.com; s=arc-20260327;
        b=IoG8MMqpq805lvJm3r3NgpaOHh3/liHDFw+l7k0COEz8g/lfUilP/ist5nXalDSII/
         Ri/+9GTUhoDdAiL3Vu6ciJD5bzeu0BwNt+h9aXxmg2q/zDHou5Hu+hGGw4N86+XZt1Mp
         YTQG+hkEUD3D3sW3TtnnEiKveEPBZRVWjHm+A8fCdpXzLvtnd+GGwgaHCtftxSMWf4/B
         IMMKqTchgqixp2uCOmsJien7KzZxnt7xxE1bE7P30Jcu/bdF5hD2rL/v7DPaWUrYvV5I
         WVs5plpnHdEtjziqKc6cjmYoz6zD5pbVlxmmJHvqtdTKYUYEo+l4Oi6GKD1xeZ+W0YsO
         fbFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mK9EbPJAacAyfGUtMRJfP1vQ2EXg+73Y8rXy8VWEPUU=;
        fh=OhvkKOvLYl4VaLON9a1rhNYRXqn0Djbd/DwNcKJ/Qes=;
        b=UrquzeASla3QtEZaatEPZdFxLxmvjEpgMWVVHcZY9/3qLtJogSxPMZZS+0Pz74Vb3z
         dUzbuZwrSlNhXRyjvegMbLIg8qZZNllQIavgPNmq0nC4W8MBTVHJaYregBeKlCQ31t5L
         ZDXB2IywSONhSqGXhzSoCCqHch1hupMtvZaHBV0hOG2q6+SAYMxR6AOCIGoSDH8uHO7K
         D5awUProu+lBBaRoTpe0AU39Bj07Lzb5KsW8rVpUICpYLLhTfDJEqxjlYihYMn1pmBbm
         kO4bSpBVxo7ufFED3laUy2vwxe1Hi6x27BBlHF+QhgID5t0A9pFyuGWDbAxZazN3i6Bl
         /cxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457965; x=1798062765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mK9EbPJAacAyfGUtMRJfP1vQ2EXg+73Y8rXy8VWEPUU=;
        b=mfKgcDq6Yv1kUXgGqI0fWgvzMX7SZIy5ERCWhK2uc7LmlB1mJYW7BZ4tFfZsSQhysq
         Sv8zYeCDQ6KDfQwgSUxRStAJRUbcspAQf/EeAcXVnGkf6YppKAGuwBTWdWDlQy9IDIJ8
         RNB9vF3/vheBqWm5h7pL6fCxWeOioai+iw983oBi4GdhFb1Nq9ls3GM1/3gsMxQN/ALe
         tSQLu9SiH7mz61fzV8zSNB6k3vAla6ahHwjcNLNnmmeLTZECIVpz8KejJWKldvl//sn/
         V33iusns9UBKcnUt+YRyZR3KPYGPoreZUQPhD572AimNzyPt3u2yIL/5kANVpjinP6df
         vy6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457965; x=1798062765;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mK9EbPJAacAyfGUtMRJfP1vQ2EXg+73Y8rXy8VWEPUU=;
        b=gmv2+Rrs44uhAx6w4n7hmMmwH3RPL6yIvvZegselXjYnldfAg/RbGb6MI2d+uzaPUE
         nb4ooYPt5evXknciZCitKH4VJ5xgiAUenfO5SxUC9DB5k2A09eUxu/hcTN+zl4N5c0Mq
         1co/SULvwRIHct94bCKG5b+d9KCmA8FJvlIP/wIc0RA967S+xb8M7Tj/fv4M5JhjcKtk
         HqEqjLNUZV7+ANNqmf62DsD/0p5oV5R3EeHRI0WgeAea2729jPA4VO/BxS8UG7e2eP1q
         1H8IeGiMoCr0aH0BSzbi1PSXhJ6ptmZpHBS0UOBh0OdC7u7U73mCsvtj9CHMe9wWSwDY
         ZEYA==
X-Forwarded-Encrypted: i=1; AL+hErHRDjNSvjM6swpTohtfHH5Imynv7TndJ8gQy7mEdU1qFRmF3YJI+dy7HOLTLfwI1q9QWKmtzwSW135KFuk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHispHlqQsBxF6pUeHZlGNPiWjebUmkEU49LIKWGceozez7YoNh
	kTCfjeHG94/k8oiXc2hRLLgedH3WgQuMSG+VOHhojSI4pgN/7istEB/p5aVqXcK5fMkmx6hTBfP
	kopVkht1OwETZYQx4agi/MG/VbFO3FNg=
X-Gm-Gg: AZFdTZd/9P+n9qkoOo+W6IwqQEJkNZz/WfMNU2GzUUAk1eLxOtbN9PTqPgdTkkcrGXf
	QE5Y6OCW51knw9F7KVbY9gzgw26mPMR3Mjuf4sm0LvOXJ5+RH3L+lOWDH/+P9ksw26GCFQXZ/73
	NxARiSw1D7jAexadFA5hafSz035dE+0izzJWMKns+AHu8Nv27C5sw/XXuZ+B3VArpdfp7zCWSrv
	q1so8iyTEIZtU/0c1S1QL9qif04lio4+QvI6j1wvCs9aTuaKKAvrIYAbyWWfAWI3VHLi2T49bKF
	mUc2P7toGoL042DJ4Wm1zMrqb2mY0YML7du6vlKBNfwxzQQE4kYnWNsuQwTwJN3rIvo+716Sndu
	c/6AJsoraDKP9Pkch+BC+9wUOg9zyGg4QMXDnJRJ7p9y45o5IYoNupWNHeoU1knFWC1zUYVByN4
	bxur4niCi7Jl+i5nujS6tzGwVNP06F2pDtJ0th3yUTRSqM9zR+8T5cO+WEXzPI+hf7RvgptuDlY
	4V7f93k
X-Received: by 2002:a2e:bea5:0:b0:3b0:1d6e:da45 with SMTP id
 38308e7fff4ca-3ba09a30241mr11028011fa.29.1797457965174; Wed, 16 Dec 2026
 13:52:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215232227.2415847-1-christophm30@gmail.com> <ayHZ6xRKswCgFldZ@ashevche-desk.local>
In-Reply-To: <ayHZ6xRKswCgFldZ@ashevche-desk.local>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 22:52:33 +0100
X-Gm-Features: Aa3M54rV2Kw0WoowG5C7nSv17lwxfblF_teN1StrgLatj8xAoX6ZR-AxAw1y35M
Message-ID: <CAHB2gtQqzKGZ_44mLNQLaKvLjJjnUO0bLt-mDeav__oyu4e9VA@mail.gmail.com>
Subject: Re: [PATCH] spi: pxa2xx: Load idma64 before the platform driver
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>, 
	Haojian Zhuang <haojian.zhuang@gmail.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
	linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:23=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 16, 2026 at 12:22:27AM +0100, Christoph M=C3=BCllner wrote:
> > On Intel LPSS, the DMA channels of the SPI controller come from idma64.
> > If both drivers are modules, spi-pxa2xx-platform may probe the controll=
er
> > before idma64 is loaded. As it requests the DMA channels only when it
> > probes, the controller then stays in PIO mode:
> >
> >   pxa2xx-spi pxa2xx-spi.5: no DMA channels available, using PIO
> >
> > This happens on every boot of a Huawei MateBook 16s (CREF-XX) with the
> > Fedora kernel: spi-pxa2xx-platform is loaded from the initramfs, and
> > idma64 about three seconds later from the root file system.
> >
> > In PIO mode the interrupt handler can't keep the Tx FIFO filled. On thi=
s
> > machine a loopback transfer takes about 4.5 us per byte at 5 MHz as wel=
l
> > as at 10 MHz, so at 10 MHz the clock is stopped for most of the time. W=
ith
> > DMA it takes 0.8 us per byte at 10 MHz, which is the time on the wire.
> >
> > The fingerprint reader of this laptop (Goodix GDIX51C0) needs the DMA
> > mode: it drops the end of a reply that is read with pauses or at less
> > than about 4 MHz.
>
> > intel-lpss has a soft dependency on idma64, but this has no effect if
> > intel-lpss is built-in, as e.g. in the Fedora kernel. So other machines
> > with an LPSS SPI controller are probably affected, too.
> >
> > Add idma64 to the soft dependencies of spi-pxa2xx-platform, so that it =
is
> > loaded first and gets added to the initramfs, too.
>
> Yeah, I saw something like this but on the platform with PCI enumerated S=
PI.
> So, what about moving these soft dependencies to the core module
> drivers/spi/spi-pxa2xx.c?

Makes sense. I moved the line to spi-pxa2xx.c and tested it on the
MateBook 16s: modules.softdep has "spi_pxa2xx_core pre: dw_dmac idma64",
dracut picks up both modules, idma64 probes before the SPI controller
and the "using PIO" message is gone.

I'll send a v2 with that.

Thanks,
Christoph

>
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
