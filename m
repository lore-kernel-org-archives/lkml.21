Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462594;
	b=dWyCdKCKOGwCG9bxYEsI/lDwuaqxvxOswV41E6wrkKuvP8/ORttXA6A8FlkdonpFazf2
	 dE9dRmwG0u2QPfiF9D/gxXsLYBKX36IGNZVEUzQXKVphcU2vrsAfo9KITYAAvg00HhCWj
	 xUCs5117G4tvizF6l5FTbw8JMB0914h7g078r6Pd/0kBUW2t9QzkaSq7thzgPoILDhc2R
	 sD/sG4pzIOEEnWaEYg7LbCkxo4nMIPeZQWT3LoE+qIa4tvuWDpwWo/MieuG9oVaMlcKFV
	 njZR2qPYJQ7CvKMqe0EtB8fLzOkB/BBncp+qmNOrD6jtxEN0znd3jJX2s+WT7vLiOqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462594;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=/NBLCqrkdvv7M2wL1skiYYsMKHjYRlhnGlsO8pHDi0Q=;
	b=f7UMRRvvTgDCkgxE05BdkL28GE6ypL51kGDsnbSKn7OGVkmqCS72Tc6ykQXwwhR/c7dF
	 8AU/TPcVSYQMq8a/jh3miaZbv1dCXdf9ldiboZCXTSFMJrB1SmRgSKASUsp2pyoECu0E+
	 doLRzEsARxv/Y37XHxt0d13kBAhNBrXRxuoChdEYyXRjAN5CPdMgk0f5p2WrJYygsH1Vk
	 YvDgWR3mKid9ZlWAOuQKMk5cYjga9eaV5aUOXi/ouV0/XsIYB1qltlD8/oaLTslI8qBp9
	 Y0jB6sZB5SB89JVYX9NxdxndSEaVsS32pC29Hr6iauGfYnJHfjRNBqdDuekv9kY1v4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGubOYU1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CB6606A31F;
	Mon, 28 Dec 2026 12:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGubOYU1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E31161F000DA;
	Mon, 28 Dec 2026 12:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462593;
	bh=/NBLCqrkdvv7M2wL1skiYYsMKHjYRlhnGlsO8pHDi0Q=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=lGubOYU1pVCD23GH2ek+OWjGZusGvja4xCTxbhcwDFK9HIDwUK/GMA1EhQxdzcgSg
	 A7+RfGrkzrAgFwDx9T+fD2n8yoA6smnTU1xuqRSj2Fn0Ozg6gZNL+sWAVg0ccn17rS
	 yO2YpV4FU7yOSOAwjTfRwu/eINTT6BO3YzXnpHFi7YF5psZEDwcKjIduguRp/kEZL7
	 Ikt3RU/A5Yp5A5gHldz2odABS80NSMyB5ZrpIE7QUI0ifUiYCXXveJbSCax5+p2bCj
	 OSx8VHM+cEutUuVs2KGJ6Y8jgKk0qCCS0RyKnTvkkduJ/tTMyjbQB1BZvVCFbu61qa
	 S5jHa7Jprag3A==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/6] dt-bindings: phy: Add bindings for the Amlogic
 Meson CVBS DAC
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Cheng Li <cheng.li@amlogic.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 khilman@baylibre.com, jbrunet@baylibre.com, 
 martin.blumenstingl@googlemail.com, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261228-cvbs-community-v2-1-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-1-aae2a041b48b@amlogic.com>
Date: Mon, 28 Dec 2026 13:56:30 +0100
Message-Id: <179846259035.103090.4654263661909754400.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-28 05:11 +0000, Cheng Li wrote:
> +examples:
> +  - |
> +    video-dac@2f4 {
> +      compatible = "amlogic,meson8-cvbs-dac", "amlogic,meson-cvbs-dac";
> +      reg = <0x2f4 0x8>;
> +
> +      #phy-cells = <0>;
> +
> +      nvmem-cells = <&cvbs_trimming>;
> +      nvmem-cell-names = "cvbs_trimming";
> +    };
> +  - |

One example is enough,

> +    video-dac@2ec {
> +      compatible = "amlogic,meson-g12a-cvbs-dac", "amlogic,meson-cvbs-dac";
> +      reg = <0x2ec 0x8>;
> +
> +      #phy-cells = <0>;
> +    };
> +  - |
> +    video-dac@82c0 {
> +      compatible = "amlogic,meson-s4-cvbs-dac", "amlogic,meson-cvbs-dac";
> +      reg = <0x82c0 0x8>;
> +
> +      #phy-cells = <0>;
> +    };
> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> index f3a85c67ce8a8..0285ac1dad891 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> @@ -24,9 +24,18 @@ properties:
>    reg:
>      maxItems: 1
>  
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1
> +
>    clock-controller:
>      type: object
>  
> +  video-dac:


You never bothered to test your code... So this is waste of our time.

> +    $ref: /schemas/phy/amlogic,meson-cvbs-dac.yaml#
> +
>    power-controller:
>      $ref: /schemas/power/amlogic,meson-ee-pwrc.yaml
>  
> 

Missing update to the example.

-- 
Krzysztof Kozlowski <krzk@kernel.org>
