Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884081;
	b=i/8aZ0XRtJP/E85zVQt8cGtTlOnGWqg/JaSbgCrXR4oyKPoEs2awLMFofBGlYwVuc4Dp
	 7AZK6IfEE1/JpxfkjhdGv0cJYRHVd/OjoRVEN3kBIrK+QUQFvi/LPhZQKBl8MMF8YiFUZ
	 zhyM6WDq/BXKq9tOl1UGq0+7ijuX0KaDUAxaqpqfArNAaJr6+EcCPGxh4whlWF3J3puhD
	 df60XjBO4eTXqD9RMhocFrZRBI1cFmjvj2Obj9xq7H4uw4qlcOOnJLX2xtLvRKDSUYIUi
	 hH0qrkm8jp5Xx0yGg2O8OPGwXX8WYTWsVTBhbooFw2dfLyYjZ/21b4qOoLohFw7UxMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884081;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=acxNCqdpEgZFu1jp2T3LyH4ewEXdPUc9ewANeSZTlK4=;
	b=Rtvqo4TE0wKF/v0sZB1OocfOtrUv/e1/mBjHSaNJ8H3L8VRdzgq29wubtza/fXJKJWSc
	 GOjPic3SVJl5SMjMyc1jipknEEWmlti7OTxaDL/T398pQUHTq5VXquo56sEFWgpMiFtC5
	 B9qjCXeDJDAlXFnqUZEcrqsYfmDfnnGnGMgawf+q6eu5/j7u7lucJibs/DTegtapoObm0
	 HrWqzBvI2blWZuNXBclnesX4N/buVOfdNHCxyzUGZ8NKbOwHyYbWI19QjTW3gYRdvIhZy
	 3zYQl0XqLpa198Faeo3iNQyGmpEktPU1uAnPpGYkCfXbmH7UflA6XGETX//ddMJLV7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am9iLLHK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB30606A684;
	Sat,  2 Jan 2027 10:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am9iLLHK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEEDE1F000D1;
	Sat,  2 Jan 2027 10:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884081;
	bh=acxNCqdpEgZFu1jp2T3LyH4ewEXdPUc9ewANeSZTlK4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=am9iLLHKU7hWTH52KWap0GYSnhf/nFtiEfZxrjkNFcSek7m9pOESJ8CobOYCipABn
	 Fodf1jFjxb/RNNonodIJEJunugCJmLTowwtELIuQtGYZysmEt9COGKZOTgb0S0xADf
	 wGqdHmFrpe1HYXbt05mXDHpdu/cQ7198jZlyKL4DyPGNUrAdfZVrO5yoWk+sJy876J
	 fqYJyBKpAjSTu2mXRb7a5RB5Qw/yEg6J69WiZLYJAPK/G4KTdtcu6mevUgySUouxXM
	 q0RZfHbCRUcGWQ2RHY4YcCDxsH3plH2DUFYdalOqanaGn6+BX7TfoZCfnk78s0C4s/
	 VSmILKKXqTYGQ==
Date: Sat, 2 Jan 2027 11:01:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>
Subject: Re: [PATCH 06/10] dt-bindings: timer: mediatek: Add MT6763 system
 timer
Message-ID: <20270102-expensive-able-scallop-bf4bca@quoll>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
 <20261231-mt6763-initial-v1-6-5511d03af302@erikinkinen.fi>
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
In-Reply-To: <20261231-mt6763-initial-v1-6-5511d03af302@erikinkinen.fi>


On Fri, 01 Jan 2027 01:45:58 +0200, Erik Inkinen wrote:
> The 13 MHz system timer on MT6763 uses the same register layout as
> MT6765. Document the SoC-specific compatible with the MT6765 fallback.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
> 
> The MediaTek timer binding uses both -timer (MT8183) and -systimer
> (MT8365) for system timers. I used the more common -timer suffix for
> the MT6763 system timer at 0x10017000.
> 
> MT6763 also has a general-purpose timer at 0x10008000. On MT6795,
> -timer identifies the general-purpose timer and -systimer identifies
> the system timer. Would you prefer that convention here?
> 
>  Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




