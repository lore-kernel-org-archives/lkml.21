Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910693;
	b=mClfLaR9IAaL6VuGsbp4UDQ9+H3l0x1KnNFdPInMC5H85YxlnV65CbjlosKrrdsvUxjk
	 BO9JzZsK/Kvc4x4qSViyX180FQDrjDmj2KUghlnaYfJeDPtS1enMBYZDQVgKkwfXvHGNV
	 IZh6Vt3UyUBgTZ7B1H+JDMebAsuSwqINGWwdS6eBXuWwGbBsOoEs8+2xjNO94GeQvzPmm
	 AfsXtIgxXK3o/Hgghd+12QPsJ3qsFtk6NmjVd8oi55RZfbpZJ2DYtW7+FzPyFtlNSOw1N
	 q4CHEMjdHZ/ECuyCnEhxk2aP2fAdyS+JNbubiPMCFf5cZquRkVTAH2ozPc3vkVlL+Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910693;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cKWXjFuMu6mbOpfT08fgXIMyX9pEYt7AgxEXQPfNINc=;
	b=m6DIxdZwwnFJwEtNIVwJrcLllPiCU1gEqKkU87afqniU02B0/tE/8cuCT2eTvvkiHCG9
	 faN/JcF2ENoZtHStOySWmzwQWlZ6b72dJXMufdg24ASHwqjE9etySxmpKd9yQk6rXx714
	 Ng9PQePPS4n5Sz4EZ1yEVo7nqwPEI99YDTbOA7yztbcLfFXTLiP2aX6yl6uJFabgQA2Af
	 lU/qZ3n1wXf1vcRMbv1vQUmLM3YHiDK9fMCZLScBleqXUQVD13JmCvEo/n2z4+5tq9NVy
	 EY6Q5GMX6Hv/t9m4lE5WPZEsFmkUXraCvtfRtOcPfUuwJ41reLYk5Ez3z3kFffSuO5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f5/AGfUh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631BE606A697
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5/AGfUh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 344B71F00AC3
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910693;
	bh=cKWXjFuMu6mbOpfT08fgXIMyX9pEYt7AgxEXQPfNINc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=f5/AGfUhLqMctaBhvIldyHXbCeueIrhCNNw4QRucDgFDE6IErSvly/jX4xnD/xAU4
	 PZTIw8NE2GA6Pj9Z9gWPhGAGAp5p7mrEyrPElzn7CFiJvvbBbyvn3gzrMZ/m1uQeI4
	 ntdwL6YPoS8ka/VqSiSy6z7LkjiTCBsmbotX981+ewQIcX/N+JO1b4YhsPnQr3HqKs
	 oQPez80BjbuKmAFBGj8SMN8FaE9Jxp0cJKkeBbrdxXGIWiCR9o8eVbpRqJoRpSJphj
	 JpKeliuV2DSt/SGRvdiztOrYLxLNe3sqggKXIS6NoT9QzwCKU79pEjhSwkd7GFuQ0X
	 wbINT0fJGq8fA==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so1309658e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:51:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFpcfSAOlhUYlqy6M48J2NxqcZg37W6pmI8jERtwST+tm5imKUHQ/xB/Y1/gGe5AXLb+a2mXBtHAjMRCWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEusmITqV3S3LMAmMH+2JxI5pk8GvG4WnTSTJeZ/UbAak5zVAdb
	QA7Vyuh33Jw1qt8h8GCUI2kgWHQnNvez7fC0X3PzJn7Rrsqck/qIa02jYyU1q8m7LnUawBEUfDE
	diLjmjFfWgGrGcrhkL6pEkNxxx6tAjaI=
X-Received: by 2002:a05:6512:2348:b0:5c3:9af1:3558 with SMTP id
 2adb3069b0e04-5c3b4bc6424mr1479691e87.22.1796910691988; Thu, 10 Dec 2026
 05:51:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796227386.git.evan.zean@fastmail.com>
In-Reply-To: <cover.1796227386.git.evan.zean@fastmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:51:19 +0100
X-Gmail-Original-Message-ID: <CAD++jLn335W23mGW9J=qj70TomSf2m7dY8oJsby1qxd=Q0WEiA@mail.gmail.com>
X-Gm-Features: Aa3M54pJ20Y3MDNB_44b-MEVS2ZxAorrgOGCpbeZZBx0zR78xDjFbOM_fq72Q-U
Message-ID: <CAD++jLn335W23mGW9J=qj70TomSf2m7dY8oJsby1qxd=Q0WEiA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] ARM: Add initial support for the Novatek NA51089 SoC
To: Evan Zane <evan.zean@fastmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	arnd@arndb.de, linux@armlinux.org.uk, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, alexandre.belloni@bootlin.com, fustini@kernel.org, 
	soc@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:15=E2=80=AFPM Evan Zane <evan.zean@fastmail.com> w=
rote:

> The Novatek NA51089 is a 32-bit Cortex-A9 SoC in the NT9856x family.
> This series adds its root compatible, ARM platform selection and a shared
> DTSI describing the CPU, PMU, GIC, PL310 cache, global timer and UART0.
> A board can enable UART0 using the existing ns16550a driver.

What is it used for? Something display, since Novatek is usually
this display driver company?

(...)

> Evan Zane (3):
>   dt-bindings: arm: novatek: Add NA51089 SoC
>   arm: novatek: Add NA51089 SoC support
>   arm: dts: novatek: Add NA51089 SoC

Looks good to me. The series:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
