Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421784;
	b=UuXp4wXKcaMi45XpgjyOz3fV2yjb4Tlw8LaQOH4TqTQe6bWZv0PoxNJeuyu0W4+ppCsi
	 AAEUMFvElA3hH/AleTwbpt8aUZkq3rySzM06RFq1l6swKJF2X3wyU5YPBZTBgE7zkKQYD
	 6W+dhx+HONr54Ml7M6WDSE0PSk7N01zikssbQiuijG/eaJNgP9kwApq1e1TRev5p6Pqg4
	 t0fNoOOCtJYQBaTWtnJ7E5fZvKR1DJEP5ng//T/MigIu3piaQ2grZXt4tgkaDsEeHzv8F
	 T7LpQ8HRwyLoxV80F2xR17dXF4YBv517smNUiT4LrX9mY5RxXdDvQF79Dl3ljElGH5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
	b=EkLEFimdRmE+83Zs0sYB+89Z9HF5wF8eQaPOPKoy1oSoNENi6MTxeQwiIAPVoosAL1q3
	 dirF5j4dWvgOtfGSu+WBI74hvA2s1KyqS/V56aBe390dDBSJ+DivgzP7MK16jFw6MPoy1
	 iDIqIPW/1xZjnItCFdVJFF1pAr87LTMPEr8I6b2Vb11eSrZFMAWv8dOHvGf8jtwxXCAKg
	 i7TUyad6QZKiA6vxw9f82FixfB2P+nAxNI8kTA7eF2KhFGWFWLvtdj1X9Oas5+j97az6e
	 xhC504ws2xxJ+ZAVR62j/dPbYOqrxxFtrneZdWC6cCTycnpCtwX37zZkmZ6rUSpQeqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWeGPDqo;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A546606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A546606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWeGPDqo
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f24950ad78so1952405b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798421782; x=1799026582; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
        b=fWeGPDqokG2G7Htptkmx53F9vyYjj4EcSLPtPY0ZsDN/ieLGSco5Xuff9loVcep9X4
         ycF9qEGepxHO+cf9zpYESBFaXcGGqx8pYkzDjODm41rQ/8QgY5r8WoOJv4+3utEedsdk
         ae+nhzma3z5q2j7BdaKsf6t4g895Dj4OTkbw2m7oY3/idiq738XjhAWToTJ4ULAdQpC4
         JM1B/OcF7Ok0sd5chCU8CzOuKyPqVv+jpfxSQUd9w0YLk+vgLKHhhIqEawZcZXLwT3gU
         ocl9nkWbuW3tsjCG6KQHzlMRzQxpDTw6z+TCu8eQtBVYD1q3lVtkFZBN8wtA6yFDLZfS
         +iNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421782; x=1799026582;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
        b=mvdbQUSBUuVLzoTYTeQg4Qew1xX3P2B4KpsbaovSfmGhG1S1/RWGgQTmoDu0HWu1/N
         eAV0gY3IxVDTkvCG5A7iB0oP05loLsvFVBS95ud96mkPpjVBgAfaeAYFkQoxUnU28VnI
         bbPc8YS7p6pRejs0LdU0YgetFNac0KSW1tIjUi9q/EVNToN92Cs2eztvbIh94KPkyfoy
         61hpYS3Gf2rXCVqIX9HY0LlXfKG3zThiTbaJVpIwGYB+8xngmapXCahq+x+UG/gnBEdR
         2J6kYYUx9jqv57V4KrFOGuCgQPSphQHc8h9PvogXEHnifjukJ4XwSmZLple85+ja1yP7
         UXLg==
X-Forwarded-Encrypted: i=1; AL+hErGiO51KWx1puW0e/21Z+8x07B95ZRV38BAutlNGneYDdZpCzAcWH5VODIsLt4YEHcVvuij+l223GX9P/xs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiMiDDzuNzFUeENNSzWOA/6S8MaWoDiv9mS0sYXDfi6n75igoL
	dfRoUMRaOtduCv4M1zr4dGDODlQ1VNOti+6pM6a67He2fhyqakHKQ3KU
X-Gm-Gg: AZFdTZc8N8CKTjLumXQJi1DvvMwrTqOgHUAOcAkr/sDzPNsvKcbMTszMYAUGJQ+jqzA
	EBcQs/UlMXDDBCt+PvOmZrWOSSJBHyLb0NUbtxLC9oEJ/L3We1fDl1nUGhVYpVOjZmBzn2iNcbi
	73h7ITu37EN44EjZWnxUCQ6W2UjEDE8FKveTotGbOGIyAIKlN1s7nBdGiEbIcUGjJ4E4ncpzGDN
	8DjIXsKRxqdaZbRN7IIFcN1qPHFU5/e8DT/192AKtYJgq1qV+7vpckjwAyjDBTYm8w7nmEXWmAs
	+aF2M13598BhIvI5nOobgKBFqmH7NScmIprBf31s2w5vGoKxYVpZoZ4KdBNR/YTNTn+/FV58Waz
	e5gah3z0opi07D/0Xql0+//aKAiMI76BLw/nn2POaO5EhUA2IlHnLIhNaefIJ7mxygAnWdFV5gA
	OWK/NjHBYi1ZekYyKs4W3Gp1fJS045kFl3HpqxCTTz+IBbzNSZ9JM6ZCNERHqtBycHxaomOvfD3
	oFaskA7tHwFEC5desUaDwYU44laCbV++ZB156ZuZsaWzp7gTVSNqaEvI0vw/utTM3dJuieXGyHD
	ovf+IAZ8Gu86JheyhxRnPL2WLuZbVfLnFPtnRN/az8zg/3Rr
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr15159721b3a.52.1798421782301;
        Sun, 27 Dec 2026 17:36:22 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628ee1esm18818315b3a.47.2026.12.27.17.36.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:36:21 -0800 (PST)
Date: Mon, 28 Dec 2026 09:35:49 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Lee Jones <lee@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH 3/7] dt-bindings: media: Add Sophgo SG2000 ISP
Message-ID: <azG8XqWf0WR9D-B_@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>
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
In-Reply-To: <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>

On Mon, Dec 28, 2026 at 09:24:58AM +0800, Shuwei Wu wrote:
> Add Devicetree binding for the Sophgo SG2000 ISP, which receives video
> streams from the two CSI-2 MACs and writes RAW frames to memory.
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  .../bindings/media/sophgo,sg2000-isp.yaml          | 101 +++++++++++++++++++++
>  1 file changed, 101 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
> new file mode 100644
> index 000000000000..bdafd7707c88
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
> @@ -0,0 +1,101 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-isp.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Sophgo SG2000 Image Signal Processing Unit
> +
> +maintainers:
> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> +
> +description:
> +  The Sophgo SG2000 ISP is a RAW image processing and capture unit.
> +
> +properties:
> +  compatible:
> +    const: sophgo,sg2000-isp
> +
> +  reg:
> +    maxItems: 1
> +

NAK on this binding and patch 5 too, the same reason for the requirement
to split the device into small, maintainable device. Submitting vendor
design directly is not accepted as it can be maintained across different
sophgo IPs.

Regards,
Inochi

> +  clocks:
> +    maxItems: 4
> +
> +  clock-names:
> +    items:
> +      - const: sys
> +      - const: raw
> +      - const: top
> +      - const: cfg
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  resets:
> +    maxItems: 1
> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +
> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video input from CSI-2 MAC 0.
> +
> +      port@1:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video input from CSI-2 MAC 1.
> +
> +    required:
> +      - port@0
> +      - port@1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - interrupts
> +  - resets
> +  - ports
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    isp@a000000 {
> +        compatible = "sophgo,sg2000-isp";
> +        reg = <0x0a000000 0x80000>;
> +        clocks = <&clk CLK_SRC_VIP_SYS_0>,
> +                 <&clk CLK_RAW_VIP>,
> +                 <&clk CLK_ISP_TOP_VIP>,
> +                 <&clk CLK_CFG_REG_VIP>;
> +        clock-names = "sys", "raw", "top", "cfg";
> +        interrupts = <24 IRQ_TYPE_LEVEL_HIGH>;
> +        resets = <&rst 6>;
> +
> +        ports {
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +
> +            port@0 {
> +                reg = <0>;
> +
> +                endpoint {
> +                    remote-endpoint = <&csi2_out0>;
> +                };
> +            };
> +
> +            port@1 {
> +                reg = <1>;
> +
> +                endpoint {
> +                    remote-endpoint = <&csi2_out1>;
> +                };
> +            };
> +        };
> +    };
> 
> -- 
> 2.55.0
> 
