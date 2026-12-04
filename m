Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342779;
	b=jGPp0cBP3IhWnm87yESuigiqnwTZl0Ip5epcOlpa/Zu/y17ZqdcPOt567L2SyOPxHJkT
	 CmUYIevvtFZBI0KCT3K1/MMgX1c2IXiBu5vgn6hyX4b7B5JI5LesFYg8yEMEs9EyCXPCb
	 MLxvhxWD2fTIbb6KbuVXwkgRVhHsvBpG0aA19O3bDF+4Z7CFkREuErI+OtM7jzTuHxFri
	 KZrJIKUm4h4nmWpmQgUlBi0eYoAnagptBT1oKUaXdiIiBA0EZRIzZwMoEVzLbnURsXFUx
	 hfwvvoG0RW+dFTAXSIdc9artNrhiWKhcwsbHGcn6t8sNh5/oociyduYJwx0BnaVy5cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342779;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ywgXo6qngdBsCejCBZ7JUecFOvOEmWmgcWkzsBRK16U=;
	b=2A7uKSkyLltLo4S3NWJDUznm3PPaoiEHP/27VYeJQz9YgZ0zeHI0pZ871bAQ9ZWqbfWw
	 zhpHYVBVqwh/Jt/gDE8CQh+cfLwn/ujEZsz32mr6XCel4DDxU0D624WN4QgAN9GzAC0qF
	 sf9odowIwE1KNQeknf4Rcc0nfhXan2T+GrDMbx5dNTO/5B0pFp67xOxvXBBtZQQNitaZA
	 o3daOPsPr6scRPMSlkkvWXJRwIBGIEFmzzo8mlaGcjUORhE4kRwVFItCSUwtoIzvqINND
	 ho76Sy1c0rQeuI2fugpyQ90/XRgvbbX2WdobjKKQ3PQELOY8paKem86rL6Jwu8y++pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvZAefDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11934606A322;
	Fri,  4 Dec 2026 00:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvZAefDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604A51F000C2;
	Fri,  4 Dec 2026 00:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796342778;
	bh=ywgXo6qngdBsCejCBZ7JUecFOvOEmWmgcWkzsBRK16U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZvZAefDHacaL8NZ1rHNSrZrEzwoB9CjC8uRkv8aJP4YLgdyzEczypdHYcTrvoozIs
	 GIVy4F1Dej3Gww75/L1944eFKJ0O4j1vtmM7VlbcN8X/Rw/uFtKgHSEWVZPkQb8hh2
	 m8CpS5tcOtOgBKUH6tmGe7Hq8TGv4dsoz3MLMBgZ1rfXJOGISagzxPAf/bqtdSiliU
	 CrmQ+3S5ZOtvIJQ+NPGFDK5TvV5zgp2WMi8kyXl3PIjRep9gpVscLJj3p66WyFyAEx
	 7Df/4BivTUAzTAX7ei0f0yPYsB6uazef1ss1wvNyjP47W5rOEryXAETnAHME2hhPd2
	 JsD6jevu5OkUQ==
Date: Thu, 3 Dec 2026 18:06:12 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Joel Stanley <joel@jms.id.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-kernel@vger.kernel.org,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	linux-aspeed@lists.ozlabs.org, devicetree@vger.kernel.org,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tan Siewert <tan.siewert@9elements.com>,
	linux-arm-kernel@lists.infradead.org,
	Neal Liu <neal_liu@aspeedtech.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM
 provider
Message-ID: <179634277216.1858851.12876270424704320907.robh@kernel.org>
References: <20261127025817.20090-1-prasanth.padarthi10@gmail.com>
 <20261127025817.20090-2-prasanth.padarthi10@gmail.com>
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
Content-Disposition: inline
In-Reply-To: <20261127025817.20090-2-prasanth.padarthi10@gmail.com>


On Fri, 27 Nov 2026 08:28:16 +0530, Prasanth Kumar Padarthi wrote:
> The AST2600 secure boot controller also provides access to its OTP data
> region. Reference the NVMEM provider schema and use unevaluatedProperties
> so common NVMEM properties are accepted while unknown properties remain
> rejected. Cell offsets address OTP data rather than controller registers.
> 
> Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> ---
> Validation: dt-doc-validate and the selected dt_binding_check target passed.
> The binding target used dtschema 2026.4 with a local diagnostic lookup fix
> for trailing # in schema IDs. No validation rules were disabled. Two
> unrelated TI type diagnostics remain; no SBC diagnostics were emitted.
> The valid example passed, and an unknown-property negative control failed
> as expected.
> 
>  .../devicetree/bindings/arm/aspeed/aspeed,sbc.yaml     | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

