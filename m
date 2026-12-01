Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114609;
	b=voswHIvUfW7z0BxvmkXI8xpeto6GyqRLg7ZuJiyQ/5TliwfJqAI5tueU5tOOORrks1EM
	 fSR68eHzXGP9pQbmPvcG0O4nc/VXRQ366wJZkazZklbgAm1RstCtqdsFwQGeik3ahftO3
	 9avWMFm8GucJh/+f/OVt3vP7jcFIZjoTFOUraZjW+qQMHMiGYGmy5pKETTjCrw3zUJIim
	 H9dRRCUr/4PZJIR87fYEivRYs00QhfSWbEJtvkQCe/L31GBBU/JMTeoMp6+fOqz7zJM9W
	 LjA1U+khFsnx2beCceqKxNAUwC4KqKL37Mp4zXhIODz9braA4IcXrEIzCZgNJa9mRfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114609;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=ZZlu4UzAy9ESU8ZWTJxR4MKtKNjcmpT2Fl3jnD1pNZA=;
	b=lAQJjPrrD3feS60noXnZv1DwNzezoXdZ7Kf1nVNSHj13qOJaZoBSOnsOn9CIb17G2f8v
	 ZTG9RGLulJW/uF9+thxUwZOCbeGb/jzjXmhXnZqmILPY4iehUoC0Z++kQDFVCWY6s57J8
	 uJUoZCvc89OkSHhzL3NTnl/IRK0qdyuWiH+GqXHn4dpMNyyWvxKzoeY8LXa3eEnqiB6R6
	 8BJ/SDvBz/uZk7FM9YPJfMG2HR+HEvOE6/LsiYc8Zg1+jlQzUFE3JvCGxxOK5k6AQQnUj
	 cv/VBepzhc0BjYxnYS/AppVkBHvaHBAGydOIbL4sOcTsFXFWReQvHN+lIuNAMPlo69Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UiGIhw8Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56765606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56765606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UiGIhw8Q
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3DA99201BD1;
	Tue, 01 Dec 2026 09:43:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796114601;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZZlu4UzAy9ESU8ZWTJxR4MKtKNjcmpT2Fl3jnD1pNZA=;
	b=UiGIhw8Q06l9HfDoDn8I2JAxnql3n3DJmz/hTsH+LSwPxO5/JJa9+V0Q78jBrIQLtkNa6Z
	C6z7IoB+ADgPDuAVO4XYncwcnWF3eJYkPCp4K9fUAwYsm+wdYjUbfNLk1xrNF3brIoYXmH
	rw3V3oq40JDmz9SnDIQC7yWUut+KLY1/gQkTvHwWGcKE+KGeO7X2Gdib1YFxRKyRkh+YR3
	TUXs/plmc5JipTjiqBZ09Q4+PS4G8GV8hS6ocOkZHZRXBKX9Z3FEZjbtS88nchYxQ3TMHP
	6pkU47T2hhNHJ9CGR2tzJWYztoZ5a3tU0V2YQFxmN+WKkjwcPbHFOOSEoPZaPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796114601;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZZlu4UzAy9ESU8ZWTJxR4MKtKNjcmpT2Fl3jnD1pNZA=;
	b=Rzn1taiC61QodbUzRk5EiVZGPXgZydxZu/CV64G4BHBZlqNqNnwEbY/pJVeIx7tm1157RJ
	uCt49w/eaoJCG0IjL4uvG6wGuDGSI+KkIXMdqgaIsJwkxh3G76Ge1XCpbV4tlkxf504KMW
	9qpBmH/NhvIbGfhHDxOG+ugDzgAHDPscLfdj9ISqF7mPEdgH0h2362BqsTAZ8p7gxE3WPw
	fu3C3AZPslk318ulWowYfJNg2HN1QU2w7P5VHXCHyLRS5lGjzZDFZ4L3D7g1DrZIObMNkl
	yH0rAIqddklg4O7bRErGS6p+SoH+pAgpiAiY7M7Yqgtlo4y8qOy8BC3J0xLttw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796114601; a=rsa-sha256;
	cv=none;
	b=M6ITKYQT8XNL1KXneFM9Nu9NsZt5eY8OO3u+q6uAVioPVGHC676fknuTo9tqJUcZ76LszM
	D5uR3mwtoDL3qGN5WRip3jkNKR/K26W+UJsCQwNKkxXFrc0qmV8RsGqahinqQDyigGa/xM
	2eV6G46oIHt4QbG37u0HBZCAqpThUvN+P/Z+IwvklAWKbK4U4vDjpjmpbZwXitOMTjl6ZZ
	devAa4iLfxvKDWvACUvBqBlRyEPpPBPZWk2X8LYx1rohgP6xQ1boFJ/JgIoNIoK0AH5FOV
	PNjtCcHJm/ETyIVxEDn/LSTs1iQ1sYIkXXJbEjjypq9oxchHp6GbWCsE/ZYSCg==
Message-ID: <fc59a285b368d3160df61557415108585be72dbc.camel@pengutronix.de>
Subject: Re: [PATCH] reset: eswin: eic7700: select REGMAP_MMIO
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 09:43:16 +0100
In-Reply-To: <20261130131806.82196-1-hppiscas@163.com>
References: <20261130131806.82196-1-hppiscas@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mo, 2026-11-30 at 21:18 +0800, Pengpeng Hou wrote:
> reset-eic7700.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but RESET_EIC7700 does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>=20
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 0884bd97c08c ("reset: eswin: Add eic7700 reset driver")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>

regards
Philipp
