Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727913;
	b=f3IavUPYieVM6S1120eZ81e4itdh4yRy4yH6CM/0pcLRR9Jg7obm3Eff+EvIaF3XtDEC
	 sdFv6JYVo6Y+eMDb1oD8GIWKHZVROvTRy2gQ+0JS6m4kH4EwTUq17f103ZVZso2ljQqHi
	 IapK9yOypx9c58dAUAwklADLXYFw1yzcT92q3FutTv5I+BWC8AsLW/8cGeLhNQiq2Lp0h
	 2VWfvdBCXHWldbJCfsrgKXUwkkISAh06Bvqnha4LNJcBZiOWpCqnAjThdh2dCM6yg3WWZ
	 hm5V56K9tY+GThK3ql9mYlB5IiEDsAw7uWKlVJmU4sH6478bozPT4nr6dQ6h2MCinyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=b2T+mocrJwCwUjrnxgn1bl3yEhF1zDWstQ3mundF5cU=;
	b=DaYJ3bDd9+jwyqB+ZS0cDfxoFOVc6ra4Um3HEiVL/2csbCGbAFFHR/FlO3PAn06H3Zkd
	 7137eLMUmsP8lFpFkWEyup7WWOOAUvOu8yaFDPxkpL2z/Ps9aXu4pqyIYUMWqfB57gPot
	 CyTBfbgt3OviuVjt7o91nqxEc+ftQvENGI3I4wUtO595vPSCQ7Geii6Xeg6ftVQn4BdS0
	 bTORf3erXCjZ7mCYZ4fQtCqcKnNScYbm3l8Hx/Hf/eBuqdmxBZ3W9QPZXUrSFzTSxRXFT
	 KZtjyHWwi/8H/yYh7N/2h88zIuioBtYOUITzugU8UZLHgjVUtAjL1+PjDN69vca1GnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dRl/ytXG";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70620606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70620606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRl/ytXG
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso39350335e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727912; x=1797332712; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b2T+mocrJwCwUjrnxgn1bl3yEhF1zDWstQ3mundF5cU=;
        b=dRl/ytXGia3AHQDtokD9N741yjRaGv3SyskwB1MWpNsKtU0OV6HIOBzMT73o5JDVuh
         X9piWdItyqmxqOfbyHdgw/S8yWxjVXRTWazWgecMtd1+I92DVN2ySOuIA3UIQBjSCMss
         y/t/+S2C8jM8eTQL697WTAaghhXO9wEc6QB/cZ3VOdJ8RL75YWvr3xMTln6Z+ZHD1FLP
         24MAV8rfpH6i3mGMD765tlqZCJWYRrWDt32nhZEI8UcW8QWOIiEFa4M3yNOJA5TrUm8G
         y7zRweN2t1A9erwi1KiVQe9zawV6Rs2Z0s0cG0LRrj3rBgTaVy0sNqGyV8YdGQkeSL2+
         5x4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727912; x=1797332712;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b2T+mocrJwCwUjrnxgn1bl3yEhF1zDWstQ3mundF5cU=;
        b=rlh+TImjb+SxutuzgnG/tZ3213NAsfEqHiJEo14yr3RzYXick23i9Jh1T8CBxlQybt
         idqgtTOK0bSCVZBncR6pOniBGzh99VTEdzOMhgZ0CD4+mVU7IAlgI345myhzZ6t25QJV
         n2puFucjNH7GwNFll2A0WfLJGDH0qkUQBwbL2VfMIwhdDH0vo3aOKY2vvS6ng16atsnQ
         FldpKrCCySAlGlaVHSCJdOgtrf84+VsOtEawPzqqIiaBNG72wA6WBjmME7xxFSpWcShY
         lUBxHNc+LN3EZjaLsm0MUHRPFCyB3D6xVja4hgoX1s6N+Rf1qVviMKNCdZ3yruSHhBxi
         9p+Q==
X-Forwarded-Encrypted: i=1; AL+hErGZyqGoFw++jPz73GG14QwQQYmOUXbMBSREJHwZM5MfNgWIPohzEA12Y+ODdGELxsUl2n/iVM2DwYX4KiM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Xumzzg3nlfLJ1jyR4XMK/J5D5NUK9NieQjinZSPX/W1FUFPhL
	qrpJktEYtUx+Ahxsoz9Kq9HhT2ukF5fkjpOf8Y9za83G5T8EdIWcbqx1
X-Gm-Gg: AZFdTZfKQ3N4k/PT7zCkapNDJKJPBhqL9QT5nCKXIrtSRZBqcJlK1gPjxa9oNmJP8DS
	3AysuCdmxPlvCe00md1AJO3Hur7R7o/4BLIHwX+HPEHsUrn5xy0cRs1s5evuRy+xoZznkKr7Q38
	2kpJPP5MVh6K7WmucrMT5m93neUcZ5eSGdKcSsHqJOugf0aUWb24nl5qGBKA92LAHZ43V6+fw2B
	aki8Gm8m21Fbrtv0N4u5IuG602qeuRM1hCFEmH+4CwpvdL2091HtU9J3PYJGC9b3a1aLVMCLhd4
	9ZAWpknlyYQphY4b5iMkdjcL35yMxbBDr4qgI9PArMN1r74ZMcgNbVozHCJbbyyiNiIhXGy+OWl
	+bCdYhg8/iVluARoj3h7CvuduGuFpEgnFvGViLhNCcwoGg6ubxAo8+hfTKdigsw2/bchM5jZhtr
	dBbT4IvmDQvBZFVXW3STKmlAFgGyFSKNLxcJGx+5mQv0xQ/Sr5EwlCVKVi96xtSWY3H2MFKCI9w
	lUJVMP2VJ4I7A/1i5pbhyuiecUIIe8waFQRuIxqwvUy8mx0ALhixLKVlL2WjoLf1yI/BtzMs/RX
	7rjyhHk66c4hFK7VUKENFYDIjkExfem/RSJOX3p4hyaW3TDK4KxV8asQRjmQ7TV3
X-Received: by 2002:a05:600c:1d1f:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bbeb850fb4mr262350855e9.9.1796727911681;
        Tue, 08 Dec 2026 03:05:11 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c52957sm45296395e9.2.2026.12.08.03.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:05:11 -0800 (PST)
Date: Tue, 8 Dec 2026 11:05:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Geert Uytterhoeven" <geert@linux-m68k.org>
Cc: "Graeme Harker" <graeme.harker@gmail.com>, "Finn Thain"
 <fthain@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org, "Wolfram Sang"
 <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and
 ndelay()
Message-ID: <20261208110510.5f99370c@pumpkin>
In-Reply-To: <db8bc56e-4bb5-451f-9e84-461f02bc57c4@app.fastmail.com>
References: <20261207183029.02ba4658@pumpkin>
	<20261207193340.1754503-1-graeme.harker@gmail.com>
	<b7efd7a0-640f-4e41-9558-4e4a83cc0755@app.fastmail.com>
	<20261208091303.7b0dd369@pumpkin>
	<db8bc56e-4bb5-451f-9e84-461f02bc57c4@app.fastmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 08 Dec 2026 10:43:38 +0100
"Geert Uytterhoeven" <geert@linux-m68k.org> wrote:

> Hi David,
>=20
> On Tue, Dec 8, 2026, at 10:13, David Laight wrote:
> > On Tue, 08 Dec 2026 09:26:15 +0100
> > "Geert Uytterhoeven" <geert@linux-m68k.org> wrote: =20
> >> I2C:
> >>=20
> >>     drivers/i2c/i2c-core-base.c:#define RECOVERY_NDELAY             50=
00
> >>     drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY);
> >>     drivers/i2c/i2c-core-base.c:    ndelay(RECOVERY_NDELAY / 2);
> >>     drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_ND=
ELAY);
> >>     drivers/i2c/i2c-core-base.c:                    ndelay(RECOVERY_ND=
ELAY / 2);
> >>     drivers/i2c/i2c-core-base.c:            ndelay(RECOVERY_NDELAY / 2=
);
> >>=20
> >> 5000 is rather large here. As this is just used for recovery, I am
> >> wondering if using mdelay() and increasing to 6 ms would make sense.
> >> But most m68k machines do not have I2C. =20
> >
> > Aren't you mixing us and ms here? =20
>=20
> Oops, skipped too many digit triplets; udelay() and 6 =C2=B5s indeed.

How about:

#define ndelay(ns) \
	(statically_true(!((ns) % 1000) || (ns) >=3D 2500) ? udelay(DIV_ROUNDUP(ns=
, 1000)) : ndelay(ns))

No one should care about the extra delay - it could always happen
(and probably does).
I do remember some system (forgotten what) where the delay loop wasn't
actually calibrated properly at all.
It was all fine because the function call took far longer than any of
the requested delays.

David

>=20
> Gr{oetje,eeting}s,
>=20
>                                                 Geert
>=20
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>=20
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds

