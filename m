Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072979;
	b=qoalell2YXxP1xuhrmegvxr++egK9yFYBiVDFIV2FkM2R5bFg/wz6bhCWWD7FI6xn835
	 Dat4jrKjl9fzAS3L8BNlPIGebk9Ee7IoXUP7Wnkhoi/Hu80/zIwexz0ND9HF2tAGCzKP3
	 x8eQs3+gf83xai5Huh5XiMaVOxpi9i8L8xAiRssFCMnFYdX3QD206Az9IugPBldzxJ8BK
	 mAS3RB+sE9EvWeAYSap8ZqJ5zv923zhBYXK6vyIad/Ij3bC55ZV4jGQaR5E5aBNhshXpd
	 GG9uZAW82XCwQiFsMYKe8irTrzCVGWR9SK01o6raetewUAf5xJ+tNUJcm1DfxYQuj/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072979;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0XDo/y4IHKlvsfR2+bQ4x0fd21eO1wYvx60UxzLCdYM=;
	b=2sRZaC4xdYLhJsD0MV1Pr/zcwO2WPFhSi66gXBSiIhUM4jDo2Z5xS9XMjJZelgnzuBWx
	 vhrmDSKxIVBB+DMOcNIUQOxs75l0Nevxpim/9A2BZKpBp5x6JnQZXJ0uzx4YpfIiiQFrB
	 KpBRbdlrU5kYsTjvepGzicY5pOM3661ciPYr+c/DsA7RGgM/UycWH+Y4Mf7DRam2Ax+ov
	 vWRaBryzZg+cHuRiVtUbSqs5Vr/RE5OQI8Htc1bn1OJcBrxR4T//oq2bQ6ROHjmkjFQWX
	 joh9hcrd3sLUd+8foUxOeMv93uppMqs6XqkrUvciILDSsuRYyGDX98psM9Q6YcFDBJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaCU3MYT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476E3606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaCU3MYT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2E931F000C1
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:09:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072978;
	bh=0XDo/y4IHKlvsfR2+bQ4x0fd21eO1wYvx60UxzLCdYM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WaCU3MYToyAY6S59jJE0uRwNVprN7Vwx9uFd5OYgPYdNYsmbKkKbXW214mbF5ngZi
	 /d/B0xdOjie5bem4b/fZNfr5E266rNtM2Xhi3iyt+2FjcDyoHx8tHAjr0mQWTBKw/M
	 6Xa3uy8WLbBayrZ5CXrgptH/Pg1aNAbxrRaYLlxHNXB2zbSSydyJb4A7GKBr1F75Oq
	 YbTv+276HdoHcCldX0/lVdl0jtEwf8t1p8mmUWIUCO0Y17VkiN0RfcI5pyVF/EsU+l
	 tsB9Kb2CQ4kuiDx/5mjWOYssQ7/JObyvP97t6RJZGFd7sdqBYvzYTqaG4b0FpjEU6t
	 0ApJpaMDPiFUw==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3afa1c39d76so56455551fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:09:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFRjj8R3F5JA8BzECSMy8dRC/BRHRHhLuqpRXDtxBt0BgL3M7bOHHKI3jbuRc5yvZHtondgQjNK21CNNMA=@vger.kernel.org
X-Gm-Message-State: APuU4Z91awdCV7ZKNSqVARFWuHpWAgzI+dOosZ+0bZMOoq8BuuE7yG67
	zIm9um2Xh+lfK/SW6E1M5EyaRoFdIaenZWQW5QyJ3etunTgDY5vPLbdSb6fzpPnyKcg4SSNZMSw
	SuxoLOsUDsjLYnvTfBVl4RXFPQEmlJY0=
X-Received: by 2002:a05:6512:304a:b0:5be:4d35:c4c1 with SMTP id
 2adb3069b0e04-5c1bc844ba8mr10186884e87.12.1796072977680; Mon, 30 Nov 2026
 13:09:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126154529.1599568-1-alexander.sverdlin@siemens.com>
In-Reply-To: <20261126154529.1599568-1-alexander.sverdlin@siemens.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:09:24 +0100
X-Gmail-Original-Message-ID: <CAD++jLnq9=9Ft0y0ZQzMdv5-pJ6vHtagz+TjKita5NBYKmGp-A@mail.gmail.com>
X-Gm-Features: Aa3M54rEkcmqaGCcA9mglWkG2Ftt_CoI1zqwJRXLdrksiROHyiZqbjn4P822dr4
Message-ID: <CAD++jLnq9=9Ft0y0ZQzMdv5-pJ6vHtagz+TjKita5NBYKmGp-A@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] pinctrl: single: follow-up fixes from review
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>
Cc: linux-gpio@vger.kernel.org, Tony Lindgren <tony@atomide.com>, 
	Haojian Zhuang <haojian.zhuang@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Lee Jones <lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 4:45=E2=80=AFPM A. Sverdlin
<alexander.sverdlin@siemens.com> wrote:

> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
>
> These are follow-ups to commit ad2093840ca3 ("pinctrl: single: don't leak
> group/function tables on consumer re-probe") in pinctrl/for-next, which
> this series is based on. All three issues were found in code review
> (partly while reviewing Lee's recent pinctrl-single series [1]). None of
> them was reproduced, so the series is compile-tested only (W=3D1, ARM).

Patches applied because they look good.

Yours,
Linus Walleij
