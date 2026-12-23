Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013669;
	b=vch4PiYFKO4FW5Lg/408duG1CybsfsJmva5yyP8RVA8y2ZnUMIF07N6PqpCYH29f5JiM
	 QJXb4sSow7ZYE+pcpZSApxMOSlBQCNXc+JJ7Q9QSmYMMljF8bGgdLFDSg55gVrpMh+Q9S
	 xFFZ1Fi7iVWHXPERU9cqsEW2WgsMsqXX0dJ/YBqmhoix8BPCKMqD8riwMLHbbcScZTWRp
	 cjw25UBzjUMkVvNK4S5IjwC3VlqeUuLt4iFGrZdg3OyFOmpfeV4IApkdLZmg/tn6z8YxG
	 U2FB5MrnnZhJmm2hnUTpfWmqdMPamieQHmjVJeLJYOAKGyCG7gw3ro/aZb1kJ81ScPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013669;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y9ScWhoEpnQ3ywADly2tSopNuWd1iqFZJof06WKfrNc=;
	b=LZ0C1wXmJ/3V9Lkt9Xt/ixhsGmPAInZsMaPslPREd0EsiPVrYA8NXk84ijJAghJOKoiX
	 BqbjUD55Z7+ZjrsFGcmP3qHtloI2dvPmDvfpBqV5PQXneojXsgTL0H/0DUsgHF8k/BRzf
	 OM9KSju36fZ6tObdJ2vqo0UW3dVbB6D1CXc9jNS9u6dvfJqpg2oB6PWlAjgbm4ycisPT9
	 OIAIUPnTskEonlC4u8zhnfbszSJAj2nliBg6pZlK51pTxBiZjkYRatlllHyYCdxLyRxHn
	 6xt/zlxn01BJaWsI5IJgbtiJhFImM9U0Ll2Lt6pO5MswuM5ygQpjuoRQulAejTnDLSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aspffp4t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75ED4606A31A;
	Wed, 23 Dec 2026 08:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aspffp4t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DF791F000D9;
	Wed, 23 Dec 2026 08:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013669;
	bh=y9ScWhoEpnQ3ywADly2tSopNuWd1iqFZJof06WKfrNc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Aspffp4tF3Ey8xiJ4t5uxC4PG20kkH8j04TXBocqxeL0CJFuQWemUldEKWGkeRK0g
	 0Z939fj6Tlvode0HaDmK2qxPlm798f70lQ1MSSGhUtVtdv8kD2QGR5Eyu9OmAMwra9
	 jIAdYXJyFAunh9ouqTWNnPUWYJLNNgnDhcEivLQukJbAuzkGh3XJM+gOfwdGy2JRE0
	 FJykSsdPJrVY7zF4MvjHaITTxmQtjFMnyzHzjV9ekRXwHmyGA8x3R2ko9qDezOqt2o
	 CLmM4nfdnBeascOCgqr80gYjgaDcnAsAx/tWdNFpsK2UGP4K86RzgaoZQ+S0LLWlYP
	 EpPFajw2KJRQw==
Date: Wed, 23 Dec 2026 09:14:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ao Xu <ao.xu@amlogic.com>
Cc: David Airlie <airlied@gmail.com>, Rob Herring <robh@kernel.org>, 
	dri-devel@lists.freedesktop.org, Neil Armstrong <neil.armstrong@linaro.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Thomas Zimmermann <tzimmermann@suse.de>, 
	linux-arm-kernel@lists.infradead.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Simona Vetter <simona@ffwll.ch>, Maxime Ripard <mripard@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, linux-amlogic@lists.infradead.org
Subject: Re: [PATCH 05/20] arm64: dts: amlogic: add RDMA interrupt to VPU
 nodes
Message-ID: <20261223-soft-cuddly-tanuki-6fa58a@quoll>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-5-f693ed1dc1d9@amlogic.com>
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
In-Reply-To: <20261218-meson-vpu-pipeline-v1-5-f693ed1dc1d9@amlogic.com>


On Fri, 18 Dec 2026 13:47:56 +0000, Ao Xu wrote:
> The Amlogic VPU has a Register DMA (RDMA) that can automatically replay
> register writes on VSYNC events. The RDMA completion interrupt is routed
> to GIC SPI 89, separate from the VENC VSYNC interrupt on SPI 3.
> 
> Add the RDMA interrupt to the VPU nodes for G12 and GX SoC families and
> name both interrupts, so the DRM driver can request the RDMA interrupt
> by name when RDMA support is enabled.
> 
> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
> ---
>  arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 4 +++-
>  arch/arm64/boot/dts/amlogic/meson-gx.dtsi         | 4 +++-
>  2 files changed, 6 insertions(+), 2 deletions(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




