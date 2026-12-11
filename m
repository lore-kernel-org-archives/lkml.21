Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994414;
	b=iUtUz2+/FoRA+8UeUvU4/oRWtIAzYtebeYUbvo1Y7iZJVi9KJaW1sWU090xCBMWsiGed
	 lvRxbEERqI3QUsZbYmb+3c1yRRRtY3qgfjNN0h1Z5PcSDzDw7DBLwDz9S7YbdoT6Uozzv
	 BzYGPHuHUAKbx0UCnT59HEE55B5NvPTWhffW2BjTWR4F2tKnYbhOdSm0e4+uUMiybayWW
	 vLjekME6TV9/iAHwbwUbpzdYzvv/WvjfECPrhssugiIk+0XHF/skV/J9bvw4lQyxUv62V
	 tiuUWSwDTk8tCw8SghxSmVEGJvmAbYXWOQRfmXhjIYxP5jm39rkkCSfGlWHoGvb//Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994414;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pn5PjOlr3ZZUidU1kBmZZy5UsvgHRkS1XkFyg+H1K3Q=;
	b=0ZjKo8mB2eg/B3zcHrKFEFVgEzh1Le+/YFHIHdtfUQxdNjBeOj4k3/OtOvt7gVaOfP9e
	 nEs/NSMB3hy6T701A3VsCTi0Tuo4Bhv4OnHb0WATTpb3TcxS3vUpPSo8Qo42oY5wcFs4z
	 4oRcPEtUJwpK/IPhp7/SQ4jx59vaiDjrgIye7BswH3x5TOKCaYMqWLXBcgfrrcu03Ldjk
	 OJYNXnDR4lbfnqcFYgmp06aoGZ/b6PZ2H2Noo47HZHCV9jdSsNOr67j+7ctENLblHcZkY
	 KATv3ZV/9B+kfRLnWrCLmWhmX2TSFg2ccEI42rRJBDAMkQ32tjkQ8LD2LG6gRlzuvrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fwN2/U0Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077F3606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwN2/U0Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A36FD1F00A13
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994413;
	bh=pn5PjOlr3ZZUidU1kBmZZy5UsvgHRkS1XkFyg+H1K3Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fwN2/U0QEZmwV8A+65oE7BXVYPKINQes2lRGZFFwt4qWCCkPWfBnMEA9+cPEu6S43
	 rgFWa5tSD5mLAPzU9tT4+KXhws+bLgEwiF8gf/Vhi7KUPsk5c71OG73dkkaBB4RUhE
	 Hz5DY5AeiSQKfMk9aOng3YH/8ktixm2Yyoc3Q89WZ5vzLdasZONpmIjKRWD8IMrJ5J
	 CVnGzniQvlNIK+qEjRRA2aPVhwrT6IsogLo1gwfwEXRoKwvqfRUr2sbjVJtEbvpWE4
	 Xk6haZnwHVqZKr4nnBSI76eyo86AWQR8u5AvNHjtJltfU5Yr1uCwM59VoWidjnZ6Cm
	 0X0T8tAX7FwkQ==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be4fea434bso533302e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:06:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFBJEJ0BBLdhtyl+Xp1opvkd/98/LVWC4ocliqN4ZiQaUqHLfOJTu8QeTUlCuFWnDuvCDjlrGuS/n6FknE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaq4IoNC7iWsqKUydp+2LW0UcOXBtTpjPDodC8cDTHusVbS2pZ
	ug+ttQXKKpNVKKscpwXbhawsVLoSX1MksPZNMv7VLUv76k4l1vLMLbAjFjiw+e5D4E4kHH6zeMx
	yNIl+Yj3Qz5VdmwJhciVqmPvMuwFCq/w=
X-Received: by 2002:a05:6512:3d26:b0:5c3:98ac:329f with SMTP id
 2adb3069b0e04-5c50a84ad1bmr336660e87.0.1796994412466; Fri, 11 Dec 2026
 05:06:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211090257.3110337-1-alastair@d-silva.org>
In-Reply-To: <20261211090257.3110337-1-alastair@d-silva.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:06:38 +0100
X-Gmail-Original-Message-ID: <CAD++jLkxmt-S3oaZA9dY=WeAm6wrhe0pBD67xHg9Pwio5tQchQ@mail.gmail.com>
X-Gm-Features: Aa3M54oCBitlwbiPjXHsXWuxIQQDufbzUdLpiSbhJt_LhhgggSPpug-6ScFb57c
Message-ID: <CAD++jLkxmt-S3oaZA9dY=WeAm6wrhe0pBD67xHg9Pwio5tQchQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunxi: use new disabled mux value on NCAT3 controllers
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:03=E2=80=AFAM Alastair D'Silva <alastair@d-silva=
.org> wrote:

> NCAT3 pin controllers (such as Allwinner A733) use 0xf
> (SUN4I_FUNC_DISABLED_NEW) as the reset pin mux value, matching NCAT2.
>
> sunxi_pinctrl_irq_request_resources() only checks
> SUNXI_PINCTRL_NCAT2_REG_LAYOUT when selecting disabled_mux. On NCAT3,
> it compares against SUN4I_FUNC_DISABLED_OLD (0x7), leaves reset pins
> disabled, and fails gpiochip_lock_as_irq() with -ENODEV.
>
> Check SUNXI_PINCTRL_NCAT3_REG_LAYOUT alongside
> SUNXI_PINCTRL_NCAT2_REG_LAYOUT so reset pins switch to GPIO input
> before locking as IRQs.
>
> Fixes: 3fa025dfe1e7 ("pinctrl: sunxi: support A733 generation MMIO regist=
er layout")
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Patch applied for fixes.

Yours,
Linus Walleij
