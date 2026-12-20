Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777650;
	b=MksQFk37kNiUwV3gVd53XAFX9XfQMej9uCWWEywcVYhGeSCsaBn1+HudlM6wZnRKF0sL
	 WHV4iZLWEqV+LnsOfZv+GqXKMuo6NEm7XXpstD4Mld7B6NUsDtQ1qWhhRgK1QgxfZxmHg
	 mLbqxQtJnrfcb5YE3U514B+Qq6vfpqZbc+ZVPrINb0/huS98P+2LoWvJtSLGWzGvfeYUu
	 9cYJotkqsUSthLX9WCMJKRRTtKeerZRzKZjZ4R6YjBgE0xVPOnCmS9mbgzg9ybW5K7AM4
	 Kbymkkk91zoQXQLOL95pVJrPEJxutNu20QcivBNgg4ZIepz9hCyhp6P1cZHccnnGVtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=qwPaiYYojEFoyBFdBJbK+kvpdEOiHSQvvb7ah3o5yYc=;
	b=jG04wGA1DUexd49y4aqAgcrnGQSCTakwXC5SOr/3y8NkRtdTGVPZjJeirEMUDDQ9rf1z
	 3OzOl97yxB2q9EH9G5wdJPWnRurQUEDiymEPwDUZS1oKBJo/oOAWSYl7wxODzP/54gVgJ
	 AfsdcnzZdgYLNN+9Zglmv5XAFQcdIYSyg1MEDRpSYWTkN9zzT8b8VNojbxrZ+TxIF6ScF
	 ozelCjrmZewrtcFeezNJ5MMlqxp8tcX4t2SFDDXZWxezvcL/J7fcVnh4wvaExT+cnCrQI
	 EjRGcPIWuPHZHPW7AmnkQsNO8xpc2azTFfc90gTrEqmsOB3jREvM40aX6SVY+JY6X8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mG8cr3aE;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B0B606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B0B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mG8cr3aE
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1389324f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797777648; x=1798382448; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwPaiYYojEFoyBFdBJbK+kvpdEOiHSQvvb7ah3o5yYc=;
        b=mG8cr3aEtYnDzU3Bu+RZXA6AX65/h1bXKtID58j5IRLHK7v7Ehs2NZ7kHMjKBBVcPU
         kmTKLaJMXT2dvFbSDR2dqO5YR3G6tZFNwDfnj+ExI2kj4ycQx535JMBOFko5PgdIFrX9
         CGMcNHnvKStyRX7+nmSz3QSXEjYJmX+tMr126/75pyraOn9VcOF+DASVCxOucKPe+1sK
         DZT88c53J3MzPL9YgYB6FFIsIims65qLb23KtrIetolEv3gIcnivndulQ9YEIK2H6eZx
         t19fZqGfvP2NLEWYr/qEkp4cUSnszaIxp6Aj/dwfefZuKMhF2FGklaIRnGDMdGiiJ0Jf
         VEcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777648; x=1798382448;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qwPaiYYojEFoyBFdBJbK+kvpdEOiHSQvvb7ah3o5yYc=;
        b=BnO1fNBrdx662Mb0PpVOysrrFJeEwstEWNnXyPZGhMED7aKdYM4bBN41gHxSEnGG70
         Z5NVj2OdzGTp5A4LzrVFbftc3Ic5J6wEKhgQiAD/DUMEjNG/hvhbG0BD+NfAVEUXiz5V
         yH8spYaQLUiHGBGNuSqspmU/jVDbdD/AMXSEd8QgyOsVEGieQ0vqwAEU92rhvubZhOKx
         a8ELR4OvuItpvcz93pUuhr/5lbXnOX3bwZHVVNaSIYgHt9g6Cw9BPZxGxsS/LZFlMFKq
         vfpa0jWvTbMJUXuM2Kd16aWPZ/G4BYCicuOE1lHChyT2jKBvBhJ3/CcUH3bZ8vc2qaQl
         jDkQ==
X-Forwarded-Encrypted: i=1; AL+hErHu/4srJ0e2npCYX0U3DBorC/ZKchfEmSIaa8cN/w6GkZf8Y9cgsBy7TdNf2Fh3AAKoRH8oJE0Cztsc1QA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKMrCGEl+ut/F24btK31GYVi5N9bILw7tC0JfPnPHzjTYwUQg3
	yMv6RBvsKKTyHj0FIiI86hmk0shxwQyS+VbcvDlollyspcw8IKwvA4rNn3X2PxnFpps=
X-Gm-Gg: AZFdTZdoz41+AwAcAqpIQljQGEwUv4ooZfJcGsjrXmnkbojnERGklbUT3TfY7DtvcUV
	Jxd1crQ7t2jPotpWPDqKfkGLPupA1Q8SMNvMNldmjknDFYDPPEP5bGOYAdYby6HX0GZHmSczll9
	9UlYHZ1qE3Kr6ujtYiDzuCwyiNCAp9vNvzi38Is6w1nrfk/erJsJ/IOauy9JLjd4lS6grZ0KBG2
	9Nbm9g8iXBzp+2RwDrkNMKQjuELNx+J5OsU1Q70FwqOKpjvvcVREi55p47UjUX/UZPvY8WxJtEe
	lykx+b1APeYGu/vHDzcZRsUGczhd0l90w25b+yOgeWzge0SU5qEQWES7AGfEORuBStBkJ6QgI5s
	JUvl2ZiYjIB0XmeyZQVS7ykc/7h1FdYHZzz978QsqO3iW7GMMp5v6epTEc8HspNRgvDndFT+j7h
	J/sGuEbxboE3QQwc14HNbLK2nLxRypj4u4coF1/lFrErWpA5NqsZ2FIFixlPCmlo48ubuSMXbBM
	sMpPPfACXPEYqgtbyWgFBB2LIRERze8kf6NhK0Fiy/ikOMjakq40dqxML4BfR2z7nh6kPNury0U
	EfILY7NXOle57Tm/1mBoqX6Rn8P2QOTnzGnm4qdSydo0hV+g3ibjocahbhvE3oBI8mzfYg==
X-Received: by 2002:a05:6000:22c9:b0:4ed:fd2c:fe06 with SMTP id ffacd0b85a97d-4eef34a08famr7472361f8f.6.1797777647905;
        Sun, 20 Dec 2026 06:40:47 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm11053772f8f.57.2026.12.20.06.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:40:47 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: msingh2127@gmail.com, Neil Armstrong <neil.armstrong@linaro.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jian Hu <jian.hu@amlogic.com>
Cc: Kevin Hilman <khilman@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>,
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
In-Reply-To: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
Date: Sun, 20 Dec 2026 15:40:46 +0100
Message-ID: <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Sat 19 Dec 2026 at 11:02, Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org> wrote:

> The Amlogic SC2 (S905X4) shares the S4 clock register layout, but the
> Amlogic 5.4 vendor register map for SC2 lacks CLKCTRL_DEMOD_CLK_CTRL
> (0x200). Both the demodulator core and the external ADC clock use
> this register on S4.
>
> Reuse the S4 PLL provider and clock IDs. A separate SC2 peripheral
> clock table omits both clock paths and the demodulator bus gate while
> preserving the IDs of the remaining clocks.
>
> These two patches apply independently of the other SC2 series.
>
> Testing: Booted next-20261217 with the combined SC2 and thermal patches
> on a Jio JMSC200A (S905X4) into Debian 13.
> eMMC ran at 50 MHz and SDIO enumerated in SDR104 mode. The clock
> list contained neither demodulator nor ADC external clocks.
>
> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> builds, hardware tests and drafting these notes.

Being that close I suspect the ip are actually the same ip, just not
documented or implemented in the AML SDK. If it is not necessary, I'd
prefer to not add another match for this.

Jian, could you comment on this please ?

>
> ---
> Mayank Raut (2):
>       dt-bindings: clock: amlogic: Add SC2 PLL and peripherals clock controllers
>       clk: meson: s4: Add SC2 support
>
>  .../clock/amlogic,s4-peripherals-clkc.yaml         |   4 +-
>  .../bindings/clock/amlogic,s4-pll-clkc.yaml        |   4 +-
>  drivers/clk/meson/s4-peripherals.c                 | 243 +++++++++++++++++++++
>  drivers/clk/meson/s4-pll.c                         |   4 +
>  4 files changed, 253 insertions(+), 2 deletions(-)
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261219-sc2-clk-c3c16df667f7
>
> Best regards,
> --  
> Mayank Raut <msingh2127@gmail.com>
>
>
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

-- 
Jerome
