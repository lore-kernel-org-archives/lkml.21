Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941376;
	b=U48PGkLabu8d+tFfxVo2p77feFZ0lj5K/jibqROB8XT2zc8VAoh6J7TW5ZKF5yJtcsDu
	 RQl66xfQsWcyBEK3Fb8rpZlyenYIuD/G50TstHEuzQ7cwsjAhXdhTF8gM0Hrc/A1ljt2P
	 ncYpZT+6WHNphhCY93Jfygb3hJVN95KmkilxotEJ99lNKhI3wkCNEMpwd+xv1IYFAMZ+x
	 sHxfwtB+s0khxdN6t35vH5hTIkzdpZKcpoQdAmuaazqcKJy0sfG5RCtL2KWkgfYsd1xaB
	 mUL6QkamUrzZMCzbD/Vwcg611h4bPMXU34ItN2PrsSrO4VL4RqCoVN3Kq8BXhRZxl1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941376;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4kYvqkwTOGjurm1WgAIZOzJ/AVHvNzSTwS/kt5S7TG0=;
	b=D0swiKOLbo6PHEp1f04h7I2oW9l59D5SetvHoYhwGJ2PinQ/MEOQp/EPnnJ/WxWr/tnk
	 b4lb7oyLbb7jFgu0eEwwUnKxmOunA6ZP7YpLUwwYSezvUJ0FyJQiOzr2du1cskq84FJwu
	 argD0xEairol3hyF6rjVe2Ks35QzgN898ZgrgK6PUyxAFn35Y48M3MTm21tM70u4ceLTh
	 uN2b4IwBTgC2vk49MPYjJUvQ/qFyH5iyDseSMTNafmIVi0T9FCYNcxq/kMeivi4VV9r8e
	 dDVYSFNYdayqpZ9HhBz07W3rD7mEQm12PNlP8xIhs8evRj2DlWbKD4fw00oPVyl+Ltg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZ8jfFvi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C77D606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZ8jfFvi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D898F1F00A21
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941375;
	bh=4kYvqkwTOGjurm1WgAIZOzJ/AVHvNzSTwS/kt5S7TG0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gZ8jfFviejJkC0kWnjZbVBd55DseC9oj/VKJV9Saia9qImH+SUpfP2j+lqfX9oY3K
	 FSKIwTLxb1DPjnBxTniBRESPxrIuljoI4V3/zu1iKVwNkrV92Hfnslj5o0ogLeDZv4
	 1CpEsqpTXQ6t8uN1aG6x7a2iMemzNVAUW0Snhou3bNE4zU/8ZBmXd1ht5DkDKZz5+6
	 jOGDo+rB8wulM19+YY/6Uxeajcgc5NwIspFR3UV3QScjHWJU+nkbvmTLzWSjYCJpjs
	 9RAX3FvspH4lvJpqhkDtuWtj62EUPS4BOBoA9OMiY+2suC/DTkOgNzWYpuPKI7hNhq
	 VnN42sb9/xdKg==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so3438691fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:22:55 -0800 (PST)
X-Gm-Message-State: AB4q+uHimAXoGqN0Ng39Qk0pYy/jSdaLaZLKhSiCoW8P4yWKQN/rZCYL
	+Tc5fx7FurNkwnzkd4H3ZQbDtArjfZ3y8gg9o0HQ0sy+zCYCgAGaPNkgGF+lQzeBkvHQc3hxSmF
	IecqjjPvuchfG/T86btjjkkeTEwOsdwk=
X-Received: by 2002:a05:6512:2512:b0:5c3:35f6:bc44 with SMTP id
 2adb3069b0e04-5c50553647amr151123e87.42.1796941374618; Thu, 10 Dec 2026
 14:22:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208153145.1241156-1-lee@kernel.org>
In-Reply-To: <20261208153145.1241156-1-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:22:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLm0_aNdu=V8o+zaTAb2MBP4ZgDb-Qbgs7Sza=bieG_xPw@mail.gmail.com>
X-Gm-Features: Aa3M54pSxIRLL3uMlwKsH9Yz1A-D6k867RPBJ4lZnpHRTPxIn3vEzXFPHjMF6A4
Message-ID: <CAD++jLm0_aNdu=V8o+zaTAb2MBP4ZgDb-Qbgs7Sza=bieG_xPw@mail.gmail.com>
Subject: Re: [PATCH v2 00/11] pinctrl: Fix 11 critical and high bugs across
 pinctrl drivers (batch 3)
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
	"Vineetha G. Jaya Kumaran" <vineetha.g.jaya.kumaran@intel.com>, Alexander Sverdlin <alex@sverdlin.org>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Andy Shevchenko <andy.shevchenko@gmail.com>, 
	Antonio Borneo <antonio.borneo@foss.st.com>, Dmitry Osipenko <digetx@gmail.com>, 
	Dong Aisheng <aisheng.dong@nxp.com>, Fabien Dessenne <fabien.dessenne@foss.st.com>, 
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Gary Bisson <gary.bisson@boundarydevices.com>, Gregory Bean <gbean@codeaurora.org>, 
	Haojian Zhuang <haojian.zhuang@linaro.org>, 
	Husaini Zulkifli <muhammad.husaini.zulkifli@intel.com>, imx@lists.linux.dev, 
	Jacky Bai <ping.bai@nxp.com>, Jacky Huang <ychuang3@nuvoton.com>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Kees Cook <kees+treewide@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-tegra@vger.kernel.org, Lokesh Vutla <lokeshvutla@ti.com>, 
	Mark Gross <mgross@linux.intel.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Nishanth Menon <nm@ti.com>, NXP S32 Linux Team <s32@nxp.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Shan-Chun Hung <schung@nuvoton.com>, 
	Shawn Guo <shawn.guo@linaro.org>, Sowjanya D <lakshmi.sowjanya.d@intel.com>, 
	Sowjanya Komatineni <skomatineni@nvidia.com>, Thierry Reding <thierry.reding@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, 
	Vijayakannan Ayyathurai <vijayakannan.ayyathurai@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 4:31=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> v1 =3D> v2:
>  - Rebase onto next-20261207
>  - Drop pinctrl: sunxi patch to avoid conflicting with Yang Siyuan's earl=
ier in-flight submission
>  - Rework pinctrl: imx group parse error handling to preserve non-fatal m=
alformed DT behaviour while preventing uninitialised group_desc insertion
>  - Clarify why pinctrl: stm32 must retain pctl->irqmux_lock with hwspin_l=
ock_timeout_in_atomic()
>  - Collect Reviewed-by tags from Antonio Borneo, Bartosz Golaszewski, Fra=
nk Li, Ju Nan, and Neil Armstrong

Ripped out v1 and applied this v2 instead.
Much more successful!

Only two patches needed a bit of fuzzing now.

Yours,
Linus Walleij
