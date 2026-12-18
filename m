Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576086;
	b=TIuEHrcJCWMt+ZIuxKea6EahOLH4FpX85NxQwuUhpMt/jvqMAnxeyMRrc5tpBmHckxxX
	 jNumJOBwyHAbXgqqZnisDuVSMTGfeThmKvRErAp+ttJshxhKh7kd1bKb0zV/FLRYYnLHU
	 gl8p1C69nBgg5whmaRsfllOQPVU7epn5DKxxw1r/3jnEaq62qQmmXZD3dkrwK39wyTk9l
	 SPNrwT42ZCC6N/0gEGF4j/XFw9DCxR8HPW+08CKLMBV8Sh/VStC3U7dM3mvxO1rBotApy
	 Pg9XB3ybAlPKbTOCi8XqAD6/fTQvVwJzd7kz5/RQAwOpdLiTiKkFrqS71cw53bh1UpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576086;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lcpoxSDXm/5jVlyOVqX852EnyC4JdJySiz5m86OvdcA=;
	b=fc60+J3ueIrWJ/nXqWDATF7qNS711QfjMDKAFeR8Xl9d8ATYNc+Bwo3i3Z/RJLiAn//f
	 k2IcTATMbmweF6vf/glLoFOYbTjsgIMN7dou1FqYjhyDJvGQ3fpJV3S7NTj984jmvhLVB
	 7pQJ4pS7mLDlPQiBmcuUXgo4Fee/4x5gAhqwS8Gk/KlIFiU5/Bqqz4iM25W/XFtHeHyuS
	 WS4vv0ZjgTUmjQOA847d81xYoWyUTvb9MNefQ13ubgk1vQsfLMZQvm+hgUNuLL3SPU+sh
	 WuJUQJW3kEkPio7XvOexDmVoANHCdT5aUUiRWvXJ5/XSgHpBB+ZCjyy8/f+DTkry1Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHxRqZP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3056606A33A;
	Fri, 18 Dec 2026 06:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHxRqZP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43DA31F000D9;
	Fri, 18 Dec 2026 06:41:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576085;
	bh=lcpoxSDXm/5jVlyOVqX852EnyC4JdJySiz5m86OvdcA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gHxRqZP2UUU/5FfTP2p4ud9AwgNXSqFpG++BUn3fZFaHAi0+4Eai4lpAIVqbz7Ut5
	 /nuLUA92nR4Ol9o5rShilO91Kdr7o8NJ9L5+nvjfyWasXetUQNOzMfDfFuhxehfN2B
	 v+XfY4SrAyXAFToGZl8/ZDfkJWjKDIXK9QuPOMKYY47hbt2PvMCwmP6ZcfhIMKCXW8
	 7BUjJRjPIDebdDdHwzhGjYNOrQuahh5ho+EZGA113dfR4RH0dLvqC/cnAfFC4WiwKe
	 dqvwuGx+ZVMqpxmWpgerqq/8L6ZXhQQ78EacGaWauzBlsPMGm+kuCdA6XwUUKnwOXb
	 Ie+4p0hDpLN/Q==
Subject:
 Re: [PATCH net-next v19 4/6] dt-bindings: net: dsa: add Motorcomm YT9224
From: netdev-bot+sashiko@kernel.org
To: kyle.switch@motor-comm.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, mmyangfl@gmail.com,
 horms@kernel.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, david.laight.linux@gmail.com, ming.xu@motor-comm.com,
 xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com,
 sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Date: Fri, 18 Dec 2026 06:41:23 +0000
Message-ID: <179757608379.3147.16722402046033837997@kernel.org>
In-Reply-To: <20261215064004.2133749-5-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-5-kyle.switch@motor-comm.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message for "dt-bindings: net: dsa: add Motorcomm
  YT9224" gives two reasons for a separate binding file, and neither…
- [Low] The new binding motorcomm,yt9224.yaml has no `reset-gpios`
  property and sets `unevaluatedProperties: false` at the top level.

--

dt-bindings: net: dsa: add Motorcomm YT9224

This adds a new DT binding, motorcomm,yt9224.yaml, for the Motorcomm
YT9224 switch, which has 4 internal 2.5GbE PHYs on ports 4-7 and SerDes on
ports 0 and 8. The commit adds a separate file rather than extending
motorcomm,yt921x.yaml, and lists it in the existing YT921x MAINTAINERS
entry.

> The YT9224 port layout differs from the YT921x family described by
> motorcomm,yt921x.yaml (internal PHYs on ports 0-7, SerDes on 8-9), so
> give it its own binding instead of extending the existing one. This
> also avoids the dt_binding_check failure caused by yt921x.yaml
> declaring compatible as a const for motorcomm,yt9215.

[Severity: Low]
Is this rationale accurate?

motorcomm,yt921x.yaml doesn't seem to encode a port layout. Its only
port-related constraint is:

allOf:
  - $ref: dsa.yaml#/$defs/ethernet-ports

It already covers parts with different layouts under the single
motorcomm,yt9215 compatible:

    - YT9213NB: 2 GbE PHYs (Port 1/3) + 1 GMAC (Port 9)
    - YT9218N: 8 GbE PHYs (Port 0-7)

The tree also doesn't seem to have a dt_binding_check failure today. One
would only appear if motorcomm,yt9224 were added to yt921x.yaml without
changing the compatible const to an enum. That is a one-line change.

The new file is nearly a copy of yt921x.yaml. It has the same reg enum,
the same mdio and mdio-external definitions, and the same allOf and
unevaluatedProperties. It also repeats the single const compatible
pattern, even though it describes a "YT922x family" that the later driver
patch says also includes YT9228.

At the end of the series, the same yt921x_of_match[] in
drivers/net/dsa/motorcomm/chip.c matches both compatibles:

	{ .compatible = "motorcomm,yt9215" },
	{ .compatible = "motorcomm,yt9224" },

Could the commit message be corrected? Alternatively, could
motorcomm,yt921x.yaml be extended with a compatible enum? With two files,
any later fix to the shared mdio and mdio-external definitions has to be
made twice.

> diff --git a/Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml
> new file mode 100644
> index 0000000000000..3438627aa9f25
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml
> @@ -0,0 +1,140 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: motorcomm,yt9224
> +
> +  reg:
> +    enum: [0x0, 0x1d]
> +
> +  mdio:

[Severity: Low]
Should reset-gpios be listed here too?

The sibling motorcomm,yt921x.yaml documents:

  reset-gpios:
    maxItems: 1

Its example connects the switch reset to a SoC GPIO:

            reset-gpios = <&tlmm 39 GPIO_ACTIVE_LOW>;

dsa.yaml#/$defs/ethernet-ports doesn't provide reset-gpios. This binding
also sets unevaluatedProperties: false at the top level. A board that
wires the YT9224 reset pin to a GPIO and describes it with reset-gpios
would therefore fail dt_binding_check.

There's no YT9224 datasheet in the tree, so this assumes the chip has a
GPIO-controllable reset pin like the rest of the family. The driver
currently resets the chip in software over SMI, so there is no runtime
effect.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215064004.2133749-1-kyle.switch%40motor-comm.com
