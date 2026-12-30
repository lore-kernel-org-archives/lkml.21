Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620054;
	b=S9LiWgRpW0NoIqhzTVAMgjMBYLNy01Y28wjRmvFflQpcn3GiMgE756RGW+98IsMm6EPk
	 /nuHAHSekrT3vW/FW34i/JmSrywIUWJqAsIDvTObO2wuR5lxQ8lSoveAEZGS524EfW+L5
	 hdswmvraJIJXBQFk6tdQMNS1+oYcQ/9H6R0Wd2K8B8ZMSAZwUTW6EHoNpAkyCLycomgfd
	 G/1vdgchLatC0kwS38RMGh6nEoFekcW5WPo8ujM0Xr8cIBNuDq/rYjOWCgXYtqNgFkCzs
	 B7T7M0lJYOqMRV3NtZyR7s+/sP2xAXgEefnEFBsQsKUQXegGGjAuyS3p4CD7Hg0rzNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620054;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ojakhitNUzAyFexOz+AlaTeoonnQfgJuuzPHrBd8OfA=;
	b=BIjR//87bVHKdb/TiBrMwfcq/5AUreX38yex5KIpRnq+RHBh1pOzvg3T26mrYRjQrqlM
	 hm5PqPEnuY5l8YwwMbTADpJ7q9XLFSzJrP78hawfKE79Hw2r5y+YydmpZkstvF2FD7CdP
	 AamOHBiNj/MsB70Q6xMKrDhKUBsBP9t9AXYbxKUv/76nUKG4VwciCFzv9DhMpL89ZkMAO
	 51ndJ/zFRfknmRcqNi9HdMGRFxCAIQFkSUCQhpNo6gOlq/1trKgSC0aLtQjvDj/LHJLhL
	 xDpKYxDKxV9xECVxRTaewgE9KjX+XS3Hbzyz+DIaBaJMrd1DZJg94WsqHnRvnhEVDoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEVI0La6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEFB606A31F;
	Wed, 30 Dec 2026 08:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEVI0La6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE00C1F000D9;
	Wed, 30 Dec 2026 08:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620054;
	bh=ojakhitNUzAyFexOz+AlaTeoonnQfgJuuzPHrBd8OfA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mEVI0La6JOFXB+BxLMJpB1SNkkWnrAe+51Z/1gMwHdIh0Y82HEqExDpUGfOuf8Av5
	 nCrOA3efpPEvHTPSqW7bziw9+YjZGKI/X5Te2T5W9Duq1cgWL371TxJ9qNv1wCtMQr
	 rqmwWFrBzokn6aOTKhI4wpl9yRFaxCvTkhax4rLGA8buoLjAymUUeGyDidswFI1U+6
	 0U8QTVolnDJO6w/O7ud2NhlzHrLv6IgsNeek6JIAQu6tY4GVrTwxa43Gf6BFco5i7z
	 /MKQbe/3xr9BKju12e8GcHhTIZRbgxLZT9cTNfgELa8SlB4e/G5m4o7BEQdg/a6AUh
	 PRoCfif9T2F8w==
Date: Wed, 30 Dec 2026 09:40:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Cheng Li <cheng.li@amlogic.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, khilman@baylibre.com, 
	jbrunet@baylibre.com, martin.blumenstingl@googlemail.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
	simona@ffwll.ch, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v3 1/6] dt-bindings: phy: Add bindings for the Amlogic
 Meson CVBS DAC
Message-ID: <20261230-imperial-delightful-seal-fef4ff@quoll>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
 <20261229-cvbs-community-v3-1-04e920cf14ea@amlogic.com>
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
In-Reply-To: <20261229-cvbs-community-v3-1-04e920cf14ea@amlogic.com>

On Tue, Dec 29, 2026 at 08:50:34AM +0000, Cheng Li wrote:
> From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> 
> Amlogic Meson SoCs embed a Composite Video Baseband Signal DAC. Add the
> bindings for this IP.
> 
> The VDAC clock is part of the VPU clock tree and is currently managed
> by the DRM CVBS encoder through the VPU node, so this binding does not
> describe a clock for the PHY.
> 
> Also declare the compatible for the S4 SoC, which uses the G12A
> programming interface, with its registers in a standalone ANACTRL block.
> 
> Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Signed-off-by: Cheng Li <cheng.li@amlogic.com>

I see half of the issues still not resolved...

> ---
>  .../bindings/phy/amlogic,meson-cvbs-dac.yaml       | 65 ++++++++++++++++++++++
>  .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  | 29 ++++++++++
>  2 files changed, 94 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
> new file mode 100644
> index 0000000000000..fffaf816d543d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
> @@ -0,0 +1,65 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +# Copyright (C) 2026 Amlogic, Inc. All rights reserved
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/phy/amlogic,meson-cvbs-dac.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Amlogic Meson Composite Video Baseband Signal DAC
> +
> +maintainers:
> +  - Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> +
> +description: |+
> +  On Meson8, Meson8b, GXBB, GXL, GXM and G12A SoCs the CVBS DAC node is a
> +  child of the HHI system controller described in
> +  Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> +
> +  On S4 the CVBS DAC registers are located in the ANACTRL register area
> +  which is not modeled as a syscon. The CVBS DAC node is then a standalone
> +  node with its own reg property describing the VDAC registers.
> +
> +  GXM reuses the GXL programming interface and is therefore described using
> +  the amlogic,meson-gxl-cvbs-dac compatible.

Do not write schema in free form text.

> +
> +properties:
> +  compatible:
> +    enum:
> +      - amlogic,meson8-cvbs-dac
> +      - amlogic,meson8b-cvbs-dac
> +      - amlogic,meson-gxbb-cvbs-dac
> +      - amlogic,meson-gxl-cvbs-dac
> +      - amlogic,meson-g12a-cvbs-dac
> +      - amlogic,meson-s4-cvbs-dac

What happened with the fallback compatible? First you claim ALL of these
were compatible. Now you claim NOTHING is compatible.

This is just confusing and with several comments unaddressed I am
assuming you just send us slop.

Best regards,
Krzysztof

