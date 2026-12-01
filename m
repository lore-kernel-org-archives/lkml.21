Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157675;
	b=MU5uig3a/Oc0gK8N7lcp+6GXqxgzmhrQDyGfu7/JS5zpKn6pvpXgsjizsb8GyuZMXArM
	 svKM4mLnbTI3atIpa3e/Y7apqU6/nX56p/9iE0Xn/UHMYgQ7gyeAfrRAKlYehAJCUe8lb
	 weeUZ47I8y6NN46jumNCK5Lyz5Y6oEj43TEVkGPLQcrFnbr3MFiUztUUhFPq3WKayJ+wT
	 HkTy+xXHgCQekdBpK8NRMJgGAdoWv3lbJoZPlJ7/+o9TU3X+JNDc6KcuhyTVYDITr+ebf
	 GZJEVEbp0Df8XU8ILYw7pw8B8Q1Hd0spyBAJE20lgza6PHWDose1otDW8nViko5ti1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157675;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K3xs18fDsTIQNOS59pk2Thhc69LG0DOPF6dlnh9Blg4=;
	b=336G0ayfUlIIQNYhLNqSPbXKOBg5R6GwCeVHojNf7JjkP0Vs0Lw2X+MveAwfkXpA5pv3
	 2r6ETFfAIklx50ctivtkG4uSchxyTnUkiERt7QQsabh6HjbZ7wTTT+uipKpbcBEvgWNcm
	 ZtDl8C78kJoCk/gNRfthrBd/RMLrvGgamygT55T8n58/OMUNrDdCnr0mMimkDWe0r8wip
	 csO/0iaUGLWq8FRa37hBr7S4uYRgRktxQSO2awitAekzq33z/NyrRcTABDu7cE3uoT980
	 ZoAdoeyQ4xUA5IGwukdVfnRKUn9Ohr37sxCBbP1A6jub+5OdUneWVGKaVZxtmhjUJOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R1j/01lH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB18606A6B1;
	Tue,  1 Dec 2026 20:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1j/01lH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E981F00897;
	Tue,  1 Dec 2026 20:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157675;
	bh=K3xs18fDsTIQNOS59pk2Thhc69LG0DOPF6dlnh9Blg4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R1j/01lHBxuKeZXxrZsGd7ZDjCP00Oz2cQa/hvK7mzDqLHL727dGJjAFECfM62Tpc
	 uCVro3TWdmyBopn4AHxkfMh4XB1OcuzCfRWj/Tdkqln+Yo0SYlugbyYH+b3fQP6bKX
	 41jKkJWsZH5tDKRxKHMf6qDXkT0v6gohnAc59to748+7d87yN3KVd9s/znumdTw+mu
	 m074eYKRFWkhoPame1xyJ3zVGw+uEKiWhpFGdczvYxMcHiyvYq/D8TmjB3on87yWPB
	 jcrMQ/ckhDS3vVCIHQGbmNkgb0gCOrxdH9YSePa585bIH0CK2OnZv/ySLhHM1pTH7S
	 Wf9wquCORoeKQ==
Date: Tue, 1 Dec 2026 14:41:13 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Lee Jones <lee@kernel.org>, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH] dt-bindings: mfd: ab8500: Describe the ULP PLL supply
Message-ID: <179615767276.3849651.8467427313009503066.robh@kernel.org>
References: <20261120-ux500-mfd-ulp-pll-supply-binding-v1-1-2740b61bd839@kernel.org>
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
In-Reply-To: <20261120-ux500-mfd-ulp-pll-supply-binding-v1-1-2740b61bd839@kernel.org>


On Fri, 20 Nov 2026 09:42:53 +0100, Linus Walleij wrote:
> VintCore12 supplies the internal ULP clock PLL on the AB8500.
> Require the supply on its clock controller so the PLL can be powered
> while in use. The AB8505 does not have this dependency.
> 
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
>  .../devicetree/bindings/mfd/stericsson,ab8500.yaml    | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

