Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436907;
	b=YoRRdb0x3Rn/QwTtMKNEfGY7DucNglJjlIAgMhtB1BNQyvACF7+EIda232jClbY1/YwL
	 cQtImT3+HB40NpVpn33G2kHlqoAkTZklprjAB9dn1s24Ph+7SG9/hnFysoJI5rQ3K4fj1
	 sFhTaUEexwtNAJkaeZ+vMshDAhjWipCn7SRWB+dfiOI7o/Y49xWBA5SnDYTBwUhM2Ixum
	 0MSBTyb4gIPWsRe0CTxhRd6smRLS7mBEXltAaNjzDD3FARDuoCFWBRSsumWobH/tGnPnw
	 AoZI7vzAnXi9Ejua5lj4BQkwgip96vPH/Xsp7k2TD3EFUIHzvWyUje3CUCkSo5Iwpow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
	b=08RdY5jSnysMSPDh8m5Bbm78yRfBVbcIUS98CMjevVI7Tl1jK3C5juib0JMbZfMCFMyF
	 lVeFsMECxhYe985Ruic0lLsNNxva6TxFpwrvwFzTbE1zhc6aBZ1H8fkXpOlysLuRuyQsR
	 5HU9NlQG+8fAcN7vQ48Zy2N17nXQk2fYV/jmtp87BU9HA7pQ3K2S/jvnID2dx1+kRg8ax
	 oP/10kNUO8w6bgDKNrG6zJAtDZNi+8lH6olvcdYr5ACmo/w2pHaxF9eqcQiBD3CsWgn79
	 1mSq8IO3PLZYsAteLolhTLbBKE7gll8hP1jsv2ky25XFHyJF99tXAMOT7R+IzN56Gmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPDp72ar;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D9D606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPDp72ar
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f02e836727so1255160e0c.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:01:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797436906; cv=none;
        d=google.com; s=arc-20260327;
        b=TmWDaV833tUxUZc43MTTWg8kFmAORmGR2re9fQRxQmnAq14OoJO9YQrLAWgTduzBaX
         LbKP/H6OGNtLvifbGNGKGVMbveCJ44cIBqhWLvfNDcTFX+yRxqJF/gM/B03aSYi+rRg4
         I9i7cIlHY+xJywmeiSeQc8UsaK8varuLsLdSp0WMZJklvcfza64StrUS54uWvltvrN1h
         J2yvzBb+kJTmL2LEviUlLCZ/wXjry+qYyHgtXKgih99xNC8TfYriiXPLNdp1KbkmsBiq
         oyAI/aW1h4lIGWfnIeXk9SLdJTjYBToz07vBpdNu32aQtxkg19XdTvZv7oydz5PpOC2l
         rpKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        fh=s3tVh1ZEDy+mbC6chdOqWX9BDkprxycj8EW1z1fdmsI=;
        b=q2KdG+bMX9vWgEDTXzf4pizNto/pE/DkBMT5tH4GqAKt1BjT4+c18KLJZPKjAmVJQ0
         vPvyDSyC7hyNsNAbBYzSzi/XpuFM4Vi6RYKv9havS4OuljOIu/DE1q64T5R0EH6AzYJx
         Sjn/6mls8uv+U8cw7zgEQ7Nzr+nX3CaQ9cKYAB5S1VEDK7cDO3F4mRpjp9B9QQXR8pkM
         ZL17Gj0iDCLpYehGtB+y607OMKdEpBIMQYG5VGrsoY8BTMYHETdy1SycmtjPgbpbutVX
         LY4QSJocsdZAU2pAvhCruLMmETkMqdXHF+7YEUXrQbrFTugL+NmJSh+nJvjTubViBIVN
         jUlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436906; x=1798041706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        b=lPDp72arDPsYfDz35vmocUpvLN9jDVnHzFzkuDT7G0r3RH5zZ2kXnTpeQyP+9l+61Y
         P2JzkNOrnW7lf4sI4kAc6KkzLoa+mk49eJSx3IPxm5GpcShy9+2HvG740PtJEOoDKF9Y
         qK/m6gTemCn7jtQhW4aXlCz9TzynS4LzbHnnNJCLwHbpgLRJbxmVBYQLEyEkxAEqbyIP
         X5Ru6B22TDqwEN+IwC7ooBUXIVOCTmOpb9D4lzvYrKa37NRpOOCWl76zDO5b/kVRplaw
         wKJrGS/t2aKk7K3DxVw6s1APyApH2quIEEe98ODwLgytn/U2/Y5C3+owk0abXW8r/du2
         NTOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436906; x=1798041706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        b=FAdpJA3FQUON7yj0TlFW0LlWU0Eb4kAq92sTZBPQ4G7/azTtwWNVQV3IrymGMUnPKm
         YdfmVgRyKz03GXAlk4kE1xxhrs090pBYdl4VFvVhHsdsiMwuDJVISrt0mPCARSACnmej
         Kiys6Gb5+Xr86LbDm0YORXv47/8qNckIUSuX3cKSgLlwf6Qp5NajAyZKqbwkmAvpa+T+
         rsTEkGV6FsrPXtnW3pgQXbHjPieZSQiHOWLMGM8qrdvhQy43Dn8fuqnXaf2SGQghVHav
         kYcggWNSJqgdt3I7RJYY6La9D35Xwp90lRvv888q1NLJZqG2M+yYM4g9Cyh17n4K7aZ/
         QFAQ==
X-Forwarded-Encrypted: i=1; AL+hErHxdRjiRO0Z+1Suyq6bCPeNIZy4k3TKbFfh7YqqXcuNdi6o+Jqq+G6yYFAyJwwcGCTu1OX955/WugTttVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYrQiGASrI1RJDtGhiJIFxmWCQrPOJiecCR1+fwQMULPoNb4Me
	B5wEbSw8x65YR1UHtEx90Kn2RKBcRtwNixsYD2dnhpppg7vcGSHKIejjX53JPna7NyBZT5YPkrf
	si+WMTlV+wsG9RDZJLotMYJ5OuVQpruM=
X-Gm-Gg: AZFdTZecscVId4ELkLziqdCjxn6YaubAi+qpDmu0I9ZIdJcrDGgE4qkDkj7JIWiFBsv
	Pg2MlXTvd8+d8qQX1Zvf1y/NONCo1QN2J6NdBE2f8adUtNEMg3kgiPBXKEOzQum/dEy7yvmsmLC
	YfbMboSFQMoLYumlTt2wmYaBIykySZHoUspSx32MBzIVdeJenyC4mDr91Eb6O8G4E/sEbFqx19k
	fZLhN8oWhY2gbnM+8R7nZOUP4aD7ykBvHGl+WzsLIgeKRQnv93jdllfLc9qvt7ycuDiEXiiw2LL
	ryYrddRkj0IivI1a+6pA62QwopHFfkVVjBdh8GDcOQJilBqEqGuiRXYh4bPHqbJfA6uhdNAqLLg
	1M+xIYoefXnxv43FVswukAoMXXmk46oiqeelMmgnJMVlfeQ2BzRw7/jxKGO/GnKRb5D5hnkZz0v
	OVVzyic/szQxcnshOYcvhv6/5khcFlUPWTN5oJcB7IOsaFo3g2YiA0+jvyEN8+aF1P6rkvHZQ+x
	epErD75B7Aa6dkHOUs4yqwTzE47TxQe7rrpVWh6UWrnEUXUiHCx
X-Received: by 2002:ac5:c76e:0:b0:5f0:2897:6e96 with SMTP id
 71dfb90a1353d-5f1ab6ad8b0mr1690982e0c.19.1797436904647; Wed, 16 Dec 2026
 08:01:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
In-Reply-To: <2026121609-stinging-audio-9594@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 09:01:33 -0700
X-Gm-Features: Aa3M54qq5IDsMjV5-nj5Mez5-tct7hG5Y5C8uskmpAssi16BHCmswyltIa5GpGs
Message-ID: <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Jiri Slaby <jirislaby@kernel.org>, 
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

On Wed, Dec 16, 2026 at 5:52=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Wed, Dec 16, 2026 at 10:45:43AM +0200, Andy Shevchenko wrote:
> > On Tue, Dec 15, 2026 at 07:26:37PM -0700, James Hilliard wrote:
> > > This series combines eight previously posted 8250 submissions and
> > > applies directly to tty-next.
> > >
> > > Patches 1-5 prevent a reused port from calling the previous driver's
> > > divisor or RX trigger handlers and fix baud rate changes on busy
> > > DesignWare UARTs.
> > >
> > > Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
> > > account for dropped input and fall back to PIO if DMA setup fails.
> > >
> > > Patches 9-10 program the Renesas RZ/N1 UART with the length of the
> > > current DMA block, including when the transmit buffer wraps.
> > >
> > > Patch 11 accounts for completed transfers and stops DMA callbacks
> > > from restarting a closing port. Patch 12 lets serial core shut down
> > > OMAP ports on removal so shutdown cannot race the first open.
> > >
> > > Patches 13-15 keep software RS-485 direction changes in sync with
> > > the transmitter across timer expiry, DMA flushes and live changes
> > > to the port configuration.
> > >
> > > Patch 16 blocks late TX starts during shutdown, honors the RS-485
> > > post-send delay and releases the transmit runtime PM reference.
> >
> > It's already like 20 versions of this series and still counting...
> > You need to do something on your side to make sure one of them is
> > kinda stable. Before doing that there is no sense even look into
> > them.
> >
> > FWIW, last 5+ version of the series I just dropped from my mailbox
> > without even looking into them (and yes, I was right to expect more
> > to come).
>
> Yeah, frankly I'm just ignoring these as it seems like nothing is being
> tested locally and they are using us for a CI service for some reason.

I have been testing with local sashiko runs as well, but it doesn't
seem to always match up well with the public version running on the
list, that could be due to different model configurations though.

> Perhaps a LLM gone rogue?

You asked me to combine many of the patches into a single series which
seems to have made the sashiko bot more prone to picking up additional
pre-existing issues in surrounding code. I had kept patches split up before
to narrow the scope of the issues sashiko picks up.

There also seems to have been some change recently which greatly
increased the amount of issues sashiko seems to flag in general so
patches that weren't previously getting flagged all of a sudden started
getting flagged with new issues.

>
> {sigh}
>
> greg k-h
