Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499508;
	b=FAZO4yPHHaQwt55scF/uQfG72r4LrGNso0E42a765iJYjhbhZxY7Ylx/of+zK6rQS2W1
	 D208h8Ezu7ZFF2UAQrZMJF5MWzycx39I5uQCF/2kJV2rHqV6L5bl1Ad9Yd5YPWD/mGLX1
	 0ckfjcwgAB6/2XkbKcVTU4464+n19itGqrZMRF4yGC3xVcsXDnzWiG8ODz4Dff3qPu5/G
	 RWMPSFooh5RgJ4xLHrnyMyUbGRkTG+A1j2yN9h1g8migMZDETO8ZSdEZhqavwIK+0LwHM
	 fYiCBeMCfwW/RcUlBE2chkepmYJKUh8bDvpDtvRMezse1KP1NvbyP47uyCzZCh50Erw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
	b=YePMfKiu64grMCvBhToiHNVQwYsviOJKZ4LoCxb8MmiebbL2xQJvcpRzfdtug7Ji2YU/
	 AMGbpGhQrJ3NU7yRJlToqqxbGzR+HRHZeNTC2r1KqorcY2c0Li08WKQY0Gm/4BJCncPgq
	 W4/80dcLz9EtRzHpsmDJF+XuyuMrOmpgwDd200X/Y0DCUPfC3PH1kt4Wzf7o1skAlHUeR
	 JC/Gv+DSWMrFWANzSsDP5pLz2ODSOUNAzmqp40GNHtpwloKKK4zY6O0fQi2ZP5eJVUN6U
	 BxxaTgqNnA1OyYyNEuXBZd/7cGlmbo7HABe6gUJeEIMYwGCg1LPUtTviOidl1P+NImg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKkHYHjG;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C3F606A6AB
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C3F606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKkHYHjG
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd81927addso4231945e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499506; x=1798104306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
        b=BKkHYHjGGFGmdrj1r4sO1nVXBFtR/sJKY1RaN1i1mSdO75n7/38mHHPAVvmXayWo9t
         hjK49LfHiQO8AEsv2Tsy6f2RSsfMF+XBpvLtTc1gu3WStYgef9q6EJDJ4bbZEGIB5DDa
         EoXzfy+SI6Ndi8Pp45fVuU8tiZmNSeaPPOTkpQzpQOSWWHJ6S6jFUIq3UCiUORlxaCkb
         0UWIjKNzaCep3hnFuFN+dANuRHLnJaMoqgEi/cJNNA4/F/Ol1rBwm78F+zMtOGFmpWfs
         AFKgH+TZzUrh0yEDkyioHmdRz1eGoyTYqRLATtLgCOU4vXTKzgki0O9BHHBTCH4nDQFH
         FQDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499506; x=1798104306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
        b=uVCbC1Bbs/dxddNEz+8jEopRClsH/EB/u2Awn1Bg6sx8J3f26GDn1MZ2u93i6w9qOH
         +zlFYzemu9tOz2FIlWYRNjQPPiF9bz/2NWm+2sf5sSJ3l4RIaC7v3XAutroDeIV9Vzli
         I645xRjpnMBptv+V5OwRLKShTHymdXPYfFAxwPNjRHvDEQzhvHdEsJCyFdNEMfj//TxJ
         aObnTzBrsfUXMPMDVPgUF+1qoaNsb9NWdvNfo7MeBhHVjt+rs3IQcqmdNHqIS1dR0Acv
         G5o2tyhpFMZs9sJqocj+lrW4vWPF9NS6JAoixqmZ8g9USSwaWmUFBkIWpaqDY3RM2BCB
         LUgg==
X-Forwarded-Encrypted: i=1; AL+hErEzkAFuWo6snfePDMOGgKAfq5XUbIfUuWzK+FnFua/qUHna4ptVbJFiiAvqvvvxmHCg78lUzYsL6vmLR/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKyFbTSVcVem5VCdkywJrhA693Qpwxuqp/6AvHekARnA0Stac4
	VXphx+FoNHIceS7uc+m+SwT6RSiAcW4/wG88e+dWT9WBXg1oPnxZAkL5
X-Gm-Gg: AZFdTZfIN5JEG5aDUf8+g15SGAMTXFreByMDIVYIcEcn+mPEcupF+1yqwNNHAItWU1j
	31nE6p2ocIv7MKig6UsfFdTEDVecveQ68jTiRE9Ly031qemZd1+bW3snNaCQv0fDgbho2rZbEAW
	Qm3aa2SaJkod8JccF+aOD/C+yAtmbOhAomsf3vsbB7iaWa6gZqSNfujO+X+48awDuy3GU/zWS9h
	Mlwykqbnog+McTWi0Xwenb+kgCOWRMWASi+Y/JH2BZSnqhbMY8hq0cZstIZbKD2JdveW/44MExt
	havxRcvBVh6sbM6KB5K4aGDetBXrUhaJpiVE1Hd7wuwTDxrQJU6EJzaYjcr69EAY1o8g1PrgpzY
	ZbiFxCq3VjUIn0ER/784GcpMZqQ2INR09Uu2QeXxdeqqDCz0WOW9lQvTYsgMLCxD9W9ouvWtFsM
	uKJzvbAcYJpDCUl89i02ScAlHlRtacG3YsZtwZ243XcR6rl5Q7zc6OMUCtpdk5S29sGWtEV67ua
	DN6v9dvmacZBm6pbNkYLQUM0wcWamsRnzmaQjui/2vUCbnfLwb6TV1XJ5mderv3xVb34ODuv/1h
	CXzscBRbC642mkjmGrG447Xjf2U2zlr4d57kQKh7ypfv9Jbbw7jdrZx+m9xIO+R2mhFh7mjv
X-Received: by 2002:a05:600c:6749:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bd9df4e1dcmr21719595e9.2.1797499506041;
        Thu, 17 Dec 2026 01:25:06 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm100320425e9.3.2026.12.17.01.25.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:25:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 10:25:03 +0100
Message-ID: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
<james.hilliard1@gmail.com> wrote:
> This seems like it might overlap with what this series of mine does?:
> https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-5236b215cfdb@gmail.com/T/

Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
H616 patch, but without the RX trigger work.

The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
A523 setup as it is, with only a new compatible.

Would you like to add the D1 to your series, or should I send it on top
of your series?
