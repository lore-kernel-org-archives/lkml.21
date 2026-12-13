Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185839;
	b=WETNBip+EoB6n5LZe2Kaiws4wXzp9kevLE5S0srq278M0W2s8H72X2iwmWfgEUoC5x4B
	 Zn3K0yEtDOHhdkuAVYKTK6buNLzt3H+rnV7C4HvrNaEQp25lFmgeJNyIgGWU64g3WFHkH
	 aambdCM/ghPNormG/8OwsunVMCZCL9dn+oCQs3iNRyBomKC2X+K8zoUfvNv9eyGjwAdhc
	 tt14uwWuZcpxkKf3QqzItTmebmynJPVl3jQdY3FjIjHLwJ++x3xcni7cf4uK7E0F8RxGV
	 a17GSxLhacp7US6RQxSZGq5Omkdi5HVNf1RZfmeoN4JzTOO0JP0YD2uzaRtPMQV959A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185839;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pTcUzVUabxHF1baf1WC9SPewouWpvFe/4cM3AXIHHOI=;
	b=BSqfvxEV4Ly7WPB+rWBmCr2h3f87L4/7WqSjWwHTZQYxY7GbQwWE4eqSthYaqrCeQ8z1
	 uTFQCFhgfA2ZSVWanIA9R8lnu/Q6p93eJu1ZwH/3hfyqOQ7Uy43vgEu8ZhnLw/KkTYrqP
	 JE52uCdUwzz7qN6p8j4k/52uPqa8wPcUk/81/tpWlwyjYYNfbFfBdCEDBV233dVx761BW
	 IseHOSbjwyWSyaGDuidrlUDRjjX9AUhvRqc1tcFHIi2x9um9xlt7zXkxyR6/0fd4xoN9H
	 Lft4TNk+I8C5thR2GBd9hI6PzquYfwgLMyv4rbnVVkTcuxITfme0bZVWa/9M26hgfXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L6KQ/NPK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2E6606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6KQ/NPK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5051F01571
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185839;
	bh=pTcUzVUabxHF1baf1WC9SPewouWpvFe/4cM3AXIHHOI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=L6KQ/NPKWKBy1WNg5IDpC/7AOFBQz7crv3Yh7TtAXJJoFjU6AZHz2DQGA67yqpnGZ
	 of2HSMEptCVlmZDqzg2HvGIqi++eiX0HSPkE077KHA7Z24fp3NoLpnJpUbq4tgZmaD
	 LZt1+QNqvvPBEHYoMugNTI5MSBoYGiDMUnfV9bGMCnWnmNlNyuQlvILK9htfIwfQpr
	 bYczZlSry4MgQ9/s+z4IjwmHj8IBiuN6D2ktrzSF8ynKNjPMCsVU+7PO8bB86X19Aa
	 +yTYiU0LNVeCJnWAG9Y24XbPVj9pkwLPipC9r7Vzfn9egY4ms1tS0PehdubULN7o7z
	 BDD1zRe1HatJg==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c50f64df7fso1364817e87.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:17:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGZpP8E2rvQEKTtM8MCCzooZvFhXzJXr8G0zhSMY2z5XBevEgV7EXa4DSMcPNC/nsDQyWoJyPDMe8Bp5W4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFV8dOcgT92T6FZYOP0hV+Rh70quAqE6P6tfperQrt47RcKFFF4
	gdWNpy7DNwMs0ddFjOLzVFKm1iiAzpBy7UmtybuJ+9jcpqHzqw26u+ZqSiPEsdsPFWScHGfVxwH
	W94GU9BJmqKDaf8lDaWsrdFg0QvSb2Ng=
X-Received: by 2002:a05:6512:31c7:b0:5c3:a38e:cb12 with SMTP id
 2adb3069b0e04-5c51891eba5mr892813e87.21.1797185838083; Sun, 13 Dec 2026
 10:17:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com> <20261211135659.1610084-2-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261211135659.1610084-2-dario.binacchi@amarulasolutions.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 19:17:06 +0100
X-Gmail-Original-Message-ID: <CAD++jLkg2bea7dO05erVET+ex4toj21d1NTog8miMfPS4JL0Bg@mail.gmail.com>
X-Gm-Features: Aa3M54pW_o0Bj4YHSh0HxpqhgWPcmpADbJUS3NqD-9ZHPN_B8_0WZoya7Rg8-zU
Message-ID: <CAD++jLkg2bea7dO05erVET+ex4toj21d1NTog8miMfPS4JL0Bg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] drm/panel: synaptics-r63353: Fix the reset GPIO polarity
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Maxime Ripard <mripard@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
	simon.holesch@bshg.com, Bartosz Golaszewski <brgl@kernel.org>, David Airlie <airlied@gmail.com>, 
	Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Simona Vetter <simona@ffwll.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:57=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:

> The reset line of the panel is active low, but the driver sets the
> GPIO to 0 to hold the panel in reset and to 1 to release it, so it
> only works with a device tree that declares the line as active high.
>
> Invert the values, so that 1 asserts the reset, and add a polarity
> quirk to gpiolib-of for the existing device trees.
>
> Fixes: 2e87bad7cd33 ("drm/panel: Add Synaptics R63353 panel driver")
> Reported-by: Maxime Ripard <mripard@kernel.org>
> Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Patch applied.

It didn't apply to drm-misc-fixes so I applied it to drm-misc-next
which I guess was intended, since that is where it applies.

Yours,
Linus Walleij
