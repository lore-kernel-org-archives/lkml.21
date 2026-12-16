Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797444537;
	b=eynfWyln9bT3FDd1uGwj1Y8ieMvUG38G4/x4ynltXnc3Yf95ftSqeYjW/bq0pm6/XETW
	 vhAkWcLMsbAKvQ4rX8mfMH6Ca0LVEBWn0acpf4AERTPuVjvZNPfBLkPTanJeuKvxFzX0w
	 3Q8eLmrXa3A2GJ3BfvGUJj+cavHzS2g8sTLmJ49RIcdfHUuUF/MVGNnKnuKVEx0Om1PP+
	 hGUdGJAnw6VHyqRzZEk10E2dskznXmCDzDsyr3zb9PoQIw/pIiSNA/RQaqLV1sO1e17ip
	 loLSOaoCSR28hAVfigtym0jOczhIIYi7HWHiXAjk+QxmPmXWyng4jltbK4/PRwp0CCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
	b=YtLGvvYd0dGAeDNBFQ/O3P3NmJ4kPwBtWEnK/cBuAT9yMaEbm+ztWk9uHU11wvkjksN6
	 KJ9ftYxc7MXVsh6KGc5EGCBVxjciBCjdIbhQNZu73CHRvAQRUry+Kn0FLES0Rx0EPIzAz
	 +sxNlaNxfrIqEydK/GZVvVwQJVvYvozePDZN/5Z6kp+X3sEqWjb4FyovOqcJ52t2Az9bw
	 XxXjb2cx7n5DO91ShtRb/Beee/8lY+tGGGjBM0MOHNcxjgOWRSwwxjw/SH9t9Wpo4K2wE
	 P5FC1iqWhczXcE1XJTL1X+2EhWWysbk+zpvTnMrCD9uZHBmhyg7bUIG5h/uney3HXfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVxLnsJl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3B7606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C3B7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVxLnsJl
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9906870a9baso1019004241.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:08:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797444536; cv=none;
        d=google.com; s=arc-20260327;
        b=ckjReO88tHd+dZpABs3ASR54z9bDMxpMRd/zusaaGbBh6rT0txGNarM4qR4VXeIeD2
         0jFclq2rSWDeNGLULOPBfLTcasM8sC71E47fhCL8CKUBzZim7J+VCEavjp+J0Lb07hlj
         IKGotAqAOjx2ty3ctE4KElWt7FM2ZkJ7SxSSCmvKtcawr7iIAykDxrDiR62mYakJzD6z
         HyJAUYoULgZvGI989LZAxCUlOtyTKxCmy++e6Ex71i/bDxuzh5gtJtWucqLiF639sCsT
         e70jskSe+TFkWCSSq0NESglriCtT54gqCDjAJQjjrAGILte6BBqaMaacWAjoBXtXyRUB
         3qQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        fh=jlF3bclYf/nfAbzuPk6FQNP5XLyViPPHH38Et4gsSDs=;
        b=cHea4nglIHQccbpFOLRXrEQfNXqGDtroRTAp29aVUa+x7o0Vvzgvx8G45Khso7XmhY
         uZeJ/4Q2tEPZmLM2/yVI/NnlWLTDgE1rk3soMYBYo5cznKyuWtlOJQqoRpAKSDrDyOLp
         YB01PXq/IIFNgRBTbQc00+M8hzDOps7f854oz+L4OEpIq6Oufj5zdhEvJF5xOptNKxr0
         HVnABfriHZYbUHkHyxKAYe8bgqvj50vaMw16KIpzhmxjRY+XOeyhxHNXbhbqh+GAVZJH
         oZiV2St/2z2TZbZ16wGyXZU+rVA/++N5z8wkkEbH5d+eKrYGaALz0g0gD5ggeO5XMevK
         +rPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444536; x=1798049336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        b=iVxLnsJlQdQPukAEkRUDsqXzWdhQ1BTUqzU5mqWIC+KsHd5PCTzCJoDu7ZpP8lkA/U
         16HYdqL9G9IIBe++NR/6zXSgEkvD8wvaKZXQDsd+sJQxX2TMszwW0GhK6noEnKbYMHlD
         FP4C4+bDejHfUnCj8DIBo7Br8rrLadVpoItQxkUPNR07EFiHi6GD4nkt1nvoYGRHe7Tl
         E+FxV0+ydACcKUmd08IR0trv9H4kcCCuajkXznePjCtvUlE7p5aUSVcCOYhgb4jJvpoh
         FkuxiB5Dagb3//krbyEzvfijQgnymbWGwOUanVLS2H2AhA/WSNw4GXacdNYb3sowW9Kp
         2JTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444536; x=1798049336;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        b=Wwt1gVa8dTjJMq2yWcPE9ymD0BcJhlgZJl1OzOkKY7k1WwSjez3rib2D2Rgl25WerL
         GJLg4+iXSVt1G1G940FlIQEEAZTiolYynp2Frd04drc+mW+dmSlKnAZyFhvDebFxNuyG
         iAu8gPmueC0ZMeU4oRRLVQnAKRFX8uhh57j7JRde+wY6nbDXhdELwy4CWfQqBD5EgGlu
         dxGH5eoXibk2mUvFYNCVFoTfwaYUw+PHGJztEz//d6mAgo+7XM0qfXznaw+TJ27BmCNc
         SN4yQonh158M1qcWAjgiJY2DG+5eKySORM1OuhguVVlbVwf97zK3mIjBubkBDiYXi2UF
         +cpg==
X-Forwarded-Encrypted: i=1; AL+hErGzcF3Ne0cuGucV+pDPL/YKXQss+gqV+ep6spOyrtPuyhGGj8TW5HwAVDi0vkEcjFbu+NCJnXZoTY9c8kU=@vger.kernel.org
X-Gm-Message-State: AB4q+uETJv5fKex/y2yDv/MYuhmCeS214UmMl8aMWVEpCJV1e9uIIQp/
	b9vpycpGcvPRno6IT6nmRO3SHaiG5qHa4rt4ec7jkcet5HbPAQloJHh6wZd3lyGlEtzzEXfUhjz
	y+8GGErX8n/AsOcFvEPQ9PCzRnKSCGEo=
X-Gm-Gg: AZFdTZeUZJBv5ffIiygMg3F1LB7EyRw8p9d8EZ0hPsYlSWfQzHwVNLen814Cz6Niqf6
	kSjAhBD8w46f8+XGeWbbc4Vx8qvWV67zEoC08RoDpg8UHKOBgf0kmygfr96DihF4hxh+SfvyrSg
	6TNVOXEIf1IdQSWROVCP9AgYnLC2k6nYxmBjaOpPbNIKfznVLo63Eq02B1jjm6DfTn4Iyd+FSTs
	Gpr+2xl6ryOEWoMfwYe1oNLvUYvQOyRRKSL7IqXukeUDci+rp53shsDh4cvmb2PhKXI1/HaUTkd
	v/VX6sqVDuI18IOc9GqzORS9JxQurXai7hDneFls587WiBYgSMk6Nwuh+ew/JTlCMzQ+uUqV8Ml
	/HEwr+Lra5cdYdnAWNdL6ZbivqEQs/JSJmKpxC5ioafp94PqH4RWrrQMDCj8wilBDF/POLwjFUs
	E+zWgU/TKW90TMroFzbnsvABdgmyffIm3RYpiwniWN5y75intL0EuzJRU/UVJJWcGSJTERUdY51
	O84tdMCUdGHOWdz5rZIRyqFvmC799U1mWGCQKk7eOGKWy9Go2uVXz+LbnTtM4tuKFiP46E4Yks=
X-Received: by 2002:a05:6122:ec2:b0:5ea:d03c:f0cb with SMTP id
 71dfb90a1353d-5f1ab2f771dmr2393273e0c.0.1797444536185; Wed, 16 Dec 2026
 10:08:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com> <ayJPtwzHK0gRStfQ@ashevche-desk.local>
In-Reply-To: <ayJPtwzHK0gRStfQ@ashevche-desk.local>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 11:08:44 -0700
X-Gm-Features: Aa3M54pWphfkZt5vxP350BBnNE0_cgoucvG488XD5WIxwn3TtEzCb9iECh9RhJw
Message-ID: <CADvTj4qfrLuBYfNFr5TLMKk9WQYuywJZuniFjCEcSA0xTOPMtA@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jisheng Zhang <jszhang@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:45=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Tue, Dec 15, 2026 at 07:26:37PM -0700, James Hilliard wrote:
> > This series combines eight previously posted 8250 submissions and
> > applies directly to tty-next.
> >
> > Patches 1-5 prevent a reused port from calling the previous driver's
> > divisor or RX trigger handlers and fix baud rate changes on busy
> > DesignWare UARTs.
> >
> > Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
> > account for dropped input and fall back to PIO if DMA setup fails.
> >
> > Patches 9-10 program the Renesas RZ/N1 UART with the length of the
> > current DMA block, including when the transmit buffer wraps.
> >
> > Patch 11 accounts for completed transfers and stops DMA callbacks
> > from restarting a closing port. Patch 12 lets serial core shut down
> > OMAP ports on removal so shutdown cannot race the first open.
> >
> > Patches 13-15 keep software RS-485 direction changes in sync with
> > the transmitter across timer expiry, DMA flushes and live changes
> > to the port configuration.
> >
> > Patch 16 blocks late TX starts during shutdown, honors the RS-485
> > post-send delay and releases the transmit runtime PM reference.
>
> It's already like 20 versions of this series and still counting...

This particular combined series has only had 2 revisions. I think you
might be thinking of a different series of mine that was also 8250
related.

> You need to do something on your side to make sure one of them is
> kinda stable. Before doing that there is no sense even look into
> them.

Yeah, I was trying to do that...but then I was asked to combine them[0]
which kind of broke Sashiko's pre-existing condition analysis. These
original isolated patches were fairly stable before they were combined.

[0] https://lore.kernel.org/all/2026121411-guru-parted-a57f@gregkh/

>
> FWIW, last 5+ version of the series I just dropped from my mailbox
> without even looking into them (and yes, I was right to expect more
> to come).
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
