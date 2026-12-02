Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169760;
	b=38BAjAMGth1QVoIJ7fSDvj1/Td3adhQiO4WM3kl4LcRV9+6aFCZkPhGgQYFR2mNq5P/Y
	 YNXXAB9DmJW84VJ1oVrfmneHN54W0sMlufqg/QkkdWaqqsxDcohqewF4zqNW3G/thb1qT
	 AcahVYRx5aMRSNq2PtHNc9C+zigne+WSXg1aD1J+k/GX1gIynVjyslup5SjFIPwnVbeVP
	 Kuf6/cNuOuCqOxMzpxSk8GZJ82Vpi8QivANYZ5Z3xJ3MIl/0CWztyEhuxfml0+RZzL33+
	 sqBGyZbaPIaoWceUhkQdjfQGqhFTKVyOzW+ivL6F2JiPifLwJ56a20HiK6rYAREjjMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=qODBKi1tJkeVH+Ezt7URhc6+QmhxgfQ64mJ+J9/+FTE=;
	b=L2M5411MzQd//qiTbP1LJuM4xSAwtyPyapeujBnkOme4BmqTMNCYcaOoV/blJSW4hwCt
	 9nTtEsXXvGLZneT3Am44XANH2OhCi2nPK6Ewxp9XDUFqHDhE0WJNTc0I3l275m4HcXoNX
	 /dNWKpeRxfkDyAoo80v5SIQjy4mLKc2svpanfC9VP3VWTILvIzxXdleE7PTwIksJKK79t
	 6Zz2HY24sY2cIYorse2MXtxLZvHdrNEMl9Iqsn17i4QBoQCl7BE1N7YI+oSbQ1Koc1JUR
	 GXtLXAxlLcG+voS9yFM0mQeXHB5w8wBMV9zcAxateykoUYvp57phHsbOWObnR8I/oeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7tNIaz2;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FBB606A320
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9FBB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7tNIaz2
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a3c08d6928so19081680c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796169759; x=1796774559; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qODBKi1tJkeVH+Ezt7URhc6+QmhxgfQ64mJ+J9/+FTE=;
        b=t7tNIaz2zTmcgdiByU8YWS0tM5AahCiTYzCVX8u3Sca7Ay2N2MPLP2bUdawSoLdd72
         /YAsTKVMd4NhHAutHa8dhwhgvVNWUfK57NcwEW86ChmwwMdIw2XnX25NSDrHwCm4Wd7L
         aUYBUUnyzXtWFyiSLI//5gez+3WjaKCF8is5lvBL6CptA1XOUrNiUrtR4HYMWjpG/zdC
         lYhGNraLetWo5iBcd1LkF2K/EFvcqihigrzSYHzkhwBhgfnv6DkCZnCV+kRG80wCKWtv
         SBmZSN+NnRmeo+HHv59W3Wy/1wW5xqR1zTU7rLJDF8gqZHinMLMWSKIX//nUcubOvA5n
         OYWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169759; x=1796774559;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qODBKi1tJkeVH+Ezt7URhc6+QmhxgfQ64mJ+J9/+FTE=;
        b=HwbdfykUiGOTmpbFLeh3owirtXNdJ1nEBPLBKkgL4RrgmFIzl56BtefAgFgZpuSpcu
         WXvPr9aNGQLKseH1emnkln2iq5pwFkf8bFF8zgKhw6wM0blF8QD+6v+KOY0MYSKcTAVO
         zQBLml8nNWS6Z+oZdVyNLBKm8fk+9MW1qK+DUb77ePB915Eshxc5mdS7ZjjWIJTGfVCr
         6VHl4/eVE42H8f8vpIevESkqfohrA0Tt2jOuMkH/GGhvr29rneVyWFZ1TgsDZhsTjksF
         QHL1oG9QEwKIC5zExz+cmCfDfEmqq0Wbj+vP83MjBsLLg8R2FzSzWzbRCSb/6q/uBlPN
         D3qw==
X-Forwarded-Encrypted: i=1; AL+hErFNYZEh+93F6GRa8H1sdyV64kBnuRv+uSRHfRUg9rbUe6so7Emznc4D9RAy9P+gLHnwFJNT1SPNxVWne9o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JpG/J7Cobjt9cWnPWksgPP1TMXMS4oXky9eNdowTuNaWh3924
	y9/omn5uaOui/jz4LfLMTdccwHxApiWuAWwE5l34Lw0e9VvNEyuI7555
X-Gm-Gg: AZFdTZerj/nPPMR9eHPjLZNwfFC8OrOUjqpqbLu9SqGimBURcxUD+4Mclltm84w1qDh
	Sw+BaZG5MhF/J0RTJJxPNiB1RSczz5CLhaQM7L9762Ab89C5u7bKGwmOLIs3SR/YCx2TxoScKpp
	szcwVV/5klihqOpCjQiJOSXJYRsQ7oki5/9QWHGvbSxrbe3NHD4OoCgS3g6j+r6io5JUKn3iSZ2
	Ji3wRhmo3yJbMfl0GhA6jgh5GGkJNtbzNXkq2OgMumUebmDX/+6iPpa3DwY3gTSeBXjEP6mnAzB
	BVhbxzBcAEeHmMxgWs2EoW7BFTMCqztPBKVendnmcGW/I2CXllsQnA6NEE9QsuiXd7fVxNLByv0
	yy+UaC7AgghEML3BQJi0/tERWj2LU3Xmtuhp+3GO/J2WCnf6vYIya0OyIlqxRoRCgOjKOOdzaM7
	tWMTmqjAhzFbbyp/yh9OQ1WLiuWMoYRdux/xs/sV8+7AyHOhx7sI1oQE6HGqwD2BUANWsnqr4kG
	w9NJ9dw8T49ATc/P7EXF1n5zk8kMcorWD/qLro0Dji2UamQcAzKAWDmwLkYhoGyrXnR0CP4qFh3
	fTw9JIo/GD21hxwH9x2fKQmRQd1FkVgHYfN5EdIs9fYSeBmi7FxFk2Cx6xGU2SfDKEbA
X-Received: by 2002:a05:7022:23aa:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b55688dd29mr51648768c88.19.1796169758839;
        Tue, 01 Dec 2026 16:02:38 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm138711534c88.14.2026.12.01.16.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:02:38 -0800 (PST)
Date: Tue, 01 Dec 2026 16:02:37 -0800
Message-ID: <6bd80b6677d42da1b5916a57081aa8dc@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Russell King <linux@armlinux.org.uk>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Mark Brown <broonie@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	patches@opensource.cirrus.com,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] ARM: s3c: crag6410-module: software node conversion and cleanups
In-Reply-To: <1499e55b-cc6e-4818-9422-d8939fbc59ff@kernel.org>
References: <20261027-crag6410-module-swnode-v1-0-2f885799b6ad@gmail.com> <325f9e8691d99808ca84e9b1d30a6718@gmail.com> <1499e55b-cc6e-4818-9422-d8939fbc59ff@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Krzysztof,

On Tue, Dec 01, 2026 at 04:53:58AM +0100, Krzysztof Kozlowski wrote:
> I think I dropped them from my queue, because they have Sashiko comments
> which look valid. Did you investigate these reports?

No, I was not on the Sashiko reply list and have not seen them. I will
review the reports and fix the issues.

Thanks.

-- 
Dmitry
