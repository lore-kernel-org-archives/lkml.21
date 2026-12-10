Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943748;
	b=L7TmFL8eIDbYNg8ck29lieemYFuYgeTBWtfnpJjnC5cVyvTVW5m+ou1pHKLOffd3dAJs
	 5XmqBmiPRa4Y6cXVfXTkdeXPv2nM56kBJoKuT4ynaBmcBvzynLcD5HzIgG+/+a/j1wGGd
	 o/bymnf6835Li0RTgAjrkKRHU7J0934xc9tYXQkH0gmEyOmJwvcjefL65wv/EKIuSOdJY
	 /o3WOIOE+s9jwPKbxuGZImwE41YJGB2/2MlJ27oLvAG365GxlbHsod9RAiZnx/F9XNmK2
	 WBDPZ22sppWP2K7IS+x/y8lbYnWg6iJ9NsnuBFyBmKsWrLbKgaIwU2OtV1ukEDTHCAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943748;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q0JxYcis1QdY8xLCFrhYwtAmnq5fcVnQ1yVvfvDeN4A=;
	b=IoH9nwdLXtfCt5tfBPt5CBjqV+q8AWMlSa88r7HBtAMTbWhlPcIl4YLgRF750QzVYEBk
	 auveH2A4dwVJXUAu2gch0+wjdVea2Kf6SNXRlE8dEWxAtn/S4TAyQvl7ufZyaUMjP8pUe
	 MoZvEGBrbiQZ9IyfjAu4wfZgS3FoiUrX7f+t12cGK+Q2QMqgxC9PuM1PXsuc1RzGynB4p
	 dz53T96Wg2QxGJ+47WyQ4xcm3jeQvD9GaD9OYzXjWFdsu2zIRDRbhQR3mOb+gutd29hwC
	 BVsuAWQySELc9hcdC87U4uGYcEm7VltzKnVNHAFfRkPy2D9J435HhoGW1qx9ORrfscw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=no2gM2Rs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9B0606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=no2gM2Rs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89BAA1F00A04
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943748;
	bh=Q0JxYcis1QdY8xLCFrhYwtAmnq5fcVnQ1yVvfvDeN4A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=no2gM2RsCniQGDUdSyDk4rBpS9fEn33yTkogWw2vNSc4sDgjEmo3A3C78euyxuTtt
	 gl+0XBwmND2UhXzj0NQMGFPbS1LVwIZdWp3XXv3IdsdnvgOhOl0at0MhQ830sk/jhN
	 4FLVsfVqZcKSXDWZMrMMmLS7YWxXNWwWJOuQtbjLDrxFKD8KKIMM5TXqh/MwAEv1GL
	 Bw+clligLlIEfTubSwG3T8ovNEu67I8rDw6ifZUvsmteOhR+atDkhIl/K+HwF0Evn9
	 qvnOcdo/gEt/lSNEm9jZSy2iJUrFVq5aOd8iM9uFSt4NvZ1BCCnZ97y31JnhcsmcTw
	 QOuaT6TZtBmwQ==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so189868e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:02:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH6BFeGe+WHlAp8P+YMNB/aEauPrnmLdJBpKw823U9RE1KjXqyA5CLNBiCXkaIUU31eAyRHA/pIlss1xuw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdbF/4GFlUaT67DPEbBvAleH8qzzOlzpJzmaY8JyF/IGdFdRav
	Gh+vL5PcXwm3+xaAQ292smLUcHapFsC3q/5kA2NAFC5kU0YZsNuXafYZqwskUJHwZKCB1EaRds2
	svZIGhNWn2L/maV1qHABOXqhm6YFe+fk=
X-Received: by 2002:a05:6512:32d4:b0:5c3:61c0:8f68 with SMTP id
 2adb3069b0e04-5c50552c983mr160426e87.34.1796943747385; Thu, 10 Dec 2026
 15:02:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209165355.3775544-6-conor@kernel.org>
In-Reply-To: <20261209165355.3775544-6-conor@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 00:02:14 +0100
X-Gmail-Original-Message-ID: <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>
X-Gm-Features: Aa3M54pqqnVeL1q76SBryZ_EY9CHu0-EFzJSuEo75hEx6YoJwtYTceAdAfIsHiw
Message-ID: <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>
Subject: Re: [PATCH v1 0/3] more mpfs-mssio pinctrl fixes
To: Conor Dooley <conor@kernel.org>
Cc: Conor Dooley <conor.dooley@microchip.com>, Jamie.Gibbons@microchip.com, 
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>, 
	Daire McNamara <daire.mcnamara@microchip.com>, linux-riscv@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor,

On Wed, Dec 9, 2026 at 5:54=E2=80=AFPM Conor Dooley <conor@kernel.org> wrot=
e:

> From: Conor Dooley <conor.dooley@microchip.com>
>
> Hey Linus,
>
> Some more things that were spotted while reviewing the u-boot port of
> the driver. Only one of them I think has any potential for impact on
> any actual user (the array size, although it'd require a non-compliant
> dt), but I don't think any of these have a significant priority.

Patches applied!

Yours,
Linus Walleij
