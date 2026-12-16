Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445035;
	b=QO2VzyFaI2/veYBiyDI1Cv1fBsHY/hyTE2zFFLLpyNufPQzhKaCh6sK0NfktKeJ5o8MU
	 5XkOYJer7W9HFWhwm7LtZBKXrpQS5g18xO35GiCPR93e6JeDv2Aoat0rrYrJUP0+9hJZ9
	 SgGXpjAw+rU63NSQfN96WZp6WC5GEO6X6TBHwcYDmAK2fg+xO5ZgSi4sBhzgBB0JwWl/V
	 K/b6W/hckS/uhoc550LisGpJREg/SvO06jgZCtsoJTwWXWTqsxQwCzOc9Me7IRjVPWNAc
	 Dr4R5E2kGT3e3+z4mcGaKf6b4t1dDPpZdVr4SIpWuahutAGhGQiK4QY2OerCKEE9G3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445035;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LoE3ZgTV09LPtJkhwErE8wA9QsrDy9WPUHl+9EX7FCg=;
	b=kTAAI3888T6ogl80un+78+VXUEIIkMB0xRoa4yrX/1pe3OXK07BmcUfqqEhQ5fawBDFE
	 wT0DEwSEfZqomBOOeR6kUG8XSuqG7HXBMH5tpccaxL/4d0CLZ/wW9pQDRwGAaDCamj2a4
	 l3RvfPbuoR4pJDsnaT8f3CLrjpvP6blCpuf/PXE6I+sj+KRYQkYoyt9vLZdcPwQZWgV2H
	 1bmxX8f1O14rkE+DeSo2r1iuMI5IT2dKoEhQG7NjmmTv9SqCgBuQ4fI/W3f8prBYJEQC0
	 ZI7qXCC+2XaL/n47AGetoYIre9HG8o4X2RA+x16xH7AuZqSqy4xO80UH+wYpms9RO+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzuG+rrI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2546606A322;
	Wed, 16 Dec 2026 18:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzuG+rrI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E095E1F00936;
	Wed, 16 Dec 2026 18:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445035;
	bh=LoE3ZgTV09LPtJkhwErE8wA9QsrDy9WPUHl+9EX7FCg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fzuG+rrIHRCBnEe2te3qdNtb+prdsV3oIsIuQuIs+V2Vr+gi8QXFKZti9ICmvWlvx
	 mxrufWkl19bCueZr48+fraAVkyluDxET0iBFhn93ilcjh3WF944NdUb3ubQvuvk1nV
	 01TmaaflTDiwWgwXcbpIogzox7/0n93+uZ5VvENeTCKIgR1uzQz1iKf4ziWIKHMKZi
	 Atal3+X1pMVoC7yqaq1k2QaHMfQMIKoDCN8I3cROXYYUOmL1B0hy78SudxJ63MsKnD
	 vHJMMdLWR+rpD9duiM2zCqnhmW3CrYv6XeiG/8oikjqTzajxWhAjHzLPyQgWCRpLZa
	 jxOo2VK0j68Rg==
Date: Wed, 16 Dec 2026 10:17:14 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: xianwei.zhao@amlogic.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 davem@davemloft.net, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome
 Brunet <jbrunet@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Igor Velkov <iav@iav.lv>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski
 <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v9 1/4] dt-bindings: net: amlogic,g12a-mdio-mux: add the
 T7 compatible
Message-ID: <20261216101714.4264352f@kernel.org>
In-Reply-To: <20261128071610.27855-2-tanure@linux.com>
References: <20261128071610.27855-1-tanure@linux.com>
	<20261128071610.27855-2-tanure@linux.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 28 Nov 2026 07:16:07 +0000 Lucas Tanure wrote:
> The Amlogic T7 has the same MDIO multiplexer as the G12A. Document it
> with a compatible of its own and the G12A one as fallback.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../devicetree/bindings/net/amlogic,g12a-mdio-mux.yaml      | 6 +++++-

Applied to net-next, sorry about the delay.
