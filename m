Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703281;
	b=g6n9b24Amyj7QJs6zCoKzIORm8qEPkjUM+BOGi1IVL1/WLdToFlK/z8FHXIPPwjGMoqG
	 jdzFdAeh2A8x05ByitwBCkoM0O1LODAoc9rVyjNJdWuPywRDxoLCcdRFQmpgN6/2e3NnS
	 dttnSU7I4ZfxkRpuNvDXRj+dt+JwBXVkhdcXt5+1pPSkFlTfA1FmGlOqTtRJFaqK6EooE
	 b+rQuvsSkfP1BThhzoqZap+NFT/zKPsi2DtL43yThbN5AbZtgolpXcCjsAh4o5rcQmmki
	 SCxmn5F3vwayCpoLWMuHQohStZrAUXs2z4Cwf1UD5hIASpaQ75v67eNPHPlC3XhR0bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Uz+4rVpBonAUYAin20QFtD/tOtxcZHCSUsZAM7BCX8w=;
	b=b/pDIY4mdS/3ygW4+5aXff429DW9wjGMnUohU8to8AF9fEzYlylMSMaCSteTykapVFhU
	 f4vwaV76B03wejIO4eASPtj6cg8QiZxbh1BcnHTJOVxkuoy0l7hpJl13AouoWiwRTsQuD
	 XAWea2bcBq5drZ0Ng6JiJK8mUxzeQK/U0QGvu4OalFq5xR/7ZTBYz8mFuHpnm46HLXBYg
	 KYigG4HauuS40s6SJ4nxLqEVg+GsOijesiUz11oGVnQsYKEiIH3l+1ErC345UA69JUc94
	 ZJuDiABsXbygChiNnck61+oRdSO3mO4WJ7VVW83CWeuzYATfWQVzvIZF50b5lkkKJIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRsGZpoe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCB3606A683;
	Thu, 31 Dec 2026 07:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRsGZpoe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 378C81F000DA;
	Thu, 31 Dec 2026 07:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703280;
	bh=Uz+4rVpBonAUYAin20QFtD/tOtxcZHCSUsZAM7BCX8w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HRsGZpoeMFpxC0FaRDYwk5wjVNW27MHeQbxp/7S7nphqlat2desQ195OhcaxKvlbK
	 vpK6JMv+FRlV/SPDciWMdr82H65HS/q4m+Ia4ZMhyfLBVdB2KJsot69nePiIBJivxF
	 U/NCvru+bS8RRkI7M32wScnlqve2dKldYqmOgwMUhfjaNpq54gA+H9pz7HNQc/yJLR
	 na0RWEu+/bqN/0KrgInEfsHYMqooBsTpb04GEiyUiIddOSSY7Uprs0rXARqRSaSXbL
	 A5jFWTUvG59cTxRLD5qE56bcxhrlw9DbfOlLycXv2yorJOsYA3mLXHNluxC7DFnJSd
	 EX8lFATexS6fg==
Date: Thu, 31 Dec 2026 08:47:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Josema <jomadeto@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH v5 2/3] dt-bindings: arm: amlogic: add Magicsee C400 Plus
Message-ID: <20261231-black-pigeon-of-enrichment-6eca67@quoll>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
 <20261230-magicsee-c400-plus-v5-2-6e6472dd33ee@gmail.com>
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
In-Reply-To: <20261230-magicsee-c400-plus-v5-2-6e6472dd33ee@gmail.com>

On Wed, Dec 30, 2026 at 09:23:29AM +0100, Josema wrote:
> Add the board compatible for the Magicsee C400 Plus, an Amlogic S912
> (GXM) based TV box.
> 
> Signed-off-by: Josema <jomadeto@gmail.com>

Same problem.

Best regards,
Krzysztof

