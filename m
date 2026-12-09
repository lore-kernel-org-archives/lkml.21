Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809230;
	b=HZMfjePbUAUDsQqMqeMYn7mNp5OZRgUKx4UVgSFZ1OzLYKspDThangBa9H+B+AsAWvpr
	 D6yyoVYbOvlec/tXsBv1jc0a8NwZLkJKWWaScMkiG5Ga++2shh9XVmdLFQcri40vmScln
	 FBPFmmY6kv1s95TaafAtLvWFihl4Wq1vKCxl1ia2Hmpr1usB+Y2hWADI1ji611UapDF8t
	 +PUoirwCcPrTBP9MFEzdJIv2Kw7QDOUzYqd4txnAbWA2WYl/nSEBWDRGYSW+shBFcGGrq
	 dPnt8DFeG/66D907TlqDAbY4R9Eh82oZZdwyECh4a92rfmNWKGXa0YuaUhvIQIa9thw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809230;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sznyhrdwl+N3E4tGw0BsgWoLv7d/S7aYYzVTNy0V1LM=;
	b=nKSasQ9Vj50L0NLRTLv+y9VwpeDpxnrcT1YVgkeKK3JD15/W4g7/+RgIaG/rx8KLa56V
	 uyosHOOfNSLeb7/5x49PnaCjhQQ/ajooOyg+mVqfxVIls6gDyGoUmABo3bs+itIm3h8PE
	 dvmRSH8upsFYuf20DRBhWTd5rbVY+KT3OvTnmyjzt24Ekn8bcy6p+kaXsZsa+LI4HJ13Z
	 0GHGQIBpVx9vBbbyfMhMwjUMlrREHLWPLOUPZ5f+YC41wigC3TLTYHHclJ6aoNhFY/Y8h
	 NStPcDGHrtAquya/yRyQtjRqrGbS4oZTDfdURikID71L/SsuKtOqxdLJuHgffj3CPtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHnM4UJp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80726606A31D;
	Wed,  9 Dec 2026 09:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHnM4UJp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7687D1F00936;
	Wed,  9 Dec 2026 09:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809230;
	bh=sznyhrdwl+N3E4tGw0BsgWoLv7d/S7aYYzVTNy0V1LM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oHnM4UJpx2hp8ijQcE+yOCAkfaTUe/ZwP73VZmP6vaIj67t2i9dVQsbnQKnYIPW48
	 SZVEZtHIn5nsmRsAyauBBHJyQzk0O/ypfJedB3NdqHb8JqMFKVMFco+DWvYbykw40P
	 RKooq3vSny383/L1Hp3/3nI4MAwAd23LUhC/kTPFFHB6W6fwF482nMfdqIYmKjvzPb
	 pt6MDtKu5og5cyrDdRB+R8DvXuuNkkhWuUkByRbfw+aU44EA/afiM3hZYDAzLXdwxS
	 W+EiDzveKy6kdPdBR3kSrR61HWDCyIJ8FSv7qYhXrvNmGSfnp9dIldq21GobR06oPG
	 LM6E1HSptQsGQ==
Date: Wed, 9 Dec 2026 10:40:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ricardo Pardini <ricardo@pardini.net>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 2/4] dt-bindings: arm: rockchip: Add Mixtile Blade 3
Message-ID: <20261209-majestic-evasive-asp-4345dc@quoll>
References: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
 <20261208-rk3588-mixtile-blade3-v2-2-be24817106e1@pardini.net>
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
In-Reply-To: <20261208-rk3588-mixtile-blade3-v2-2-be24817106e1@pardini.net>

On Tue, Dec 08, 2026 at 04:47:51PM +0100, Ricardo Pardini wrote:
> Add the compatible for the Mixtile Blade 3, a single board computer
> based on the Rockchip RK3588 SoC.
> 
> Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

