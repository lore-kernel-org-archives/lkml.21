Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291730;
	b=Bm9Ty1WIaRJLznMuZ8xGwRCNQXUmMaYzdEeT0FbuwNP6xw/pg2TwY4C+6YxPmcg/YWrW
	 Avmobo5UrRfScOZO65QL1KdYNkvJTXajyPJrPsnxwKDP6Aw5a/HtlDz8cHwMxGSDZFz1n
	 Kxsy2lj731v1s/rtHD7Fv4Gu2JLTqOp0l19GugBTysS0J8JXUabmh0PuDH+maZMK8Vacg
	 kY9jIwja4HNn2pv8l6d0wbYLRJ955GRiNKrR8t1Ffgid7zwgySNZDSsBuyCtKGBj1S5Kp
	 /VKQr/IlRVmcUcM2UfKUfqkmDaECm3sbEY4M6jHfbE45PvClnW3MQ+lMiENdd850Lww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291730;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9l5Vq/+42GZX0yFDQFFS655EkgZZaErmJmwhgNnb9No=;
	b=M+7ns34euoDd2uY718ZeYE+shh8niHJOuPnq27BufKJXdY9OrqZ/SL+HTeOJ8Wzy726C
	 8LyEjW+eErtju5RcGflpTWhZlIzF0y6ZRsYMWXkoLJuX5tpedSPvWrWbK8nxbKZUfzwrV
	 NdwXTlhG7nWkALQITmRdVEZB3zcbL9be2e2IVz24uzESEpj0eCdXQWvL2nG1s+XlMvOqL
	 ekft/msnTBlTgSwyD5EM4EppONn3VtgmAf+ADv9VhfxbVgcHDiO7+/+RIteIK7zNhagF1
	 KePaCNxCaBVD7h3S1eOAECaTOjAaZ8hT4Cf9nqry8xrfaDrEl5o5u+RaAQIAx6iyvlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oj2Rkf2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3F2606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oj2Rkf2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B8F81F000DA
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798291730;
	bh=9l5Vq/+42GZX0yFDQFFS655EkgZZaErmJmwhgNnb9No=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Oj2Rkf2WGflhnT1G0w3AVhKMVid/Danak07p83kMfL9MZvWz/pwKmZrxjcHt7GUo8
	 KjQ/6HnCxMeATMmRNpJKr8JXcWh0o6MXs2yYpA1pQnBPW6HTsIrmVJwjbCEerLMLcq
	 Iq3dfm0mWK5Mxr09U+gwGLuEyvmbsOatv+YbMzUmGLcvo9qz0mO/BaUljAbX7yJpZl
	 qU/fEm7sv//PrbHSWqVE8nnM4DVnEs/dGE8pzs7nzVsM5/EMG2A/vwgScOnlDauzqS
	 KrA/gME15zBSQDTOeT6H2rwAB5Ze1uKv90Q89+gKJ65V3pjy66aCNQ0MqxEFLuD907
	 0Fg3clM9ZTY8Q==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c5c37147b6so2343209e87.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:28:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGvcLaPqPdUYQRXKkuI9wZK9LgoeuLT78Y3o4c4GN378Irs9j7sFMG4vJTBPuTuMKvJlD5T7jWriC0PuXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLsYMTh01QmkGAZQrWQYRPP9ojF2npltfPG2p8VB8Lll9an0Z1
	FV7IYZmlx/8cn8p7SDVsRiKHCxBDlwBSs+cOwUmDtMDvqcJj74GssKqZ2pXT//V384cW9r5W254
	sSjQQPQ18YFR/O9+Hid4eRGYM18zcy8U=
X-Received: by 2002:a05:6512:3c9d:b0:5c4:fead:5f44 with SMTP id
 2adb3069b0e04-5c5a4013623mr3362815e87.57.1798291728995; Sat, 26 Dec 2026
 05:28:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-arm-lazy-preempt-v1-1-979aa0a0a7e3@kernel.org>
In-Reply-To: <20261224-arm-lazy-preempt-v1-1-979aa0a0a7e3@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 26 Dec 2026 14:28:36 +0100
X-Gmail-Original-Message-ID: <CAD++jLm0nWCBT898LJe45mZj212ereC8Aq42CxcoKAgsnbthhw@mail.gmail.com>
X-Gm-Features: Aa3M54qerit4A-9cMcrBzOlQrdeV4jSGdi_IXA7XTN4Io7j7Go4qJw8hgXQBKg4
Message-ID: <CAD++jLm0nWCBT898LJe45mZj212ereC8Aq42CxcoKAgsnbthhw@mail.gmail.com>
Subject: Re: [PATCH] clocksource/drivers/sh_cmt: Start CMT1 early on R-Mobile A1
To: Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Russell King <rmk+kernel@armlinux.org.uk>, soc@lists.linux.dev
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-renesas-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 6:20=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:

> On R-Mobile A1 both the CMT and TMU drivers register at subsys_initcall()
> time. With PROVE_LOCKING enabled, boot hangs in the RCU Tasks self-test
> at core_initcall() time. The first grace period can sleep for HZ / 10
> ticks to recheck runnable tasks, but no timer interrupt can wake it up.
>
> Enabling lazy preemption on ARM exposes this with the default preemption
> model. Full preemption already triggered the same hang.
>
> Set up CMT1 in the always-on C5 domain from timer_probe(). Register
> the clock event at early_initcall() time so that the delays between
> register writes use the calibrated delay loop. Reuse the running timer
> when the platform driver probes and attaches to the power domain.
>
> Fixes: f5b2b08e7157 ("ARM: 9529/1: enable PREEMPT_LAZY")
> Reported-by: Geert Uytterhoeven <geert@linux-m68k.org>
> Closes: https://lore.kernel.org/CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42r=
P4izMTwddA@mail.gmail.com/

Forget about this one, I sent a v2 in a series with other Renesas
fixes.

The idea to initialize timers at subsystem init time seems to be
confined to three Renesas timers and frankly I consider this
a bug.

Yours,
Linus Walleij
