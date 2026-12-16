Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411267;
	b=rgVzTvdRsq0RbTrAJHpTxpoEtAaf8ExP7LTpyZes6ApQQ4EuWIGMxJBO1lC9qhpmlpFb
	 ai4Bg+k2HtrQE957nzxirAmLCsYNTOGkEzPxVmUQOGFYXU94zvr+qAzqt9GrTsx97dzs3
	 lA60M0YcqOSjeBs4w+EXVlcMDlwZZYyyd7eXy1JtP5faJW/W0CKiR9V0ANz9hhARzfBsv
	 FkOXCXBbIvT3nERBmu0dpVJKuql1tOFMGWwpTELChz3m3e/4Y+uqltKZH8DO4pdRQp0+i
	 YtKTfTn/yYp51Rfjk2SKIXZdjZeu6TPcS7y1dSX/A22e3Mn78Y1nhMvm+lgfJgO6wzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411267;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OOma7vTTTAR0VEjALYllkv0cjOwyXLoiAA9jOhPG8R8=;
	b=a2kmpyWPckLqlcg+xOgg/kJ2OGd7JDYtp7Q/Q6BP6Hs0T/lXth/8gUzYiLY15a2pFoPJ
	 uHpuMVXJCA5byU4+WtqZUlLI5FvEQEPzS8erzb7I7wp3OGtJ0Wb70jwNn67fS4SnkICHs
	 L3BFekfroUIr38n/cCYuirBOJgRJrmWWiX660PLqCZqJKPsMuMYiH4OpzYgcZ7hyi93gC
	 M7rJ34EjgAO1ZplihniKeII5Kk82J7ZRAhJxFNZ6SN2741kV9R7RXMQkyYS77eMR5QI+/
	 b3qXGWlqOZFCSVXG07IM0A87euQgqQrt2BOZMqvJbsS9sCr26gSICmZqe34O6Yqzaug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+EhFtw1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC48606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+EhFtw1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF8561F01567
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411266;
	bh=OOma7vTTTAR0VEjALYllkv0cjOwyXLoiAA9jOhPG8R8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=O+EhFtw1BWg3fpUIB4nvmgWY/Y2bpp9DvWaeqUH4OqJVKW8Ge8Vam+XCyohS7SU5y
	 xFCOkTb6cFzDsBEo5FUkOxij+7N/u4x9BX9S83ZuGStkU4tfl0fELt4cyhMrcnEHab
	 0qufcJjrf5fSCZVD4hEYggrr3c8WoCTM6OwcYWlE7c6MSrkMmvUhp3UMoEGHRLuUkX
	 hnsXcMJNVFpJScEDb51zNJ+ugZ3se3P9MNBNhYVDj0bfFWuh72n07OK1KtlsWoU27l
	 RpQUJlhW7xX2T61KNqZ3wLXdV7OHm3c8iva3i64QZSFoZwD3fT6lvP3X2oOyZvqWQz
	 DnK7vZy90raNg==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so1105688e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:54:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGwwSwfhARVDhsZz/uWILXQp1FOkEKtEs9qRAMP4HSVNAEoR/i4Op1vZbJSPR4F1zyaRxarfHQpudeUOm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwfmAv5SvWYuhBZkp/fzJSURIm2PpbmtaIRcjbCMbFpbquo7xy
	589VbjAPsIYLyllYJCl8KMk/952dJBhwARyGweyAy7EcXPKHbdoEy2SQGXehL3OtG4yovM5U/ol
	maKUjzvrKNJvHFrNdpkikgCZxp7TZRCE=
X-Received: by 2002:a05:6512:3d86:b0:5c3:a7a7:d896 with SMTP id
 2adb3069b0e04-5c54bfe9e8emr662077e87.44.1797411265726; Wed, 16 Dec 2026
 00:54:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
 <20261214170603.121255-5-gianfranco.mariotti94@gmail.com> <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
In-Reply-To: <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:54:13 +0100
X-Gmail-Original-Message-ID: <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
X-Gm-Features: Aa3M54rZb1QLkP47zb9Qu2QV4BMMUiFM9LavXTtxuc1sxpMqJazZ9pv-SXjS9W4
Message-ID: <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 6:31=E2=80=AFPM Andy Shevchenko
<andy.shevchenko@gmail.com> wrote:
> On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
> <gianfranco.mariotti94@gmail.com> wrote:
> >
> > The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programmabl=
e
> > pull-up / pull-down resistor selection (register 0x0d) and enable
> > control (register 0x0b).
> >
> > Expose both registers in the regmap access tables and wire up the
> > gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
> > PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.
>
> Ah, I don't think this is the right path to go. The proper one is to
> consider this as a pin control + GPIO I believe. We already made a
> mistake with gpio-pca953x to not converting it to pin control at a
> time, and now the burden is much higher.

I think it's OK as long as it doesn't start doing muxing.

Gainfranco: does this GPIO chip support multiplexing around pins?

If not, this should be OK.

Yours,
Linus Walleij
