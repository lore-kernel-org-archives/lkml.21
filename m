Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591460;
	b=RFzTIlyjyXn518iEw5Gs3Y6eOE5wzlNQAlW4E94rhxZu2MEObF1fS0WBA1QXz4Ro15lm
	 h+fiGeRS9OpkzZTjNp6gJMqpl2+96BhJP6guWJIj9FKRSg8tB3nXYeNksYDnQok1fuNpT
	 MXqB/y4swgdk48478DgGcvv6w9OeT9dYrXwVC/oNB1PIXRC8uFPiIRHEu7q5jV5hGsnje
	 RMwb7f4GhdmMZ92hqMFK1nqD3tuYX3abT9d56H12svpRuzs1lw+x9CbYqdhgEmOY789uv
	 1K3VMz2aMK5LF6DZudI10pigz0X8aSTSyfpUJvR+JM8VzgCmEcAr4UBpIUyoxTQL18w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591460;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CSTf2gVb2nW8PWV3e7e/TlDXKdpB9P3HTD6xqKTzSvo=;
	b=jcrMLnrFu09V+5FY5WZimZXtzocy/6+qaxxs82KwzEfwOQeAnXOfIzQLSYSQfrDDaavY
	 F0Lm8ny2wtnvKzx53P0KhVfvWISUGfz1IJxtpacAGCacLuNozEfJrbVWKX+Cb7D7MylaB
	 0ff4q+WrzGxWJcWWvCjkJau77lcMNFbcBnF8lqsGQoMAp9j4RGPLeNzBM2f62rICaLqb5
	 LFne+g2Cfhq6ghd4Pl2/4vClhgv+BixNYOwqGb15Pic/RJ/HXw2gIGwELYumtInD9WKLb
	 4AB/9U56UXtNo9xPybRKv5qcSdmmJdJPi6KUs0NtsPITensR+LSyVry1GkHFmpEyz3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BP/lEKyY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3082E606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BP/lEKyY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5F2D1F00A12
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591459;
	bh=CSTf2gVb2nW8PWV3e7e/TlDXKdpB9P3HTD6xqKTzSvo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BP/lEKyYc5RhaVHjeRd7sq7+p7ovef8dpeCyQAbl3srGQx9gszXLm7JZQRv6/k3ZV
	 W+0TgMaudSEQCaip51q9ILrgg8pHsU9OtCRjvIHqeKiHj2ti2m/rhBzeGHM+jpXzFC
	 mUQDIRbIZoq8hfUQs7d+CNXusBYIQnmm/YOnjlcl5NHchsMMy1zHCAkL5mGAparmwO
	 uOaTqf9fgaf2m7nZgpAHVreeKOJREnNGm18u0pB+qnGyKq+PEaE1/knq3JGYNrnoE5
	 YB4oyrAtiv8WcH30FZrvxot9DTBHt33KQ0M4wqILfEvOkL0ZSGERSWmUBaQcc/1N5U
	 zvqDDMhpRMV/w==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ace304021eso28006331fa.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:10:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHV4kIxlsAyRc5L18WXTfkn0tajmA3hv3YNrxHcKhwINvv8ViiJfb0oyisVZem1r0kk4z3LCA9le5gmb8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCKQjkFXzKKQfTYrTaa19q/PNjaBIJdV4dJymWJ/86zrCbSRNZ
	SpaVntXw2PQqSnnBmlGIor1h/9f4H7NIFX1InCWL+LdZH7TYPcKKcluo3hlaCziox3uhSFadDX2
	HxVHg76LFY1Ex8VitPnCsJfGYiTPg1hw=
X-Received: by 2002:a05:6512:1116:b0:5c3:3a8b:9e8 with SMTP id
 2adb3069b0e04-5c3861d050cmr2057051e87.63.1796591458506; Sun, 06 Dec 2026
 13:10:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206172221.3910807-1-irogers@google.com>
In-Reply-To: <20261206172221.3910807-1-irogers@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 6 Dec 2026 22:10:44 +0100
X-Gmail-Original-Message-ID: <CAD++jL=SqWovFNEjtqeEFjOx3g_1P6fK947swLtJC2O2zV-=Mw@mail.gmail.com>
X-Gm-Features: Aa3M54oPNRUSqkBvcDsKhYfAdUAgiK8PikqK8_na1Ksy_GOLtIf1SxeUWtbIRiQ
Message-ID: <CAD++jL=SqWovFNEjtqeEFjOx3g_1P6fK947swLtJC2O2zV-=Mw@mail.gmail.com>
Subject: Re: [PATCH] power: supply: ab8500_fg: Put kobject and wait for
 release on sysfs exit
To: Ian Rogers <irogers@google.com>
Cc: Sebastian Reichel <sre@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 6:22=E2=80=AFPM Ian Rogers <irogers@google.com> wrot=
e:

> ab8500_fg_sysfs_exit() only called kobject_del(&di->fg_kobject) without
> kobject_put(), leaking the kobject name allocation on unbind, and
> ab8500_fg_ktype lacked a .release callback while struct ab8500_fg is
> devm-allocated. On probe failure or unbind, devm frees struct ab8500_fg
> without waiting for final kobject cleanup (for example under
> CONFIG_DEBUG_KOBJECT_RELEASE=3Dy).
>
> Add a completion-based release callback to ab8500_fg_ktype and call
> kobject_put() followed by wait_for_completion() in ab8500_fg_sysfs_exit()
> and the error path of ab8500_fg_sysfs_init().
>
> Fixes: 13151631b5bd ("ab8500-fg: A8500 fuel gauge driver")
> Signed-off-by: Ian Rogers <irogers@google.com>

Wow, thanks for fixing this so thoroughly Ian!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
