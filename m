Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493196;
	b=kwQJJYWInwdfZZ4J82dxzA0jz0fSopU+Rh79akDAF0WtDVjXpifKk0vH7miq8GrEWwvI
	 kmjmN/NPse8Q0FUfqfH5KZ164Y+eh0R9TuG7A24asfHgHgsgeqYrAq2Og47pOcteS8Bf/
	 saJ0/Wu5/Vn+QzfrOF5ZueRO1t8SvFCfxGJA0yaJ9Cztla2dnQ+0sxVcFCczOvTYy+MP5
	 ReirI/bfnTYgrymBIRlerrU2fBN0z8a7kvEF0/Nrv84EonV8INkoNe2WEttnYRq+b8Utg
	 BMfg5rs64386vUSoJZdtcThnYb56KgvtiJvlULClv1DKfUOzfHxf88TokuqxwDAiVow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493196;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WlcAjZff0AtdBdudHOl/ROK7LUoDDVmQo45y1d1Ls38=;
	b=E+G9UmEBeHgYK+zqIcjFogm4KIOcUqKGUrxP11eFVa6K642I4iiw4u7a9lKSTy0u9Qj7
	 efXzBtZhLEYpxzxmRzdquo2NPhump0s80o3sz+QY4CoZ54iGU1/du4ltbfYFhT/zPhe2k
	 0UiobK/XOm5DwidSwFB2Z/cCEcFVQrKh3kpNKb6TnSsaVdnBKE6+mFStLPMayHJP6PF6F
	 OmOKDwzlS2kWeQ6KiC4n/YVDHRsCyZvbTMYmF8arXhjss6O2Vh8l2407E72EIZAsyjSV7
	 zFsT0ZqZbwTjRefBvthzvKNv6GRkKeuPYIRiuW/cg/tSxyJU8hTOvnL2ItIdykCTJFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEbA3u7I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7C3606A31D;
	Thu, 17 Dec 2026 07:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEbA3u7I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D3C41F00936;
	Thu, 17 Dec 2026 07:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493196;
	bh=WlcAjZff0AtdBdudHOl/ROK7LUoDDVmQo45y1d1Ls38=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JEbA3u7I4Py6FpoCsNJ39SsgIMJrFc9SMbp99UHzJh8yAi7wEKdkkf6J9+wttGcb4
	 +dihvjWtDIHqICx5iNBgdCP3wlJood2hZwKS9vLDuFpfmlFZbg6TP3jlzIAaE15sa7
	 XHhQkurc+5ogG4fj3xmrJOdQtlpAf9Ztgu6cJJPQm+cN7Qhm32p/CPrx2JIhVO+Hqu
	 UXeyiLDncBoCKuwdfxqvg1OMzTqZ1gBvcKEgRdJjKpnekDeoVvaOKgB85k6YKKvSxC
	 hFjxL1EG44oSKiWCeGmZFVGIgYTvGX5ilxSWr2di+d7tlttB4nRZw2YB+uFQ+BK87Y
	 ngBg31jbRTiRw==
Date: Thu, 17 Dec 2026 08:39:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: airoha: npu: add clock
 and OPP property
Message-ID: <20261217-vociferous-hog-of-glory-20ab75@quoll>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
 <20261216063717.1771359-2-ansuelsmth@gmail.com>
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
In-Reply-To: <20261216063717.1771359-2-ansuelsmth@gmail.com>

On Wed, Dec 16, 2026 at 07:37:11AM +0100, Christian Marangi wrote:
> Permit to attach the NPU clock and OPP table to the NPU node to permit
> scaling it with the 3 state of idle, nominal and turbo mode.
> 
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> index aefa19c5b424..da47bb58ecfa 100644
> --- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> +++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> @@ -23,6 +23,9 @@ properties:
>    reg:
>      maxItems: 1
>  
> +  clocks:
> +    maxItems: 1
> +
>    interrupts:
>      items:
>        - description: mbox host irq line
> @@ -64,6 +67,8 @@ properties:
>        - description: Firmware name of RiscV core
>        - description: Firmware name of Data section
>  
> +  operating-points-v2: true

So you also need opp-table, no? And power domains?

Best regards,
Krzysztof

