Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498420;
	b=XpfumfsrkoMM37Reo86JeckK4DoIERUiwiOarD6fmEF4jaCfTWeMLECsyaO9/i4QzQ27
	 OJC9zY9U92ttuF8ogJ896E9phOx2KLPTV1eGCVCQcW22oQYqNAi03jM2C2vCnri8CzqKf
	 wecXtclEZihO3L3kfjKVxSc4LajDyBkKLWO6Mh7eyPSAHoI3STpdd+XQdrZGPDDp3MuoZ
	 1oVFyOTiLFakmFSRQLAHp4SZT+gSdQeS8ikkfYeFoexN+5/FLjrssJLTDQ+YY2kgyxQDn
	 iZWhXB60dADV7Al4O/bbp/NCxgFw+NOStPobUjXJBjgqJ1eB9a3Y1+lhBXBikn3bpew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
	b=hjjH740z9o5vmoTx+3iAKa5TKQjhngIlUnuCSbjxtoq7C8TytIeqxqOCD8UpAcntD3ME
	 NcPuujABxqMzZOIS/0Zt3M8ymqSmA9PeILXW5f0jr4FClchFNtNjHw9ECY5DvxZC6Yu0d
	 7xvDHLtwtqmOPHnWOnhVaThvx45hstV3i2kpMsjrtbA0wJfUTjtVoTvHFtiDmTB24mPTI
	 M+6eIU+9WSS5Ktf1277jF7TrPVMhSOV1QsnbXomlZRgM4dxjTeelBJc+8KLTVdwaeR3D+
	 FHGgPn5WirTJab0TUktyrtVmqR78Q/6XOMUWtKaFqegzbuB0IZ0kKTnXE4hQovp1vsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXemoKz3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFB3606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BFB3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXemoKz3
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9a18ae44e63so243271241.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498419; cv=none;
        d=google.com; s=arc-20260327;
        b=bgEjv+Bc/WLe+sAhci90LF1ILo37yHCcwNx6vkggl4A/bQAbsOaAzdc4+paMBMgf5D
         Q0Uf6VVLfmP47Hg+zForkshEPauDWe3ujb6M8NP9vlk20vFSYe55cIzqMU1Jni0t+aQZ
         o7upKv15Bawwl5X84hvsRh8OoplJXpY0TXH6QGebkUVXYgzak9Jooz50tA17pZHxe8AR
         RI0irTT/M5l4t0LAudEsdKS5R+InoRzy5RX/Xn/tbTOaVS8/SbMD53kaEWPYys8xEsZp
         wCvFvksfVEQGIJ7VVvOPVXHecaC08rkY7t3FtmCd1ZXk05A/StKPaLPDzpJzh3eDkynr
         l20Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        fh=EU06+BueOBCuLwgP2Om70k82ssRYtBoigtINb3HMEWc=;
        b=OCzt8Dp5fPon+680FSROrx0CvnrHkoIzE21HKawFApl4jMSPy6JZQ71TD4/vdspO+R
         uXwAFCfn6nqlP/qtkeRFHI6w8eSS44fN8XoWoCbJikBcK9XIQgddeAel85+4h+r0OY/q
         av7QYNJxiZPAa61rqjK0AMGBdexpZoGCLi1PAT12kfOZ8ahnmY5hafhSy6QR54Qsrbqr
         eHYzY85TKyYnWn93MqPjHmhvhCq/uFOzj1jaovVoL1BRxal/HA4GQHGy8SVEAGuIoi+7
         2oAYYGpdYug/Zj7494OCLw265xEuNfRCsEp2Qz6iAQyD7u6rrS/QrYctmXiq8H+jUviL
         nkow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498419; x=1798103219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        b=IXemoKz36P8iqcAQNL4vG944hpctLlCwbCqNXUFCFdo9Tj4jMMfQRr8uNt9oiZN5Nk
         WRRxNF0lt8B+Z4QzOIL0mNmCKwhNAJ3KMl+u9xld36nqXZRMHDi6nKIJcKv5wKSUA5d6
         ols0+/bLCSDr508zBxb6/hKDl6bwkKoG5xqWY7Bo/sNZzgZrJ08gGssalGx8/m2goNP2
         f2N98IkaJfZbugchniW2wbiRY73bmXfqpig/tEOHhU3hwAE8Z3E6uKBg7XdgQQ0MmXUq
         dhcuH/+LGlcVXLYkt7FKj9ElviQh7vL4feMW7d4Lhjgdtjabr0AjlPwlULsurHlyb99P
         2cSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498419; x=1798103219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        b=q8UvprfebT4NChSbhsrEbk9ed2FnPRKfkKcEw4mmzbP7+0HdgoGn4g2aP8wttG7aAD
         RYn3rnVJpb1xAJyYICnFou7dQFRHctH0u/PYUfwexCg/CQE1dRBTB8UnfpaaMEXeu8lx
         4NK6AmR/4QIfWcGyjJgezx+18fXpz/XUj8r0QFayZsBKEvHGggoQnXMLX8PKL6ZS1y5k
         1gkg0VIFRFBe0sI3HaW4WtRopGyO11cbl3S5KxIM/i39jPLNFxfYDt57Mn4qLECFjjlc
         z4bqWviFxhjqupwEv4IIIPDdCSuYak+BokCBkVAziZvlhwrQGrjpD5hyjeFJemU28qzX
         4oQg==
X-Forwarded-Encrypted: i=1; AL+hErFVXKt+23D3w4gk1Weqa6i/NIPLBFUIgcJQpS2NXaf+4g0OTvQTy54kHsOh4Xf5Lp1KQrAO81yrqqM7m/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGD+nEb2l33aj/p0ejOXJSjuB/MChx0glXlol+qzTVRfGhQkIRj
	Yy0udfEHFUB31kAEI4dVWs3PpKM/9XIhR5dl/uDANQstQYAR8f4WLr+JZ1EZCLH2/CpLRTFue5S
	HblprB+95RmvGMwFBzvdaT+qjJhVlA4U=
X-Gm-Gg: AZFdTZc+5xI6UrEQunWBwcECqT45AhB2Hx832MTgBDCiwrRmr7rSrOklodN+rhI2t40
	JW8T3lDULCVZHr1UIKtdUM//A4f3o7u43wF6Ck8ulUE0s03FXWMVzUeiXiVHr7U2yBsuHooMgIt
	GceQXwGMst4o4MwD+VPgiF9f1tCTGsTRBAnhfFjpRD7M58alFeHNCSlo4q89LaXi55hNSI0luMS
	GjvRnL9TSNGSBmFxsBtQonDRqCu0nh/hb+Cp1X1sNHGOOMYiWCrCoOJHtRLOB4xa5etaujwJzqV
	PNOtmplVcZFtftsRLxaQZHLMUD24tr8NAlZ/7030pmUy/NUWOonoG6Dpo1ZeHtZe3h0aTIAa/qG
	wyeVy98+7BI8SdFDIQivc+nmPt8KTVPCq6chrGIuNKwBflRVGgCR2wPJJkbA0/L+lHejnvvoSW6
	MxggyWJtjGB3jlQGvtVBfJ8qdBcZzxT9rXB5kinLX85/CqAMvvVcGHG/wxGMdp6j0G0EmqaZPML
	fwbV77aNLLJq46D+WM9rFMuU+2Em4v1fX7Rtbq8+4UTg1LOWqh+
X-Received: by 2002:a05:6122:ec6:b0:5f0:145a:1b5d with SMTP id
 71dfb90a1353d-5f1bfb7ff9cmr282994e0c.8.1797498419401; Thu, 17 Dec 2026
 01:06:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh> <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
 <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
 <CADvTj4oYyH2kHOKiDNFtNBL_fmWDo8rgNy+YBH3a61YugSrpqg@mail.gmail.com> <2026121720-blitz-tipoff-3424@gregkh>
In-Reply-To: <2026121720-blitz-tipoff-3424@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 02:06:48 -0700
X-Gm-Features: Aa3M54pnlQuRTpFObbtB6gahHjPFi6aaKkwO3GxHO-c58XB0_LehhZtJmXS3EGs
Message-ID: <CADvTj4p5+dZs77-145BczZiqF+Wx1_2omsn_mPC-wMeGFncFWg@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Fei Shao <fshao@chromium.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jisheng Zhang <jszhang@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:50=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Thu, Dec 17, 2026 at 01:37:22AM -0700, James Hilliard wrote:
> > I'm just really confused why isolating independent fixes isn't the easi=
est
> > to review for maintainers. It kind of sounds to me like there's a patch
> > management tooling limitation for some maintainers that I'm maybe not
> > aware of that makes handling isolated patches more difficult?
>
> The "limitation" is you throwing tens of patches at reviewers without
> giving anyone a chance to actually review them.  And not helping out in
> reducing the load of the other patches being sent us.  Again, slow down,
> there is no rush here, we are all overworked and this constant churn
> just makes it worse.

I'm just confused why you want some of the independent patches put
in a series since doing that creates a lot more churn which I was trying
to minimize.

>
> greg k-h
