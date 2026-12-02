Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221119;
	b=NAzQnDJLymIZnuSub7uPF0qP8wQ7gCURIoaW0pJPJILIqMdYKp/st/Xl8yQRKJ+fDop3
	 6hVgVbqWPjsNLpJxJ6lC+jgFEEHok5fwD70BcEyeLU1Bfd2r3y4MY8VQeZYpjUgaORvXD
	 M8mXQMEtd+zjlmAsBjcUBt99retsLgFBdSJLs8uhqvTDqzqDfrFRsQsYOZGTQHXHOhulK
	 FDEPOjRQx1fYLtMoGfSEM7QE9QfCDuWd/4FD9mNB/WrWM/GZnqprdFaKfTJrJOCvtFYUc
	 HGHx+Q+NQJf491jBGvcctnCZkzHq74UBfy6RReX5tZLgycm9vur90ZzXe4Fyxk+d56Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221119;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A1iJvnHwMx1nN6jJmPjOM6T44zy0rrdonBbTaYOHCVI=;
	b=P82a5Pj2XSw+A2wd9w5JBkuHKpcd37PsanNx0PrXSV1M9YfUXjRGdCYuqOaYRnJ+SYtj
	 zkcXccxFzbutgN+m40cbghiybjiYqg7GCiMU0lBEjjPVuj7kNCQVSJYCQY4nSiEVbqxNC
	 /W2kOKxL3SjLwtlJDoom6mx9CsunNWFliy0nx8ORtpIhq6HpabXBPlm6fWhw/J6CVLsk8
	 LANEOutQOrSle0ws2LfU6EEkwLy2VaePjXN5yHmj2U+q6dOytT3CRw33hqRMJuzBi0Q/q
	 Kn5JfAIzuDY1CI/H2i95XL0XZ0cJ/Iwbx3DFBG49NvK7ACeRnbqFRfwtdsJa3eJ7Oyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bs++NRxw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BAC606A322;
	Wed,  2 Dec 2026 14:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bs++NRxw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F2451F00897;
	Wed,  2 Dec 2026 14:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221118;
	bh=A1iJvnHwMx1nN6jJmPjOM6T44zy0rrdonBbTaYOHCVI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bs++NRxwehZEVZ3/AncFY1kVqrWVj40k9VcQdFilgwyBqHtPgZINOvtX5oYnHfmnI
	 ohczwWhYI5cUU3qyP5MCOnOb2eCbembezcj45/YBPYVMcvD5wYWwgXe1DcQQ6cKYB/
	 id4I7EXOgIrt6XSGetjE4x4TKJ0zXbOy67Vxrl4g9/+Zn8ahss4bAJIr+AzJ6Y4jRv
	 0uXsX5LU+KVp+uZId7gUIMOZg9Mvnl5t3+DFuhlmt0K3iMICagVYTLqM53BHbSo+8v
	 J17mLMpSU+vm2UL1/T3m3sngOtEidOY3G9nBj4hiRsigzLyDZHW9nPkAIvDdleNd3P
	 c9N0TXixzQaxw==
Date: Wed, 2 Dec 2026 15:18:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Gary Yang <gary.yang@cixtech.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Fugang Duan <fugang.duan@cixtech.com>, 
	Luo Liu <Luo.Liu@cixtech.com>, cix-kernel-upstream@cixtech.com, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
Message-ID: <20261202-vehement-mellow-caribou-0df12b@quoll>
References: <20261202112955.4189591-1-gary.yang@cixtech.com>
 <20261202112955.4189591-2-gary.yang@cixtech.com>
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
In-Reply-To: <20261202112955.4189591-2-gary.yang@cixtech.com>

On Wed, Dec 02, 2026 at 07:29:54PM +0800, Gary Yang wrote:
> +  resets:
> +    items:
> +      - description: PHY core reset
> +      - description: PHY APB preset
> +
> +  reset-names:
> +    items:
> +      - const: core
> +      - const: apb
> +
> +  orientation-switch:
> +    description:
> +      The PHY handles Type-C plug orientation switching.
> +    type: boolean

Drop type, already defined by usb-switch

> +
> +  mode-switch:
> +    description:
> +      The PHY handles multiplexing of the USB and DisplayPort lanes.
> +    type: boolean

Same here

> +
> +  cix,usbphy-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    items:
> +      - items:
> +          - description: phandle to the S5 system controller
> +          - description: PHY instance index within the system controller
> +    description:
> +      Phandle to the system controller used for Type-C plug orientation
> +      control, followed by the PHY instance index.

usbphy-syscon feels like handle to itself. This is USB phy, no?

> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports

Best regards,
Krzysztof

