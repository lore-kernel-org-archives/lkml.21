Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798111256;
	b=Xal4jyCG/arEhjVbBImKkqy5OLsmsTRfciFphzFNUMdIWNz49DshDX7wImyWvidpiiuv
	 cH3DXXE4oAwGS0y8AvlLpVlkkqMOOoAo2v2LW09e34XQRZFn3pbFl6gBW6zu4DCQCu43n
	 EXjKyfGXnGZQzaG5YneUansOr9o+Bir0X+8NOB45qy1avOD3sBbj/M1nistjcDk0+NvUK
	 D99KH8XQKQsGjAcvKKPbqSSiIRD7wxigw5LgewR/vu13BTKA6htSCdsq/6ek+BpARGICH
	 iLNsWh3mGBazKAEg8YzdD6a5mkaxlpeFK40nMO+2eeaFAslN+V0x8VJ3OVo+AXe2YZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
	b=ljYk75bLtCfzswjXUCmX2Y2/Z8zQXd/eP+wdrVyC6hsHBENZb6f6AWbN7lw/8Z9Wyz2O
	 r/PkK13v1CV2QZwYwfcyc2u+9jIuwv0XTI9Fbxr92iSg6IpiGhVXt6lPW7KHhe/fvqxik
	 0sxpawYkZGjkndR9cEDw7/2qtw2sTAB5vF3LUcxBMszX/nuIiTSueNJJ4HRgFoMNVKFhk
	 zayo11CP8ezEDKtr4j9ZSl4M5AGv+f22p/m6kbf5NaD2/FrmPJVhVv/SWcw2HP8TSHxmv
	 xiMpAzeq3khoiukODYOrAIPyXgP8RQrXNKFPX/fTVFHm0hWuYFKrJxihJIefKdc3RmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSUgAG+k;
	arc=fail smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029C4606A32A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029C4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSUgAG+k
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8665dbe1d36so1734591a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:20:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798111255; cv=none;
        d=google.com; s=arc-20260327;
        b=feA1RJB/NgiOJkmMaScNKC+Z3+qIi3y/KZuViJMb50Pkv2ECoo6S0AavTYu+L68oZA
         uEJ08Iy00yFTUQywT+l92BwnXtEhP6eL8KQ06DXHN1CPEcDL7GPEJAoQv+4VRsFRwgoz
         D4iDvQXahkiUB+VoCQ2MwdfIZ4ILmw/7M6S1j93dcQi33O9HDF3O3FIt8MUw9ytJRqSD
         Sp24OzTz2m6wlRawIPu0lx0iJfjxiyVIeYpaC8YmpT3IyMxlQUMT+IxXOymJkZ89CJNe
         /pqac8xy8D0CKPAwC5LVfxVSg5kHWFqkvJKni0Gedhu7/HEjV6oLY+hxqXJYbAluHkQc
         ud3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        fh=qElHld/RSrXyOxOGB4ThZdJBjkOllvObzJMTiTRcqVs=;
        b=sPDK2/ZEfdypdjkVcCTKTMcfoC/yHjZ0alv0P8VKE6uP8kswWBQa3n2Hvn1YPvH+VX
         f2Jbcxwcufqy5mdPXiWXVCe0ajmIENTSc+NoT+veTpbjMYP93J6q0MiBrDg2oGj3Vkc2
         YIP3yGqh2ZmzzsAonFlHLUQtNG8xum7l7RAjigmRDtP+hGROsHyvsvNCM5aFyBvHj3oN
         cgm31hhIF04tt383Jpwo4teTiFrqEfMPVf/5+ok4mjtLXRl1Ju0ItX5bYFwZn5b7lTjV
         YGelMUysz/vO86OVORZMz29g1Bs2qtOFKd6iJE5TNM1SZw3CiFwERmly2ihE6AjysEvy
         7HJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111255; x=1798716055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        b=WSUgAG+kZHEoCREe7FfzoCy60rlZwUVlHAkRDTT40EgLYOZ2i4gCH7Y34gsLLnSDXm
         OrCOlEXuP0jlEealYchoZoysto2Vqv84qdcgkTW6v1v58PSozfo0KyhuKo2QkYVpzyGo
         Nm9xvcDOPUSWh1FULYF/8avD7Ld1bmd16vTzKXhDUYLGg9gUNFTU9MpvzwtJG/P/Ps+W
         JVMJB1g1wKiNKzrjMy35SC5eIqE5xfRuW8cc805f5SYV0ZtxWRCXtCxvX1tGMn7ZKg1Z
         uKj7U+pUP140NS3EdSkTViHa9jaa7ao5r+1j9mYJmwv6AI08XBy3x6Pt8ZMuYnhRf6HF
         mw2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111255; x=1798716055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        b=Rgo2VrOb0yjnICICOGleKlOjDa9kB0YlE1yca8m3o62lueHIMVl0DaHi05j5GLHde2
         Xcq+BkqGgOBkDX0KbMBHXCuGp9Ji2ZcG1O1YOO6cLVJw6C77KnsKCuIqcJItYEHemaX8
         SXnD+kXQl4Ezr3XOHRK/ODv7pjNHimRNM7HIadUoqsI6Pok3LPqodklU2bl7VayzeaVN
         shZ3ZsTI5A0ZfUMn1wDGZjowcrZaRKjABrbcSKK8kb8rnOFiEuUjQ09ho8ORIcMBcPBb
         7baMYxYi1BgcugyhKCRMhVTsU7Mab0jOP2+LYn8BCGoHYysKD9VM+0VlURaKZam78S+b
         VqYg==
X-Forwarded-Encrypted: i=1; AL+hErHmUENtXMZKYGAxy8Kj9L9bQ0F9ijXaDPLvsc0OUNGKZb+cnzzLPbL437bqSPUyzW1dyQaPcilmv90mIGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg09CodRdzqtDcc6kqk1PtCer5GW9cp9I8UcdxsZ6WAT+L8Env
	pnuY2hJpbzbgR0xGuqGQcXJLc58VsoISp/3X6hz8x7jPULt9SvQvlSpGea5YWb7oM64TwPJUqwa
	AducoZHE+lVeBGdC89XpcyW4Yvh6isfE=
X-Gm-Gg: AZFdTZeyXh3szDQHvGNqJ41IMBBfx/E2YgrI5ON+3Z2xO15GigoPtS/I77x+vMTx1A9
	G6VjO6TjjPOnJ/3mm6hLkOiHkSdsZZOPKnZXOF8ftivlQwE4m41dU/MRWfHwH4RUbvsRY28I0LJ
	Kwh3t8vBPECrA4OaiSg2QCwLeHdUG7Dm43JhVAFQlO2QRr4EiMyYoUrCRv7pothGSzBDEgMx56k
	ak6kAi3udSsOKUgrmEKEIXMNQViMOjZWNd2J46iSKUzCutAAdheoY+GTvaW9a/YzppYCVKdz9s0
	w7cKubZP+n2Jc0X8l5jnF8UX9ff9tKDvBGuxQ7t4snbBYVqUuD+lGEixRlyjatrxMcwWHRcbhEW
	wnYZnaMwjTe+DsFc0FFGJCibo8mVnt/MqdDoxnMRHaUcP2yWdqqkRQR3fw4Xz2+OcBB7pcp19JA
	XuYWa68zGG67PghBoG7Fjz6Izk
X-Received: by 2002:a05:6808:164c:b0:50a:6fcf:d287 with SMTP id
 5614622812f47-589a3345400mr8465557b6e.37.1798111254896; Thu, 24 Dec 2026
 03:20:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223095529.953352-1-akkun11.open@gmail.com> <20261223095529.953352-2-akkun11.open@gmail.com>
In-Reply-To: <20261223095529.953352-2-akkun11.open@gmail.com>
From: Chuanhong Guo <gch981213@gmail.com>
Date: Thu, 24 Dec 2026 19:20:43 +0800
X-Gm-Features: Aa3M54pW6aKVwwCkbC88rTf9bUIib1fhc3GSKQad7_dTLBRljciQF4VpxZocFxw
Message-ID: <CAJsYDVJGSQSTKX+nzA98CZMzuD6CPSHzOC4Ngsege-+UJ6_3og@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Ryder Lee <ryder.lee@mediatek.com>, 
	"open list:WATCHDOG DEVICE DRIVERS" <linux-watchdog@vger.kernel.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi!

On Wed, Dec 23, 2026 at 5:56=E2=80=AFPM Akari Tsuyukusa <akkun11.open@gmail=
.com> wrote:
>
> Since MT7629's TOPRGU reset layout is not compatible with that of
> MT6589, so commit f20038554558 ("watchdog: mediatek: add MT7629 reset
> controller support") added dedicated reset support for MT7629.
> As a result, `mediatek,mt7629-wdt` is no longer compatible with
> `mediatek,mt6589-wdt`.
>
> Move `mediatek,mt7629-wdt` to a standalone compatible and mark the
> fallback as deprecated.

I would consider mt7629 wdt hardware compatible with the mt6589-wdt
driver, as everything mt6589-wdt has is available on mt7629.
You just don't get to control the extra reset line without the new reset
number patch.

--=20
Regards,
Chuanhong Guo
