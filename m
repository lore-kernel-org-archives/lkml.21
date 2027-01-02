Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798893592;
	b=dsIjM3nNCTXYBHdl000P1uM21NeMzorGS2C2ZJCsH54ak9Lc5BsuUEul6lVkdO6t40d1
	 9QKmZkyHu/MasGUGUFowge48npGOaAHpgrqzrbjEijD/Ta7MnBAjlqTf5JflTsRNQ5cNU
	 uFOwckevKrOuS3vcfVm7x6LJcrb9NgEGwlKF2G65gXIN8sZZ3KFk4ZYIikxm+BQc6ZtAL
	 juPlLy8UaQGCEZ5BBwh0Huzs9VehTKJ62d1pAPMf9nHDYyvflbYIWnCgD1XDpDIqj0rwb
	 rvaEmaYypjN2gdiUY1IgI3V4/wsWUJtxawIE30T+2rJejnWB1PpZKjxr80OXHNEt+nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zGmGW7H+/wUHqBe0PZX/3bFY9yacQhyQwFc8tDuMYjM=;
	b=yhCVMWmzbIPoQtFZk/aXqdst0maGDJjlgVQPe1bkOVMH1hLW3ve5NMj+DestfssZ1YlT
	 m+qT7aRV8x59uyG1DCzofNgO/9xhnZwEap3ml0enlVGFyAicEjS/UIVd2KRJfCdHhQEjk
	 C6UaaT1BQ2nemt0qwOzgzGxXHDTs7pSGyK8b7yXZhSXPDk6VJoTJfYik6TNJky1xMqg8R
	 Ab9n9KGmC+XJ2RTds+0gw1aNK/T2Kmt7xDkWx9vjlEVxnsUHGuunwQzhBCecs67P8hco2
	 w9ibUZSzzHGhfbr6aLao02o4BSWN4ZLX4UeBIieun/Mor2gNvXxWhdzGuBvck44uEPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E/xZ21Ro";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4765C606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 12:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4765C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E/xZ21Ro
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8664d69383eso6636145a34.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 04:39:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798893591; cv=none;
        d=google.com; s=arc-20260327;
        b=ilL/aREqYiHq/L1W6C7Csmq+z17wZf1k8bahGBtJ/jzoXcPcgXijzY7BGHeSC7uh7F
         VsNbdHVWw0QmYOF4aIpcAm4LuFTqmDWEslpOm/Wd694U79c1HclOOIOTYQO8C3waQYK5
         4/3xxMXxuwXuqi/R4ZQi5aQ90fpNm7P8RlxY5OxhIGJGGgK8m7cjdJX0G0WYpWxsLdMf
         PkJXd4E95RjGUD+BGrhgxm5t4f21Aw7D3EjPdt2V3BZIfCQN2if+hcHNUs4bRLMYO08P
         /r31v9+pTZd2OSPU8y7Dy9iMjIj2X5453mhX3YveoilfEsXts0kbfIhHonuJOCWdnm35
         s7bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zGmGW7H+/wUHqBe0PZX/3bFY9yacQhyQwFc8tDuMYjM=;
        fh=XbPN7J2FI49KMNZRwwgmIU67xDNC/gMrvL09wB7HF3g=;
        b=Z3wC9DHBGt1tuISzo5YUz5LBv8VSrThLkt/9iMv01bNRXPzoU23Lm2weZugRy4VdX7
         RR0kzajpMqfbEc3K7p/XlfZDTff7uTlbseAj/puNiUiE2khiv7k34T69ajLPeeSqKb+4
         UkErbUdco4Dkjp1AjD4AFCWOUhlIEERb3QsuLLKcbpwVrQEb5WUqDlNhYfgAl/QkPtQq
         hm721UpTAVmX9yBljdIe6V3cQOp7oiNmKXHhZJ8/jKXg4DlFln0gudaEz/vFQ2nuhNIJ
         3wnlzu17B1RE0Xve8LLQDV/hwePV4F9iEiSvyEs9GR9V0bKQfN83bDvV4t7qZrfJy9xI
         a7Gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798893591; x=1799498391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zGmGW7H+/wUHqBe0PZX/3bFY9yacQhyQwFc8tDuMYjM=;
        b=E/xZ21RopirDgsnHeQX1a4hSLVMAlJtCoZ+SqurBgP8cJS52HxgaeyClpkPr7uy2Yz
         wRuYJ1KOGaIGHf21lFjB5iI/wBO5qyGYfRql+t4FTds/yYMxoR8Wdmn8633N2Jo16bL0
         4VnvoHI966b26LT+m1xwpZE8WbtBwW7eOFqjBuqFSeIVAcw+eXKJcajCD9Hk+WmW7k7I
         /U2HjsS2FSmmHw+r5XwrQBd/OJL+nll2syGtcHWutOc5FoocYmlJyoPbiN681txANtfn
         KKD+taMrdoOIP2YZmbvhFzYBPLQ4fbEqmSUBI/B5HD6Cb7p+/F2ZLdy6onDqp1I3PdoM
         EVpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893591; x=1799498391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGmGW7H+/wUHqBe0PZX/3bFY9yacQhyQwFc8tDuMYjM=;
        b=iGabXX0ZfH3Re6O9KebIFsxgAzsHrOKPO7uTWnCe6FWAs3Suu19ReDBzKwP+jGOgzI
         oh0ePJvVkEbseyNCjTnLM91PSuohBA02t8r81Fb35oTPozy1UrY/77FU4V2N/mF96Nx0
         2NH3wVAQdMBPdCjZTI/EV3+pPK9XLO0/FdFf8KON5W441d9IBKJpDsoKswZ2OS/6p50m
         V8Vz7fYaWFzQFPPfx1aEq+D8GnlOBU0cNgiClShH80cEGi833b4KVaUscXuUMdRmbUND
         fl5NGQyIII1t3YSwMJ1lS/kOCWHBHzmxRmG+QwO3GbHvMNkBp92WAsyp4v7oTbGZJ8m2
         J6rA==
X-Forwarded-Encrypted: i=1; AL+hErH1wd/SG315Dz5ZwkMtngxUwUP38hCzzUYQynWntmqnZHz9KddTlmv0MWRMqdOZODhWopu5gr2wIeHkZCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTaM8zPUz+tztGIkDNsprcmKyoLW9+wiKyyDr/fh/+lqXr3v0e
	4ywOsf/L15yMhJjNbrD7p08dH/7iqR0poXtWKbClOTa3+iiCRDMRgxieWWVKhwmXLh4xPIDhD18
	j5JSlGD98BAgqvqnsVMdLkBgi7xnSy+A=
X-Gm-Gg: AZFdTZeYBXKAPIZtgSrj9IgpJHK9gOWZ8sJiNaXESefO2C9Ag43tldhHx+k/4vEJaMc
	6NzESHcTshvRpvtVFIUG5NoAJ8vwo4KNdmsH+ON8HkVbrA6QGvG6Ic+R3l2vxUIqZz9d4g5kKjN
	xnp9uJBF9HKoqFHF/ZwgJpICiaHBPNxibi02S52s9bhohMw+4y4D9y5CE+rwjvorQPVS0saUotX
	Y2QSDnMhMhtfpVgSRIhdv3p61ki3Sg4Kq+PXxhBe4Q63FiYrLmGrLdfZWw+OaZyujwQHg7JIYET
	qrB+ciHt2hMqtsyu8qWJdRXDAoTOkTARQ7/3zEpF+YKpY+0Ij0gMbw4O6AQQjDm4rZBlppqqxsi
	YTbjpU/23+OnySrqFttHmqEmZ43sEMkR98P86HFUrmYnA34/yos5xxWO+7fImq0DaY3vMKBCJPe
	0KVmMEdNeESDwo69aNyp8k3xA=
X-Received: by 2002:a05:6808:6712:b0:587:8a9:4652 with SMTP id
 5614622812f47-589a0594323mr24279772b6e.2.1798893591271; Sat, 02 Jan 2027
 04:39:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20221212045558.69602-1-gch981213@gmail.com> <20270102121949.3089a87e3773d6f3@lapis-mainline>
In-Reply-To: <20270102121949.3089a87e3773d6f3@lapis-mainline>
From: Chuanhong Guo <gch981213@gmail.com>
Date: Sat, 2 Jan 2027 20:39:40 +0800
X-Gm-Features: Aa3M54q0CVOZpAPQXtsAaX0_qCIr7m1x05459lKqJHLy6bXqP1ygC5i9fjjZYJM
Message-ID: <CAJsYDVJzviGJSJJ3cHT+yQcOKmaHDNA_A9ujAgjwSAW8K0Dd3g@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] leds: add driver for SPI driven WorldSemi WS2812B
 RGB LEDs
To: Utsav Balar <utsavbalar1231@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski+dt@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi!

On Sat, Jan 2, 2027 at 8:20=E2=80=AFPM Utsav Balar <utsavbalar1231@gmail.co=
m> wrote:
>
> Hi Chuanhong,
>
> are you still working on this driver?

No. I'm not working on upstreaming that anymore.

> I need it for the LEDs of a PamirAI Lapis One (RK3576). I have reworked
> your v4 along the review comments: the colour order comes from the
> compatible, as you and Krzysztof agreed,

I later felt this idea was annoying to implement. There are so many
WS2812B clones with unknown vendor and model names. Figuring
out the exact part names will be difficult so it's likely to end up being
the ws2812b-rgb form which is already NACKed...

I don't mind seeing how far the original compatible idea can go.

> the color-index property and the
> remove function are gone, and a data bit is sent as four SPI bits, so tha=
t
> the timing fits the current WS2812B datasheet.
>
> If you don't plan a v5 yourself, I would like to post mine. Your vendor
> prefix patch stays yours, and the driver keeps your copyright line. If yo=
u
> would rather continue, I can send you my changes and test on my board.

Go for it :)

--=20
Regards,
Chuanhong Guo
