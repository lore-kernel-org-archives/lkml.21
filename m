Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928133;
	b=iMMCkw6JCqzLzc3axs3/RZY7NJtkUgCQwf3tIdQT5l8Fz0k0D4RZHKimhfwV1Yn5MJNN
	 1QEWi+ZcgMiSgR55AtFtQApfW3p9ewLbSLd4Ansgg8BG+i89I5GL2WB9d8C82/9MwtXXH
	 9hBW5hdDCPC0iTd5HmtNu9yDaq33N/paCYUAQPk0Py4WSMDm4ROuwdLWBH/e6sqcAaMWr
	 30C+iQJx7BkOUWiDUsfxwHm4+lq84zDr5Xl7eyHWEdp8XwyWttt4+4HHSnVxl39ZVX9Om
	 lSTybqMD1syIYVcLah75S/zsen8YkJa8DAX9SZZpxCEDT/qRd+iDAjxQq6H/u9WRSDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
	b=TQS8BvAYSlzo/HO6xnRsohXjFLmWl9H/JOBWho/Woc+4AGl+Zmy6vQFxBqutvySA6URY
	 1wgQ7i3lZOa2rf3pWwC4ltLVCrySbFDP5MP/X760YWrhUeIz6R6lYHZUVhir8WzusEsVu
	 bBglELk/NtbvKGRssmv8LhqqvQkn4SazqUK7NgNqtvIFEtyel/TEt1t9q8ewzvX1vBcNV
	 hsY0QdD2Bs/YtCcBRlRBKFBG6J03dMYT/adlt6EfShM9FPDhm5FO3zEiRIWiwd6DU4vHW
	 HkkE8ZpfbmRj5N0DQ4f/Tbg7fsvaFUUcdXh0/ebdr2HX3nDLHhFcEkWEwMyo73f2rpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qq2WTSot;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94663606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94663606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qq2WTSot
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab5b0184aso1495126eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:28:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797928132; cv=none;
        d=google.com; s=arc-20260327;
        b=fTVJThUmJNMoWlDIJpBDnEeaVpUVyi+5gJ3ka2iXj9xDeZK+U7ogMEHWVtfFgTyQ1V
         f6ZqPpgHTNp/rtCifZm17E/Br1qFIkySe8bKuQuobcPBdCUpWZGNKQ/V8HBff9NeR8pJ
         Hf41zWyX/UZykV6pXnPccIMPK6hcaFHIf5115ZFSi91veWtbBjMrKhnsZAROy65OhbKG
         /RazT8ZygWAGes7q3mF/DpuqgDFQ3kRfbQ+h9zOC6XKBq0VocVGQoop65gDRmXXJKIt/
         G45eZi951VOPfteG4kb7t9ENGE3WFUdRmyP91CabLJg37/7BN68l+L1WomfxWpmNLVsU
         eAFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
        fh=Kox8v0QGvHk4HMk2zSqPQXChKp+SHs/7auAsNZdI5Rg=;
        b=HYUhDls/XVWBp0h+JY4FLkzywVCHm7q05NdW/osryLkdI1my/wxrU7aNxPMcQvclIH
         KqrOvEJ3v/sRMxm6GnAfoo86kEcpA4+dbhUCvN1ZbBNmcitXbBmIvWrU6HoPBaSjXP9S
         2ADRu+av3UEE9qAEAbXeks+PM/O/IIF1nWzC1q7z0hmxXY2CCgy8DzUwWTD73b1K1tXT
         UQelcTnhrBwRl0/GztiXzFQ4tYA5mWyCprz3c214FLaooxSDClBHwXmI5bMrX3+766qS
         plTlCE6U4/XTrL0w4MSXaOzU7b97575y6cu7u75UUoM4lgwkaP+0OS5f1iI/8p8ZZ+tp
         ScNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797928132; x=1798532932; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
        b=qq2WTSot1m/58zm995qRPo+JSJnpTx9TK4jP7SjFsI1MtRzadybWJo1cqoAL0b/0Ib
         /2KWtLCvdV3DoZpgxEb77vZLrCxQXZRWoLmt2n/aYMQOwp7eAPAZ2oMBDv6ejh5HgLDA
         JItRLqbdLfO+3pk8DyHus4XNvSE8T9A9FI8b/OFL+bF/YlVdYXY3jPoppwAhRwx9HheX
         cT8Nl+hQwxlJb7gMmyJa05tOL1qsyj79rlurxI3asnjYUW/OnWVFPJoDoIW58Os24XFX
         aVCsPuNeYqv5odvZn1F6JntwkRv1JS5nvocSOttDxI70Y3BR7+YQfHxjpV+bNs6nuf07
         wYgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928132; x=1798532932;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SN2TvFrS2wiwafuKhjGCajWduzgbTv5QJF5SM/14CQs=;
        b=jwLY9bsN/XdrfEPzZOJ1txgB54qA5zuTqZnfHfHDrIJWs1/R5ciGGAp/SLqvOIN2/2
         xg7dn11p4btkFT8voimJL5U9y76WejjPwkE0QuzRgQU2RohQuKwScpqr5uOFBdYgnXhy
         z/U661cQPyjyCxIFInDEnREW1qx2AMmKJ6zUWwphI1N+/PqWe8+onICtFnfuCiOgofdR
         9A5RPfFSFRrLF8pvCgSTCPrKzTioR8AERSyV60lBO0JSYb8XJZOUDxciWTFO8Wk8uGL6
         LXuUbEfJoIN5oFa8un6ohj36yARPuo2Vb4WaLhjy8+O5FXOFfrIqtX0fLRu75k0ax+og
         uPNw==
X-Forwarded-Encrypted: i=1; AL+hErEy8vzrYQSo8zsiJDb3pjYuyvbnhxtulVB77vcd4jrN9H3jfd+g2LsvrzYl05AMFyewBFngZJaE6ZnF4RA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFza5QDiOelZFrpFmO4hTLeQ3CxufNehDo17wL0bsECH6GZg8lb
	CXvWzIJ5uYAZGNRVb/O+utiGyZPxejuWNy8DrHRBZEMkYvvV4GM16evuWW9ZR8AT5rTynzuctTk
	o7Aur1hMZH4w1QkQPTfKp6GI9yAsDmr8=
X-Gm-Gg: AZFdTZdxsVEearycVFgBzEnNReZABNRH5sLJuPm2J/cMXqN1i9TXDS299rsd4DXNcH5
	BPl/ojBQbMWIKqFfY6BcfUDV8X0/RunkTGhMXQJC0K+BAcD7PrRL2PeYcbjHJ1VtLYueiByFNBK
	C3DaSas4PGeaifpJELUz+nCt312rO49YnJN3B8XeXKDysap6+FDQSwt+q9AWaT123ov0f7VxFoq
	RnRIpg06uAoYi6DtXwAMGCBeCyTIbUaRZtcoVonUwSAHoAqScswPvAqdNwlrc3KcVJ2CzFR8BAa
	4GMQvT8wgViHDym/FMcGUjdYrn9/h7SpSu9pybajWXM/HihjIlyt1MYJCEl17ObOgPG11cl56bM
	P5ruOGSlQNHp5rQhwZMvXGdmse28nRLcGhq6hma2aVZHuF2lVt3dGInUGFc+mAcqWQoxRuVoHmq
	FvRle4kmCK3PpXhh5rWV2L0CrsWZXHYqSXhBN8T75AlIDTtay4INs=
X-Received: by 2002:a05:7300:8c2c:b0:376:a6d7:8f6f with SMTP id
 5a478bee46e88-38b182d3a6dmr1843736eec.17.1797928131208; Tue, 22 Dec 2026
 00:28:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com> <20261222-lg-lh500wx1-panel-v2-2-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-2-6d3c57df97a5@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 22 Dec 2026 10:28:40 +0200
X-Gm-Features: Aa3M54rOQoWyV1HVUq48zgXEhfzzhedwz6XeC3IvGa81-l7iD0T2D8WZJTiTr2Q
Message-ID: <CAPVz0n3hJnDo62HhtyZ6qnvUuG5mAFV72MiaiJY3=tqpwvqkfQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 21 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 19:5=
4 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> The LG LH500WX1-SD03 is the 5" 720x1280 DSI panel of the NVIDIA SHIELD
> Portable. panel-simple only powers it up and relies on the bootloader
> setup, so the picture is smeared after a reset or power cycle.
>
> Add a dedicated MIPI-DSI driver with the init sequence from the NVIDIA
> downstream kernel, both supplies, and the reset line (requested as
> GPIOD_OUT_LOW in probe and pulsed in prepare).
>
> Remove the panel-simple entry, as the SHIELD Portable is its only user.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  drivers/gpu/drm/panel/Kconfig                  |  12 ++
>  drivers/gpu/drm/panel/Makefile                 |   1 +
>  drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c | 223 +++++++++++++++++++=
++++++
>  drivers/gpu/drm/panel/panel-simple.c           |  31 ----
>  4 files changed, 236 insertions(+), 31 deletions(-)
>

LGTM

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
