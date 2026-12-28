Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462508;
	b=vuceKFzrsHcXaHaKJM51bsprGyBISQLiQ40SG5Gd384GruR5o607JB2u6CfLRmmp88S9
	 zYuNot9+3PdFv5ccKSTTDTNcKJa99UDkKXTyJfFhJTEJv6p9DjWHReAW3BPKgiN3TbBD4
	 34bacuyPSY94BdKjNsOaUDbb3ThUM9iT7MwnYI4KKmu9/9AB0wrRk+UxpsZb3qZiX18hD
	 5sscKkbfvxRri2UyUq80MMnqJiLBhBm77Ockc+E70N/9FQLY8UqBU17Qtr0+uUfoGVS6a
	 kPsOobFeZGzyOE9K4kkHV0qHRqfShacC43lUONCpB2DELPtvEf1Pi+7K8AOyM0PUQPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462508;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=ffi965sPsB4EKcRp4W+cMV873m/zWweU0N/6AosB44E=;
	b=VVZifJIaCB82b5k1j4BstNDwaL/z69obfJ8gbUsi7SCAnavdVp8pfwK5bkCb5zuc1SfI
	 N4iAT/ZbQ7xCRoskJVYw7k+Vb1NXfXtrZHTBoswkzS7cZ+hAHjdJVewm5GWFoTyYCbKYh
	 R6KYjH8wggFSWKvuIMes2xTtqQaPvhpyCh07eya0FxAqeeuFfBhAhVuws+TMKFS5lQIRv
	 OgHvDGjAh2e8Mea+XD8Jc36KOzQeDBnnTB2XQyK40RslhsygvGM7p4bboty5MmCZrreWv
	 vxCbFY6Te2WS5jtHRJXdhWN0N2ALgT/eOyhv7NNXkaL+cHHucOBrw0tOJt8Kv0WShmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NG9dkXQS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59DB606A683;
	Mon, 28 Dec 2026 12:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NG9dkXQS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B0C61F000DA;
	Mon, 28 Dec 2026 12:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462507;
	bh=ffi965sPsB4EKcRp4W+cMV873m/zWweU0N/6AosB44E=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NG9dkXQSRZgUVeUBEh1EXXdMkZ/gJOYw2RZ1ud/lEBmeaETQV8bPUCKXA40VrUKiJ
	 6NyH4cfGu4hiamTRrJLRDFXEbt+M5fTuv1EAOc+T8x4m08v3bmLy9m/bwXmQBf4EiU
	 3BmayKtDYuK/6Hjlq6h83g1im+4Q8Xgr0cnuk2fJMfMR4wdNsiXiJsvzQ4BowuDaJ/
	 fJbB3HQGCbwyD+WCDwTK9ZYn5+bTfObShHQjeTaSsq6xZRNNzm2+Bvkc7rb4ehTolI
	 lDxiOGKXxgkYWMVTwvAQTDCtDDklaIkEY8icwTQGHgLKhH2awmoTEQyvM/cW0noj77
	 HhkyDyp34CfGg==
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
Date: Mon, 28 Dec 2026 13:55:03 +0100
Message-Id: <179846250314.103090.3795572184682660547.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-28 05:11 +0000, Cheng Li wrote:
> From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> 
> Amlogic Meson SoCs embed a Composite Video Baseband Signal DAC. Add the
> bindings for this IP.
> 
> The VDAC clock is part of the VPU clock tree and is currently managed
> by the DRM CVBS encoder through the VPU node, so this binding does not
> describe a clock for the PHY.
> 
> Also declare the compatible for the S4 SoC, which shares the same
> programming interface.
> 
> Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Signed-off-by: Cheng Li <cheng.li@amlogic.com>
> ---
>  .../bindings/phy/amlogic,meson-cvbs-dac.yaml       | 90 ++++++++++++++++++++++
>  .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  |  9 +++
>  2 files changed, 99 insertions(+)

This needs a lot of fixes...

> 
> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
> new file mode 100644
> index 0000000000000..e759890563f0c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
> @@ -0,0 +1,90 @@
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
> +  On Meson8 and Meson8b SoCs the CVBS DAC node should be the child of a
> +  syscon node with the required property:
> +
> +  compatible = "amlogic,meson-hhi-sysctrl", "simple-mfd", "syscon"

Not relevant

> +
> +  On GXBB, GXL, GXM and G12A SoCs the CVBS DAC node is the child of a
> +  syscon node with the required property:
> +
> +  compatible = "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon"

Not relevant

> +
> +  Refer to the bindings described in
> +  Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> +
> +  On S4 the CVBS DAC registers are located in the ANACTRL register area
> +  which is not modeled as a syscon. The CVBS DAC node is then a standalone
> +  node with its own reg property describing the VDAC registers.
> +
> +properties:
> +  $nodename:
> +    pattern: "^video-dac@[0-9a-f]+$"

Drop

> +
> +  compatible:
> +    items:
> +      - enum:
> +          - amlogic,meson8-cvbs-dac
> +          - amlogic,meson8b-cvbs-dac
> +          - amlogic,meson-gxbb-cvbs-dac
> +          - amlogic,meson-gxl-cvbs-dac
> +          - amlogic,meson-g12a-cvbs-dac
> +          - amlogic,meson-s4-cvbs-dac
> +      - const: amlogic,meson-cvbs-dac

You should use proper SoC-specific compatibles.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
