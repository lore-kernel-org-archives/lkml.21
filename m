Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108299;
	b=ZePGjfKh2NJKmm4UQF3AJrtaaWEfEBPH4yi3XeWAyAzwNUvADWSXpMwo9UL8ddBEbBWX
	 kCuG87USn9fR+gFOA2yj+VsgNipP0fMJCtlCBOC0ZSF7A8lKr0k0MdPuvWa38epC5HsQu
	 URRvoCsSoYZfrfk7e7ftq7ma2xW5QKb1M9S9SpBmMK1vBfOJ6RRON9I6xNlmLyJa//baZ
	 cWS7wjWFgZtsvvtD/6oAhSKcu9hy0YRda6IsSohxhDfZvsL0l4nJ1FpV4axe+iN0apBB/
	 5Tsqz977yq0RKLm1bWT9xmi9Dm2bbPI4i5+KzU5/QOM6y/xmazI7wH7OvyOyMynKcoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108299;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5T/0wphzgWWiTw48Rk7KHH/uZ2At/x+HvOfN2qgbfUg=;
	b=YMRUbg6sLMJZkndPtx9iaceGYELrn7uzuwQv9V1U5ws0hyLFMYcttweEuBEy7TJj+6e/
	 Hv4cyCEf0lmEFfyOBWw3m1pIntaMyetUHkprTxy0oatiOcAw5pHycvuFO77396DstMyjl
	 rhz+QHlnibbMkCim9zdlRS1PMLtOrWxZHVmhwjLShxW3xol9/SflgwqP7N4S67mzmXKZl
	 aE+AZ3cXKPqGK3FtVEOldSvLCOdjoxixDdgMLrLtZAl509vCsjYkFuAc3y/KViXlSMmwF
	 EsULAAPfO/l7AULERnf+VTdBiyW6kCw7U5mWonEVDsJ5r2GN/M81Z2LY7C0G3xhP6LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wl3tuf92;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4103B606A31A;
	Thu, 24 Dec 2026 10:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wl3tuf92
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CAD21F000DA;
	Thu, 24 Dec 2026 10:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108299;
	bh=5T/0wphzgWWiTw48Rk7KHH/uZ2At/x+HvOfN2qgbfUg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wl3tuf92lXAIM7j+RdoACWbRhHg2vwDKHwZ4p7zS+PXHnv60E0f7EVeuNsxjiGFlq
	 H9cW0spLRvZGrDvVYGkYfxSXOuBrj6jNu6KGOgizZereterKi3bvA/oOIXudTlnhnK
	 ST98xHWOxxnS/+lkLbmhxn66hRc1ecnIQJ+wIC4l8M+kNEqJJb13SKaucqlUAW2aP7
	 lZUIHq3CppNSk9Q+HlpPse77ZtiqtNQnXSkcuVUDDo/1j90N87FlNBjf8nLhYXIJE7
	 ruNEAWtrtLmmUGVB5Rb+uwfB1wPcjbqks33Vb/k2sDaSXCMOOCX157p4gnyz6VGImM
	 jwD286DL2p4RQ==
Date: Thu, 24 Dec 2026 11:31:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, 
	Johannes Berg <johannes@sipsolutions.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, linux-wireless@vger.kernel.org, devicetree@vger.kernel.org, 
	ath11k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 1/2] dt-bindings: net: wireless: ath11k:
 describe the nvmem cells
Message-ID: <20261224-mellow-righteous-flamingo-1e7d45@quoll>
References: <20261222212954.1594349-1-julius@bairaktaris.de>
 <20261222212954.1594349-2-julius@bairaktaris.de>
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
In-Reply-To: <20261222212954.1594349-2-julius@bairaktaris.de>

On Tue, Dec 22, 2026 at 10:29:53PM +0100, Julius Bairaktaris wrote:
> The calibration data of the AHB radios is in a flash partition on many
> boards. Describe it as an nvmem cell named "calibration", the name that
> qcom,ath10k.yaml uses for the same data.
> 
> ath11k already takes its MAC address from a "mac-address" cell through
> device_get_mac_address(). List that one as well.
> 
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
>  .../bindings/net/wireless/qcom,ath11k.yaml         | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
> index 929a3d60aaefe..35d4c0bc7f922 100644
> --- a/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
> +++ b/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
> @@ -73,6 +73,20 @@ properties:
>  
>    ieee80211-freq-limit: true
>  
> +  nvmem-cells:
> +    minItems: 1
> +    maxItems: 2
> +    description:
> +      References to nvmem cells for MAC address and/or calibration data.
> +
> +  nvmem-cell-names:
> +    minItems: 1
> +    maxItems: 2
> +    items:
> +      enum:

This should not be flexible, so rather:
minItems: 1
items:
 - const: mac-address
 - const: calibration


Best regards,
Krzysztof

