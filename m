Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797855069;
	b=YPCQG11SqwMNEOm99y9fbWwwejJj89LQnOui/mivS0VgUx+j2Q2bJBlvl7oJuVcCvDfc
	 iRSn81vofmlfv1MDH2s2bUl4WGR/HtV8kclAVOI7ZR4UmVVU7Co7vbcoDTON7wIsJb19l
	 P5inK6VKl/4Y8kYLfw62LfBXlRjYA9LM0Xj6I8zY5hmRWsHKSj3TLHWRsKbffmdw29siV
	 JfyJ1pwvQkJq7J79yUYCRu/kxCN7H5+Rj4bl863mXcaWIOH607RnkwSWzQTcXQn0vOdj7
	 RWflyxpESPA2UQfvzlabJ6B/dJgVeOAtgMV8c/ZkN+gNsSjIgk2UGFcB9J0S5DXUzgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
	b=pyY3N71DEqVZWUto7Y5ld2OMWMH4URtC3gVqCJVQlc0ZyASGznuSg0HocHF0f1eF2fKf
	 L3HNnV1UcnmuzeF+WH2iUOOL7Jkcp5tv+B72UoL7KmwUk2ycToP63OHB4mFG1Fy3hK9Lz
	 uLhH6MVLg5KdDT7Bd+liw7aaNa0Qgv6hwHZXstZUYfdUTpQs9WWAYvK7+VJ/0G686VSoG
	 0lhd8cJabqpmQQMfRWi4evFmbz180gNpZ1RP5DlhDAJiqrqHrI76nnFiB0G8Cbw8t6+8H
	 1ZBXPFT5QIVQLEsEaK+JrLgnwHwJnvlrOxwKJ/5/PoSv7pNXsbPo6+Kaaxcc013Bssg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3EpXaiJ;
	arc=fail smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C30F606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C30F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3EpXaiJ
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c598e3634b5so381518166b.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:11:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797855068; cv=none;
        d=google.com; s=arc-20260327;
        b=ds96vVGcHBgzRvhoJeL+lm3/pQ7rLwk6OkmN8dMuNCrc77m59xqw5/MNZR0/uauu+6
         pMAr9sOdpfBlFuBm3v6UCT3Aq9aOv089ALxxOSkulpHGn4J1FuOHw2b1tdY3OQhIenfj
         ebpjdb6uXiW3kFHkHWze/cjsh+ViiQPKWVTSiLkcmVXQmFbS5+GMybFbYITPR54g0+Kp
         YpeVL/OM5jTxk3mmavCng+h2aFJut11xOH8JelijIYm8b6aA9/8nqSeOSyg7MfkdtCIl
         97h7iIwU67DA3qKwRgDoG8bNnkg6t8uk2Qn4aX3kjk5Gkc7/d/5pqo/wx1MJecf85N3D
         9Eqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
        fh=k539wc/zQ6ui1QMdUfDaxryxyq1z+O0BRkQVljVTx+8=;
        b=rPzGlBds/AwSoxd08HVOAT9ACH/UE7Y8Y+MKQgF7lDAEag3fga/jjY4mdeXThbWtaA
         9OeJJdDFHbc/X6q4Sk+jCtJQH/dnNKTckazecet57P0BrofFbXGb/sprLNJWXjwJ7ruf
         +EH2Weg07uBJpGMexDa2MOVtGkHuEGoGPJgcIAi60aCrfyQvaKiTqG+PWjztjGqSpeEO
         w1pxiYNc26acQjXLLvGwla/xjnNQBU4H/lcZSJpOKOuRjJp7EZUPuwS7mlaabdfvLowP
         rJLvquf/STNVKt1UXyAlCQU0M9sWoV0kZ+a+7XkSNY6s7kpfvoGvyvHs9bY9rlSJnPWi
         Gvnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855068; x=1798459868; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
        b=o3EpXaiJshqNMtMIAnxBPZUKnB6IVI+lrXJGw/C+IFiAXCFBdkQOY3+F4W1MV0tum2
         mqYzbfYOO9IgqqsGdq4wqxa6DRy488qgtyPQ82+KkeG1N+csH8X7nCC1lyg31+v3jCvP
         vdye+2rNbSHlYP5YLdEicVHfxviljpEqBuVD3nrcUdPgwNCLZLbbBXFpJanqWmxLLqPG
         Ff+Wrvp2OPaJKdQ3j1y2Fj2gynJ3oXzeTrBV+bOeCSbAjixwml8hLE73ymyIIPlazUVv
         dhR61WSdoErjJcOX75cEtKGsX2VMOv9fMFIbnmFiXzLSaYl93SMbTkfWBsL2oH1OiBli
         XJdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855068; x=1798459868;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
        b=AOQpLljZLY7TjpbUDUtvTiy18xm8uA6BEDqA92hnukYEY3tYQMYqf/IXkq5exSgZEe
         PaxSvYJTnKpspMH7mWCY1YPyOVDUFBo1amPfxwFt4VNk87Ro2fw0RaVTLhrnZ/h5Gk/d
         apXusvTiPgl4wqHqSJxHfgj8k2fvZs4qLCXUVfM4lC47xgYa4MN7YLYctqlgENJhKpTi
         KCUrKeWCGmS+mT6UFy1Diq3yu5+kbgM9F39pbDkUOX/YQAcYrmVI9L+sf6GaWoQ3QT54
         8Nj5a1Fm4EDLlSHt8W04RafsO3IKfHnehBWAi6riVwDg1db/3cxM/DQ1vg4xhYcrue9d
         crZw==
X-Forwarded-Encrypted: i=1; AL+hErFJ7+WVbr8dNan+1S5lksE1axJX7QQrj6YswZMDQ0VkUNrDQTorzfeEVpCy9QuQm4xBXz0StSIpNZQZsUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7coynCjD7Dc4Kh2intUCPol6prXRyP004PBbOG+QWF0AjZ6cQ
	sLLxchCIu1a4bzUpgIoyIkn5tyc5TVXyCLGbCR9imraC6qmnyKTJ6aw3L/bPxE3KE+IPqrskoZ8
	+N9TG6fQopN3wn5roW8pZclPzwppH+Gg=
X-Gm-Gg: AZFdTZe9N7oc+3pdIwQjzwf05Y2/KO/y7yUeNqsyhFRTG4d7YeXq+Mcb9GJQk16A9Pj
	Vvy21GD4/W68A7zevfrv8+Tra2uZROgtsKy6lmaiOCWGInZd87rBVuzFTFwsygJqNQ11HwJ06Ze
	tZ9ogmN2ajfPvY08C0MC2qtb8OOloKpkmpb//iqtHJHlr68L7AaIXkBNv0exDHwJkyzOH/iyj1E
	ykAWRf+CGL84ftRb45GcYj8BmWiwolNvUhU174MtYHmP9r7/ziIyKq5f2z99yTWVEOY1KcyO6OT
	CF3i6Dm/bP2TQWOHJ7yCv/E5cg/F6mXwgIqZ8tDCgqU3uSXA7cSn8hM4pBIcLxHgK/S/riMn4di
	bORxWCcjrZX01A55Zz3v9Jn1citqpGsLZNA0h27CfvoCnt0P/vR2N1zq0ow==
X-Received: by 2002:a17:906:100b:10b0:c56:4f24:7459 with SMTP id
 a640c23a62f3a-c599c69a6b2mr258007066b.25.1797855067445; Mon, 21 Dec 2026
 04:11:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220221714.982616-1-matjss3346@gmail.com> <ayjZcIqAa4DD2QzZ@monoceros>
In-Reply-To: <ayjZcIqAa4DD2QzZ@monoceros>
From: Mateusz <matjss3346@gmail.com>
Date: Mon, 21 Dec 2026 13:10:54 +0100
X-Gm-Features: Aa3M54qgEa6nGo6SOSucmDVRXUY7pwWZ8Y5leP6doZJ9pOzyHmaQhiQUblR1R7o
Message-ID: <CAHuHQG1Z5Xf8d_zAsPMd5K0Mk1R=vqBFmLi_9ziEyO0yjLzbsw@mail.gmail.com>
Subject: Re: [PATCH] pwm: samsung: keep the output running after a polarity change
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>
Cc: krzk@kernel.org, alim.akhtar@samsung.com, peter.griffin@linaro.org, 
	linux-pwm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello Uwe,

> > $An AI assistant (Claude) helped to find the bug, write the patch and
> > test it.
>
> Did it help hitting the bug, or only fixing it?

Only fixing it. Rani Hod hit the bug with an oscilloscope while testing
the PWM support for the SF21 in OpenWrt. The assistant found the cause in
the code, wrote the patch and tested it on the board. So my sentence was
misleading (and the "$" in it is a mistake of my script). If you want to
change it when you apply the patch:

Reported-by: Rani Hod <rani.hod@gmail.com>
Closes: https://github.com/openwrt/openwrt/pull/27465#issuecomment-7895131898

An AI assistant (Claude) found the cause, wrote the patch and tested it.

I can also send a v2 with that. The next merge window is fine for me.

Best regards
Mateusz
