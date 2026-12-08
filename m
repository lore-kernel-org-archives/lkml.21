Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747736;
	b=jkWY67cgUDkA4kBSJkOYVNTlfMGg/twAwrgrAMLe1/c5aQ4x7b0mdPOMeQnnRF4OJbK/
	 uyMl+5FBApWtsMrHq5pEPbx9TGywu6RvEdEGjulapa45QZPgAqDrT72gOoR76K8NZD92R
	 T6lhBO8gvLTe/kT7Kgl4cflPqrujspwwHCMw9Zewo3bAxcc5csBY9i5evqWFfkpZYlO6C
	 0lhqXk1QizB/u8Crv3H+RXQauJlmEscjL8g2PF8RWdHZ0c4frjkN8ZhXJOkxydGSBz1On
	 e3qDZ9+F97pz6cJ2u4Ol81l8HtF6x7nnSaQg2hL7x4T3HyhBG40RFqxYDhcN1U1meyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747736;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k/Kz5bxZAOT4KTqtT+GhKE5WqdsOI09C2tHZa1/uVKo=;
	b=TWD1q8IaluEIjti/wQBAhzqIqOdmdw1GvPzQm1WYGXfS7gUoEDoqRPW4vVYZ5kKSflyV
	 CvB+LbI6louWj8Zrw5FOlJYsqt4F3+0iUiJxq8jHQHWCgwDK1KMT0GKiI1QS5ekdMKioF
	 nUsilCFfyWN9sEXShBhPsZJPHVnZK3/nWDaqZwbhr+KvgADYkMNXc743tO2DO/vbBBlJG
	 8BMPIMfVLsgPPKERlkpk3k1Vj0S0PT15ak4xU/FRdYaQlPjlJEleFR0420iBgtCfNwT7e
	 ZDHI4W179LPHU6BF9zMsMRQZRvqkYQ7ztLdrPthn/3fyhsL2ZLgiUWjiGJ5inLABy2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APQ36gDg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E93606A31D;
	Tue,  8 Dec 2026 16:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APQ36gDg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45E2C1F00936;
	Tue,  8 Dec 2026 16:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747736;
	bh=k/Kz5bxZAOT4KTqtT+GhKE5WqdsOI09C2tHZa1/uVKo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=APQ36gDgzbJ0DLe8s2VHvAmH12zg0tQf76perjxaOsHH7mir8Vo49b66FhVeZlY+V
	 KTR/Jp1+FIMb8jWJHhsZaO8LAYMUyH8LQddMlSv6IY+mEHneBhWTbLtRusLQT0ZBh6
	 q6FZ9HDqj0cLMv4BEZDaTlmfvY7rtdMY5qorOIvHVYy3N+hDSUQNkH4Dg+hZFxcOIL
	 QKDROieDwRYj8B5ISBv/ZtiVb93Y015uzsMF6ZZ7IBm70Dvmd5KS7ftQ+LXgUbIlw2
	 aI9iKBQO5lwiM7/gToyOvrYRvNY2E4QXmVlIIlWPr7bG/d0G/GJ1ZW69cqV7DRuK26
	 Z0ukVnTYd6gcQ==
Date: Tue, 8 Dec 2026 10:35:34 -0600
From: Rob Herring <robh@kernel.org>
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	kernel@pengutronix.de, f.diener@pengutronix.de,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: soc: ti: add AM62 DEVSTAT syscon
Message-ID: <20261208163534.GA449882-robh@kernel.org>
References: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
 <20261201-am62x-devstat-v1-1-f4ad99454fa2@pengutronix.de>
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
In-Reply-To: <20261201-am62x-devstat-v1-1-f4ad99454fa2@pengutronix.de>

On Tue, Dec 01, 2026 at 03:45:18PM +0100, Ahmad Fatoum wrote:
> The DEVSTAT register in the WKUP_CTRL_MMR0 module, at 0x43000030 on
> the AM62x [1] and at 0x43010030 on the AM62L [2], holds the boot mode
> configuration that the mask ROM evaluates to select the boot medium.
> Software can rewrite it prior to a warm reset to boot from a
> different medium next time, e.g. SD or USB DFU.
> 
> This readily matches syscon-reboot-mode, but lacks a binding for
> its parent syscon.
> 
> Add a dedicated binding for the register with an optional reboot-mode
> child. syscon.yaml isn't extended instead, because it allows neither
> simple-mfd nor child nodes. The AM62L gets its own compatible, because
> its ROM supports a different set of boot devices.
> 
> [1] https://www.ti.com/lit/pdf/spruiv7
> [2] https://www.ti.com/lit/pdf/sprujb4
> 
> Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
> ---
>  .../bindings/soc/ti/ti,am62-devstat.yaml           | 54 ++++++++++++++++++++++
>  1 file changed, 54 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
> new file mode 100644
> index 000000000000..1a9b5d2fc68e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
> @@ -0,0 +1,54 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/soc/ti/ti,am62-devstat.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Texas Instruments AM62 DEVSTAT Syscon
> +
> +maintainers:
> +  - Ahmad Fatoum <a.fatoum@pengutronix.de>
> +
> +description:
> +  The DEVSTAT register in the AM62x and AM62L WKUP_CTRL_MMR0 holds the
> +  boot mode configuration that the mask ROM evaluates to select the boot
> +  medium. Software can rewrite it prior to a warm reset to boot from a
> +  different medium next time.
> +
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - ti,am62-devstat
> +          - ti,am62l-devstat
> +      - const: syscon
> +      - const: simple-mfd
> +
> +  reg:
> +    maxItems: 1
> +
> +  reboot-mode:
> +    $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
> +    description:
> +      Reboot modes selecting the boot medium for the next warm boot
> +
> +required:
> +  - compatible
> +  - reg
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    syscon@30 {
> +        compatible = "ti,am62-devstat", "syscon", "simple-mfd";
> +        reg = <0x30 0x4>;

Looks to me like the parent of this is already some form of 
syscon/simple-mfd. And with a single function defined, this is not a 
*multi* function device. 

So get rid of this intermediate node. If "syscon-reboot-mode" doesn't 
accept "reg" instead of "offset", then make it accept that.

> +
> +        reboot-mode {
> +            compatible = "syscon-reboot-mode";
> +            offset = <0x0>;
> +            mask = <0x3f8>;
> +            mode-emmc = <0x48>;
> +            mode-usbdfu = <0x250>;
> +        };
> +    };
> 
> -- 
> 2.47.3
> 
> 
