Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.217.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796415135;
	b=xWKV7VNhsdZQ1702GlyMupmCV5nTJgTb6SC1y/E7C09lr7tGgJl4S6XRswD7gtrjZ915
	 mHsb17nt3IYo84yy+9Gua39xLdMmiCoFMTLvwsCiQQOcv19IbugPorH9mwCwEIp6Z8S2O
	 kghaQ0BEJ+8sa5Jd7F2haKvWpVmDb4tPqZewvHKdF1FO3lm+KBnHSWMxgMpAi7oQOLoB6
	 /4NUm+ZQa0HiKqAmL/OzSb9xE9UQH3/5K0ZRfi0QZ6fLeLBFvc5qwJzliJSryJr8Ji+7/
	 YdLkNIwMjPg6jKdVwJnGYr625BGXkqqfbJwPZFy7R+ouiailcLpKqDltSmS+h5OVawQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=htZnuk20ZaC2s3xUX+J7QBzAfMSMIf1m1Uk836/GsOc=;
	b=fz6cuiDfJtuyBAtYOx9AsleWmUbyJnv7VhSUvCX1Qk8l/nwb2y3pmeuU6a93Ofxo9VLN
	 jYIyYOE8Y6rv1O1+ETWm3zpYEouWRR00/DCl3UZ9pG3tzUoRPiZy4L5m7LyVm94qr/Pla
	 O7u9W004dE3bHDxzTnAF11c14NSojAM72xbj/RZ/42G9ciP+iAc4Trlz2Cyk6YkpMgURg
	 xOiUbsdEmf6nB8rKp7c3dV+KpeebazYVSGLYh1bRzXFZ1T11zXNg70z/8iOM26NaDaFJR
	 lEX/nEMKocA3HlsaGIk1bFRBT3nBQMQ9euJZZGVL9XTBNIYXYEr5Ys78NHuWzCQUahA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scVA5aM7;
	arc=fail smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA61606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA61606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scVA5aM7
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7d65662077cso735778137.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:12:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796415134; cv=none;
        d=google.com; s=arc-20260327;
        b=Vh1rXWenqgCn3aYI1vF7hfICCvnb0xsIwj6caKDCOpLtt5kOcdahj4285WbQU787j4
         nFAOKgXVoi3dTwAWTF1DItUbkMIS55CJ+VTrwKHEKhJsSdHGe4LLVriDE2vTteYxQBV6
         /wAvDqavQfJhnu4o70x7vxowbC5QcUPi1RshSVTjUmgpTlCo49ZRnnPzfuaOeHDWb7iW
         YoQi6zk6wMZoATpKtcGVCKjJ0SO4jk0WVAlGu0z2+PywSIG1BTTK1a6A4AONndOLQ438
         O6ZOSSqsvRgKNAUF87Cp6rqWhJeLkr4NRKPQmcW21/czlLOR2fbxSxtZF+PRhr7eMEkx
         mYtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=htZnuk20ZaC2s3xUX+J7QBzAfMSMIf1m1Uk836/GsOc=;
        fh=JPg2UVCC7Fqg9x84seZs+L417a9uQhotn6nJHHfB4sI=;
        b=jvTizYNr2+pKuxe/h2NFq2dzjcnuS0K9NnZnWJhbJ8ajVuUyUNx9Fvz16n8P1uzUpQ
         rTd/670nRB01QqOJyC4LdHr7NY5+MClYFNHCfFV/aYWAZkdXtxLS/KGuojCoXKUq7VCH
         1GsXFzCKWdnfhoTets5Vi+POLHxjTPdKib+e87KTMiuxMNmLVurlAWO+Z0IXfVJxXn0M
         KJMLTnN87+/gvGCaPVqrjd/DwU0u5GkizLGXOfVWq7thzx1LoUFOGFqAdT4werb8f0jf
         wsjdYUXgUoWrisHdhIitRh3x5TAyti3Lq2FX5E18a+ZSwkyvUK8tpS5w6YRqnfvXtmid
         7ETA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796415134; x=1797019934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=htZnuk20ZaC2s3xUX+J7QBzAfMSMIf1m1Uk836/GsOc=;
        b=scVA5aM7c4ErUTGbw9mJpcY81Ao0uiMGOkyIcfDaMWT8JwpcFZ8njdvhgkLE2LTeYc
         odasM38XlzKDi8GjTa97Ra3wJJRbqPhULxAYY+hhYgmk1oxrNqCK0UB9VCuVNyFtSMQN
         +zNblqDgC6MU7LZiOnjcYq78R56WxfK8TqU/zvj7ippUboX+pNKvmtGhqJ1+ANNZGPzh
         wyhsLZ9c69mHaTiskgwAs5VAxuqdHRfF6sNzn7P9XYyAVnz8Pi+Ux66ma/2fxb/gMVNL
         5cqlBBSt3QRM6aAIeUcd8WPl3aygOcxi/5KhFgS59HM1IfGOnsNwlcdCFxJDGjshT42G
         x1Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415134; x=1797019934;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=htZnuk20ZaC2s3xUX+J7QBzAfMSMIf1m1Uk836/GsOc=;
        b=GzPH6e1JT+f4zahdsJHBPIebRc43uTKhom1N8GqFq4yqbyepNQiuuZix/nkqFVeG1W
         fCqA6raKkyiT1oAZR4lEAuprnvU9sicnp9sKykL6nbKKNX/kDg2cjfNG/jpBKdtyDMdL
         nc3ttgWUMANmU/M4OOoprfHeYn7yIbfTl3vuu1f1OfI9Y25eSNgwRKcGW6uShr3d7kx7
         GYjSbP9hpWiOlIzqy9tTWQdVsPDXdJhn1pJUiKG65nmOZBZq7B0HveFMFZ3qsy7GdrK1
         y2mhqkFz5nbBWzynXBZq5pfyWeRNkqbVT4T81pW0+hTNWXmSqR6WvFhz8oImDBxOTkVl
         48uw==
X-Forwarded-Encrypted: i=1; AL+hErG1uokaOO5HLw6XWeEZE4YuAUhtEoQuxLBJXeFFeF5jfNd3JkPnYzfCYM/f232dhaPVU3UsAR4hyg1dyss=@vger.kernel.org
X-Gm-Message-State: APuU4Z8czPP2jpWFwwId6s8ch2/eEpCm2ok/LV7O2O7MVCeAJPsuVLz5
	seR3N9wAElidQtP2o/MViXPqiOFecJF/ZWaeuhXf1Uk0EXpIkZZSAbTvd5JrpUvKieBEYOa7V6D
	7zYY7OhduwRnqDgTrphjKJ4orSrx0lHY=
X-Gm-Gg: AZFdTZcasaoD28PTgm4pR8zLtbJFvzveTJIOc/oJ/4qgvXUhDLp4QH2XJhuq3qrjx3P
	oY9reuyD76AGXEzruBbi3n1DhMVKsDeGwR59dQB7bZ9s8tSp+4UnlO5E1DGfwK04ClIHWDWL2je
	oX9XQSV9rOcNuQpn5/ylTDRTCbDi0WI7QOb3LBC3UyBIKYGPDdugS2988E83cPZBIt5aVAfOUUU
	60hY0xr+at6Br5fCxvxAjpXEyqloM0vtkkG1P+C65plQFZRWwsfEd5sDrVCq3py631ykWy9hM7N
	PGlvFlbS7CLVIQrbhqKp3cxzBol3zVH+lQw1cXTCaWBZ/Qr6JZh8TwabEghUvy3B6xUeI5wpTZN
	tRMaxd83pxmrsANWExWku63yxi8wQvckahD/ecotBmJ2zSXLh/Tz10eQXYLm5K9n9osmZZpzAuq
	mUN8m5HZS3mfVVi2rxAMVLkXYe3516hQ3QCBkIMBtBjcDnptCNCnluELdZs/tIL6d06UOZiu6PH
	IxGfx0h5RR/qJDfFnkcNKw9A5vtxTE=
X-Received: by 2002:a05:6102:4408:b0:7da:c675:10cc with SMTP id
 ada2fe7eead31-7daec7ea5b5mr3057312137.21.1796415134289; Fri, 04 Dec 2026
 12:12:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-submit-serial-8250-mid-rx-lock-v1-v2-1-7c773895f58d@gmail.com>
 <2026120446-unmanaged-divinely-cd16@gregkh>
In-Reply-To: <2026120446-unmanaged-divinely-cd16@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 4 Dec 2026 13:12:03 -0700
X-Gm-Features: Aa3M54r8QrjR4atcmRw72Ro-Myw62nRFJiGsvuhmz0_ROSHiFtHcRRMbSIzHXo0
Message-ID: <CADvTj4o4CRQBqARWaJXT6GeDXzUSeZ4z3VUgXSHNTYsPrm-W5g@mail.gmail.com>
Subject: Re: [PATCH v2] serial: 8250_mid: lock RX DMA timeout flushing
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
	Andy Shevchenko <andy@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Raul E Rangel <rrangel@chromium.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:07=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> <snip>
>
> Wait, why are you sending multiple patches for 8250 that are NOT in a
> series?  What order are you expecting me to apply these in?

I posted them separately because the two series that build on them
need different fixes. These independent patches actually do not
depend on each other and can be applied in any order.

The series that depend on them however do require their listed
dependencies to be applied first.

>
> Here's how they look in my mbox:
>
>    1 N T Dec 04 James Hilliard  (2.4K) [PATCH v2] serial: 8250_mid: lock =
RX DMA timeout flushing
>    6 N T Dec 04 James Hilliard  (3.5K) [PATCH v2] serial: 8250: release t=
he transmit PM reference on shutdown
>    8 N T Dec 04 James Hilliard  (2.1K) [PATCH v3] serial: 8250: calculate=
 TX length before preparing DMA flow control
>   10 N T Dec 04 James Hilliard  (1.6K) [PATCH v2] serial: 8250: account f=
or partial receive DMA delivery to TTY
>   12 N T Dec 04 James Hilliard  (2.1K) [PATCH v2] serial: 8250: check DMA=
 channel configuration errors
>   13 N T Dec 04 James Hilliard  (7.2K) [PATCH v2] serial: 8250: prevent D=
MA callbacks from restarting a closing port
>   15 N T Dec 04 James Hilliard  (2.7K) [PATCH v2] serial: 8250: clear RX =
trigger callbacks when removing a port
>   18 N T Dec 04 James Hilliard  (6.5K) [PATCH v5] serial: 8250_dw: preser=
ve BUSY-safe fractional divisor programming
>
> What's the odds that's the correct order?  (hint, not likely....)

The order in your mbox works. I checked the posted patches against
tty-next, and any order gives the same result. It's the two later
series that need some of these fixes first: DMA cancellation [0] uses
six of them, and H616/A523 [1] uses the DW divisor and RX trigger
callback fixes.

[0] https://lore.kernel.org/r/20261204-submit-serial-8250-dma-cancel-v1-v14=
-0-b691fec8097d@gmail.com/
[1] https://lore.kernel.org/r/20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb=
4f79635@gmail.com/

> Please send these as patch series.  Think about the reciever of your
> patches please.

I didn't think the individual patches needed an ordering note, since
none of the eight conflicts with or depends on another.

In general when I'm sending patches where there are dependencies
or ordering requirements those will appear in the b4 metadata as
prerequisites and/or in a cover letter or patch notes.

I didn't put the 8 patches in a series because I didn't want to imply
that they depended on each other or imply that they needed to be
reviewed/applied together or in a specific order.

The two series that do depend on the independent patches
explicitly list their requirements.

>
> greg k-h
