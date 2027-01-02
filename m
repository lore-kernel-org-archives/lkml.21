Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883777;
	b=v8htVHMhzFlvDkdNSHWxmO8bGKut0Df4dsnd9QzzIet2oBqpwt988vR6TmSozkv+3wW7
	 LHgQdsRLxxcvPYoehz9SoqEA8ITxcY/b6vJ/ZiCcf2A4wQTCDMAkNc+6l2AQygQDNMa1/
	 mfEb++Jg0I9JNv1luUcGyewm7Pn9Or5OeD84ZjTEafQxNdiV5srfGYlEBcjr7Sb3YZV7t
	 BGZEzleD0vCQPAL9wpGjcdDUcAhqfXvd8Qas/nV0JN7tm6HWpET4vpTnfEWsiwNZhknD6
	 u3yJ4Jj6MT3d+Qk/zvUpaHD6wKbGL0MYRjk1PAQUmyREqVBBa+2B5oGwvE88XEbI8qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883777;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3Whc1ZMFKI7cpzU/tiUtcPHu2s5jaV9nP+EZiLPrS44=;
	b=YdsBWU7iRU5FWQSEQnXNossx4aeKhBmLCxsJuu5TEuiYgCksNy89uqNiFtKI2E2sAjCQ
	 VHQWHVotD/RiiMB1StnTlzqplYkE0jn0mloPtiHUAMi3laMsUcrwxsPGOJN1Vrh6ox9Ka
	 nRTsmNGyuoBFkvW+dUl3/lT56KCJgqe5JWFISoHgU8dGW1u9HekpLo1kezDdEk8UdxGxL
	 GNLJoLY3whU/VHXMjtQ15AD0nNp6twbBGLiknvaucZeWM7G8F1n3zwr5TsCQLHnNGLNgc
	 khLYU5SHgRZgH6YMA1HTIBTmh0I6k71rbYNhHyZF/8HAgFGu5dtQUR3CMcfRmKc3RSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkGfIPp8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FF7606A31F;
	Sat,  2 Jan 2027 09:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkGfIPp8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9591F000C4;
	Sat,  2 Jan 2027 09:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798883776;
	bh=3Whc1ZMFKI7cpzU/tiUtcPHu2s5jaV9nP+EZiLPrS44=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XkGfIPp8yqZRTv801UugEBU75UgTvR3ez9oGMzkVez8VhKsUMro2vckbZySt4SwIA
	 jhAcm2s1p32f4WnXC/TPKMu0fVKpnGsdLv/xQZeEYQ0QXg2WzSZfUjqObJ4PDmzdYx
	 jCkBFwqXjtUHAjdIVzIRJYBbf61qt0xfnbxyyoqnPs1Hle0t2Wy9oLATsVo5OCK9ZN
	 W2G4JRDDjsXRYzqE1WCXX5flaO018GQrCj63LOhCpX1wyRSzm+1sCPWDQEvEfUY5W6
	 Eq9TPggcZX33s00oDeJ5acqC2foxPL9t8GycMr/+nFsjtzq+tAUNho3V9Mh+ocUwk0
	 YqEKIfXtxcHaQ==
Date: Sat, 2 Jan 2027 10:56:12 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Vinod Koul <vkoul@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Sandy Huang <hjc@rock-chips.com>, Zhang Yubing <yubing.zhang@rock-chips.com>, 
	Frank Wang <frank.wang@rock-chips.com>, Sebastian Reichel <sebastian.reichel@collabora.com>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: phy: rockchip: usbdp: Reference
 common PHY polarity properties
Message-ID: <20270102-rare-agile-mosquito-e3fe3d@quoll>
References: <20270102022628.832120-1-damon.ding@rock-chips.com>
 <20270102022628.832120-2-damon.ding@rock-chips.com>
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
In-Reply-To: <20270102022628.832120-2-damon.ding@rock-chips.com>

On Sat, Jan 02, 2027 at 10:26:27AM +0800, Damon Ding wrote:
> Reference phy-common-props.yaml so boards can describe DisplayPort TX
> lane polarity using the generic tx-polarity and tx-polarity-names
> properties.

But why? What exactly in the hardware are you describing? Does your
hardware simply change the lanes instead?

> 
> Use unevaluatedProperties: false so properties from the referenced
> schema are accepted while unknown properties remain rejected, and
> update the example accordingly.

Don't paste LLM reasoning here.

> 
> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
> 
> ---
> 
> Changes in v2:
> - Replace the vendor-specific rockchip,dp-lane-polarity-inverse
>   property with the generic tx-polarity/tx-polarity-names properties
>   by referencing phy-common-props.yaml. (Sashiko)
> - Switch additionalProperties to unevaluatedProperties so properties
>   provided by the referenced schema are allowed while unknown
>   properties are still rejected.
> - Update the example to include phy.h and use
>   tx-polarity/tx-polarity-names.
> ---
>  .../devicetree/bindings/phy/phy-rockchip-usbdp.yaml       | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
> index 89efaf005a7b..5595582b43b6 100644
> --- a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
> +++ b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
> @@ -10,6 +10,9 @@ maintainers:
>    - Frank Wang <frank.wang@rock-chips.com>
>    - Zhang Yubing <yubing.zhang@rock-chips.com>
>  
> +allOf:
> +  - $ref: /schemas/phy/phy-common-props.yaml#
> +
>  properties:
>    compatible:
>      enum:
> @@ -147,11 +150,12 @@ required:
>    - reset-names
>    - "#phy-cells"
>  
> -additionalProperties: false
> +unevaluatedProperties: false

Your device does not allow rx polarity, so this should stay as was and
list only applicable properties with :true.

>  
>  examples:
>    - |
>      #include <dt-bindings/clock/rockchip,rk3588-cru.h>
> +    #include <dt-bindings/phy/phy.h>
>      #include <dt-bindings/reset/rockchip,rk3588-cru.h>
>  
>      usbdp_phy0: phy@fed80000 {
> @@ -173,4 +177,6 @@ examples:
>        rockchip,usb-grf = <&usb_grf>;
>        rockchip,usbdpphy-grf = <&usbdpphy0_grf>;
>        rockchip,vo-grf = <&vo0_grf>;
> +      tx-polarity = <PHY_POL_INVERT>;
> +      tx-polarity-names = "dp";
>      };
> -- 
> 2.34.1
> 
