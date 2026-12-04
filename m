Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796374268;
	b=S3TZbagGn4kFPMqTJFgLkg0XbemsHuHRjT3NM0LonhQvQHikFi37S0e07jFTa+MXn/Th
	 Vh4Zr39gQL8BSbDqRcKSnAWIJQ984//Ji51vgjxJzATyk27O6d/c1VX1jl0ukge/pQR5N
	 RSDHaL6mH/0KxaS1Pt9cBxBld9PuIkY6csggZ5H7Znj8JF5LIJ32Zf7j+W0oC07zOZXrL
	 Te2l64QgH9ILvsil6svtAYnFlNL4HzV92cxFjiIO216wNLW4uwqTBxk8Lhg/DFM8Hoj0f
	 B11GwUxjC/94XGerVgAFpySCvHbmzZecKyjf4euNfDsLbTywRjPr5fQ0WFbQX9O1y9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
	b=dV6g+cgKeTsFXb5WllIHFKCXvG7z6UUjUo0XMwwHnQms2erisDygj86kvgLYE7j127aY
	 ZR8c2ju727xsUdNrRjEd2IzuD6+OJ+R3hhAxVuV34fnuY26cYBhZWKwx2/Zby6R7ntp3S
	 +irVoNynjIpO8GjuOKtgbLG7zrHkN1MCqskqR2wbjPIxhPipxWyuhScid9oM2SDebmvQO
	 ZIgDz9l91XnIjNLpVbP3EUmLjfMCt+Xq6TjCH/3JvLStc0Yw/V3Kx8uUcnJLISgeqLSFV
	 end6fYuGBo4JsMyvmv2l3VMlzJAPotkgAZ+9eJqitx+7dCTJgmcE/Q23zewu3M32Iag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=cQcbmnFq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5767606A33E
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5767606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=cQcbmnFq
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c513a854320so73390466b.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:51:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796374266; cv=none;
        d=google.com; s=arc-20260327;
        b=nZEDXtN1f6oiDPVrEWL8B3orl2Yxsb8iDczevCb1Fu/066UntsZwhcoPP7PgNhW6Is
         aTFaq2jyfO5lmC6ecVD/iyoIH0JnkadVpqjMIW98qCvnv8E05NJvGCcenGPZ2Zt2aNn9
         a3Oebxe5tUEBcEpDfrh5KafIRaaLVKEsKO7Fo2JntbVn3r/4ULgEHNXJW9RNuSoz2g1z
         MyuOOBuPWsxx99EBxmSvc8Eot3r/zMOWTI11E+mAx2KfjEFkO9yhyLjXrm4ZHxkxf34r
         eUkk9QRheN0wWhS08a6djtAY5WTmkZUStjgc0eyeB/Hadvex7Sl1GViI8eD8w+vVhNFH
         m+fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        fh=oCZvMo1kwUl9YdLWZ9f7tFdpbiVJ46NkuZ2wHMm9Ffk=;
        b=Hmv456Lh/spPtsYqRk6j4/LJ7Oa30pVoVm1fwpGcQjs7lrn1JEAZRn5i03H9LPktfS
         XYusBjpXYH4QH0WujbwfH5zkHzfv8MKXDoxj30DYUIwdndsEUcYZMfGqPaW3AVdTuG+v
         BFWK+ecPQFjdvEkFuwZ0MOGJrf51v7SQiZeQmrmGOHiK9sqEqaWGSl9tJLErvs6TVAjG
         aCGJucQN+CrCCWk1W+6VM18pnpAnI03jshPIC+UJxvUU+7wj1vIMTRkPJ8zFeai/p299
         mJR36IWxA96Y/OmBhfs2vasPE2EpkrKUa+UQsdwehErHaeFpHmjkU2L/ccGt5jnqFf4s
         cMug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796374266; x=1796979066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        b=cQcbmnFqeowuKp4rZm8BZ49As/f2p3LX1ewfeBFB6Q6366dqShCrh7FCpMgomiPwPD
         QsUq68UGg+I22SFZaRaC0K5URbdUWL7XI7rdcIcFBWvEqVllf9TmSN1CKd9l6/PUMWsE
         nY98d6IsbY4/Kgngp2qIMAbHbNDxjOgIgowJE+TBb1HagwZXUXM0H691Kz9SiL+GCA7R
         NpStPuEVKsaDmLccqeLRh3ptFMw2ZC52bdvmVNGAzfiNRuQMSIeNtXYmLhKsqiqEN6E9
         zMdGMMofPcPX/gXB5/9y3rJz+mQHudPuoUA/i2bGdtIe2VGij3cFgkm4tBZstf80XpvU
         AhLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374266; x=1796979066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        b=RbNdSFN6IYOy6EGNuGanOLInRbTsgjqZKRX2NDdvgnn7fjShtoi2fYQENrnmFrDZp5
         IWcOR/DEeofM7+C6n6P6sIgntifxLr4v+YrV81otxt7NzUD53Q0iPVNKfKoNhWzIo+X7
         uxdK0ekhG6i1qSsyZru/ckOBsE+JTzog2PlcdBHnLgq0XTgoXzszbt0Px1aHE6wEbz5f
         Rd3lBjkAv20eTjuq1DGlbO6UwOCU7KTDTBidkdflwgYnFYpeRzc/yVuAHrFwWLXgLbFK
         Hbx3j2WJCDs5rKfXuAgEpohBW5kw0tzRIKjvRX/FjQaFpDBthm4j1o6Vknl3IWvUtPDi
         HN9A==
X-Forwarded-Encrypted: i=1; AL+hErFR656+8ltybUZX6GOF5ZbJ+eYEIzt6VLPttG6rotPWIN+ZsLh6viX54/Us5gEjrUNY7RvRTKVW/OY5UPw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2EPhgDLx6dC2B2xWjCaz6TKzoXqxnPF6LpEIMQg6nooPrLiwq
	1znQE2F9x0BmbYxc0jPevNbihjhMZ1oD2T5jcurIVW0Uh6JtpGdJ36yjtI0AiNWJK9/i3lBbsLk
	WdlDEO3lE2ekQyobbQdQooQSALjfAIddGgRL4vuBFxu9CuwGImiQq/2s=
X-Gm-Gg: AZFdTZcfdoTPk7nIqKZa3xU9NwbtfZSiUHwHrxL/oyyYXfdUlycMp15s9/p3pzhViBV
	q+9bQsjqB4zAI02jUaBwxfTxPwI77bvioUmGruPiYBg+Ke+nYixkAF8Sys9s+CM57oG/2JEfaLE
	iGuvC5yuUyKcC/0XXK3L4NNLpihL36NTIWvBPLmHPHH1a1NoE4f9AWdFMTAk3/SGOwl+u8/aUkh
	RwjB3LepDsIxyl7dp1CpPuq3vf1cqnVNCGdz2MPjnYCTMP5y5SR2nVb219ix9A129e2oA+yd5c/
	oKtqSXbmR5R9w3O9wXS+h/1O2c7das1EKnbdt+xaW19AX4H5S7Dv5faRV35iRr41AIajaLXY9K3
	7o4KesCW3XvG2VJ2FRyCS8jPQfFXCQEwAKbwutOZcVXMhUb+C7fbhlYodT2xmVwFvEMPm
X-Received: by 2002:a17:906:ef03:b0:c50:8d2b:4392 with SMTP id
 a640c23a62f3a-c5262545a9amr69143466b.49.1796374266289; Fri, 04 Dec 2026
 00:51:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net> <7fcf8e87-fe69-469a-a116-2eede651f843@pardini.net>
In-Reply-To: <7fcf8e87-fe69-469a-a116-2eede651f843@pardini.net>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 4 Dec 2026 12:50:55 +0400
X-Gm-Features: Aa3M54pq9MU_5KFOQ-ycMbeFi0xwsWRAg_XJjyhO_j3aum571I_S39E8Sr4sE5U
Message-ID: <CAKTNdwELt+WfahUyM9sc6CsAdynvC+wfVWciS877e=d5HQcGaQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/5] net: Derive stable MAC addresses from a unique
 device ID
To: Ricardo Pardini <ricardo@pardini.net>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Ryan Leung <untilscour@protonmail.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ricardo,

On Fri, Dec 4, 2026 at 6:18=E2=80=AFAM Ricardo Pardini <ricardo@pardini.net=
> wrote:
>
> On 25/11/2026 20:36, Alexey Charkov wrote:
> > Rockchip SoCs are shipped with a unique CPU ID in their internal OTP
> > memory, and Rockchip bootloaders use it to give boards which have no
> > dedicated storage for a MAC address a stable one anyway: they hash the =
CPU
> > ID and patch the resulting addresses into the device tree they hand ove=
r.
> >
> > Kernels started without that fixup, e.g. straight from the SPL in Falco=
n
> > mode or by any other loader which does not implement Rockchip's derivat=
ion,
> > fall back to random MAC addresses which change on every boot.
> >
> > Derive the addresses in of_get_mac_address() instead, as the last resor=
t
> > after any stored address, from a "unique-id" NVMEM cell referenced by
> > the Ethernet controller, so that a Linux image can use the same stable
> > addresses regardless of the boot flow.
> > [...]
> Hi Alexey,
>
> I tested the whole series on v7.4-rc5 on a Seeed reComputer RK3576 Dev Ki=
t
> (both GMACs, ethernet0/1; DT for the board is submitted with an upcoming
> v2).
>
> With U-Boot (mainline v2026.07) the fixed-up local-mac-address still wins=
,
> as intended. Without u-boot proper, it gives both GMACs exactly the
> addresses U-Boot would assign, and both links come up. Thus:
>
> Tested-by: Ricardo Pardini <ricardo@pardini.net> # Seeed reComputer RK357=
6 Dev Kit

Brilliant, thanks a lot for testing and reporting back!

> I also carried the approach over to RK3588 and RK356x, and it fits them
> well:
>
> - the RK3588 OTP cells move into a fixed layout without trouble, the same
>   as your RK3576 patch; RK356x already had one
> - the "rockchip,cpuid" compatible goes onto the RK3588 (id@7) and RK356x
>   (id@a) CPU ID cells as is
> - the GMAC "unique-id" references apply the same way. On a Mekotronics
>   R58X-Pro (RK3588, gmac0 + gmac1) both GMACs got exactly U-Boot's
>   addresses, and so did the single GMAC (gmac1) on a Mixtile Edge 2 (RK35=
68)
> - it also works for PCIe NICs: on a Mixtile Blade 3 (RK3588, not submitte=
d yet),
>   the two RTL8125B behind the PCIe switch get ethernet0/1 aliases and a
>   "unique-id" reference each, and r8169 picks the derived addresses up
>   through of_get_mac_address() with no driver changes.
>
> So all in all, the approach works and carries over nicely to RK356x/88. I
> can send the RK3588 and RK356x DT patches once this lands, unless you'd
> rather carry them, just let me know

I believe it would be better if you send them directly, given that you
have the hardware for tests, while I don't :)

Best regards,
Alexey
