Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912954;
	b=sRn/HQtb01I9jQwH0n4lw/8JqaGnBHCu+rHIGuyZ8Jf40JSut/WL7Ck1NTIuRCZ3TvxL
	 DPNifpikD1rL5Eo/iIc7DIyfXyjDCBZq/wp2OReXwFYPkvmSA71VSu7zlusjLJvj1hs2u
	 GsJoiN9D9n9gsVzqQ+dZD2EKHJnxBB51Fod+0OoZXO6EnfTRmGUgMflae2dlKS9hm76ez
	 o9Pyc80AeOxGhvXMf3H8pQO1tjWvvszXLxdcQzJGJ+vc8AGofwrArj09mj6gqwT7BOS/D
	 /9K8sglTSV4T1BbOv0+IlB77fIYVCDXTXbypPi4uE2IeG3U+VPDVF+bC+gyYRbInwYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912954;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IZWx/wAklS03XfoLBextvSu1V+hQJNbqC9J9BQ1BFUg=;
	b=GZm6+qNnxhEImYdJnmFMvnueUnZNdQhQ8/BcDd8+K8pBStUALD+b0EmXNfeY1i5qbhPX
	 vqBKJWNRLDMtAQ9uoU27DQCiZRgh1FUeAqmY1SDZrZix3Ycdk4mb9Vm0lgyhRk03UYk6c
	 FZ/mQm0D42WmyZL69wYuC7uG6J2ZmWQnxtGUt2TTw+7ly+hyGgfiS8REajWhhdJ/6/o9P
	 CfT3iOW9Yz+hZOaaxT3vbwPPJCQ+i8swYJ27JK/gMl0Y9UvL74hT4rPxFOAiKfHQGV8Lf
	 8xC9PdA87Gw55IXdL+2stmVd8zGKs0oDy15wswArFFGerSKk4R+nUxevPDhPtUtcoNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1fmmwJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78D9606A680
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1fmmwJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40AD11F00A1B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912954;
	bh=IZWx/wAklS03XfoLBextvSu1V+hQJNbqC9J9BQ1BFUg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=E1fmmwJZZMwdIPWrzmM734kxz2e/Ky6JoW9rd6LYM6CW7IbtIuIxdGm9A38cUvA00
	 d93pI5e298gYd1zg/KCiLx7j3ofgT7vMsiWOXRqcQN6oNa8FhL9a1sSBTPmL6rg97x
	 GCUXkfGaZmRZgV6VNmcP7/DJeFmmEt7ry9hjzAsODzHvSu4o5u763lGY7jfGx7vIug
	 65AlojC0UUdBMJHAjfXFZHwn9upSNzaQX+yhf8CyPr4lBIQcIs3QNUmaoJXDlJ5SW0
	 4QwY3+JOMFgMluBqfu+CIRVcFcVqLM7IsDIY1xmKKcIEcGEdk3Uax85hSoX/XttE8N
	 uWGdY0P39PhPQ==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so2586518e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:29:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFtJZLKB0FR21Mdn9So/lKn4hjHa7nYPJjhI8TC+uBs1hxzUbU07+GnuAwnIPlV6PJM62XrcQu5Pp3iZUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfA2BYnMtYQgEK4mOj86XamkHnshd4GA7rmJj/vHvCTvncxYcE
	9P1k3DL7s+7qlRi54Vb/fTAWDq5ddzrcaOn8zDLU96jXmHXNBboHQSR4ZWlyLaAiJ4Vrs3wjBRo
	CXNi64A6JDfUF8yMIEUqlfPmRCm5jjQ4=
X-Received: by 2002:a05:6512:2383:b0:5c3:8fd0:4b24 with SMTP id
 2adb3069b0e04-5c3b4c3c0d0mr1671039e87.35.1796912953084; Thu, 10 Dec 2026
 06:29:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-0-81d35c9ba246@gmail.com>
 <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-5-81d35c9ba246@gmail.com>
 <CAD++jL=C7qZhWJRsdDiPWGKJms=x4jr-D2P4boNUdyuu75J7Ng@mail.gmail.com> <CAHp75VdRjBwW69nQToTXA-8BKGFnqNN5nTYKMisRO44AbCQA1g@mail.gmail.com>
In-Reply-To: <CAHp75VdRjBwW69nQToTXA-8BKGFnqNN5nTYKMisRO44AbCQA1g@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:29:01 +0100
X-Gmail-Original-Message-ID: <CAD++jLmdqDyXgVRHNRrdLdJ8jSeUiif=6R=AcV0caUL6DpyGmw@mail.gmail.com>
X-Gm-Features: Aa3M54rK9kHo5NfirV7uTq0epggDYPgMPr-I_3rBwEruA_rAumIlkdwHrCT3N_A
Message-ID: <CAD++jLmdqDyXgVRHNRrdLdJ8jSeUiif=6R=AcV0caUL6DpyGmw@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] pinctrl: upboard: add device id INTC1055 &
 INTC1057 & INTC105E based UP boards support
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Gary Wang <is0124@gmail.com>, Andy Shevchenko <andy@kernel.org>, 
	Thomas Richard <thomas.richard@bootlin.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 12:25=E2=80=AFPM Andy Shevchenko
<andy.shevchenko@gmail.com> wrote:
> On Sun, Dec 6, 2026 at 12:12=E2=80=AFAM Linus Walleij <linusw@kernel.org>=
 wrote:
> > On Thu, Nov 26, 2026 at 4:10=E2=80=AFPM Gary Wang <is0124@gmail.com> wr=
ote:
> >
> > > Add support "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
> > > "UP Squared i12","UP 7000" and I2C/PWM/UART/SPI pins mapping data.
> > >
> > > Signed-off-by: Gary Wang <is0124@gmail.com>
> >
> > This is in series with Intel patches so I hope Andy can pick this one
> > too.
>
> I can do it, but they are not under Intel realm, it's related to
> specific CPLD on the UP boards which are not made by Intel. TBH, I
> prefer not to mix it, I picked up Intel stuff already, though.

OK I applied this patch 5/5 separately.

Yours,
Linus Walleij
