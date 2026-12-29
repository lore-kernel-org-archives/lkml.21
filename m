Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533306;
	b=fJf4gcyqMEwWdrIh1S08hGiJdSHoW4MxvEkxq5zrzLYqzK5aYKnyT0y40wvDolJtpxUO
	 NVWbPg/K6sPKjrDKo4oTpmJy2VPB2YWqidION+MmrslNy67G212kH/hWmiuHmgNRXkee0
	 Q9j3xLFA6ede6ZgRWu1/rdZ8ofqQxQwQaqWoBY2bJtfZuB4PlixRkP94m1yDo7wzLnx2R
	 JLjsgxjhEbpzNEmsX0FA7fFDIa5I8pgstY7U1XLa90ZPbI/FHT9syxK4QpXYgx9VaHs3a
	 aJvIRQpOsk6tXAUFhBeQ1m05VhKpoFW3vmKm4LqErVObKHZljTTZ3u0U646G5EJj0lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533306;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+53GnAtV9xDX4vJIYu9UvyaEHl8oL4tlqj5S3fIcvco=;
	b=fNZDGzIMPWrPqV9miOsuXLelapBhik4EIQoIP5FRR3SDBSXyR+lEEj3OPM6xsocvybPK
	 jAoUa63OQDB+hAzT/KVJ2aDzb+cvd50aMLGRod5JO1YWew5INf7Q/d8ZCb82eLz5aGGEl
	 9zFLKk5OOTh+yt9zY8rr+argcw+X5axVM2D6af7B+RGPY1fi66IVr0AJNTXJfdpFRDujh
	 JpXhEciCpL+yYm2sySiEn+F8iMIrwDYEmOnt7DLNsCU/Ph4rfm4cfGJb+casF2mzUOhi1
	 jP5SymNGvKspLsuUggL9lKxg8fYIcsWvkvWAuIrm19NwTNTcDs2hwo0IOLr+TuazoJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0KndTXQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16277606A685;
	Tue, 29 Dec 2026 08:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0KndTXQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA431F000D9;
	Tue, 29 Dec 2026 08:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798533305;
	bh=+53GnAtV9xDX4vJIYu9UvyaEHl8oL4tlqj5S3fIcvco=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V0KndTXQdcVhlHchttjtJ7yohOraN77PGpi0B8yLJu/Ydu78n7XTmPWon0sHkSgWG
	 kRV6DVAlIj9DQBW8mIwx+3ECwo/1p3OHYYxPQQRiZgSdpAm34XuajwO8GKw+FGv06A
	 sMxxTeTyprS+r3vyFP6baXbuK38PO8MbxBnGIIcSInn43gCE4p7moo+vYjzcsLdaV8
	 QpCQhgHs3nf7zDp+ffyEhZmIdN0S0p1AZQxHTNXV3xcmPDl+CjEOBA1TeFR9hFuyNA
	 lKsyZOYArVYAZa+ZuWakU7KBe0RRhep2HD73B2CMCmu7Umc4AVaax34qjZO7xAgR3U
	 BfQdV9fJkUlbg==
Date: Tue, 29 Dec 2026 09:35:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Xingjian Du <xingjian.du97@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>
Subject: Re: [PATCH v2 1/2] regulator: dt-bindings: add Intersil ISL6271A
Message-ID: <20261229-quick-cougar-of-cookies-dc6637@quoll>
References: <20261228-b4-series-2-isl6271a-v2-0-f2a5cc874aec@gmail.com>
 <20261228-b4-series-2-isl6271a-v2-1-f2a5cc874aec@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228-b4-series-2-isl6271a-v2-1-f2a5cc874aec@gmail.com>


On Mon, 28 Dec 2026 12:04:21 -0500, Xingjian Du wrote:
> Add a binding for the Intersil ISL6271A I2C voltage regulator used with
> Intel/Marvell PXA27x SoCs.
> 
> The chip provides one programmable core buck converter (core-buck,
> 0.85 V to 1.60 V in 50 mV steps) and two fixed LDO outputs (ldo1 at
> 1.1 V and ldo2 at 1.3 V).
> 
> Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
> ---
>  .../bindings/regulator/isil,isl6271a.yaml          | 74 ++++++++++++++++++++++
>  MAINTAINERS                                        |  5 ++
>  2 files changed, 79 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




