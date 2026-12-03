Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342160;
	b=eE7YaVyPRZHdzah57csf5Oa3aAZCXsjaizSyYVXMLJy3ADUAZaUDnQ/5Jd5GcoHtQQRY
	 Oq8cSzXv1ZCBYCz378c24xeLfer2EFyFvLbEmtGAMf9Sz9v+JdnSBv8yKUVnTpzBZ5p3Q
	 HC3/hxc8G/e1WQbldhuRJQADbpdts6/26teicC5X4OkzDjCMrv1hn8XZJ9XwlhMeN8q4t
	 th1DxAOARiDtGs/X6tQdAzTgde8wBePVuhfWcjttOVLo7z+QXdOx8sbZGnMS2WXEGdElg
	 VDWvCafFWtNsxiZo+NUggvArOJ0ezNuzGqQcw7CoyJVAiMcIGtRSEPd1D3/wuO93BIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342160;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SVu9I8HzNvZvBNn7jkWmYgjIiBhUnANu+jsMbGovFwg=;
	b=onU4gYWChR6hcYW2iQS449F67/rB1EyWpSJRkJ4n51I0wZxUmV7uDIBr/AWU7ScEGkkO
	 EWHzLShYNGl52av353T5WXtXAym1JkzmNf8b/+K7Jdtv55uJ0J0B0glk7+fGDHw7YMnmC
	 Kv5Xng3FPRNlzUUuLMFj2dX5geTF3yoQNvcM+Uut49x5flxkluaKMWjByEsRPdfDuQD2A
	 RBR7Bzw5ghHxCc+a6wpu9oUWxaR9ONjlb7+SmAH454/Doc2VPpJjFyElU20ahp7IM6CH9
	 1/od73LTmglmt+EHOfapvQIZzDcgknVp4IJEHabh94aQ1qYOFH94O4+Xw1XzWaM2E3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BE3WpwkG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A86606A6B8
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BE3WpwkG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6CEC1F00A05
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796342159;
	bh=SVu9I8HzNvZvBNn7jkWmYgjIiBhUnANu+jsMbGovFwg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BE3WpwkGDMqNP0R6WobZNUHaIXNxkUiuRhUJ2jx8G6NlqtcCAcb7xhxEeV0YO5+9+
	 1lkv3xc35YLx8/kPsQLEK3WgoESGRkGyuu4x9gYFdaQxbYNE7//WDo8f/LeXT5YOVo
	 QZ6m9wphc0GxQFk4TMulLsS8y/oh5raH/zGuxoZSVTOmfKuuVM5flY5ePC5rB/t3Sc
	 5goJzFlJSm83rVEfMYZokXlsjM6MQrIy7wfP4ssOCQivd7JUOADVl5oOOTAd/X2oOn
	 /PPQKeoxDNZ/Bzxmm1PLHs56XPVPFBKf8FJ4sEXNnOVhRAllyy8+jq4D2cxQ0qeoeY
	 10WoabGJMc1YQ==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae0d0b9db2so3042331fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:55:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGAHZnQUF5n6jfuAU1+vlgk5aOxe661HFc+mdq3lIUOrFYIQFW2zvRv1OfmjKkXoLOMwK0qewdGFU5Mw+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Bbu61VTz/FppV9p7XSwW6TV3ZKhdp16WO6m4Kr15vBRm+7ZDu
	odvL009G+LRwBgPs4cckEAUe65DwCgA/CvEGuZmea6lmAY94K2tKV/bMTySTDSXBQDOicOXmIvg
	a39Tzm6ZSJUqGGe/XuLsf4uGjCrTMkrI=
X-Received: by 2002:a05:6512:693:b0:5c3:3e23:35ef with SMTP id
 2adb3069b0e04-5c386165455mr30012e87.19.1796342158702; Thu, 03 Dec 2026
 15:55:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203161316.319090-1-lee@kernel.org> <20261203161316.319090-6-lee@kernel.org>
In-Reply-To: <20261203161316.319090-6-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 4 Dec 2026 00:55:45 +0100
X-Gmail-Original-Message-ID: <CAD++jLm12wA5pe8b3fsqC_fDFYZMWAzWuQo38O4KfSEOLtg2cg@mail.gmail.com>
X-Gm-Features: Aa3M54roOeECKP2R2wdJu8RA6lTZ9Bkl3eB4-UVh2GXNuupSO7r_nJj3qYF7dMU
Message-ID: <CAD++jLm12wA5pe8b3fsqC_fDFYZMWAzWuQo38O4KfSEOLtg2cg@mail.gmail.com>
Subject: Re: [PATCH 05/10] power: supply: ab8500_btemp: Remove unused global
 device list
To: Lee Jones <lee@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>, Johan Palsson <johan.palsson@stericsson.com>, 
	Karl Komierowski <karl.komierowski@stericsson.com>, 
	Arun R Murthy <arun.murthy@stericsson.com>, Anton Vorontsov <anton.vorontsov@linaro.org>, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:13=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> ab8500_btemp_probe() links the devm-allocated device structure into the
> static ab8500_btemp_list without ever removing it on probe failure or
> unbind.  A subsequent rebind traverses the freed list node and corrupts
> memory.
>
> Since ab8500_btemp_list has had no readers since BATCTRL thermal mode
> was removed, delete the unused list and its node field altogether.
>
> Fixes: 1f855824757e ("ab8500-btemp: AB8500 battery temperature driver")
> Closes: https://sashiko.dev/#/bug/linux-1b556e1a-3976-4c4b-a368-b92b6f64c=
c8b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Good find!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
