Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013669;
	b=vMSkwtT2YgdIZuRW1fbDW5ic6Z5SbZjIEO8AeR/ACjkZfMzBpf1soe6PaDbWS/ZQJpzV
	 xQlZQyzaHbmsha7EVNaqvZzFPPh+mu8sQZTd0zV0kMJiPp+ex386R47E0pOexGzFprP3U
	 +NGa+uN2X/mHJ9gq8ubdo54+zv0HqWpSMZ73TDRw8V1sJygOKHorMq3kUhjvqd+7yqQ3l
	 z51/eG6ndbFp2VHGUxC8xngNYPDj4a53iM3lSZPkKpaBYJur9PUFTPXYUAC7b4ru9fLXO
	 oCCkOMQQQMni3SEtKBUlZb1vjFkU6JQOHGDs4WiskSfSSYPSuNyB03247Ghcsbt2pBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013669;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Hp8zHYjSH+MfQlzTfss76FDKe97ednRIY3SBzeGkHlA=;
	b=HDMXRHuL5JMnltER8MUL0FhsHSI9gGo/DL12hNjXNEHFvoUAVCZnKjKX9wU1WTw388dh
	 x66CDHzYX02nzGWx8syLBptNS/gdJgag/ZYDVAfuCESlv88bI4Ywlg0RN0+Nrs+9j07/4
	 2rQ8LQgP86pFgtsvkKvX/VJeKd2AO/yn4syZMjoSrETpgpkgoYqJa2EYRHcGQEgThHVI8
	 +CdqfIcOBxzcbhQe98k8xjk5tgaVAVvzTs9c2aL9jwlDa6ndGj5k4rdxh0lMaj9kqhWRO
	 AiZFbV0cfppylrlYT7fE6knA7I8UZmtSFRnAcOe1oN0a5UMXkErGQ8kDz5d9b5iTPFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbC5hvz6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98239606A333;
	Wed, 23 Dec 2026 08:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbC5hvz6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0D191F000DA;
	Wed, 23 Dec 2026 08:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013669;
	bh=Hp8zHYjSH+MfQlzTfss76FDKe97ednRIY3SBzeGkHlA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dbC5hvz6MIXOp/dzpBMzHG8ET+eYJGV063dS/VDeWdlKoOEVxP4eTP62H4pADOiKR
	 IjXunzDBsXlRSpimYWlWcfhLASesrnm8+ZaMfBMvz79qM03kVRJFk5ZzFdUuNd2VBg
	 tkFZd6rJim7HkwCqjM332ALy2m1RFqG+qQiSvYoOiAjfd1dlZxVVxpFmyTWq2PSh4t
	 urDXWhEEVSylKB8piDBYqAGLBZqccsjdJx6KKSdhiaEMsYYLHbSgLjk5/9MeZOBHwx
	 9OCPwR5cI0J/C5Rugmqnc0WRKQ5OYAl7waxALMjWvawiIBhK19lkexuvWTXm37qmd9
	 O4M+27lMay/BQ==
Date: Wed, 23 Dec 2026 09:14:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ao Xu <ao.xu@amlogic.com>
Cc: linux-kernel@vger.kernel.org, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, dri-devel@lists.freedesktop.org, 
	linux-amlogic@lists.infradead.org, Simona Vetter <simona@ffwll.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Neil Armstrong <neil.armstrong@linaro.org>, 
	David Airlie <airlied@gmail.com>, Kevin Hilman <khilman@baylibre.com>, 
	Conor Dooley <conor+dt@kernel.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Maxime Ripard <mripard@kernel.org>, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 01/20] dt-bindings: display: meson-vpu: allow RDMA
 interrupt
Message-ID: <20261223-sassy-flying-shrimp-6c2bff@quoll>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-1-f693ed1dc1d9@amlogic.com>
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
In-Reply-To: <20261218-meson-vpu-pipeline-v1-1-f693ed1dc1d9@amlogic.com>


On Fri, 18 Dec 2026 13:47:52 +0000, Ao Xu wrote:
> The Amlogic VPU embeds a Register DMA (RDMA) that can replay register
> writes on VSYNC events. On GX and G12 SoCs, the RDMA completion
> interrupt is a separate GIC SPI (SPI 89) in addition to the existing
> VENC VSYNC interrupt (SPI 3).
> 
> The current binding restricts the VPU node to a single interrupt.
> Relax the constraint to allow one or two interrupts, with the second
> being the RDMA interrupt, and add interrupt-names so thedriver can
> look up the RDMA interrupt by name. Existing DTS files that only
> specify the VSYNC interrupt remain valid.
> 
> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
> ---
>  .../devicetree/bindings/display/amlogic,meson-vpu.yaml        | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




