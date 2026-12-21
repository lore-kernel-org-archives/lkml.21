Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843610;
	b=mnlVmyIdj4PWofIcRke64SQzcEVADKLucuMv0JWodgE2mAxmSIokSbDbUxEeAkR61sbA
	 VsAz3WOU1KXsFXqaSxH4NQQJIR9TpVFNKs1eGL7Qp2t7XZJ8P657/xQBNZX9A8JKGor+/
	 tj8EFQ9eENV8ZOxEhuOS9KPa9PEAhK4PmWsx+cnklUqAy0b9SP9hs27RJqYCnSdQvai6f
	 Dsgq1QPpIvgTBTFN2mHKa1s/HCjIdeBQK1CGFcWZbHyyBb7GfNfyKHxzJZWtMBBvZpPj3
	 0R8Ej54YIbAL5Dr9I8yhpSm9aRtZHHwCjpfYGKryokrmWvtZkxgmhToMxlpr9LIJ82A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843610;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6qGCrqYnV3R01Wmp34uue9tpDfnUomMxE8A20O4gs10=;
	b=JQykd8sYnx7pq0TSxVsJ9dq+P0Hh8UkP2B8RYP3WIrkhmyCi42RmJMW0Uu103C/Dc/0s
	 SqdFVHd94i4uq046W+gMRTejpLuz21dYUubIMx1tsbr9nz3nGxT7dFXEiwEaqLupk8r3Z
	 IsNKxHUZxrxVM60DIsB/wEpeO+zq0hoGCdyiY+NX3vA8etglQppeXthl8ZfoTMnD2dx/3
	 b05EKD0LImdfLVIxZKYnHKaWz+TXNc+bzhgcIeoLYvd34DlnsdGTwQEyC5IuTwWiRh0fp
	 oBDHhvNQQI76+b+P11Jt010/65GqqC+0yOehxGa2ehdVR4ZrGQrIXAYi2uUBWvDjWeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIm+AxJ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222B1606A695;
	Mon, 21 Dec 2026 09:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIm+AxJ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E12191F000DC;
	Mon, 21 Dec 2026 09:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843609;
	bh=6qGCrqYnV3R01Wmp34uue9tpDfnUomMxE8A20O4gs10=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XIm+AxJ426y26Z6EFWGCNNAWJdTuPLrHCFKFxA8XQAkIovw+r6UNiLxMBLE/PMpEh
	 yMf8WFPQYDOdIoBAPbMJvnP/DEkfZ2bbPRfuxqMqhKbhSdX3MdbnZ/zrrAWLQmqpMK
	 Ts8LdboMPXoNc5XERJ8jSQARQuKBNSJO7KQoxtCFSdMypu8o8BPz6RzME3M6MMhMzb
	 04WlPfKr/gjxT9zucHXzmdRM+rAg7R8Tuexufqwd7kVG3SwuebwfFBTvpNOobq1Hi/
	 fbeqkkTNUMamf0WvvIyH8sj7ganDws4zlP4sbIAwreN+5Du3SKUy4YWz0kjcmNI8/6
	 JU7j5Vx909eWA==
Date: Mon, 21 Dec 2026 10:00:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Zhang Jiaxi <Z1529105815@outlook.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Bjorn Andersson <andersson@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-kernel@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v4 RESEND 1/2] dt-bindings: arm: qcom: Add Xiaomi Warsaw
Message-ID: <20261221-deft-worthy-sidewinder-5878cd@quoll>
References: <20261220-b4-warsaw-minimal-usb2-v4-0-85beb82cf1b6@outlook.com>
 <20261220-b4-warsaw-minimal-usb2-v4-1-85beb82cf1b6@outlook.com>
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
In-Reply-To: <20261220-b4-warsaw-minimal-usb2-v4-1-85beb82cf1b6@outlook.com>


On Sun, 20 Dec 2026 20:20:55 +0000, Zhang Jiaxi wrote:
> From: Jiaxi Zhang <z1529105815@outlook.com>
> 
> Document the Xiaomi Warsaw SM8750 handset compatible.
> 
> Signed-off-by: Jiaxi Zhang <z1529105815@outlook.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




