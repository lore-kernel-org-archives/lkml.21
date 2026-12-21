Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797860020;
	b=VePW0jFNtMT2oOVsHbFfSwynWcVn4sSYDJo1yraFZXFdYD3+8TsXUDyN1ASMA/JC2byP
	 sTDK9N9giV0EE5rPhXWLCo2l+rwIZxL7noz/kizeQWItft0xtlQhghAvkcx4nU0fuKoZA
	 2Ze7RuMGkRVerkt7hiYfCb+aplUfv7wyStWTpzSF5k2HQyrne0r3By0z4YPRmVQni4H7h
	 bzW4JavKvN5oZyaOuRhr+sxHKB7qFW0VRD7MkshraUwJsnd31BN/BXzYEpAhTXBWJG+w5
	 TxJHly8/yNTANMlm6WR8FjSQrUCoOhDpxEhjAKnLZwsQyfDxmlGiZPGOTnnyHtFq6hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
	b=OM6IvnaD3LF/KD89PWg6lonUThltX16i6C4SVsxyvz8LGj20Rr9X6+TUQRRbOtNaEZCa
	 uFOekJfR4MBBU7PfA/VY5iAhNvvdUDlcP0hJCpzKPth3rAcwhhaeChf7sTBiAZ+zbRPwL
	 +WdujavqkcQrL2E+Me5oEXz7xErzHCmSI2evMb1xCpZxsOejrVRZY3p2zisCaODjfjlhh
	 pQcjNhBGBTjGOVdFTfdd6q+szJrJgEF+8uTDdjnfjsvNHjpemNJxaA3OETYjNtp77ZzyH
	 gL2XGJo6LBo4h9qH89HNhGHV+tzZ6nZt1KT9FdOdbEjWuJgYlKOJpxTeUfNDpQ/LL0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pl3NzJww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907C4606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 907C4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pl3NzJww
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso14582265e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:33:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797860019; cv=none;
        d=google.com; s=arc-20260327;
        b=UV0DlvDiP0C+8wR/UhvIGMw1PNi+ehdizEv3IdJC1iOW2zvlWnCxFloso4zlhkxfO9
         phAOyb7TOzqTQ4xsKNzuyRydhsPQJICYTgiZcno00G2dGzn7HOH4T0NonDk2WiwOoSkk
         L6HOiP+g8qr6JbBw8sL7N++kxYmqkwmDrGGmsiMEJzKTASbUGALxFB8ko1/8NQl6Kl06
         wJoFa3BYX8L6IyjZuUQax1P//vK9ffq5dztGclfmDJKFKT9BDBBEy9cYFJbRAhP6DHGa
         HNYqElBmcoHzluFw59L8PHR+JyTXbshQJZNRqzurMgzV21yZsR783JCuzr6Cbw1Iz+bG
         Feog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        fh=eiiS31G5XmBfKKrpFRNuof4abDwCOCw5rzzARrEif3M=;
        b=WJS90YkVo61cR5pYX1D2hEfq68mN8L4VU8p/XhRR/9aIgdX7PA2uH32Xif5sPtIYPc
         7y6gIk9vobGKH/3bJONLc0ezNF6nr6bEgOePCMK2j9mJxC37tip9e3vBaLSfV2HenPOG
         2eAvXOGlYSYsM4+oGl36wDQKSjR/1/A7bQzo4dEdgdSGBN/VgsAByqrEMUVTikkujR/f
         f73gDPnXSQyfA2FlyKhoE4K2+XH70Rmb4yQkyBJdptCF745frmAkf0/sX1Kdqum5TLzg
         iC2EdPnf9sHfcJAD/7WF9yUEVplmvSR4eQXYewLLRhKTPtCs2tlGVIWbSiwz9xjtil3Y
         e1aQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860019; x=1798464819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        b=pl3NzJwwKD6RuFPvqni8oVr3vSu6De67ws5HkkTqsnMQl+10bNEdfDitrGut8TG9Dk
         hjpSpquGNAmZZXexajFe7p0dIKwsrqtsOVNRR5cvTWGd4hrBO0nIkzZ7ZfrpIi/nIJVN
         RkcVutcFHQQdLcPcLn9M3Awwb4p66KmJwHH5n1hMRv7TQ2EzI5kWESmPAfQM0NpGvufo
         +Fs75sbABSlcBShEq5n/EDk9gNRpDHAp3lst5uRjFysQsyHEMNyTIADjtTlvfF+at/aA
         wY7GMgcsJQMmxdSl8DpiXq2VVrs/jG/CuMqZfErrtLDrZCaf+OjBLEyuEBHqGSG+J4ED
         NoLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860019; x=1798464819;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        b=b5Z5Zwb7VynOHhhsuLEgpB9dEtIo7KCSbumVxLN6eabk/uEBkiaSZk0CvBQGWaDLcW
         Pa1Unh4lA0SO50hYWeLO0JVDUrUZoJckRU04+8mI2y+zlRl7oT6eUq8XH+UF7/Cc2cOA
         13nowDJr8Kcm30zfHS9Y0B5vY17NjLlsn3iuByQC0vBKdPRLTumShGcq4nryeiscESdY
         adjNfhK9CldM0VnJ9RZ0FjRiav1HHEwPKdAhtUm2gSy+2N6nFC62ym9k+cbwGT8rUQqH
         syqbIQGwI4ffmGdMpp1k559yRoqynyMi71InZWbJ3cTjlu+A0EX2mBgspB5SYRgBMIwf
         r4yA==
X-Forwarded-Encrypted: i=1; AL+hErFMy22A0pc9bVI+F8BIuPn9IE1s9+NGTY5BYxK+Baxi5JYZAl2pWVgIGQJqtItuFJ8L+pEkVdW8uWacKMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/vB6dAVZ6Hk5njMg0FnBbPxArYwuyb6GeIRowssZmQVV6qnHg
	O0Nt1Zfhr32SUcNVc/kRDJZ3FO/Rhe4gasPLv2+qz2Br1Cr5V7xd+INMsod+S4r068+igsR6saQ
	j9INQQVm1vPwz5T/FBns21UcEpAuMfLI=
X-Gm-Gg: AZFdTZfldIhJZoPVMLFef4UvH2bLu3k9Z/X5LE6JttGsaByQTxVmvUYyIb/UKpCvd+B
	iH2uuOe0nCGv9K8wkr08lYRNMrt8AZX/AZ3NC7y+LpE4TGhUpcpRAGTI1dfisbiPoXCZNykUUhb
	pV6Q/wOCqBq/tTWxpHI04XOpgWy7/lJIInUL2e0MflqM/CS8LsWYNVLcZN+2pRHBBzp1wcJxUJ2
	2fSHV37BbaUCd8YZ+M8/gppRzJQA0oV48oEtkNC/V0eRgyeXNGpqJNsteUuJcncE6RyXPwx89hK
	WEHb3xPINZm79y9/0AQgaxLBFbrvEZ3SAtYzCM9ANQLohedyIOD2l03pUSmowEON8xqEqZgNdsN
	ewN+AXLhOSwoZGEkn4EvQrt6tdYvyBve3ICKMW+RxqFCGW10NQfUfvk4gCFTRPs9B36FJTyw8H8
	uJV4jCKQscz9B1iTJIvaLzxU5EuYhax7ve8dBEDcHEhzUzgkhiuEof49fZI31bljHIIDT3MlNnj
	TL7DlCd7TZGbpML6FUhusvN9tjkVenl3cFMVVaK9fwOLudW/HIKAxADwcZiMw==
X-Received: by 2002:a05:600c:4f84:b0:4bd:c354:3892 with SMTP id
 5b1f17b1804b1-4bdc3543c3amr44811005e9.2.1797860018735; Mon, 21 Dec 2026
 05:33:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <CA+V-a8t1ikHenwg4WKdfpr2qFnAmFQzzgawz7BbzqeoYDqMY_w@mail.gmail.com> <fd278aa7-ee1b-441f-b254-2581930e1f03@app.fastmail.com>
In-Reply-To: <fd278aa7-ee1b-441f-b254-2581930e1f03@app.fastmail.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 21 Dec 2026 13:33:10 +0000
X-Gm-Features: Aa3M54rLZokdUY4LlKYrdlieiTkspIei_wCetymKoXtSbxNx_UhQMXaXELQsplM
Message-ID: <CA+V-a8vFhpyhpGf=Y7TVSau5_9c580d-5D3TBshpmetscmWvOA@mail.gmail.com>
Subject: Re: [PATCH v9 0/4] watchdog: rzv2h_wdt: Access WDTDCR through
 CPG/MSSR syscon
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Guenter Roeck <linux@roeck-us.net>, Magnus Damm <magnus.damm@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Wim Van Sebroeck <wim@linux-watchdog.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Fri, Dec 18, 2026 at 3:30=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Prabhakar,
>
> On Wed, Nov 11, 2026 at 11:07=E2=80=AFAM Prabhakar <prabhakar.csengg@gmai=
l.com> wrote:
> > On RZ/T2H and RZ/N2H, the watchdog debug control registers (WDTDCR) are
> > located in the CPG/MSSR SYS block rather than the watchdog register spa=
ce.
> > This series exposes those registers through the CPG/MSSR syscon and upd=
ates
> > the watchdog driver and device trees to use that interface.
>
> That part LGTM.
>
> > Normal start and stop operations use the syscon regmap. Since the watch=
dog
> > restart handler runs in atomic context, the series also adds a lockless=
 CPG
> > helper for restarting the counter. Existing device trees using the sepa=
rate
> > WDTDCR register region remain supported.
>
> Probably it is unsurprising that I am not that thrilled about the
> helper.  Are you sure you need it? According to the comment at [1],
> you can set up your regmap for atomic use (flat or no cache and MMIO
> regmap)?
>
The SYSC regmap is already set up for atomic use (fast_io, no cache,
MMIO), so sleeping isn't the issue. The issue is panic restart:
smp_send_stop() can halt another CPU while it holds the regmap lock in
rzv2h_wdt_start()/rzv2h_wdt_stop(), and the restart handler would then
spin on that lock forever, whatever the lock type. The helper avoids
taking the lock for that single write; normal start and stop still go
through regmap.

A possible panic-restart deadlock looks like this:
1. CPU1 is starting or stopping the watchdog. rzv2h_wdt_start() or
rzv2h_wdt_stop() calls rzt2h_wdt_wdtdcr_count_start() or
_count_stop(). That calls regmap_clear_bits() or regmap_set_bits(),
which acquires the SYSC regmap lock for its read-modify-write.
2. CPU0 panics and begins restarting. On the arm64 machine_restart()
path, it disables interrupts and calls smp_send_stop().
3. CPU1 is stopped while holding the lock. Its execution halts before
it can release the regmap lock.
4. CPU0 runs the watchdog restart handler. If the handler accesses
WDTDCR through regmap, it tries to acquire that same lock and waits
forever. Changing the lock to a raw spinlock does not help: CPU1 still
cannot release it.

regmap_read_poll_timeout_atomic() has the same problem: it calls
regmap_read(), so it can hang on the first read before the polling
timeout is checked. The lockless CPG helper avoids the deadlock by
doing the WDTDCR read and write through direct MMIO callbacks, without
acquiring the regmap lock.

Please correct me if I am misunderstanding.

Cheers,
Prabhakar

> [1] https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/regmap=
.h#L157
>
> Gr{oetje,eeting}s,
>
>                                                 Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds
