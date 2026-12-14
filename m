Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280775;
	b=PTF9DYhdqav/NDvlTAgKzqFFb0tNHLfr753inx15jFYOeHWV7FgyD6EELHWb0ahkkgCJ
	 t7Jiqh8EyQUszN0LPT436UR3d8MAP/OFgJkNV6nfgGhuYGtrBUmrzENooEe2O1RJh9BIt
	 Py+WgyNOva0oPVzvbVrgfyEztEQFuCJg76OdaLZmIkBCyg0FmLLlPv1M/aIbrRr35a7AS
	 vQY+HjOAnDlJIyLcBqjq3PqqSwU0b0FQtOedd8U+/gsioXHbdrh8QztqGZCWHf607CH2u
	 isz44rX+pF9AfPOreZ5cRdD3VCau3I8KREq6ALgGMMpm1n4cev9K6tMqLUfBA8nEEWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280775;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3PBuUpwPEXCsfCGSP6JPHI8S1r3ggmqAlbOAevV4t8w=;
	b=3UzTwDQGRApGa7A8w2jA08/9Qn1FU0T6tGwfO9VXRGqyWFslfM5qmmaVIQ/yrjycpcBt
	 yOlxa0EmjcJZ65yaCxncYY+X1OYcCGVblvl1Qh5j8JmqzycQQO93j1EpzQxIsW1RqX1TB
	 TV7TPgbfZbuIQO9amuW+IwcbARGBHn+VOjLgGl6DVoKdGKQfqMD2ffRAfVxRXDnUFqcEi
	 j7AnoSlax4nt8qTuDxWkcoFCGsm66BJYsUFwedZK5i/EIpsl6oGZcnsHM7s/9uDfzf8px
	 NQ1D6+XOiggD0Fm7HPP80E/O2Fe9De6zbyAGpZriGnTOZuPnxXRQdphsQnMOgkUA8VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIGYspZD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF580606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIGYspZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BE1E1F01566
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280775;
	bh=3PBuUpwPEXCsfCGSP6JPHI8S1r3ggmqAlbOAevV4t8w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BIGYspZDoP2iKY2goy9T0A3OopBc14rCvFzK6u5gwTHmHZeS0phFIan0IH0OG0WtY
	 dPS9j5Pn66sjTk/qf5G1hwwm8CF0n6OCIZMD0cRCtGL9FjeWS7xPWuPeftSsglgIx+
	 jmEL38gMGD3JT1vIe2k8bS5+e1Iz+KjuOJj7r9PrL9CBByLe10Ejcph3T7RwvnPTEn
	 HqOSApripsjPrV+cF+6vnCDtsXOhkJeUQESbTU6t3/DKQ2MJlVT1LPUlBnh4kmwvMC
	 2tjFw1v2Ntfdgx+WBe1keNIhS0VwTMPzCgE/ye2Fj/Y92udLw5WM02eedK+Ud2fk8I
	 yYWaT+biKOVjQ==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so3144251e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:39:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFuqsugGh/p0FS7uS0kxZDxHLLK3D3IjCNIqXdt6fuSYDEaZm02ZhCJY3dS9eP+H9hcQ81E0UI7y7K/VkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR8c1fskFdD4SuB6gPg5S4OfvjEal1IxSzqLuKfJewkvO65Hf6
	+Ayf+zyChrvAL5GmX3tWROyEgODxpyDGOQdQjkluYFOwkAcjrsBF+h+xz4iorOABXchJG5Tl28c
	2P2+k4N2bVrhUYKDOi3iDjg5PBCOEYSs=
X-Received: by 2002:a05:6512:114a:b0:5c3:a76e:cbd with SMTP id
 2adb3069b0e04-5c53f0c4448mr51165e87.61.1797280774370; Mon, 14 Dec 2026
 12:39:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-stub-devm_mux_state_get_from_np-v1-1-3e85df1e4b49@analog.com>
 <CAD++jLmhkx_n2bnuVwUDtW4ZyiXc_5GZRbup3juZ52uFNh8Zgw@mail.gmail.com> <ax7nkn6SiEsz9P5W@analog.com>
In-Reply-To: <ax7nkn6SiEsz9P5W@analog.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:39:21 +0100
X-Gmail-Original-Message-ID: <CAD++jLkdUKaoQCLvSRwXuWe9_r5pX+QO6O5Nq12+S+v3yTCxtw@mail.gmail.com>
X-Gm-Features: Aa3M54pkH_y6C5GzC4jyTh_Cu746Lbu2goUkx8U7k9seX7pwT09wq0T2aPD3gF0
Message-ID: <CAD++jLkdUKaoQCLvSRwXuWe9_r5pX+QO6O5Nq12+S+v3yTCxtw@mail.gmail.com>
Subject: Re: [PATCH] mux: consumer: define stub for devm_mux_state_get_from_np()
To: =?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
Cc: Fabio Forni <development@redaril.me>, Peter Rosin <peda@lysator.liu.se>, 
	Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 7:58=E2=80=AFPM Alvin =C5=A0ipraga <alvin.sipraga@a=
nalog.com> wrote:

> That said, it seems Peter is not too active in accepting mux changes
> these days, so it could take some time. But this is a very minor issue
> so it can certainly wait.

The current mail list storm (nothing to do with this patch, caused by
AI-fuelled fixes) isn't exactly decreasing the load either.

I think I could use a co-maintainer? Peter, do you need assistance?
(Not nominating myself!)

Yours,
Linus Walleij
