Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532038;
	b=1ksRzwUeEbptoIG0cCL0xeCC3iq27D+5qbwmAxkLqb0QfYOPyseFq3be4PS3cSx5RfQ8
	 ASBTtdTN5W5fXG0eZSLQKKjG+Y9sfj0IIF0xnD7pzzazvoQuF5JBafH+uClHvbeIlcfqg
	 Acsc1r5LmBhpnsxQ0tWUnGgwRvVI+PO98X33N7yCO35YlBGBcMeZ04kc404ZG19H00lqd
	 DGQ03vlME/a30EP4JETNJgFYc0BlAIDw2oafxP1su1ckcIklUv18dLgJtK6vbURZ0MiOw
	 BNp+FqmpznAyk1UWSiDftPPqbCenVU6chKBgbkPXKbXVaal4Tyvw7XotQs787dRrQCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532038;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=64c+xya5f95CSOpJAyM9+lkbZRFurOGDJg3fr7wGfoo=;
	b=G6v6BkRyLck9p5Cv4VepGzAhQbz1jvuTRO3yMf9kM3UbWEnLRwwRXBADIrOZzStz1Qzz
	 7Ip2vM2SRJChinzACvkK44wjP+wYAZVeJWo+2Vx0mO+f4I0FMSyQLK5OuxZEhh/NJx+ow
	 b0yQwT5OSCXhgHkBAQ1R0ykDdxDLnWwK/oOdSEVSoAdVPSGDL/sjFmMIv5AQBL0f7kiOt
	 r2aHcCvFG7YbsmqfKwGzX8sQmb34rYoWt1lP8WaRls/ofpgMKPEiUvV3Ce616wqrNqIsn
	 FQW6jbr8qVJaNdlSAN2nwubGU5cNOuAU2xVUWK0YLseWVT1X+VPIk3KMkkt7Yz24ABA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrAPKdUY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D4A606A31F;
	Tue, 29 Dec 2026 08:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrAPKdUY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82EB1F000DA;
	Tue, 29 Dec 2026 08:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532038;
	bh=64c+xya5f95CSOpJAyM9+lkbZRFurOGDJg3fr7wGfoo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nrAPKdUYmjSnjAYyVhbdpucgETmtlsm7/IpOobybPGRsvKALMJmhJjQUmQesXgCe6
	 0HS7IaxHXAEYx92rRWOsV00Vc/QKe6/uEziVs69TM8cVW6zlaIKCqYzPNnl4NdXFOF
	 A36fHE29iMW46xY1fODe7IUxplA2Yea6tgON4ST5C9B4Geigle/umHA1T+dn0IMkKh
	 eSjE0BRwJuSqXdT3zhUn44vC5RG+zTe0RqMVK9r9+0T/uWMy+pWN8Tzm0BRnGLO1rB
	 3JcS5f9HzdFMBGV+AaFZQmOYMuz5VYGWwrk0JXzucuXJba1Ph4rHLrnDSZ6Oso91cN
	 d+/RkOT2zyEeg==
Date: Tue, 29 Dec 2026 09:13:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v7 03/11] dt-bindings: soc: amlogic:
 meson-gx-hhi-sysctrl: Add hdmi-phy child node
Message-ID: <20261229-scrupulous-wondrous-markhor-e4ef17@quoll>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-3-69cab331c28c@aliel.fr>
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
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-3-69cab331c28c@aliel.fr>

On Mon, Dec 28, 2026 at 06:28:40PM +0100, Ronald Claveau wrote:
> The HDMI TX PHY found on Amlogic Meson SoCs is a child of the HHI
> system controller.
> 
> Add an optional "hdmi-phy" child node referencing the
> amlogic,meson-hdmi-tx-phy binding, and add it to the example.
> 
> Also add "#address-cells" and "#size-cells" properties needed to
> describe its "reg" property.

Drop sentence. You should explain here why, not what.

> 
> The node is forbidden for the other system controller variants.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  | 23 ++++++++++++++++++++++
>  1 file changed, 23 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> index 285edac4c082..137d3b6aad9f 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> @@ -36,6 +36,17 @@ properties:
>    phy:
>      type: object
>  
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1
> +
> +patternProperties:
> +  "^hdmi-phy@[0-9a-f]+$":
> +    type: object
> +    $ref: /schemas/phy/amlogic,meson-hdmi-tx-phy.yaml

You have already children without MMIO, so don't introduce
inconsistency.

Best regards,
Krzysztof

