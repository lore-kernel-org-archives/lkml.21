Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535958;
	b=g7sFmGRLGkBZ2ZDeK8p8pid8cWC3/PSP0G+RugsIvS7b0VrQlwemxfUT+jAZRF4OhBjd
	 WpgOSrP1MIOn0sN61sv2ZiZxg+wj/ky1kNDf4zJMTVcUkDQOY438vuWMFxvKzH23ZUxxD
	 6rZRdvZ2ctED53pkiLR0TaU8SAZmPHIRcus3F5bylroboibn4zvp9kSlDV9Os1tBfbknp
	 tGAxkuDOwSBaB9RNJPPSAqH/plVs7QfeLL5+7I+Dkri8XoTLXsMCc8LBd5XWbaitT8MAd
	 v0XQszeOY8vY0peg1dIrUkzIK9Bd4AHhjyRdKSAoKS4jEwmsQcEXCCI7q/XpxfR/pFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535958;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6w754YiSxGTf5FNROw5VO8QWaBYcXIE98tvHzOgY+Mk=;
	b=MIZYTAqrFf8DMKtPN+UpXMq57rNOUmq9GF32I5g4XOaG7C2phG28Tp+b/b48FuZBWGL1
	 PKd8PpywaTcQSlBJXu0NDGlvcQIGVVUp/DkSXFOeAetQqAb3P4fTOH+a9NELBdS0SmREP
	 Huo8I6XgnFvkox84EvNbnlENYV0X6LavRj/KmQMey4TZn5Oyk+kKYfwrL6ffvyrxuzi50
	 LvWKr9HFlKjtAwyXf/2yNCzEnVU4BgqGT69yeGulQuFaIFKpc4qS1P4HdfC6P0kEj3LFi
	 A0FJ6KdYseD+eIw8Jq8YQdLBv2HUAx8ndL9C1Ka/WT+8/fU6XJJivzgAdCxo7Qpch5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geJ5AX8B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E631606A31F;
	Tue, 29 Dec 2026 09:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geJ5AX8B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E4B41F000D9;
	Tue, 29 Dec 2026 09:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798535957;
	bh=6w754YiSxGTf5FNROw5VO8QWaBYcXIE98tvHzOgY+Mk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=geJ5AX8BYm21Llxfy/DnypzKhwwOgQYm+vkeC4As7twO1W/NFvtd/7OcS+1vN/Kqi
	 cHjNyaQSSfg8B/ZFMASZkT95Y2mFnYA+DLH5B5tJbBJMOEqNUYmmfbk/pjZr+QQgAh
	 mvUMpiZkdicAb+PaPgN6t7Pjuom/XjFcpx3Owd04+j9F7aY3Em0GUThM/4aAjchKKL
	 YCdp+I84/jvnFufYSlKPasGj5Y1+RMreFfhyvafe5jdfM2EKrMXqZ0/VqUZAzZlf5E
	 5uc6ERVzblNlj2Tn8w7xWsTczzLrvMeGBW2uIGgcD45UFpG420tK9bdACy7QCuslmg
	 3gN0DhNLF6xEw==
Date: Tue, 29 Dec 2026 10:19:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Inochi Amaoto <inochiama@gmail.com>, 
	Junzhong Pan <junzhong.pan@spacemit.com>, Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] dt-bindings: phy: add spacemit,k3-usb3-phy binding
Message-ID: <20261229-curvy-fervent-quail-bded4a@quoll>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>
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
In-Reply-To: <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>

On Mon, Dec 28, 2026 at 03:23:12PM +0100, Iker Pedrosa wrote:
> +  orientation-switch:
> +    type: boolean
> +    description:
> +      Flag the PHY as handler of USB Type-C orientation switching for
> +      a Type-C connector described by a graph. When set, the driver
> +      registers with the Type-C switch class.
> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +    maxItems: 1

You cannot redefine core properties.

> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Output endpoint to the USB Type-C connector
> +
> +  pinctrl-0: true
> +
> +  pinctrl-names: true

Drop both, why do you need them here?

> +
> +required:
> +  - compatible
> +  - reg
> +  - "#phy-cells"
> +  - spacemit,apb-spare
> +  - spacemit,apmu

Best regards,
Krzysztof

