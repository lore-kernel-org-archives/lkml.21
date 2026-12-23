Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016461;
	b=Zlzs08+8iDzbT9qIDGzdRyQX4zvnMFcdwxj6pHwXt0QgmtG/i43nfpmuPmq6BKPejo8e
	 gzE3Z69h2ecsjABCdOxytZh6zuUqxTtyj3XONIFzCKuZlKtRMy0MF7fIyKL3ElCrxd/qD
	 BL6DoOecZjbBkuMI9ru7lxCXPjkpQsk5vr3CqEFuaYIplneC4B8SVOdCuTEcaG5RjR8iV
	 s6hYYbkJVfd3chcleMumZhIfFSbd8C1h7YD8Km45l2cPghsDv+W2Bj3ogO66A6ZnFMw1L
	 9tiGbjyJr5/ejK599TWcFBk41Jb3HfOHstZV2+zEY5MySrnhpuemdF7qd2toHBBmMIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016461;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vq8DH7W6/hgMu0Yjj2CPI2sHlorOAl/PT8euSKHBIGo=;
	b=SmrHq8r6GHZZiX9VHFgc/V95xwpBKzzJ0C7WcGGYZkAh0EsH4tNUinWDFC1oxwgDSrUs
	 Ooh5Y4OD7rYSrfb92/RP9wlxik8TPOTHZSTwyvmMrq9JhImpRMdpZ2u3hUdTYSeW9J31Z
	 QRi0H4t5YfvfD7g5BTIIl5GKmyn4GXr3gKu3mMADVFW9WXi6kOYjE4EmgpUzKx4pKyp6t
	 nFqGwFFJnGwaTTb7dItLHz1VNkKfg284xItw+SDee0bbkq+Kp6GytSi/k2f4HAD/Lut+3
	 cV/T5ZK8e0IpbDWbuLyCQax5pyuInu3vYh6lFvWEER5nEzPn4ZfV4MbpghcCbCCUIcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTtxbFkO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF04606A31A;
	Wed, 23 Dec 2026 09:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTtxbFkO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EFC51F000D9;
	Wed, 23 Dec 2026 09:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016460;
	bh=Vq8DH7W6/hgMu0Yjj2CPI2sHlorOAl/PT8euSKHBIGo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XTtxbFkOP2Dp7QrlABjREv0vE5xGgYhOJXoEOKdXHWOS/M2VGWFC40MJJIz9hjAQi
	 sb732XFKFCaFawPJVi4qj7fgUvC2WPTZr6ikxrJVx+xNHaacmQlDGmVR7b0YTGFFRG
	 Qr+AM1/5gYwnoaFknPA5TYZQSTolKPla0/cxRyc0/L7siuO+YsiK1iXG7v00XC2PL2
	 8y4vcnBj5vGtcVzroPW/z1PdSbCwbEgtF59UZznH/bi9R/PUZyB83yq2cV7xrBQGPD
	 VU2TArRFtFOGiJfLJKZ9w7v5WmZQQejovJlueHVfZhXAbnUPuaiTAmDPoBj6m05bFn
	 nGz8udNBUGSeg==
Date: Wed, 23 Dec 2026 10:00:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v3 1/2] dt-bindings: net: airoha: npu: add clock
 and OPP property
Message-ID: <20261223-remarkable-quail-of-opposition-ab5b30@quoll>
References: <20261222153711.369425-1-ansuelsmth@gmail.com>
 <20261222153711.369425-2-ansuelsmth@gmail.com>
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
In-Reply-To: <20261222153711.369425-2-ansuelsmth@gmail.com>

On Tue, Dec 22, 2026 at 04:37:08PM +0100, Christian Marangi wrote:
> Permit to attach the NPU clock and OPP table to the NPU node to permit
> scaling it with the 3 state of idle, nominal and turbo mode.
> 
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  .../bindings/net/airoha,en7581-npu.yaml       | 30 +++++++++++++++++++
>  1 file changed, 30 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> index aefa19c5b424..105ef76efacd 100644
> --- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> +++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> @@ -23,6 +23,9 @@ properties:
>    reg:
>      maxItems: 1
>  
> +  clocks:
> +    maxItems: 1
> +
>    interrupts:
>      items:
>        - description: mbox host irq line
> @@ -64,18 +67,43 @@ properties:
>        - description: Firmware name of RiscV core
>        - description: Firmware name of Data section
>  
> +  operating-points-v2:
> +    maxItems: 1
> +

Missing opp-table

>  required:
>    - compatible
>    - reg
>    - interrupts
>    - memory-region
>  
> +dependentRequired:
> +  clocks: [operating-points-v2]
> +  operating-points-v2: [clocks]
> +
>  additionalProperties: false
>  
>  examples:
>    - |
> +    #include <dt-bindings/clock/en7523-clk.h>
>      #include <dt-bindings/interrupt-controller/arm-gic.h>
>      #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    npu_opp_table: opp-table-npu {
> +      compatible = "operating-points-v2";
> +
> +      opp-400000000 {
> +        opp-hz = /bits/ 64 <400000000>;
> +      };
> +
> +      opp-600000000 {
> +        opp-hz = /bits/ 64 <600000000>;
> +      };
> +
> +      opp-720000000 {
> +        opp-hz = /bits/ 64 <720000000>;
> +      };
> +    };

Opp table outside of device node is also outside of scope, so drop.

Best regards,
Krzysztof

