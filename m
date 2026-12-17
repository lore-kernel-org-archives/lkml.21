Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510781;
	b=zzXteSpsbvD+jUbydk/6hxxE4bb/tDnpjp8rWWtkoBs0okY/zWRWoe8HqXHGW7R0GSw9
	 IQNYmA4X0XM2msb6QRsDOCsRAPtLm4SqomkNOVBY45Mt+3gjq9Eadr5ZeVtg1lZ9jatj5
	 YKCMrSJz5wDUk//McGCRn2THdQjTLq6s4Yj7WCJzo5HynyaLzvtHZA5SUufq88vFtjzKd
	 rPLHEFKvCy7r71tkEYSYwo+UB8ZdZaO1JC3BlFzuTlpjGyULALo5lNsSuiEVN1XcyzCP1
	 ALs3uUIo3imhx2iAqNJFuG7EvQhwxWA2gFvvOa4qgDzYBE6orwiyvDVNWx5zfvzMAFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510781;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4weA8jKVp32KSCs+R7kTIRULXT6VLdAywhi2JtubKzw=;
	b=qWYcEkmDDCKPrg4PItjEnCSCBOGHH8k2QQXzp4X3NWwaSaI0pFvU372OHr7MF6NN6CUm
	 6D3+LhGWvYfBocFeL4Kvv8wg595hgP1NNbwk81RMqTl0i4hp5TSord1QOMMUNUZtrivTM
	 WcLus+C9ebgF1jWjSO/50iEi5dn3h8NhgqjThCAaB65POQeJntug9bpcRj4+AbswUT8pr
	 dFnAHucHUWwNVB3YHMSJ5iqN07bYi4E/izvsRF+NAxEGlSRCsF3JKraoxBq/BGmPgoyqT
	 aQkQVRjq1bCujvyMxqaTZLZmLAmkmS9nnyNO1Px8pRaBOCw9Ty0wTFA3NjkIl14i0hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5NadCYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441C5606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5NadCYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1815F1F01569
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510781;
	bh=4weA8jKVp32KSCs+R7kTIRULXT6VLdAywhi2JtubKzw=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=O5NadCYgUDSjQFqbiUZndaZp/p5MkTKgKhUoS9JXoVcCS9vm0w1J8nzY1W0h88n/J
	 paPV+obkxv8Tb78LJkxUPfGCzsvtfdA6O1/ikZoV5xRqLoKx1djsW2UyeQqXgC0TE9
	 1TvesIdiJvnCe7g1cCf/pV4YNY4kiAWmc5EecC9WQ5F/omgigeWdm9fmbEAXdHOLgH
	 2Y49Y6RevKvP2jTLk9XF0JmHqqMXKP5CunjJVFKLGvZdMnDfrD9Zd63Mhxj1dG7L54
	 +mEEBefun4R6xBXcWzb5ldPaQo9TCg+FIlHO+0eDk2DLqYGrjxIMHJqh0MGNNmnMrm
	 6YT3uzMeeyXQw==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso5871061fa.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:33:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFUi3jPdikTvxYr7CqvTPjlqhtqEAT3XIs6h+kymTgWrSpK5G6wVueWNeYwb9Vu/YDu0ODmWt02/uwVooA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5KzGPms/BPPcuvpGb4PwrZS4Cfs5CiofPDdP+dgyuagIyvRID
	mbSpLb5hSE1HgMgq1d8q1Kn31uiPI31nfKVJikekM4sG6VGkChRBOpUrmIOV/cNzK0v8pZjPktl
	8YO4dhcLi10qF6NuvEJJjXjsdBzE7iTU=
X-Received: by 2002:a05:651c:1613:b0:3ad:de02:e9a6 with SMTP id
 38308e7fff4ca-3bba5b02571mr4425921fa.16.1797510779529; Thu, 17 Dec 2026
 04:32:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
 <oYWO2mrqSriK2pQE3wW81Q@sntech.de> <87a4m5tzwy.fsf@pengutronix.de>
 <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com> <877bh8t9qe.fsf@pengutronix.de>
In-Reply-To: <877bh8t9qe.fsf@pengutronix.de>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 17 Dec 2026 20:32:44 +0800
X-Gmail-Original-Message-ID: <CAGb2v64D0pmteRMzrZwYkHHHA-5+fY1kSDU__tT=DFTbMzFP4g@mail.gmail.com>
X-Gm-Features: Aa3M54peuw3gO8XWqbUsblUZ0Aq77Ir43ctq6LfP3tx-2MH-Pr7Pt8q4YlueeYY
Message-ID: <CAGb2v64D0pmteRMzrZwYkHHHA-5+fY1kSDU__tT=DFTbMzFP4g@mail.gmail.com>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
To: Freimut Diener <f.diener@pengutronix.de>
Cc: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	Frank Li <Frank.Li@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:41=E2=80=AFPM Freimut Diener <f.diener@pengutroni=
x.de> wrote:
>
> On Mi, Dez 16, 2026 at 04:19:10 +0800, Chen-Yu Tsai wrote:
> > On Wed, Dec 16, 2026 at 4:04=E2=80=AFPM Freimut Diener <f.diener@pengut=
ronix.de> wrote:
> >>
> >> Would it make sense to demote the console message to info level while
> >> retaining the warning for DMA channel acquisition failures?
> >>
> >> [...]
> >
> > I would go further and also demote the DMA channel failure message to
> > info level. There are platforms with dw-abp-uart that should have DMA
> > but don't have it wired up due to reasons (*cough* RK3399). It doesn't
> > impact actual usage so it shouldn't alarm the user.
>
> Regarding the second warning, if the RK3399 example refers to the
> PL330 limitations discussed in 2021 [1], I wonder whether a change
> along the lines of my 8250_dw patch could address this case as well.

It is, but I think ordering is the issue. If the UARTs came up and
hogged all the DMA channels, then the sound driver wouldn't probe.

> With a firmware-independent way to check for named DMA mappings via
> a DMAengine API extension, as discussed with Andy [2], we could avoid
> the warning on systems without DMA mappings while retaining it for
> failures to acquire described channels.

(CC-ing DMA engine folks)

Seems like a good idea to me. For many peripherals DMA helps lower CPU
usage, but is otherwise not critical. UART, I2C, SPI are among these.
On the other hand sound drivers almost must have DMA to be practical.


ChenYu

> Would that be a reasonable approach?
>
> [1] https://lore.kernel.org/linux-kernel/2163516.Xs4XyuuM7S@phil/
> [2] https://lore.kernel.org/all/ayEsfsfHKgkOdvaJ@ashevche-desk.local/
>
> Freimut
