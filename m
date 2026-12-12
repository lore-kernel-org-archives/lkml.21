Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047547;
	b=xgI8DaWK00Htl1i4IC9oHJClgthxMkwZJNrsLeo/l4/tv4lzUKaOHBxymw1jZniqfNbf
	 BFVOiyfyh60ZMiS9EXtrlzgJb+89/hfgRW4Ek38kpozRNnBDNbSDJCNYZ/Z4tVQFvdGW9
	 UiN9LLqSHcOl/ifwMFpIkM8FeXKgV0Ktf9doS/+AnpS52eLvh6nHLKN8OBrx2suEwlA2b
	 XxnjgmzWHzlwIV1vZ24uWQDq53/3bRW6t1/3er1SHV9Qzpcmw9lNHNnlb652p0g0Ea1X+
	 Epa/OBPBm1lSaaSVQPYhY/lwie3gUtd9q5iA4RMZLF68Y+E5vPwzudQyBZMkrz0wetQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
	b=ji2DcE49WwZtXh3a7gU128t/7v/wsQOKBorKOiIEGeDSCYT5FRtuDA6rDiqZHHgyVw/J
	 Ba48JSdf0BW0/IifGNrecFVVm+KEqmh7QOXof4GedA8Z5yA8+Rou+ILVAMp0s2jzwWzvq
	 K3G8ngRDfTBnfq3w1VfNQz99lKKPf+MgkF4wyqS0sZDdCrKZF/9O4S6JHUJRTs6pFXDMF
	 +sYcLkcibQb/bzkLrPnl6vWIL/dKrf3PUXSeo+BquiqfP/I+OHBTELumtOCg+AKYN+pwb
	 uxruQKN0waVDYsiKcmZ6M1nBg4DtjuWAGFtvDelx6JWtsp8andk3fsokC6+Mnrc0uTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNp0N2Fw;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C42606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNp0N2Fw
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-389abda70cbso1988707eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047546; x=1797652346; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=TNp0N2FwjO/wmX18jb76W5nJmLuOhbfPwvOgmp3u0MJyeWpvSqVdwTEuwVVKyz8AnK
         YVz2d2Xxg3TXZMTTuxWZpcyQycdlI9e/WLl1VowAmiUn6zIb4MtskEw9totHG3jIaj2k
         s1UR1wsjzrGTx0UB6NPXHxB0TnZU3SUYl/m+DgRTgphiq1qcTIMSNExCQ1wTGiYGyKAo
         u/IoSo2xmufvuDo9NBs0FpjC2djyCqBXf5fPwNWlsybKyV3qxbyndvBd5t45b1a1cCZ+
         Rnw80KauL6BijNCBqHXML2bRK218rQn6/56I3KiH2C5zDIRS8f+8oBG2Clr4SWfLrsH9
         N49w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047546; x=1797652346;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=ROin4HwI2w7xIz6lCvHJaDk14IJ0Uq266j2INcvOloNAC78Gzf6/KSnozh92pxM0og
         NBpz2buqE0h8cdsfnjt1WOXcC+1Fen2f4/xAonY54ds+tNYXDaUxI8pQIzKvFCpUpA8j
         0SsiD5FNRW1JHPlArr5JJyPOJ6jz17xUllcC3bhA9e78iAPTjETniCAhTkl0wHBfn0S8
         qWlfHI0KAWJzZNbWs7gKPICz5H6m4faLcr8PnFI38owFkgmGz2JUM6GfSyoceqXD5TWn
         Vn4iqv53Unw9cdevlcgN5cDbxRhkUT4I4f5Wrdh79lRV+I2/l6S/RL8B5ctNCBC6t+K/
         X5uA==
X-Forwarded-Encrypted: i=1; AL+hErEkafoD4ND++/MpitPv6G1IEsEgFg1+ZOLywCZl1bd5tiE93vKCu1YuzTgw2u9z41xUqDgfIptV0lmaIAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi0FABGaxwkiy3dVnIFFO02xmOfXUFpBAMdqxjlBMHilp2oNas
	cAK/e7VVy1hDTiOP47xXTeUdqsfFeLndtViM+fQ07dXKlqD9b7RdOg6q
X-Gm-Gg: AZFdTZfgbnQeSUhscU7RuJni9g8pwk1P47i5Zt0MnIZrOgpxxhSAH+wGCl1Uu+z4wNR
	1WJaDAa8Zopgy6L9djWJ7v3pTab9noWkyZIHZPheqlSgTSMkkXB+3mShftYO1T4iO0IyMlH8LtR
	JFobbHlcLdBUwGjtFHx0NUWiDHnpjkhQG+iT7UfqdFJ6s/qfTHYm2jepAAbcpNv/Lrh2whmGBvN
	UCYYSTLlBu3NGvGQhdMXstWTjugucCNtB2bLUO4LMzz6Lm7Ep06sl6+dFTdfmKmXdlG/X/CrAVB
	mGd8yTROQF5SQAj3uJq5lL5sxzKKFn1sMNzjzg+K0xowZF9dSK87coWLLEvWhunB1VSmWe/ycVI
	GYvyUlqWgJlwS/yvpDpvZwrxM3oIh52pchhuDzYM0KCLH6lzu488Ezu/fpT/t1cCrCbRZ8D2jmh
	X0YNyL0xUH3+IfuwCQzNfvwc8g60VptXpZ0pjtR1luuKH8/5ZYQxAcg2XqfuLAtLNTKd92qMDgm
	gbrTp50S/yn+zDa4hyTUyLpEWapEbXiF7Pyq9MmPwIOYvbppq1Lyzxgf7z5D+Asm3LPH1qw5wOP
	HpzSigjo+Y11/LUjZYGraah9yf3lnA==
X-Received: by 2002:a05:7300:fd08:b0:387:cb1:2214 with SMTP id 5a478bee46e88-389f63d5f1bmr919239eec.22.1797047546087;
        Fri, 11 Dec 2026 19:52:26 -0800 (PST)
Received: from [127.0.1.1] ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d763csm2884752eec.16.2026.12.11.19.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:52:25 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Henrik Grimler <henrik@grimler.se>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Chanwoo Choi <cw00.choi@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-samsung-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: samsung: exynos5420: add VPLL rates for 650, 700
 and 750 MHz
In-Reply-To: <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
References: <20261106054210.2893230-3-nirvanah@nirvanahyj.com>
 <gab995302678.0.1795335886363@nirvanahyj.com>
 <20261201094226.GA817@localhost>
 <20261205134340.2439865-1-nirvanah@nirvanahyj.com>
 <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
Date: Sat, 12 Dec 2026 12:52:21 +0900
Message-ID: <179704754189.4044815.13552620731285194815@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On 05/12/2026 15:10, Krzysztof Kozlowski wrote:
> I have no clue and I also assume there were different bins, I think,
> which could explain missing some frequencies. This should be compared
> also with vendor kernel for Odroid XU3 and XU4. And with older designs
> as well, because this is Exynos5420 as well and vendor kernel clearly
> limits MPLL at 600 MHz (e.g. arch/arm/mach-exynos/clock-exynos5420.c
> from Galaxy SM T800 vendor dump)

Thanks, I compared them. None of the vendor kernels I checked has a
VPLL rate above 600 MHz:

  - ARTIK linux-artik 3.10:          VPLL max 600, GPU max 543
  - Hardkernel odroidxu3-3.10.y:     VPLL max 600, GPU max 600
  - Hardkernel odroidxu4-4.14.y,
    odroid-5.4.y, odroidxu4-6.1.y:   VPLL max 600, GPU max 600
  - SM-T800 3.4 (clock-exynos5420.c): VPLL max 600, GPU max 533

In the SM-T800 file the 600 MHz limit is on the VPLL table (the MPLL
table has only 532 MHz), and the G3D clock comes from VPLL. The
G3D ASV voltage tables there also stop at 533/543 MHz.

So there is no vendor or documentation basis for 650/700/750 MHz on
VPLL, only measurements from my board. I am withdrawing patch 2/4 and
will not send a v2. Thanks to you and Henrik for the review.

Best regards,
YJ
