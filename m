Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894313;
	b=iuoZ7vB8+S32O0xY3QlQ7kPcYtfDuxxFf0TAkglZTYDu1Mh5i2Q5dH4wufaTkqMwRGSe
	 IoczALB71PI2GapIcG2jJtKMC9s0YXQYA/R+oJcXkGiJZX7LPF6RFGDhd90PGUfYjjHM3
	 b7mnHx9sk4IAcZ7AQEYeqr2rhOhiJIOBG57Hxf/CGJZvsYk0SXa92Kc3rb13wpWoX0cSW
	 RuhPAtci0BuRKeRJxBxhPB7Dx602kD41yyJEGqfwaAJMSNIszR+iMHfx45i5/auiKWKIO
	 3eXZcijATJJrkfMohn1nSUTlTpjwQLRBiz3hNONDbcBoNtRYd00A3vRsI9ns3VQdnWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894313;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M/hh/aW3yB/M/EleapXE5YO7SvUm7tm9gFsr5OeiM38=;
	b=J/bJSNjfXdfkYpGXXU1ZOZzjtl6Ot4tyEWZh/Wu7KPkWdquZuxKK8jKOKFJ9ZCUtlazz
	 ZmN6csrMJg552f1K7MVI0LEdrYf6Lu5xiiTQjOTyU5QlQMiegANHqQ69/eQzfOydClgI7
	 EdPw1k1jUxQKIdXMKXHgm+mlXZlyFVRSOClGDDI+qjxLkupmwi1pRrwTBmJEKlf0MKWka
	 0JEMiLLfDeRbisoJR1hBcAcpN9uTRcDjFI18um/w2xpR9Yyyw+uDocCdu1p9jsLhU+QZv
	 qXmzNTG/0fvUbX5sIh9LKT5J1+wN4U/ddgWcDYNT1zVeM1vpNcYhCmXaIT+bEH1XEFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA7WSw+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376ED606A31A;
	Thu, 10 Dec 2026 09:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA7WSw+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF9641F00936;
	Thu, 10 Dec 2026 09:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894312;
	bh=M/hh/aW3yB/M/EleapXE5YO7SvUm7tm9gFsr5OeiM38=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aA7WSw+3PLwUnjL2udQkt4k1Tiz2tN9vHIFlb1e8d20FIiWtG9zphqgRxdaSwtiIi
	 IutEf22rbWtd+xIWljGCXceJdoPBHIasSDETYn6OtqzuLaBw1SUCaAs3CNi3bFpJsU
	 gpqDbsy/buVknWzdAwXcmXAY1CMvG+fzwaZw+g/7sSVvJA4TsYZjEMUQqEeHCPVVh7
	 2aVkej1tJ+o4O04Y7ST9m6nxsvgplbtLA/e/f5UE284j5AHij/V7UYqJRvaVUl4nzr
	 Muzi+JiNTvchK8BlPW0XRDzbkTZVVQMwym8jfGfA+EROEPFEIxo99ajnwiwmzsLNYb
	 PVBUbSYFFWUtA==
Date: Thu, 10 Dec 2026 10:18:29 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Tobias Heider <tobias.heider@canonical.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] dt-bindings: arm: qcom: document the HP EliteBook X
 G2q Kalambo variant
Message-ID: <20261210-xanthic-mackerel-of-charisma-78f47b@quoll>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-4-6b44d2dde1a8@canonical.com>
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
In-Reply-To: <20261130-hp-elitebook-split-v1-4-6b44d2dde1a8@canonical.com>

On Mon, Nov 30, 2026 at 07:19:13PM +0100, Tobias Heider wrote:
> Add the compatible for the HP EliteBook X G2q 14 AI with a Kalambo
> (X2P42100) SoC and LCD panel.
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 6 ++++++
>  1 file changed, 6 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

