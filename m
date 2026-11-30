Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997981;
	b=z5Xl7X/svBrqWfgdl9CUyLn2sZYoEZvjLcpAav83TvNB5R9xxCqAOTK8s7OJmTh0HyVW
	 ak8jM3bc3WKg6Q6arIIOriP43fRrkKpA7Z2jf1RokUqr+Vz222lHm3ytyYMCrRqLshWU9
	 vQtn/81dZCAPOmOmxPnii/dBcoHR4EzB9tFBrL7nzH4FfAPvvCg+kIOS2BEuu8MC34J9H
	 rvfJEAGRS5wG2eDgpgiSNJu6LBCdVI0O+dlfK/6j4+FFJCvCmtAqqX21ezOqIy3HK49V6
	 UvIe2Z4yXi2ESPOmBdp1jgJyGv3gZvfJ64S8aZjxO+5OmEL/BLZoE+nZ98FqXHuSu0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997981;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7CGCnfLbLc3PJbYesLfa6ioroDTk6j24bG8gIGwnftI=;
	b=OaMYpwEsNAScZX4I8BdHScT54MHiQfSXTNuwMM+T0UhZJhaBljpZ8VpZ/OFA/91SKx6A
	 GrTSOCfnU4VntuNU1fB58Xgjt+FKPkCoP5UZ2Czq5iHsxwTX9bbyxkD+TSqIs+mrYeBGP
	 FdfRlvvg4GNRTiKskuDiD5dnUD4Ik1bGEQv8667lrVNLwnoi+ci3PGDtZMMiVv4/hSN/b
	 AV2nOeldrYuSRam4C4Ke5rkPXe1raePNQ6ktSoxlFP5KL8Xby//Z1PGSUy1y9gKG9Nznw
	 +x11v9qrfd7KNU9+xWI1xyBVdkPfUCGAqN2Y2hSXZF6B/eQ6O+4byQZwoX+AI5UtZDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jtocdfq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEA2606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jtocdfq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 388231F0089A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997980;
	bh=7CGCnfLbLc3PJbYesLfa6ioroDTk6j24bG8gIGwnftI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Jtocdfq0rUSr7BVPMCO9AZtR0Mf+FtKpFXDcwH5tzRCAL3JV7FXsmdHO+PrvmjwVX
	 0d5G/aTiSfT199o/wkKMFZJ4DXkhFdcxqcA8QGjM6+Fizfnog6VcebgMP8H2NsNGLo
	 Xe/DWEcW3ZXew01yKWeOIN7ENaxBhO6uFhcmf/isQv+27AQcCxD6qOaeswUYUzzd+6
	 N9qZ3gwTl4GpF9Fqs9fxDWZSR97+3xiYtEwYWPpnj6GH62LdwoeY+9dFL5F8B0gbrD
	 5nlcKT7fx5fjmUq2DnDX7uYVObyAhYqCRW73nBZbfgoA+vbkP/Q1f88Xn5lG9WoGwg
	 y4Ry60Srf5VoA==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3adf9b1f5aeso92204131fa.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:19:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHrrcbTntm/p35Uq8AFW4qTdc4rHOIceaksNph+fr4fQRkU/neaIqD0V0M55TTp1Wx+r5MV4Ssk0NEBiZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VS9/e/AMY4QOYZtEWrZjZgPF5bC2NuPd1Ke7cIvjXA5fVsXzc
	J0hJ0RNBKq1wWCRiO0F1ZXnWLDhBWgANrTctBQRkRS9Xo2YSx8Ovv0GEHHbSva8c6FM3Y+6SM5J
	bZV/ZV92MB3n2WaRF7oeYijb01rpZBoA=
X-Received: by 2002:a05:6512:3f03:b0:5c1:4b7a:958a with SMTP id
 2adb3069b0e04-5c1bc838c7emr7825425e87.7.1795997979003; Sun, 29 Nov 2026
 16:19:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118070259.2557570-1-dean@sellers.id.au>
In-Reply-To: <20261118070259.2557570-1-dean@sellers.id.au>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 01:19:26 +0100
X-Gmail-Original-Message-ID: <CAD++jL=0A8GBo99rpb8XFJ9M7tgJ8Znkfq9gsfsrh-vihjKdeg@mail.gmail.com>
X-Gm-Features: Aa3M54ogygIcJcYNssaUuAxr6Jz0G9HGgA83zhDQQdvKbTLFXcsCQuccQ2apTP0
Message-ID: <CAD++jL=0A8GBo99rpb8XFJ9M7tgJ8Znkfq9gsfsrh-vihjKdeg@mail.gmail.com>
Subject: Re: [PATCH 0/2] pinctrl: sx150x: OSCIO fix and block register transfers
To: Dean Sellers <dean@sellers.id.au>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 8:03=E2=80=AFAM Dean Sellers <dean@sellers.id.au> w=
rote:

> Two changes to the SX150x driver, from bring-up of an SX1509Q-based
> board.
>
> Patch 1 stops sx150x_gpio_oscio_set() from writing the whole of
> RegClock. That write set the fOSC source in RegClock[6:5] to 00, which
> the datasheet documents as disabling the LED driver, keypad engine and
> debouncer.
>
> Patch 2 moves 16- and 32-bit registers in one i2c block transfer on the
> 789 models, relying on the register auto-increment that RegMisc[1]
> enables by default. This halves the number of transfers on the
> interrupt path.
>
> Testing: these were developed and tested on an SX1509Q on a 5.15-based
> kernel. I no longer have access to that hardware, so the versions here,
> rebased onto pinctrl devel, are compile-tested only (x86_64
> allmodconfig, W=3D1). Any testing on SX1508/SX1509 hardware would be
> welcome.

Patches applied because no comments and look good!

Yours,
Linus Walleij
