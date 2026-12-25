Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193861;
	b=EgCtp4AVCzDPCMQgIbGWEI9s1r0Uaku+iQ/Cr5lV4jr8qFXN2o2kGQm7ttEwJ06u0LgU
	 alJ5rPNOOtRG4bIb+cQeP4CyILfmygFZ764VYPZFE/uqNFYoy2Foc45C6sCO5Wj0W4mqd
	 5wOqP/R1TInjQqNF/e4RvR+t3oncPQmDp3EPCa8cL68goCpbITmbUw64mFmVPvNkU0kdu
	 WS3e82EstvTUTcCof3m1i8WmsRwRHp4vPnKfxzQVT+5kcqAAsMXxc4yhjvarulQUPj2fE
	 6crFK5pfDsfOrCg8oUlxAVt3+bHP3Sciw64uhGNuHbYqe07vP6T8tWzzyxAekHChvuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193861;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vhtcH+R0HcYc5PspXtx+ArK4Mb7Vj/b2N5UzEW1NMcA=;
	b=zOjx7owdFioukWR7n1Bp9JO316/vBh6w8bDc7fnRKmhwkC00BB/voiHMj4jdN+Zc2B/E
	 eD4XgooUKd3U0e2L+pAoomCiu1v+y+EU3bC6JaXpw5AyW4YWYt6IRAngP534GeIcYVpam
	 HNVa+7vj2r9S+f/3Nukw1DqG3nvpcWDDPM1Okgk52JpZf999PdwviYkM2KbqFuYDXq2fX
	 F5awVwTO4XsAPmquSPYFoO2puLSHeJjwnVSHlSnHpM9vh4KJqui1UuTdzLPhF7zEfaNYR
	 f9adanRA0NbvocdxNomlGPNvdFfUSBfLO7yaAXYgKWB90BHDUQ2+VtqtkCBNoc/R9fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEsKCcpz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947FC606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEsKCcpz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C5D01F000DA
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798193861;
	bh=vhtcH+R0HcYc5PspXtx+ArK4Mb7Vj/b2N5UzEW1NMcA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aEsKCcpzff8KAHBNCVkSxI0nHkDTAFotYFmSQdKUh2FkAzfoMmc+5ndCepSSG1Qqk
	 R3QxwTMhAjRZbglaG8NuDLINEPo9TQoey+1QPISzawd0oGhsadM7P5R0uHTBwWXSxr
	 jwOQJtgxuNyQt5NCU8tuCen3ys8+pJFrvDnuMuhfElMVVAb/lzmhauHgmRwFEZ5Of+
	 WJS+SaJjhpCMzq/+L17R8HbhJr/1p2MY0X4SO5bHxlhvgw8ZB7R4cLWwkC1B9DUi5W
	 3mNFiUVNR+mrQcqyHxWVJJB5rr+tqo2iWMLbHA9j4B34KVc83drJ5A6p5kJ4e8nypG
	 iojvgY1vrdBLw==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3c48b25e077so16294771fa.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:17:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFSSLrd4FDS/viD0Z88gDqY6JH/eYVHiGzrvsuhyIJ3CW53LMmC4fiJZIA1+jZgaQ5WrVNvy2olEJ/taho=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpTUjjpQOJjZTZeCnYXmU3y3S8PTwhYXyE6gq/j7KA2koXQF4U
	oxc8vTaOHTMWeCFdgRpcVIsklOQ1gCcC0zvW+BMK7ifIxa7Y11jsvp7sAPfyGLFeYTIlU2XsTwb
	TxCCLmVWfhukZECm4X5DUiQ2sPyog2EI=
X-Received: by 2002:a2e:be0e:0:b0:3bc:9194:2fdb with SMTP id
 38308e7fff4ca-3c2552e050dmr28583621fa.29.1798193859858; Fri, 25 Dec 2026
 02:17:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224102310.1983759-1-luciano@lucianonery.dev>
In-Reply-To: <20261224102310.1983759-1-luciano@lucianonery.dev>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 25 Dec 2026 11:17:27 +0100
X-Gmail-Original-Message-ID: <CAD++jLnH_-FHg2bPo9qkwffCj0Kz5KmWHTmVTi=hkNKTaiYKdA@mail.gmail.com>
X-Gm-Features: Aa3M54qEPqEGrOAbjCtezYDZd4vYU-YWxA_wQQQAfxJUB_whUlq-fJWVyfmcI6Y
Message-ID: <CAD++jLnH_-FHg2bPo9qkwffCj0Kz5KmWHTmVTi=hkNKTaiYKdA@mail.gmail.com>
Subject: Re: [PATCH] Input: isa1200 - accept a missing "pwms" property
To: Luciano Nery <luciano@lucianonery.dev>
Cc: dmitry.torokhov@gmail.com, clamor95@gmail.com, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luciano,

thanks for your patch!

On Thu, Dec 24, 2026 at 11:23=E2=80=AFAM Luciano Nery <luciano@lucianonery.=
dev> wrote:

> The binding allows a device that has a clock and "imagis,period-ns"
> instead of a PWM, and ste-ux500-samsung-janice.dts and
> ste-ux500-samsung-gavini.dts describe the chip that way. The driver
> handles this case by treating -ENODEV and -EINVAL from devm_pwm_get() as
> "no PWM", but on a device tree node without "pwms" the PWM core returns
> -ENOENT, so probe fails whenever CONFIG_PWM is enabled:
>
>   isa1200 0-0049: error -2: getting PWM
>
> With CONFIG_PWM disabled the stub returns -ENODEV and probe succeeds.
> u8500_defconfig leaves CONFIG_PWM off, but multi_v7_defconfig turns it
> on.
>
> Treat -ENOENT as "no PWM" as well.
>
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Sonnet 5.6 subagents.
>
> Tested in QEMU with i2c-stub and a device tree node that has a clock and
> no "pwms": the driver fails to probe without this change, and binds and
> registers its input device with it. Not tested on real hardware.
>
> Fixes: 8fc62e1d7429 ("Input: isa1200 - new driver for Imagis ISA1200")
> Cc: stable@vger.kernel.org

Aw skip that stable tag, it's not *that* important...

> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>

> -               if (err =3D=3D -ENODEV || err =3D=3D -EINVAL)
> +               if (err =3D=3D -ENODEV || err =3D=3D -EINVAL || err =3D=
=3D -ENOENT)

Readers of the code will not understand this. Add a single line of comment
above the if-clause like this:

/* All these conditions mean: PWM is not available */

With that fixed:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
