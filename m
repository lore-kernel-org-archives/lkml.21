Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122059;
	b=HLtrCWL40ez5fdL8dPbe3LkNcz9JF0w7LtPouzf2/HOC9mXMrammYXZ2Qyrc1C3zVyU6
	 lBgLjiljzTCC19GgNlT35ieNMrtquRW0aNO27HQSGyyZYo5apmdAIcOn91kK3PZBHrFNh
	 IWf7bg6+4A9L4i7yBrhPQLCmsXYTBI27XH9Bkw/Te+sDnO6Mk8UxoKj+WUENvFAMEK5Hg
	 pBpquwjucD8edyywqne09JVRs2US8eh5ulpoCoh0gQlPKpoxrLxNoGsdqxi96Hse7NqTi
	 LfV5lEh+8J6ruRvLJ4JqnOIXfStIv8b4XrUkrsCvAF4GHBj2zHhS+Wb+JKFor8GGiag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122059;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Co626y0PHcMb8ydI5JPzBCEHUV3e47xNeU1E0sZN9rg=;
	b=zoLCQZzeiwpcOShP9oKW0ZtBdXztD7TyguI94L97z6q72RkVUwYyD3sVDsOenU+jOzzW
	 MZZaVjchABVORyJkxhVopjpkNNTWY93tdtprkGMUhXt9sP50s1MwV3BnlXnkHjxcKSEyd
	 bpOllgrHflddOWB6cg0j5o7Cj3bz+EJDftGwt20s/gYnJ75Np8nBMFXmrpPecaNW7LOK6
	 jR2VptE8Vd9Up0eiDMLVdaCDE0L2u0CImIkPMUDMXBNRDRsXLWmDk3x/TgotF8ou40ecY
	 pJV6BOJm0Mxp75fA2wuISnGm8RVppO+7TWWLB0gQoWuOnys7+heZbiASvB25hIgvFlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhL6hVpF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00085606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhL6hVpF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E1EA1F00919
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122058;
	bh=Co626y0PHcMb8ydI5JPzBCEHUV3e47xNeU1E0sZN9rg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nhL6hVpFGjTxINNYghHJoPG8YZQMK5nJtI7y4FF9Fru/IqnzF7heMXfQrS8RGYUGS
	 UW8neVfx4JGcWbLgV9n2aNajssLj88xGGq21AhsQnp8dSNdPbzvQ9hTDvCpV9R5gjC
	 xZnE+S88eu+wAFcLRAi1apkRd7hrO3faYaWy9f7K4uSnJBS8Xwd+hHREOxycpDcZbN
	 +QPN3vGOUMlTiKLmaAVWKQS8RZYRkTtmwkXcl3SOAVQ6je+uoTGAV8CtYvRzOa5tuF
	 hLjgkKdHvdTblqEnB2DCKC9g/4GM7QZ7Zv8HNevZBIhzVS9SUxfchYj6Gbiax+75lj
	 4pUBoTXQWDjLg==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c14f3dab66so11220910e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:47:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH7qtzxrzkMByxkBHaiR8BhL9ntD+vdMxaDL1m4wtFgfvEeTGX0YqCJo0sEv3Qv10OSTIBEEZilCLya0Vc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/kdxPPOYE1tXcTr/IzqdmoUtNDjUuvgBG/c+nin906VsnvJWr
	ZVLl4q+KqN7PnLldQhgI/81r6HEFIncBGkbVLBtXiRusxL5CtGqDTp2jzWa5bgca+F4qt7bbCgg
	6w6gPjhTrFIjjT0DdFDuzS+GsPmDAcOI=
X-Received: by 2002:a05:6512:1192:b0:5c1:a96d:911e with SMTP id
 2adb3069b0e04-5c1b79fccd9mr9685183e87.5.1796122057340; Tue, 01 Dec 2026
 02:47:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com>
In-Reply-To: <20261124215048.42074-1-pmazzini@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 11:47:23 +0100
X-Gmail-Original-Message-ID: <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
X-Gm-Features: Aa3M54qcw2-vCfq_73jfD-2-GPI5LM1E-E9Q1epY9fKeEXb64Jm00xnDdcx7vW4
Message-ID: <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 10:51=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.com>=
 wrote:

> The DT pinctrl helper numbers the IRQ banks from PA, even when PA has
> none. The A523 got a DT interrupt for its unimplemented PA bank to work
> around that, the A733 would need the same, and on both PK is written
> past the end of irq_array.
>
> Number the IRQ banks like the static drivers do, with irq_bank_map for
> the A523 and A733, and drop the PA interrupt from the binding and the
> A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
> made-up interrupt.

Patches 1+2 applied for pinctrl fixes.

Yours,
Linus Walleij
