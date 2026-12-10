Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937542;
	b=nngxvNnGzZJSp83+GuFTC0FY6+kkX8eZLRvckgcUdBa1OiXLnhJYvrZCGdK6tT+mf31H
	 mb/avjo/0J0862zMne54wP75LCQX3COhawMbKIYcu2e6PnzAYAIwJNnV/xs+J2dZPe9F2
	 NHTDiGa7AtfckRpvkc5YTceOk0i4sX77dkg1IO6k6zPhXlPVJNNWta2Sy8ZTdGfh8rlkx
	 6ZSa0Pz5NO8fgLkHC0y6tapKKwxucwdEjzesCwQDrAyp5zPmJSUEUKp7OsfmNsMKp6i6M
	 18e8ydo+/uMFTp3Nv+G4WTeyG0rIhkF/OyVlAkUX54FLH2MEwsQjvr8yvqYu9UmpwqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937542;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zSgmDdpZp4cg2frSDJ2f2T+eHeAeYZVdUd1tG2tRg8E=;
	b=WZ5zVST6Ewxtpx2PUacUcwrFtVYx5zubG/MVduD9iTIQMP6TFxmQ/KyACuXToGC5j3mL
	 EHwgNv2g7/kKLkDxZTrfwIED8fn3EISZjSc35tf4ymHZCAyYB57pHLdLwrGCakstQdbX6
	 mG3BMrtkEAl2fZ7Rmbvy+Nhhfj7PVlsmVEW3fGAaIljBz3hklujM47HILaZtgpA+HbNfQ
	 YLGoezUagubld+IHBLzaTbJZnCBIvy2CEeOMo+U5R8I/jYEMMiQTiiup70t/bzH+Ec+GY
	 AH9+2YQNaIcETaehy0fRjr8mUyLO+arCA9LxDecynaVayU6DIo9VXUYaffqRAa45yWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNFsn4Xz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EBE606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNFsn4Xz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534231F00A11
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937542;
	bh=zSgmDdpZp4cg2frSDJ2f2T+eHeAeYZVdUd1tG2tRg8E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nNFsn4XzrqYj7OLZwTiVn5QBNrrQqSHorZiFGr1Qg6gr/pgTNFm1FakAlJ5+hBGrA
	 4dmfeEqPaAcNj9gnMdZoGyMflCOC/FmAb/0A/UXbZhv8zizUiYaRkjB5upAyv9xW4V
	 v4JBEWfAm8kbWnK7Zz3io1w0ZJcvIfZ7eVbx1S7KgS2m4xWRoPcqaiSF/HT4vuOjmt
	 TMhgfouhECg/cNJCSavUvfCASihtWo8+ers1MOomAtxghUhoQCE72dGYFWfkXCpXSI
	 rSBM+XO8Jo0/3jX2YU/ynF7dXRrbBxpuVrtpLn4H0twK310nFq9cSWPDv+UFs77Dr4
	 2U9uDFBVtgETw==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so134746e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:19:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGOmgq6P3jSOE+tUAFg7w6Ta0xUitzfgQpgl7ieS2bP+utkkhezraZbJD3wWRq0gjFRrLg+VOfwmeH7GTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0ZLd5qS0r3ANlhGuXeXURGOVY3tVAXnuvOeAzCdYMPzWjQrj0
	wO+Z1yqVhFiY2fpNsunbKuupvUYmGG9Pq+sMZ2yQxLaoomj0+Cu0deP6xxom7tk+qrweDMEyqAw
	wx80GsdbqVSdi2Hepv1+un5nFdVMDFDg=
X-Received: by 2002:a05:6512:3f14:b0:5c1:c192:8f0 with SMTP id
 2adb3069b0e04-5c5054ad111mr125282e87.4.1796937541058; Thu, 10 Dec 2026
 13:19:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208143729.732005-1-lee@kernel.org> <20261208143729.732005-5-lee@kernel.org>
In-Reply-To: <20261208143729.732005-5-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:18:48 +0100
X-Gmail-Original-Message-ID: <CAD++jL=0ntRSyjrzYO54NBs_L2ktMJnD7E_OFU0JhF+ee_mr6w@mail.gmail.com>
X-Gm-Features: Aa3M54onWH-PJmYA3BF_fIBN02skdbYshcwDTxtaOv7H2eBZDpvmEjnSUG1YoMM
Message-ID: <CAD++jL=0ntRSyjrzYO54NBs_L2ktMJnD7E_OFU0JhF+ee_mr6w@mail.gmail.com>
Subject: Re: [PATCH v2 4/9] gpio: rockchip: Unregister gpiochip on pin-range
 lookup errors
To: Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Heiko Stuebner <heiko@sntech.de>, Jianqun Xu <jay.xu@rock-chips.com>, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:38=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> After gpiochip_add_data() succeeds in rockchip_gpiolib_register(), the
> fallback path when gpio-ranges is absent returns -ENODATA or -ENODEV
> directly when the parent pinctrl node or device cannot be found,
> skipping the fail label that calls gpiochip_remove().
>
> Jump to the fail label on both error paths so the GPIO chip is properly
> unregistered on probe failure.
>
> Fixes: 936ee2675eee ("gpio/rockchip: add driver for rockchip gpio")
> Closes: https://sashiko.dev/#/bug/linux-d336bb33-7381-45ac-868f-1124190c2=
7a1
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
