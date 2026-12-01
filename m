Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131793;
	b=ke1mScytm2OEtbWTHwHl21t8q8aDqUluSOLyBWVCtsTxX6xhfDGXN0kYcEXsjayR1h9L
	 DhZhMlmGfmHUoOJQMBNtTFpbIuoGzDiN5/d7h+dA2pss+DkmUn6/rbInL7n+Nmdj77BgR
	 Py3423lYC+PRpxE/3S66XgFnfTr9zAEGc8e1n2iKV3Xb4yI6MS3CUm4YbfHekKr9KFKxP
	 uLn+OaV+LjTPlTpMZqBrWGm9W33H7QC+Qh2RfZiq5ps0Xpc39StBHsXgXLkUcFxfZZhKo
	 tprgmOqyFa/hgIcsAuelJDXi1nujACJkR7polyvX4EqHCwRTI/jhKr1wHuvEA96YuqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131793;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p+kEgZfHAgZ1N+Hh8T979lksWVDqvEjJ9F+yQLqXFSY=;
	b=zBWLX4HaomG4i0OUvZpbxw41o7pjLRXVR1y1JWwp1ajx8TD06xMyAgpHJg732YIokoGs
	 QYkTKkaidhbJcGLDWOajdeNwBG3188AP2ijKCpzfbgv7LIfY2oRHNe2/xgsrrT0LiVG8p
	 UNLq+5tfsz+JEZY/lNkDzqW0hG7LHvY3YrfhhRNDv9/QARsrEwKIO+LZB49jKd13+nOQd
	 SiKDmEdnMrGf/UDXYdi2LpF5SB7NnLJqFhRWnEE4849Z66CGeUJV+AP/HRMvtAPsi7zgw
	 gRQD3AWI13y/Te6lz2NdhaEpdlHqM1EVZBS+uiSU3IaGZGxlfK2PrC/eBsbsyG3i5Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=advge2gI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B60606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=advge2gI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854621F0089C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131793;
	bh=p+kEgZfHAgZ1N+Hh8T979lksWVDqvEjJ9F+yQLqXFSY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=advge2gIUtgBsqwkpvpPuPGjKClhjZ9ZFddUysMOBb5ijj1vpmEc85TVUm6A0xguN
	 sRIN+dB3zviLFKIQ6Xke6AOlC8sR1y0C7uZMxsf7dwCWcGjf7WkFdi/n4pO3nJnnlP
	 xZ5JrFhp+v4Q4iaID9tcLOs1j6eVGg/vUtZW+mAXg8F2wnCupBpu+GeNLdKkOwURRB
	 +9ut8cI70vtQMdfG8ZAvdoLdmchqRAu7iotwikGO75Kx9hKogeyHAHUwGZNPxidKrV
	 I4d2J28uh9dMQSejLTiX/BYsF2dLEHCEetbdj3eQ4aNu891ozAx9kST3EnaPVmYe0Q
	 nP5TqRuRltn5A==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso10755268e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:29:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGLM1OioBp4pXXhAe1IVV7GtAC+1BrnhVb990bEB/ZoKutqCKN08mRez96aHGVsDVKyNQ3PQnqG8sfg1xk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vHf5LiSc+AeOte1zK+CWofF4E3Ro/T6PUwZGUnGXCQUMW0zMC
	z6FFPo9m8oEjkggqNM+mFsNTUwbcCj6aY5GMPyhIvRt596QtIlhoRPD2G8IF21vHgJF0mmx3SHN
	iz8MDm5WQQWj/QS4VpKENNLjhppECDvY=
X-Received: by 2002:a05:6512:318e:b0:5c1:5b62:8bb8 with SMTP id
 2adb3069b0e04-5c1bc8c3a0fmr11874665e87.67.1796131792315; Tue, 01 Dec 2026
 05:29:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125060741.14033-1-zhiqizhangg@gmail.com>
In-Reply-To: <20261125060741.14033-1-zhiqizhangg@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 14:29:39 +0100
X-Gmail-Original-Message-ID: <CAD++jLkNte46mEzPA1RUq0EzS3fXsCWoODCOMTxkUm_AtQ5rUw@mail.gmail.com>
X-Gm-Features: Aa3M54rRQPGrcLMiHKqWZNzNGYCfY7Ik3dHwEornL8YoFTzemAeBcwdfZVjmcd0
Message-ID: <CAD++jLkNte46mEzPA1RUq0EzS3fXsCWoODCOMTxkUm_AtQ5rUw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: starfive: jh7100: Reject malformed pin properties
To: Zhiqi Zhang <zhiqizhangg@gmail.com>, Hal Feng <hal.feng@starfivetech.com>, 
	Changhuang Liang <changhuang.liang@starfivetech.com>, 
	Jianlong Huang <jianlong.huang@starfivetech.com>
Cc: Emil Renner Berthing <kernel@esmil.dk>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 7:07=E2=80=AFAM Zhiqi Zhang <zhiqizhangg@gmail.com>=
 wrote:

> The JH7100 binding allows each pin group to specify either "pinmux" or
> "pins", but not both. starfive_dt_node_to_map() uses
> of_property_count_u32_elems() to decide which property is present, so a
> negative parser error is handled the same way as an absent property.
>
> A group that contains a malformed "pinmux" property and a valid "pins"
> property is therefore accepted as a "pins" group. Similarly, a malformed
> "pins" property can be ignored when a valid "pinmux" property is present.
> Both cases silently accept a device tree node that the binding rejects.
>
> Check property presence separately from array length. Reject groups that
> specify both or neither property, and require the selected property's u32
> array to contain at least one element before sizing and filling the maps.
>
> I found this issue. OpenAI Codex helped draft the fix, and I reviewed the
> result.
>
> Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive =
SoCs")
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>

Can one of the Starfive maintainers/authors review this patch?

Yours,
Linus Walleij
