Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229120;
	b=gc9zwdIzJOJEf6QRTYRdFbUy1Tq4ucT+MhZKpUNKxz6fH1p+qb3jRWmgOEI8GQnBhR+8
	 vYxMan/HGDCctxAl2ox948Ivc/Ja/56ZoLEiTiqVAX9p5kibw3s3Jg409WssGeQ77/fcD
	 5mN3JlaimYgT/++OxE14Pdgr94QvjwHZnk29rrvX11Bz4Ss1EoULmfzdO0NFh423YSGLL
	 jTrXwdKn7X6dDRj2X3zgCRQddI2ntCTtbvWQK6zkaTeySBYm894kAj4XvIQwPPHANAFuo
	 m7b+opikb+oQM/x5auDMGaYrShbXoy7DhFoNmLKJjkLrzluGRpv0t3o0B7920Im8heA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r6QLgklH1jg1hV73PN3m4BlF/Fr9rsK7U14CAWiseUw=;
	b=HkLO+HK7ctX9Bg4C/TdHzPNGbXd5XENGhgYG0xUb2PSb6eV1ox/aj/FAxKie2dslXjyE
	 KYcB5KCBOvh+P0Ciw4bL/ibdMVffICQN8iUgI9SK5ii2UrdrAPmtAW4N+ORabcQuPrImh
	 ZmbEWd6k6mznMBDn3xfBJEplXNE1TYSyGpsELNK+tSxtmphVe3mWZewmfhojKjZSy09lI
	 QtiNiL9y75Y5ionwAoQup31u6cShLhioOqPSlafsHPqem0KT3PQUR6sAA64NKyztL6Qrf
	 3l6Uq753f71jEFe+8CN6qTrRJcpxIe/prDXAEPp5zIFTJk/WXiQnWt5JMfiirqS9kcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="n/JqT/yE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CF3606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62CF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n/JqT/yE
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a018493d57so68955e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:32:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229119; cv=none;
        d=google.com; s=arc-20260327;
        b=dw/KMB5rvxHvBPy+hx/tqWshXYf8BcPbyP/pK7TtIhRuJT1bwsIxTop9KZ8uzCEzJb
         yadwfj6V5HxDW3vuXPbAzA/AH1EO/XoxV4JvoR/CpWwP0/WPLaE5xPfYIE2/X+iMp2Gx
         IZprqRZGqEc/MoUTnmIjlVfH6isQi6A1F9GdmXC7y2j2pt6XaRVhkMTI0kDUMsAKx/+j
         43JohE2iaSe0phUUSQmHYtrgLXY56nscB+/1t5jjsRuYF75/IwRCu6wubnMvqLIokpZH
         Su3gK+/SVlmWPJ82KcaXuOKXcHXiZZhPsdZa19eibZNfo7Z9VtvaG6hgMmO83eU1qCwD
         cHUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r6QLgklH1jg1hV73PN3m4BlF/Fr9rsK7U14CAWiseUw=;
        fh=7N1leOhn0MqqGe7rEufZfAzKlKMpkqz6nY2GBeW0AcA=;
        b=LDJwyDliyTuk9MVOUUI2rOTyXHS2YlznNkBt7mzdXMFe+YkwuSoqSHfEwAx81ClXV6
         XoFrGf3U/UHMOoWAMOiSZQFt8slZyvOyjywTGaDEbKTgFtLd/txodFAEONO2rjRRNJSK
         K7kOtXVtijWBDjJm5hqtXL3Zj2Enn0BLZs2NwiEaIimjpb/CwBvimUtOf4CggJ+D3h/N
         xfZiMPx2Llsxqcz5GjV/O0T45on27TxTD1rqgwsjrvbdPftaOV5DwmLhrK6l1NOSyIgJ
         xULv+2wSALLeIqDv635VLK4U1YUO61xpoeTtnjVgP2BlRfqT9fjgduARsLXFLcZnvUh0
         /5jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229119; x=1796833919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r6QLgklH1jg1hV73PN3m4BlF/Fr9rsK7U14CAWiseUw=;
        b=n/JqT/yEX62jcmmVcAMBDif6bjrHb8lnifcbobNHS8yWpbX1GPaUnc3ysPN/zkOuur
         ziaW1z0Kfv1CJYHZVT9eD0nRJuY4m9oUGJUrxcZL5NS6y+yDATp4/2zsGgS4ZWFk/x3Z
         UPgu+sdIkc/MBVv5v6cjxbmsi93uc9OIuRNcssb7byr5SmG1OzZQGhxxy2BBPXXhKDIV
         5cBiCLnJMh4QD4v394u5pO3xCqai0QJ2c/N3dRP9sh7t0rMw2CdGF4yd6bEXgc5sf2qv
         LOklSRh5ldc3slGvH/GxU1kgef3poDebZCm834Ond6oXhi1Gj5YDThiidxr7nNqgt4cZ
         ZY6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229119; x=1796833919;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r6QLgklH1jg1hV73PN3m4BlF/Fr9rsK7U14CAWiseUw=;
        b=147SQjHC5YFBWYtTUvEY1DoaeasrfO3bT/J7HfHwzm4vF5H+aD8F7UiGsGYNvJUpya
         0NobmkCzPwT7BeHr8A5u48Y+6KZBMSFAmXFFVu5cdSb3CijEvk66MQThKmPN043NMYS/
         JiQLKWBJinNY9gQSqwNS4DDaxyAFnm53kTG3dCBNoAuiaG9LXPvaqblUjE741OqsX2lQ
         8ntzMl9PIgvrDYQuQ5wPF1X9qxbI/vbB7xtZ+9tpFgQoOAHuAdZcyQnrQmfc53rlKFT2
         aC8dcp/FYDFMm2QGOD69uebJtD+fyTgFVnDZ+PP9JskGW9apM9vPeT2FwL68jBVSy+4v
         VKOw==
X-Forwarded-Encrypted: i=1; AL+hErEnexkXlMPlUa89zUO8N1XNQ6w+beEqS1uwP8/r3WotcK5zedLr9RFOfOZxVebiQ94JtrSyU1WEnWWee2U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9filbX54BcqArvn0ijSzcqPXgRYGBbYaMD8XJADsmks3so5bHl
	SmYRl8p19Rzc5JFhJhXhkDUfS210pHE5/kJTrLqIHNOJE5DgTLuihgOXnsCjX0OCFgqCCJbt3XZ
	bHEnZ2l31tEXlCmR800q8JFrxFAK7LACUHhqv1GhQ
X-Gm-Gg: AZFdTZcKTRvTFSjMYz64qxXkY155+T0aFlfhs48DSvU1q0No/zGE1plx2Oxp0wf2l5i
	OkPYwjweSQACT/LrRxLlz4gKuaBnxMUvHdGz7sy4qTvQymr66Eo+Gy8ADCpxqYr1I+wzRyp9B0q
	JIxz5NMCloVDA57LVNJL6rR6EyacPlKslq/Rj9JweYv8l4rLGdKgpmIbLj9m8dlXkH8c/J64hmZ
	kyvS62UOIUwngMuk/13NLcIx0JZD//6ToOo/33pZiCBquhrfLTQ8PpBQuj6PumncwD4V/frKlp/
	W0Svy6G8kC9/AOv6zqgXt1QFQajkpLb+oywbtcvSceAtH+HC/tyLN/o1l8BiZQokGSELz0AoalU
	AHeCJdjNBK6Q/EMw8DkuxHPQnprqsjU9KEA==
X-Received: by 2002:a05:600d:864d:20b0:4a1:e7fc:fed3 with SMTP id
 5b1f17b1804b1-4bbd7a9d021mr761265e9.13.1796229118455; Wed, 02 Dec 2026
 08:31:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-tyr-fw-parser-v1-0-8aab2a711f9b@collabora.com> <3A70BA02-A671-44DB-B5D3-0D67C88A7785@collabora.com>
In-Reply-To: <3A70BA02-A671-44DB-B5D3-0D67C88A7785@collabora.com>
From: Sami Tolvanen <samitolvanen@google.com>
Date: Wed, 2 Dec 2026 08:31:20 -0800
X-Gm-Features: Aa3M54p5JQ6_4w-xuBA7FgBmIhINuRHRTDbmeA9FVlMal3gQV6OJUkDV9uau_mM
Message-ID: <CABCJKucuV=eqW5ueqpGRNsUaoBnrfx01rWp-+BOP5Ua9uLtUJA@mail.gmail.com>
Subject: Re: [PATCH RESEND 0/3] drm/tyr: KUnit tests and fixes for the
 firmware parser
To: Daniel Almeida <daniel.almeida@collabora.com>
Cc: dakr@kernel.org, simona@ffwll.ch, airlied@gmail.com, aliceryhl@google.com, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 11:40=E2=80=AFAM Daniel Almeida
<daniel.almeida@collabora.com> wrote:
>
> Sami,
>
> Can I add your co-developed-by + sob for patches 2-3?
> They are basically your fixes + tests

Sure, feel free to add the tags.

Sami
