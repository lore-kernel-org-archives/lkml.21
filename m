Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620789;
	b=N9bYmNK1gn09wrG0e5L0dS2prbzFc8lb20XBuw5PcDVaRgsaw2dlD9T2RtVfjgt7NjhH
	 8Sl6DN/b0xNmG3fBSDDiX9TIbgxzTZ01jd+GvXeifPVpTBaciRqlRCUmEv/s0psdAU4HB
	 ECrwiDIiKVu/O3KzoaYsRk1pSlBcEGu+7geizsQU8G99E6gRGHHYYRB3+olijBk2KRkA7
	 qsPR2QOSdx3dj1Miw+dmuVuLlT2zPTzLx4OIRab52z3h99ODMkhZ6Dz1oC86r6ZXy62Ss
	 I9hNHEp6qqSsyo1kQYjw3FTcn6rDWsnfjiIJtr6yaK13Pzs9iPv8qMD3SFKr95l6kbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=n+gLv4IvtxOprIHcRCm+5cdhDXwccdJuA4VfnVmK2PA=;
	b=0Xwi13rARSB9bAPtTWuUqQ3cBG7tmDfDUmEinztgEkPrhpMPL7+OgOE5kC6vfxS6gpQt
	 TbQj1gmBij44GUZfkUpmVbRbHCTt42DzvqjsyfxjW5T8GBreQQWvyJ03zurNG+CuguR5/
	 V/Z2CCKs/6ZFKCI7JeJtD1O5LL1RXAUDhG1/rZqfWIDLm/7HadaucLyVnz3Tg64dnJVXh
	 DnPwlVuVTop4Mfs3Kk/u52YQdu8CNc2PEB/h7iJNeuhmCYgoxX1Dbyne7HiLQxdxhPF6l
	 1NwyAeU/mwR9Mg2q3LXz5IpuuF6dxtm7B9SvfFPrCtHaRyBLHD7pRkvtBJ/KdSTWfiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFDngSLi;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC39D606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC39D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFDngSLi
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed488691d9so751522f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620787; x=1798225587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n+gLv4IvtxOprIHcRCm+5cdhDXwccdJuA4VfnVmK2PA=;
        b=OFDngSLiE75Fok/dBd77RnA/mamu04+CLfuIcEcXc/LSP3rrfCrwisU+E8N82ttxaC
         TNSIXT8gRGbF5k7kFGWhn8PJRvdFoaC42EZ6LvCLJhVW7g0GZ2h6WAto6XWWGUFIhDta
         Q8o4faUecozTkNVDKQWLu0A/K6vu275+afAqcUcmGhucY4IcTLWP5n0xJCcCBNVB5MrE
         YZ5+8Kf+jkv4882NDgivO/70Y+jcoOQkff9zFVF7uP3zEK7tRtyal77EW6ch1Dz8x8A3
         zxdm8cHszVjWvnZZbdfRM0schE5TSGtncxuWBZEnCeVDUj1Z34qyHFv2QWMo5/IsRxHq
         4Bqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620787; x=1798225587;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+gLv4IvtxOprIHcRCm+5cdhDXwccdJuA4VfnVmK2PA=;
        b=hCowHyQeh+iDuy/DopJirzkkmTYKt9h6JWdhtcEhm83iT1+pcdPYXyAdn46lClj+Lu
         YrY/iR1WbRpD2mKFC8g6zpnXD77moUGkOJyd5UaRNuuWJUAnUel2i/dcxanOG+HwzIuR
         nByiNg4p102uzUndtTeuICCiW+1b428/tZpg+sXNGvQHmWgy/6EVMa8XG+8CmRLGLtZT
         trSV9d+Y1eSVPvgYyVvWoRHrFD7kUlntDlfTADsGLbEsrW0oHBk4jWx5fC3yENXyvOj/
         JluGlaYq5Kn9jRhCLGhrWbILXV6w3rCf7bkCKyP3ktW+snKb7qNtKahLlYMzL8Je4Xyr
         lfSA==
X-Forwarded-Encrypted: i=1; AL+hErGPpmgEekcyv05kJtLmU0v/hSj5IV5n2yAlBzO+PeiXCf8dO8J758S87lub1JdU6NX4As18+Ne0Q9r0LZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBL/4iwLp/GEcOxedaFCWhMhCP5BeiKLyP1yApJVhIL+pnIn5s
	V92rMxKNuo+PF18d81AhwnE+HZVHKhP+VZ1cxBBICYak3vw+Xh/rBLs=
X-Gm-Gg: AZFdTZc5h0PWJvoG3H6q/9xRzaTgSJysFyCeSL3ITFL9nidm22ij7F31yYLKakSWn84
	DhlWFLeqbXBOAFch2QCUEX9W/mm65344d66CAeKzxqNLk/sAAqxW8ZggUQxXoPFWOj2sR8Cwysy
	C4M7fD5MZAQZ6Hs4oxrk2ZMoiK3DsJ74HnwUILp4H3wGEc/kacwGNPCeKUMy+jXDKOtILd8h0Be
	C01j5oTVf30NY6pUmi+gxlMq4HMGEuh97Z4/haBnVhiYT59n0z7zaUTRTMG0zwKPGn+UJ7+jQYB
	vZmK+zhsoD3z1/ZVg2Ojjg+McP5XLbQig2De2Ww/OaGVIHCz5WRjwDWYwZ4yEXhupcqmUFZu0YV
	mQkNvQ1rFgyk5TqyrXXt74QHFcZL58m8aek6+xyhVMISdRdDrPXQ/rS3t6rgT3qjNJMKKmE3pJx
	hkOVGh34Zy8pY8cZMnk1+M3vEMbIfBTcW5UJFnKIi0U2gjR3Ctc1OiRX9KlaEVhcO/WhQffTMv6
	y+gX5m1hp4g2lCg56O8Z/BPTPZTxtgpTMBumK6BLUwF73h4LaFidvimUKhwbXI4lCsshpYoB+Cj
	+v1yr5tkz8SIeJWX70zv7JnQ6LxR1Hvm1mvSwArC1kiwK+GmPHG4CviEHTEWMaiECjZX6eCCxdN
	OxJQLdwLAssb/WoVujTkFhv2f3a05D5Hib52c
X-Received: by 2002:a05:6000:1843:b0:4eb:65e7:b4c6 with SMTP id ffacd0b85a97d-4ec1edca97emr13163128f8f.25.1797620787113;
        Fri, 18 Dec 2026 11:06:27 -0800 (PST)
Received: from gm-5411 ([93.145.31.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm15022117f8f.49.2026.12.18.11.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:06:26 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: andy.shevchenko@gmail.com
Cc: brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 3/5] gpio: fxl6408: Support optional power supplies and reset GPIO
Date: Fri, 18 Dec 2026 20:06:22 +0100
Message-ID: <20261218190622.46273-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214204345.140939-1-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-4-gianfranco.mariotti94@gmail.com> <CAHp75Vf3YiLVMyym+afyNOin6qYWgzk95=-ryboTZZT8orY+Bg@mail.gmail.com> <20261214204345.140939-1-gianfranco.mariotti94@gmail.com>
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
Content-Transfer-Encoding: 8bit

Hello Andy,

On Mon, Dec 14, 2026 at 09:43:45PM +0100, Gianfranco Mariotti wrote:
> On Mon, Dec 14, 2026 at 07:28:37PM +0200, Andy Shevchenko wrote:
> > Since there was no support for it, just use reset APIs and reset-gpio
> > driver instead.
>
> Good point, I had not considered the reset-gpio fallback in the reset
> core. That also helps on our board where the reset line is shared with
> an audio codec. I will switch to the reset control API in v3.

I tried switching to reset_control for v3, but hit a couple of issues
with reset-gpio. reset_gpio_probe() requests the pin with
GPIOD_OUT_HIGH, which resets the chip on probe and wipes out the
bootloader IO_DIR and OUTPUT settings that fxl6408_probe() reads and
preserves. Also, when CONFIG_RESET_GPIO is not enabled,
devm_reset_control_get_optional_shared() just returns NULL and leaves
reset-gpios unhandled unless we keep a gpiod fallback anyway.

So for v3 I went with devm_gpiod_get_optional(dev, "reset",
GPIOD_OUT_LOW) and fsleep(1), like gpio-pca953x.c. With
CONFIG_GPIO_SHARED now in gpiolib, shared reset GPIOs work with gpiod
too.

Thanks,
Gianfranco
