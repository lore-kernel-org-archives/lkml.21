Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106369;
	b=w0jTYGdrxNyTbdwR7wB96xPI4LwnA8A8tCfainBP/SroRN9VnoRas9zgC+7cNzwcso3S
	 ZFDZ3+osWGG4fgyWLtpZ4nVWKpgawByf8C6pY/A3JHBX9sregxr4QO3WxaFnnatm3/MCp
	 UVyT3ijDdWNX4ieREyioNrOtuatB3VJal1Ipjtde4Zd6OoT8LPHGkzYvcDSIzFr3IbHeH
	 NwTSPzBt+BSDR92F2LGwe/sz7ZSHWrUoEqt93CWpUkh2an2w+/ZNlWhCa/aA1dhdEDbyX
	 W4+GK4pj94YNMSebcnQuZJedOPTmPWaGKkSmn8G+Bqi5qK7+BITIMmb/SSwDdvELToA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106369;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=A8d9ro2mXRhHwOFPDxv96EI4bNCWVhEUX1q2fyU1EcE=;
	b=EGq1X/VYkNWyrts0bhpS0iWcw09dSdAEQDK6LNQ/CPPdpHBpGGOPQV3qtPYnhzeImRgI
	 0dpalV2PWN03dsidEAHgHi83rKGrOFupLa6R6e+ZF+M+wa1VdiIvYUf7dtogux1V7ru81
	 YkSuBON+94uno7ZbgKtiDkGcyjqZl0NxlCbXqPv3/q1HohKKmJXaCXtwSkQHpvYyNsorV
	 qIbcCDtzRdDfaVx5fsOekycOAmJu4cYmFsRNIlDpSN5N8eisb4YSKAc8scYEp/sfT+9jc
	 c90Dy2BUbwWwjlmFsOtZw3XvtH5JrYGkHOKaF9fE8O4D+8KAnT0Cow7xY6m9qNDqQdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGEiRYAd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6726606A322;
	Thu, 24 Dec 2026 09:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGEiRYAd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0D61F000D9;
	Thu, 24 Dec 2026 09:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106369;
	bh=A8d9ro2mXRhHwOFPDxv96EI4bNCWVhEUX1q2fyU1EcE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EGEiRYAdfH5AGr3VysF984Euq8iT0kxoILnnkCZmD8X398YbGGkQ/5y6+nosrLEmP
	 nW78BPTZeqpD6jb5qvY7PGh1bleGSWFrb9CYo18DQu1v3q2AHAeKwTF9O07Rf8yFf1
	 zMmNkOSkRjXEJJ+kGU6Gxjkp6hGSGLiOOmP9f/LDJ17katUbrOqwnIKvVtFIQlJbhE
	 3hkDM4ZJEkqj8XbIFfmDr/BV+oYFwFeb5PtDS6aTgP2zjf+UKcXCogqLZcTmZrgjqE
	 ecIKUhLSxIMjjrUifJjMm6fFrylpJFqaKaNRKsC8j5oiKxaplyZ6ca9z8dB4j2MaBH
	 17MyydbIUXgGw==
Date: Thu, 24 Dec 2026 10:59:25 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Arthur Saylor <me@asailor.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	conor+dt@kernel.org, andrew@lunn.ch, krzk+dt@kernel.org, shawn.lin@rock-chips.com, 
	linux-rockchip@lists.infradead.org, robh@kernel.org, heiko@sntech.de, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <20261224-fancy-koala-of-business-becb1e@quoll>
References: <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
 <010001a2a64f4437-0375b3a5-9d5a-4c78-87b9-9848ca503c0e-000000@email.amazonses.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <010001a2a64f4437-0375b3a5-9d5a-4c78-87b9-9848ca503c0e-000000@email.amazonses.com>


On Thu, 24 Dec 2026 04:29:02 +0000, Arthur Saylor wrote:
> Register nlnet for the community-developed XiGuaPi boards. The
> project's original firmware used NLnet as the vendor name in its
> build system in April 2023, before the V3 was introduced.
>=20
> The letters NL may be the pinyin initials of "=E5=8A=AA=E5=8A=9B" (Nu Li)=
, part
> of the organizer's online handle. This derivation is unconfirmed.
> Keep the prefix used by downstream firmware to identify the V3.
>=20
> Link: https://github.com/6ang996/lede/commit/55e5e8244f668e983ece3891b2c6=
d29aabd02922
> Link: https://www.right.com.cn/forum/thread-8302811-1-1.html
> Link: https://github.com/immortalwrt/immortalwrt/commit/edf9154f6d2436da3=
af2d66606044c3ed8401639
> Signed-off-by: Arthur Saylor <me@asailor.org>
> ---
> Changes in v4:
> - Clarify which project uses NLnet and document the name's history
>   as requested by Conor Dooley.
>=20

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




