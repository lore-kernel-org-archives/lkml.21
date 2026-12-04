Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402117;
	b=f/M+cpTCAvfZ4VVW2uXmJAaxWoXqtT1tk5MXrijdD4Y8hy6BtQR9DiaN4yp0TlqFq9I7
	 pgc9lD8EE6OOim2O59BIxiu53LvlC0x2tNswckt5pRc9L3hNtjKdKSKJVsyCbPoObMVBO
	 6duH4osefdSfWuyeC02am5f9lis6wRAQdJuXEGU19dgiFsJTeSimA94By+nhjkY/rakJJ
	 CDsP7pJHO9AIafiztFRl3CtXGRSz/Q6uOu77Ov/WYHG+n7UX51HdYYC++w/95pN+WrJE0
	 302imZOUOeZfaWhMPKt9N2JQPP2QoTQVT7YRF8ODsZ3cBmBf06rlEuPNfqgY3IiQLgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fZjBizBVN7LedLDbpGNiYIw22RKFerPmaATLCEX4/Xg=;
	b=JkQjuJ8GKxq0y2kIw1WiQOSJfJxkUzmu5JSUkfsREFTUvlW9PVBFvWIHcTLRGVsvFmM9
	 DJL/UNXfks6B9WTT263oxVaF9be0R4wU8LNc9UOKIpIt1vrzDHzhKI9BDq3+jRxpwe0Z2
	 E015SAskWWOKjdxZ1DANBQeqo4pm9ch3Y3qZxVc87yJ0lFL6T/9SFAYnQDwCepleM4wTS
	 3kgxVEeWuPI+Lv1kYzAcTnxTrlap8IJT+hiu8h8CI17TvCOQ5uzwjqch3KhI07ayFN+BI
	 GuNPRtLjEWIHkTpw7818rlGqzDQ8BtyMOcXEORMkQPSv6L6QWisHvL41/JTLuBo+RcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=csRz9Esi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E796606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E796606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=csRz9Esi
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7d2ca055399so362752137.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:35:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402116; cv=none;
        d=google.com; s=arc-20260327;
        b=YW1X+uiS5zeodzVPou/NBAtU72sByteBNgSXoddL1Wk1ZMQvdvwERB0zT12DV8bDno
         /IwqCLQelRJsxKm99gUQukQd35VuWzDSPLQLiUxhSlM6wTZwgPeHlm0+RjFTH1ozd/ND
         dOD0ezVpQXF7ntnPi9lzHZH2PLL+KHuOdBXDwtUtwh1C/qzZyHYYu3MJU+Qv91Jli24y
         rNci/RgCwY+EzRmMqQBYCmfnQW7ujnXVC6VAxGGY08HrapSBv1v/IT8pKm0Ipg1BwnLS
         854jYYduEfKmLxit/PSJrnEaPDaGVToZuCgT86jagEvvhh7gVvonPYzJIcnwgGojl3EF
         eZgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fZjBizBVN7LedLDbpGNiYIw22RKFerPmaATLCEX4/Xg=;
        fh=9LQlccD3+oYXK3cCO7LMBeq+3wiZcdD7XPF1ibdPpko=;
        b=Ku0xirT25XZzui1ky3H2PwTOjLsVzZqNEmaqdzs5/rwTQAmez+GN2d3iuwd2+X9Cus
         9UD41lD9aZGNVll5JWy2MsaMK11CuDlxVKo0m8Bx08bDvQrbhYJvIb49ZCJHlf4zOkV6
         qXGWkfkTnuovOufNp3vsmHmWsMIoMkBac3gHfAoNkAto5cJOay4rNtNr2Lbp4YOWUntM
         aH3R7l0fPmMN5tXa9RYSBThEo4IYxv2YmCxc5IKS0Sr4J7gtJdtX6WIyXT+ZsLIyIzKT
         wnqmdfUNcmzm/eVCSvkSszvVKPGWCqAPCptvu3pc4AwRdPy1xeRtTymNSV6BuZVr9G6J
         CiWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796402116; x=1797006916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fZjBizBVN7LedLDbpGNiYIw22RKFerPmaATLCEX4/Xg=;
        b=csRz9EsiiGdPNA8tcWUDWW9AOzIr7FNqhUoLvZyKBjK/Ld0Sp8DlGH6NGZMocM7dD/
         8Dspwnt5rG+rP9re+2dpCbnKMc2TUDCaIsswRQkBagvi6qwOJc6IHnWOqiwfoRQQnMBK
         D28T+0Jn5fPgu5jkWiMR5YfWXQI2F70AwwUac=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402116; x=1797006916;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fZjBizBVN7LedLDbpGNiYIw22RKFerPmaATLCEX4/Xg=;
        b=gcAOdFNkCCIHUSSBDTp1G2q6r305gNSSXyR373SgkNglC+b9KNrCoOs+LafEEO95i0
         oT8sVDj7aTY53DMk3kD2wENnNNq0c+I6mKJSBRCz2+GQnr8EuiOtbY3avbH00w3gvTAX
         /LkcaGkMgFBgUe4nm5KJ1hI8f8kvwdEOKrqtsNCjoVrVlmjeehFgvg39pewkIa0d2eKd
         N4ScWILroMRYbdz6j86ioHjCGRou6Dt+b9ccVSZpit0/V8jADHWMdXTvmYDc3N2LPYqL
         2HQs3kvxjTFwTG/qvEcBf+znKnR0RWITr4ctasxxzfNrgzio0MzI8d80mj9T23lfSw0g
         LYMA==
X-Forwarded-Encrypted: i=1; AL+hErGF0ozmLBdFgSyecac6vG1uXHwsQq8ejU6mN6cvOc3gK7LJNpjg7BBsQUq5qQw7nz25yrCm+GzpxbZW+to=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wNPQiUUklDOkWfwXUIk5jzpFV3m+o9MpRoE7fK0nVCZ+ugfvm
	edo9Nx7WS55IHmbFtfY6/yknEFoWXU10EKoK6FsWEsvXz9MGz5ayUtZrmbfLbyE6xcwhD225mVL
	Kgy4QoynBCL9FjOD+bT7YD+nxsVR3KcQ9iCH3L6PDLg==
X-Gm-Gg: AZFdTZevlEAs2i7hn8BE/Vo71S6Yp4cRMWpIKU8eala8udURR0SCJdfMY+9BFnId6ir
	tQnQ/unbJn67og4krwaIF0a0YjICnxV+7MMtFr5p0iHPvTNckVaDCPmZ1NRSp2JfCf6cPzP2lHe
	Mq1ywLXio11gp/3YGtkvtBH7FxB/6WgsSYLgnlOV/OjCRywCKl38JLTURBPuj2qTi5gN1xyjkWC
	+3nwml2yuFkioeJiDx3i7D5Po7jET9xO7QSZRLfZZLe8Iz7ZtTSFTWXKLr4UDgxsoDvSIEh9gHF
	TApZC+dCpJvQrdLw+EMSPoXGCpYH3xDqozc0n/PYQmC4s2vvwGWNASyJ09EZPl/e/6gYRn3cWDt
	BCTMVUp99chLclB0N843mSgew7pOvV4SuWb1b08hEofjPk0msTcmyeJu/0s0R3iDY5g==
X-Received: by 2002:a05:6102:148c:b0:7d0:b125:79c3 with SMTP id
 ada2fe7eead31-7daec85c4b9mr2025903137.26.1796402115672; Fri, 04 Dec 2026
 08:35:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261028131823.2649142-1-dario.binacchi@amarulasolutions.com>
 <5dd92812-f44c-47aa-a8e5-94b0c1fd018a@foss.st.com> <943381b1-d8b7-4eed-befc-a4b93fcd3622@foss.st.com>
In-Reply-To: <943381b1-d8b7-4eed-befc-a4b93fcd3622@foss.st.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 4 Dec 2026 17:35:04 +0100
X-Gm-Features: Aa3M54ohNaIbVBKuUPMcblhS4wBV73RXTwHFS2lyt9IK_9O1wy_lvRPQtWp-tFw
Message-ID: <CABGWkvqebXYEitkmC62Lz+=u2fsbnaPitwHctv27eS0ZoxURow@mail.gmail.com>
Subject: Re: [PATCH] drm/stm: ltdc: create blend mode property
To: Yannick FERTRE <yannick.fertre@foss.st.com>, 
	Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>
Cc: Philippe Cornu <philippe.cornu@foss.st.com>, michael@amarulasolutions.com, 
	linux-amarula@amarulasolutions.com, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Daniel Stone <daniels@collabora.com>, 
	David Airlie <airlied@gmail.com>, Leandro Ribeiro <leandro.ribeiro@collabora.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Maxime Ripard <mripard@kernel.org>, 
	Pekka Paalanen <pekka.paalanen@collabora.com>, Simona Vetter <simona@ffwll.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Rapha=C3=ABl,

On Tue, Dec 1, 2026 at 10:07=E2=80=AFAM Yannick FERTRE
<yannick.fertre@foss.st.com> wrote:
>
> Hi Dario,
>
> thanks for this patch.
>
> Acked-by: Yannick Fertre <yannick.fertre@foss.st.com>
> Tested-by: Yannick Fertre <yannick.fertre@foss.st.com>

Thanks Yannick.

Could this go through drm-misc-fixes? The warning is there since v7.3.

Thanks and regards,
Dario

>
> Best regards
>
> On 11/20/26 12:27, Raphael Gallais-Pou wrote:
> > On 10/28/26 14:18, Dario Binacchi wrote:
> >> After commit 860e748bddcc ("drm: ensure blend mode supported if pixel
> >> format with alpha exposed") we get warnings at boot:
> >>
> >> stm32-display 48010000.display-controller: [drm] [PLANE:37:plane-0] pi=
xel format with alpha exposed but blend mode not setup. Please fix.
> >>
> >> The LTDC blends the pixel formats with alpha by straight alpha, the
> >> only mode implemented in the driver. Create the blend mode property
> >> with DRM_MODE_BLEND_COVERAGE only.
> >>
> >> Fixes: 860e748bddcc ("drm: ensure blend mode supported if pixel format=
 with alpha exposed")
> >> Signed-off-by: Dario Binacchi<dario.binacchi@amarulasolutions.com>
> >>
> >> ---
> >>
> > Hi Dario,
> >
> > Reviewed-by: Rapha=C3=ABl Gallais-Pou<raphael.gallais-pou@foss.st.com>
> >
> > Best regards,
> > Rapha=C3=ABl



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
