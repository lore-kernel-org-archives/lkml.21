Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850943;
	b=vsj5xmAARzuJE0XWLdMgxoCPNgQ2WRTxHRBMo81eGf9zIfjFL6u4S+Xkss34iQ9+fhMJ
	 YFeerV8tOWZGVtPMHCh3AtdTBLrgoo87JEiVyUcbyEHbxrSlN6XQ4tZ1IdLyaPBPdo7yd
	 0rbwWsS30d+TT2T7PmMHEvw1OQVzZRonVUmbxoHvH9v9m7NlbSrxvgs/8DZ0BM/Gb5wzI
	 MdfHLFX5ErGTsY/537eZRYZ4doCsPz+g3sMkiiqCJqspgJFbT1ZEhZn0otpjDm5Zk4d2V
	 dzAF0Wkw8hLwOy2KBqwQP7Yi/tBlhRQbch6lfnMgm4uvPiWVe7NMYw31NLgo2TR8F5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850943;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OJGPs82jsr+17dQHA9Vw4sbkfqB2itzT3nm89c5Z+pc=;
	b=1LRnpV3E8owQGwBMjt0dstpg2edkplz9LLBBP7fdh9yYixkkap7y9r/05wcJKwArHYsC
	 gerrVYw4WSlt7XucKLKUMPJPwQuh7LKADdPlJKatuFlDdfsV5mmxUB9NbHA6r2rAYILcu
	 fq5R02T8kKa3SYNe/5gwjoOJR/PiOYKlFyk0l1jZmuC+G24PKEs1PPIrxrf9ly95S/e3H
	 OmstTAh44cTgR1ixWeogMYMb05A5MRwDsc18UeMLPqM0tRrUaRek7MGvRxogOjY0MysUh
	 jdZRt/lGKg+eMpBAhbVzA8ttb8NLWU4qo/cyWkKUO08ipWOacWYm6T91CMdml/8iNJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iddHg5UK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBAF606A332;
	Mon, 21 Dec 2026 11:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iddHg5UK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F13B1F000DA;
	Mon, 21 Dec 2026 11:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850942;
	bh=OJGPs82jsr+17dQHA9Vw4sbkfqB2itzT3nm89c5Z+pc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iddHg5UK7CYVERgJP6DdH7KbYusS+KRl0rVSuv4qdd3+B6tIsmasnb0IEyMBb8A1A
	 xUPjp8wyvIqW2Ul/Ct+2vweU/Mmdz1ZoAzyvgxZVlx3YFGPbYRXlMAcA5lLhvWZKg8
	 YLHHkueBts26AZLu+8Zxnuk2CDW1pUF9jmtZjy4/Pe+HYqnX+Eckikoyc2+5QwCdNs
	 NvEbyXc9oactsG6APnK2L2FVIeWWGEN+ZtCkzGQGAxQKmBckTt+takQB+9x0lnJC1S
	 ohx/EYlgbDuscuYowy50SF/aD3i8BOZc1268TS8NCl+bT/3TVFAiDcYfl3EPFmnvXS
	 BdIe9vj0XRYuQ==
Date: Mon, 21 Dec 2026 12:02:20 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Peter Yin <peteryin.openbmc@gmail.com>
Cc: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	linux-aspeed@lists.ozlabs.org, Joel Stanley <joel@jms.id.au>
Subject: Re: [PATCH 1/2] dt-bindings: arm: aspeed: add Facebook Baliisland BMC
Message-ID: <20261221-celestial-juicy-serval-ee1eb9@quoll>
References: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
 <20261211102821.1874867-2-peteryin.openbmc@gmail.com>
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
In-Reply-To: <20261211102821.1874867-2-peteryin.openbmc@gmail.com>


On Fri, 11 Dec 2026 18:28:20 +0800, Peter Yin wrote:
> Add compatible string for Facebook Baliisland BMC based on AST2600.
> 
> Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




