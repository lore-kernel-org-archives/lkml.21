Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838657;
	b=V2WmZamTTFMQaaiU7Lcyj+x17+eCh8MxVdykAuKtl8AW107gOG4QaUpZ6X86WtgdOQq8
	 P5mdUmwaQLF8/IFcTY2Uvj6PYzafgpKKYLv7ZmsxtuCs/HqBnTJh3qoqiQsaMO5pccXPD
	 6+Qlkolne9QWHOKR7a5Gk/ruLRYalYXUNGC4llvu+BvUssEqA0j21mPqDTGYhBj9yY8hn
	 O/Xc+Kyo3wbMeAjlYoILxoq3I2ZPp5uMDpVZyHdet4zF4uFKaPQ2LWWAg6MEXKHLJ7kwZ
	 gdWtfLkSkAP6ifSfs4M1FsZ1DGP1n2AfzfTbvGsgE7xN+v4aha/lM2ZOY67SU7UfjdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838657;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EQMP4qHMGfgvjHEN1Bl0pGgSkhZnLsAB/7J0lo5snkc=;
	b=k2ATZVNd5Y6dgIPSb1Vyx/XLKTWW3bEnhwp1GRBQfKATygfcBZnr+uyBRWIaJPyyMk1M
	 SqAfWlEaAAjY/a+XnU1V/98w0OK01wYZb4aJ5PfBgRTe4YdkIlLL8eZd4wKa1xSed51l8
	 nxp9b+9w+3y+qZq+Clx0f9zute/nAbK4wkC6sT/hwcE0DTK0lBHnEZ4j7cqscAiif/20x
	 cJI6wIv2yai4rLUI0BhiU7aBzPdXbakLxCO2jxVA4KsSkH0RERlwUFI1d3Iov74a2KVq+
	 SGt1FqyG+Vhi2r2E2/OKMlW4zZRAILcjDfSB4hS2NVbSpyIu9OqdMKYQbrx+gms4zeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CK9DNTW0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5B8606A335;
	Mon, 21 Dec 2026 07:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CK9DNTW0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8E861F000DA;
	Mon, 21 Dec 2026 07:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838656;
	bh=EQMP4qHMGfgvjHEN1Bl0pGgSkhZnLsAB/7J0lo5snkc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CK9DNTW0Y9WBVOxjMdOkRGD2P+urVNG8GKBIz8N9zjaVQ5DITl+zw/gj6Jw+m/LDM
	 KORB/9jcynQeuw0Z5af9A9utb7kSeei4HDmYGMLCfSRyR6i8RBs01f2DF/bR98uINl
	 zsJ5Uzf/Y23Yu641unvppRGJE6w8uXRp1b8lhsA3gl8/2A7/sHp16TVU90IYYjoFlr
	 4uINCbt61xDf7kHiZRkppB3j7w3B5WOSps2aHwPZp5TiqC21AvGXG2Px/Bq0pok0Sb
	 r2GxeTyB9a2zXds6DbsvcLzQDmEbcZCvDFhTdTX+EYrKSnGP3Xu/VzAn1imZxG5tQ9
	 hpvx6eFJv3ilw==
Date: Mon, 21 Dec 2026 08:37:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, Johannes Berg <johannes@sipsolutions.net>, 
	Arend van Spriel <arend.vanspriel@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jie Feng <hjf3108@gmail.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 02/10] dt-bindings: bus: brcm,bus-axi:
 Add BCM47622 WLAN subsystem
Message-ID: <20261221-cherry-hippogriff-of-leadership-6dbed8@quoll>
References: <20261215223908.177979-1-wafgo01@gmail.com>
 <20261215223908.177979-3-wafgo01@gmail.com>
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
In-Reply-To: <20261215223908.177979-3-wafgo01@gmail.com>

On Tue, Dec 15, 2026 at 11:38:59PM +0100, Wadim Mueller wrote:
> The BCM47622 has two WLAN slices. Each one is a small AXI bus with
> its own ChipCommon, enumeration ROM and power domain. The ROM uses
> internal bus addresses, so ranges is needed to map them.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  .../devicetree/bindings/bus/brcm,bus-axi.yaml | 53 ++++++++++++++++++-
>  1 file changed, 52 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
> index fa2c59f1f432..82e14bb3f0ac 100644
> --- a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
> +++ b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
> @@ -26,7 +26,9 @@ description: |
>  
>  properties:
>    compatible:
> -    const: brcm,bus-axi
> +    enum:

Just use enum in previous patch. No need to change the same line twice.

> +      - brcm,bus-axi
> +      - brcm,bcm47622-wlan-axi
>  

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

