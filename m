Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508838;
	b=zGfWoLjrhs9H2fHwLIWHg6t+v5KtEvAnqP83lHkXPreXMyT1+Z7/t5wla6m1kh8QoTmS
	 fP03Hw5bNl3yaFhHNXzoREdkCo177RIn43PQXA0gRXb2vgYALw+9UEx4Damk51RWmNaYC
	 0ZU7YJErmu3JyNME7ZDEpLoxNaptb1bGuS9PNRGX6qMEhpqx4gmVL+YHe76cQDLWrlo+E
	 ASPfxNlzIm8JSHlQN7ExE32ovUS2edizBEq6Yodg7eOaimGHsn26+WIRikQxjxClRD/4m
	 EtoNow/ByqvOJiJkiqLxkldftY9PeFm7mdwAfyplEmi5rVeV8kQ/2huCqGZH3w+zzZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508838;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jsW7y+9JwcT6M5XqvD58yQ4asjyW1t6jeGT65l7oK88=;
	b=seZPYpgkEMmmmdtjYVafl1nSOfxjgYzLTkPcSwvfuvAOIniXl1ATiUfdf0lADJE6Jr3w
	 Gmqr1upyxmqxdWW5PFFoYI4akFuHm1njbNr1J3nKpPZSs4jBsZ8qHe0jFdyAHmn2Qgfvi
	 d+RI4XbFfTBsEL++6ftb5jwtcnSYhW46im+BZczGjq6TNXwVjCs3xV9mD4D1/sXDy2E5M
	 xYH9+7mjKtQZM0NaZVPaxElWd62w6vBi09EhZyUuEMF3BrcCsHkgm0nwDeVFjUZaaNvhm
	 BnuWqJgwalK4k3GwARkVtwZqJlBHEY+VWS/JgyPTGN4FkentPYNcXY2dKP6/1uNnosg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCwRy0pO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4723606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCwRy0pO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56ACD1F00A14
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508838;
	bh=jsW7y+9JwcT6M5XqvD58yQ4asjyW1t6jeGT65l7oK88=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bCwRy0pOfUlDewblHuka0XzpyJNWXEACDMutB1zr+ZAK7yDvpVLEQ+S6+5fUD1SPX
	 4n53SUJPUIgwbhrNbipA7fsRpuSzZnvvgSsL2rCvMM90ATiZyBEELipFe1j5gN8BBY
	 h8qH221s4B2q4K8UEuMw8SP81nQqkQIFJjXfFEMjoI8PA6XbdBXacP244nhKm8TnUY
	 3jnaCH18dAwp6wnLqNt4muklNQOF4MNASuBxfTiulNqGo/xQ1YDpXPLRyiayHm24jp
	 XORgOalNGKGvdvf+1HvlX0JiObGjH+wpyXh/VHIDOOFA4MHR5nooG4udDoHNjIrxmv
	 NYrX896GCr4Mw==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so14511771fa.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:13:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFisJngORmAPL30rXHuwdKYWW2H/CXIIpmaeWnszRiBI8eGe2EfNyGm+5MPditzyajVGqVM8D2aiMCoxJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoe8vDBb52u3cj9DkXi87upOLdDdx2eSi6Zp/ULjCbM2dBsKdj
	01ZaRVEcOmhjdlQ3iJjlYSYbqmRpTJrhzWFfefwmQjaFTLUKa3lku72dQpH0tkuFh/ZBzqWPpRY
	duvR3SD45Hqe8aR65yQV45q+S2PKG9vY=
X-Received: by 2002:a05:651c:3135:b0:3af:fe52:1b84 with SMTP id
 38308e7fff4ca-3b004430e44mr16510751fa.14.1796508837154; Sat, 05 Dec 2026
 14:13:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126104954.441427-1-alastair@d-silva.org>
In-Reply-To: <20261126104954.441427-1-alastair@d-silva.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:13:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLmViw2Sxan+7YRg0=mc=xs7bk_VqKffOn1B5RfC9mmZNA@mail.gmail.com>
X-Gm-Features: Aa3M54pdzIUYT7nXMOMESifCbIWacFir_zBqh4vqwLMpSjsJQF4rNHnACjW0_m0
Message-ID: <CAD++jLmViw2Sxan+7YRg0=mc=xs7bk_VqKffOn1B5RfC9mmZNA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunxi: Drop unused parameter from sunxi_grp_config_reg()
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Andre Przywara <andre.przywara@arm.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-gpio@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 11:49=E2=80=AFAM Alastair D'Silva <alastair@d-silva=
.org> wrote:

> sunxi_grp_config_reg() takes a pctl parameter that is never used.
> Drop it to match the original signature.
>
> Fixes: 8b367fc08be4 ("pinctrl: sunxi: refactor IRQ register accessors")
> Assisted-by: LLM
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Patch applied as nonurgent fix, dropped LLM tag.

Yours,
Linus Walleij
