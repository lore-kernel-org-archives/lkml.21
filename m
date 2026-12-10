Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911359;
	b=g6WyPwyyEQS32h69In0f8Pp0bDvvlxq1IE/Yh0hlpJCg0Q3UcP7OxMEvE7Vw/DWpoUZH
	 JEJCidcP4EmN1olZwHxyXQPV8ds6g1P77jSmOWZzjFTGuB7KodBIv/eaZGa0yHaexwx9y
	 pG1xzI8D2E8/WlJzkTj2cwoj9YDO3EtDgproRKXMweRfI1IAM2RgKZUKxvERtMx8xWPYi
	 U4lhQBj/y0uCW6z7IhQ77KZnn9vGMl8cjC/ivtqWpbqNsp9fEWt7Jj+PmZPXCxziRlKAZ
	 7F4HR59ZxYCwSMYTAZapt0Pu3q5yETKeEL0brUHyTkP13/E73H65/LDgFqvYl/1WvIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911359;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cn2AKSHNIb2VECaTDnxfWp+KVoM4XmokVvQ56GeIbj8=;
	b=ha+sk7I4jnzdt+YZm789IXBBDgouKguyT67r5WAZDZyH4UR8GYY90KiUDsMWLOHYa+3/
	 +mlJDxRXMmLWJYQdfzbSpcHA87ta48Tp845jKmIkorPzBAxpvsTQubXRsTGnfLGeEdlgf
	 Sk7PXSRArmCPvEF0qM5TJMbnSHsf4jhAIDM6B2pdyJgvuE8Jl1s8KaZYFHk65/vL+CKzn
	 CzgI8NwI+i5LDR7BFmqmT2kuyJzLerzz6uy5cxgDAcPP4R5N/+U+B5UOcQ0ke18irj3Ru
	 g6cl8PFwp2OYpaYc6tSyInuoul5NXxXrDM0DpsFBiDjqEuLMobimQEBhN5xGehfQeYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CStF3OYD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216CA606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CStF3OYD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E12121F00A1C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911358;
	bh=cn2AKSHNIb2VECaTDnxfWp+KVoM4XmokVvQ56GeIbj8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CStF3OYDAitKqoE9TsspWLsFkFCNcGnXWyZyRgCgPB5Mblo3+lc8E9bdF21XST2Xo
	 +HCzDJuL+fuWGlbm1XXCoCiAUpgrkSu5g6BA4a8ojd/YzjK6vfSLrc2BydWM8a6UD9
	 D4nCWFV9SUTD/xG/6P2p8zFcJTcDTH8Uf16Ca+4gt9BaZ2N0RRCcKn1tGbEYw5uEQG
	 ouMA83seG8FbvyNWMaGgyjg1vgyA2xzWzibvIgh++1J8g6zYEKdSdZbBrWIltiGgtc
	 MDLFfOYdRM02B0bHzMlWoHZCeytWXk6J7Y7HOKDc5VOTdSnytVOwKDwn8LnVFGQx/k
	 EcAUZDmg6tmrA==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so1739930e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:02:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFEqSfQ6CxAqcmZ7psg4Qd6nqeGHJsQb3DWNMvID2K/FbGzfHKWUOr6UW36mTI+8/K/oQlYpjsewUBXwL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6JQXZN8AVYMKkJPtu3OG3vwcJn161LtfxnxYCR7zRsJmGu8b1
	5w3WGgsznNkPA0O48i+CL17jPs52h400ubI+rDmOdIZQP0ydWqbnbxKQcHR03+1cPJEENtiHTEh
	4tdHE92IgBNt3Sh/QTkXyiA8rxMW9Py8=
X-Received: by 2002:a05:6512:3a8b:b0:5c3:a2dc:172f with SMTP id
 2adb3069b0e04-5c3b4b2c94bmr1521458e87.14.1796911357681; Thu, 10 Dec 2026
 06:02:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com> <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
In-Reply-To: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:02:24 +0100
X-Gmail-Original-Message-ID: <CAD++jLkKUitToh5x2aiWL=JHZVfdHDJ10XzDDw0bVKd=acER+w@mail.gmail.com>
X-Gm-Features: Aa3M54rd61j3slgSDC6dTSS9j9rlG3x1ZREnrrt0YlR02dYGz9Az0XaepC6fni0
Message-ID: <CAD++jLkKUitToh5x2aiWL=JHZVfdHDJ10XzDDw0bVKd=acER+w@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] pinctrl: renesas: rzg2l: Add RZ/G3L support for
 selecting I3C power source
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 12:36=E2=80=AFPM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:

> The Renesas RZ/G3L I3C pins can be powered at either 1.8V or 1.2V.  The
> pin controller provides a register to select between these two options.
> On RZ/G3L the I3C signals are multiplexed on the P2 port pins.  Update
> the Renesas RZ/G2L pin controller driver to allow selecting the I3C
> power source on RZ/G3L SoC.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>

I suppose Geert will merge this?

Or does it need to absolutely go in with the rest of the series?

Yours,
Linus Walleij
