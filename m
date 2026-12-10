Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908656;
	b=HjdP7OVVeV94+IuucQOxnw2QPDTm3NBJ2Y44DKwQ+lQvEqxhn4aRNH/MyN9HIcGKaOHy
	 50/gBHC17HQMw84a/YlICtWm1GBtHhhF6xwji5lvULMcJav6iORRgNyjTD99Sh769B7zF
	 iSBc38cCZazqI1UtUlz/e0tuJPai14jWH6e3uk62AkGzmZZshPBZq1Wt/zc8sehDFMFQs
	 01vQmDX9n9b6QnUB0z1eZ4TRbu5PFWA5BiqCtne0g93eTNQKcf6t8b7R8QR7AhddeTZ1d
	 Ke23pM8//xXG3hbJJaFM3xtCokfPVLD8aGFTXaGVDQCFU3qRJzLICpPtdH4D9p7LCbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908656;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=j8oEjyN1Biz0AE5gqk77ubUOdVdagJ2ZREtEliSo1ms=;
	b=P7BoSu0AW5tl9e/m+ARjj93aMaXYilRgzGaqyhIVtulUdLNinQpKNs7RwHQOVCGQ9HaH
	 nar9/gCdd+zSlbUilZn/p/iyF6u6YMLp7nHqnprPCw0oyj7B9wpTqT9rARfbHlTnTisYi
	 dv7RmrkRC3zv3coa5wy0HqqbFrtOQW7Qqi6J2OA0FOKZhTvqWuMzjKR6h+sgjAysZJPSH
	 f4g627IwgDBm7pqJiQFnG38C7sDck/99x4bLPwOtYSGtWh0hnVGX8T9yBjkR+tliSf/IS
	 aBxl0RhWsSODjXtYmg5vZ2xjJGoQCCzS2s76gRfuxoerapQhhiEAPM5HM+ECIUmTHqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpPMH03Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A008A606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpPMH03Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA3D1F00A10
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908656;
	bh=j8oEjyN1Biz0AE5gqk77ubUOdVdagJ2ZREtEliSo1ms=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OpPMH03ZArjmlJp1E0/F8sERpxDna6XFnRYRLPGeuk/TaBuTS4R5kx5meX4cim8Zu
	 bEY7bkVKv0ikC2CAg7YDGndJcL5VCR9PmRBr+lk7DDrstDP6nFj1WV2S2iyqrq4+bm
	 zyM+yRcRlqLccVc+plEt5nAOUQ06mX9xLqmS4lB0wyShSMStNa304pZv1nL+C9K/Kb
	 woRgnWu9fVTthQOWFQlLClxE1V9p/+7mcOPrn4bSRm9AvPOFClGetoRHx9dFRDLmCa
	 x+G88hs5kPpc0t36KCzl5K3GA0nnki30mAnq77OxijbGC2DSPs/4bVodrKuB2MEzZt
	 9vUGFwk9TvQTQ==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so1277121e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:17:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGzesSEUAWVc+wfiFEhZ3EwR0wdeTi0PpII/AV2IULiJoORpdBpvfafgMSQx8Q8jvi3D1kcwOHb707/KfU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/Rx0wq7Pg56U5eeywV8Ct+7EMRMrod0kp4WvNoJDCdAw0+H+K
	DXqJDPRRy8hNZ0tx1RTVltgIzMxmj6TgXxTdiA8EVyaS+TmEru9Tlm3piyIPDuEEH1Rfz84jPRQ
	QGBekfe4XLsYzHw03NhINRW20BW0wo8w=
X-Received: by 2002:a05:6512:1103:b0:5c3:9bae:198e with SMTP id
 2adb3069b0e04-5c3b4c1a817mr1477627e87.29.1796908655178; Thu, 10 Dec 2026
 05:17:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065249.2425224-1-praagarwal@nvidia.com>
In-Reply-To: <20261119065249.2425224-1-praagarwal@nvidia.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:17:22 +0100
X-Gmail-Original-Message-ID: <CAD++jLn4xM0C3FdkRzXHWWGk8eKU5XR9npwb0eBgAG0Kx4mvhQ@mail.gmail.com>
X-Gm-Features: Aa3M54pgZUIf3eQxd_EnuKD64-RjlsD1ldGP9pWyukK7psewj2DktWgvGf0wYyQ
Message-ID: <CAD++jLn4xM0C3FdkRzXHWWGk8eKU5XR9npwb0eBgAG0Kx4mvhQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] Add Tegra268 pinmux support
To: Prateek Agarwal <praagarwal@nvidia.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thierry Reding <thierry.reding@kernel.org>, 
	Jon Hunter <jonathanh@nvidia.com>, Prathamesh Shete <pshete@nvidia.com>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Prateek,

On Thu, Nov 19, 2026 at 7:53=E2=80=AFAM Prateek Agarwal <praagarwal@nvidia.=
com> wrote:

> This series adds pinctrl support for the three pin controllers (MAIN, UPH=
Y
> and AON) found on Tegra268. The pin, function and pin group data is
> self-contained in the new driver.
>
> Patch 1 adds the ARCH_TEGRA_268_SOC Kconfig symbol. This symbol gates the
> Tegra268 specific support code, and PINCTRL_TEGRA268 in patch 3 uses it a=
s
> its default. It is kept as a separate patch because drivers/soc/tegra is
> merged through the Tegra tree rather than the pinctrl tree.
>
> Patch 2 documents the three compatible strings and describes the pins and
> functions they provide. Patch 3 adds the driver and the PINCTRL_TEGRA268
> Kconfig symbol.
>
> Patches 2 and 3 build without patch 1. PINCTRL_TEGRA268 only references
> ARCH_TEGRA_268_SOC in a "default m if" expression, and Kconfig treats an
> unknown symbol in that position as false, so the driver simply defaults t=
o
> off if patch 1 is not present. Patches 2 and 3 can therefore be applied t=
o
> the pinctrl tree independently of patch 1, and no temporary build break
> occurs if the trees are merged in either order.
>
> There is no Tegra268 device tree in the tree yet. The device tree nodes f=
or
> these controllers will be posted together with the Tegra268 device tree
> once that work is ready. If it is preferred that the bindings land
> alongside their first consumer instead, patch 2 can be held back and
> reposted with the device tree.
>
> Changes in v3:

The v3 patch set applied!

Sashiko have some moanings on the last patch. Look into this
and if there is something to it, follow-up with additional patches.

Yours,
Linus Walleij
