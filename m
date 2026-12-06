Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590986;
	b=rzOxDvMTRcslR1cTvu5U3W6FfQa5Ke3umuwVHbXjeHtoysQgjwzwoSWpvYvNbNqOyyhg
	 CbCzA6ytubq7ZTeolknQcVfiACSLCFiC4oOXZExZY4UZI6MGme3B6ZdVStoT0AudJHCpy
	 ka0FYzY1lzjqlObpWgH+dmHa0XHQOg2+cngXejka4BApxJIAEm/DR7f4GyonKXMVRWKdG
	 t1vf9szJ7MQOrmpJBNFjMTMh9bmH5uho0DxJ8xU+aKbEOEWs+IcitUDXxDhTevQ10BouH
	 Vt0BRe/Ld+YIqcN7k/2eS3WR9Hn1Grj05n2Y+dLmzD+3Wl6JZAdCx8JblvlMqWfM7jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590986;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QMkd2Btx4ue+A2cNPgAtBxDSxsKrI5IxxfdWSw+fpAM=;
	b=eVA5wM7HKUPPSjujdW9aFLzKsCm8+mEGS5zpae831zqpUQJeAqNXHGJceUJVJCVGNVHT
	 yVFDp+bMfvK9ORuPDa0zLiNTL6V2TeMq2dD6IyBWOPISnPZq1HDzqcwGIhebP4bPgsn2Z
	 Ooy8SRcGqh62qKV4JVHI9nBKhdnWcV2YG52BAeNVEpJlCYzUHcK58buujdro46qDLC6G2
	 kkM740YLIxuaW/a6HEjlyC2QdR5d1NRxfIEno5ZZezMIqi8cv5IuTwZ0vbwGhClzYJlFv
	 kViSr2s6Y4CZ2muzrMy3p3t/PeirPj/UZyYzN6I1p8MCRlaUON9mzBzjp5JVRV03jlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS2BMr3n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58571606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS2BMr3n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C75AF1F00A1B
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796590985;
	bh=QMkd2Btx4ue+A2cNPgAtBxDSxsKrI5IxxfdWSw+fpAM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fS2BMr3n+42Ky/Gr/soUH9AEhBR2Qc7C3LBMsmffcnJ+g0xnRMgpK+SnWLw4yIqLO
	 Ftz6NLgZWPdYh/S+7w/sVjvuresUgMi/IrNMveJKy4OOhA4B7NHc/O4yNlW89sJ7yh
	 bH5S7cAU5O0pDGDD/fEGnK0sQjFNdSvKdg82Uhuf26+7Fqnq/c+Ux6pd+x1SsWeqUN
	 2ir7iGL6XKtytbldS4kxLe+CAdecTFMvnDFunN9o93Z0MwjFVO2FpkRV0paCjb94VK
	 1Q5ocT9htsPm7ETSXIn5XO22/SniHtM9bl0xAwQ/DYEzmCRO2X6DXbiW1w4ARwiL2+
	 BakuHhXekofvg==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c126f80426so2450936e87.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:03:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHnsZVqnLKd1KubOJuAJatiwHejkGJBAOEOplJRq0VTS+K8tdPFk+EtyZN70wEDuKBl7Ou1iO+htIJZqOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQckwjAd8Pw/i+eabw5jY5jarsLaiBr+Zn/dkLcqy9140fC95W
	E2YRv9FexkHqy1easqDfhnC/krg2m7LOA4R0NkphLoRL0yXzvQ7gWyvueYbSS3ojCs6qRRnLlef
	r0tbifF1rZGXZC+HgoWrK5cs0rtsqO0Q=
X-Received: by 2002:a05:6512:3e1c:b0:5c3:5bd9:4b70 with SMTP id
 2adb3069b0e04-5c3861a0274mr2008002e87.62.1796590984553; Sun, 06 Dec 2026
 13:03:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-2-wafgo01@gmail.com>
In-Reply-To: <20261206193528.136838-2-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 6 Dec 2026 22:02:52 +0100
X-Gmail-Original-Message-ID: <CAD++jLmh_8hYnM+3xvJ4_4ee-Ga8SkuT9S7OYb5tHvEE_R2fkw@mail.gmail.com>
X-Gm-Features: Aa3M54r-PENbrp4vfo-VmUiM4UJbZETRNLviTDwEy4MYcVCi-px_5utThD4MJes
Message-ID: <CAD++jLmh_8hYnM+3xvJ4_4ee-Ga8SkuT9S7OYb5tHvEE_R2fkw@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 8:35=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> wr=
ote:

> BCM47622 has the same timer/watchdog block as BCM4908 but a larger
> register window (0x100 instead of 0x4c), so it cannot fall back to
> brcm,bcm4908-twd.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Looks reasonable to me!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
