Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281029;
	b=5T+BSkW69Xh2j+AtJLYhxEFWPabknL8O67RpuhuBQxQu2P5A/itMKkKQtO/9bnFPGGc2
	 WJFVOD+Mt9Eg4Nn7EpdqNeSyfzB3s46/CIX3aG/K3/YqKRmdOZnIo8oDiEHcA1pkaV5QD
	 +C7lo2al4gfchqNY22+HP3ezLfxeOGAB1Nn5wGsIwcOyLF1mjfYSs+jmEPnDPkUtd0wD2
	 JI/bUDPUXLG3XGB6T8ec8ghDAIB9+52tmSxaz31+RWspXFTjP6xWNejnhKQUa1rjyp9UG
	 eMQrVJeTSZXWcajNiSYqphDTVd40m3LA+ITEdvYKz2ih9RApBTIf95Fgc1FnLZnLwNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281029;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oIRO5YWhFNXf/Iif2Yp/RmT636FkpiJ353LO5mSZJfg=;
	b=yaLc5BICDJKiwOlMD4oxhooOCMs6V7hgZYnOSDGr1Kxucmch2d4+gQcOw/qSTmw5qacv
	 rbagC55GIhB/pgl54GbCO4CDlP6X4y2+c5UXC8Srjj2eOdkfGIvsVY2uvfzVEEA2L4gC1
	 kXqQRFOsDc5/IhWaNOYDvMq9qPVUwDhkcH1SLNWA0xjOb+VLJXFiyDxvhmesEy0nMPY3f
	 xHIXqhIdwAvTFRqKy/oWvg12sfxo+fxoz6GnGd8rrD2X0rQFJKTPoNi2FxLIdMdKZUJo6
	 ik53yB0+EVYE6fx6JVTrmMKcjdq3R9Dm0fGuB89e8guU0Tk7jWuA5RLRAE4xGK5/yWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtMJbGHL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0059606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtMJbGHL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81B6A1F0156C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281029;
	bh=oIRO5YWhFNXf/Iif2Yp/RmT636FkpiJ353LO5mSZJfg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YtMJbGHLDAfv0XRgtSwYAd3whzL2bvLQ2Tx8qlXGsegdUHlGoSpf4oufeNQjZTOw2
	 KqyT8fJFn0LZEn9+NyKCcEx4TuqyUV7ry1rdsyu+/IiF/QfOxNAH2PydKhupemBJrh
	 pwjZYWQupDualPb4Zjyu5WNAdpVMV1gpargDqLvNCijl4G1u6zb+tj1xp2KRSRGfs4
	 l1rQ674NpuNXXD6ieqPehouRW/U9Tfuyk2GmXzP1f+EC1DPpjVu16T+Fhsotu7feav
	 ym6daf42HB5jTBeSCIxgX1SwUx94YON+z1v4rYjFpDDRjy2qgwGYixeuuZYqHT+aS1
	 R6wci+aYF0djw==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b5b4497e3bso599171fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:43:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHnvxhCs3c/5JSCxBZFjVQu+Q8YPpLSJt8DkHdA9/uLFo3kIcoQiflx+4d4F3fVaAHKy10nX0ORVvsRs/I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/MsVJFG1JA6cafnF8X7pzGvmcNBea3roUl1WUZLByUsQKA8DJ
	mKMccJ1kbPXQlAYYJrZS2WL2EWn3SXD0nMIrLoJ89uMGCeFbsmQLq4ANqY7d4ry0cAFmmigkk3T
	uJ5WOYzUZd9cWFA/k1BOJ2wUYMpGII7U=
X-Received: by 2002:a05:6512:1192:b0:5c3:384d:e2c4 with SMTP id
 2adb3069b0e04-5c5189d8f2fmr1989787e87.61.1797281028306; Mon, 14 Dec 2026
 12:43:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213093103.176418-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261213093103.176418-1-shanshanzhang711@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:43:35 +0100
X-Gmail-Original-Message-ID: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
X-Gm-Features: Aa3M54qCRp2G05fI0uQCmnLuO35LZbCDbYt5d_AWtFrChGk1opK7kgW5aWeOh9U
Message-ID: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
Subject: Re: [PATCH] gpio: uniphier: Use raw spinlock for register updates
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: brgl@kernel.org, hayashi.kunihiko@socionext.com, mhiramat@kernel.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	yamada.masahiro@socionext.com, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi ShanShan,

thanks for your patch!

On Sun, Dec 13, 2026 at 10:31=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:

> The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
> .irq_set_type(). These callbacks run with the IRQ descriptor raw spin
> lock held. uniphier_gpio_reg_update() then takes priv->lock with
> spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
> an invalid wait context.
>
> Protect register updates with a raw spinlock. The lock only protects
> short MMIO read-modify-write operations, so it is safe in atomic
> context.

Makes sense.

> Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver=
")
>
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Weird newline?

> @@ -62,12 +62,12 @@ static void uniphier_gpio_reg_update(struct uniphier_=
gpio_priv *priv,
>         unsigned long flags;
>         u32 tmp;
>
> -       spin_lock_irqsave(&priv->lock, flags);
> +       raw_spin_lock_irqsave(&priv->lock, flags);
>         tmp =3D readl(priv->regs + reg);
>         tmp &=3D ~mask;
>         tmp |=3D mask & val;
>         writel(tmp, priv->regs + reg);
> -       spin_unlock_irqrestore(&priv->lock, flags);
> +       raw_spin_unlock_irqrestore(&priv->lock, flags);
>  }

Take this opportunity to convert this to a
guard(raw_spinlock_irqsave)(&priv->lock);
using <linux/cleanup.h>.

Yours,
Linus Walleij
