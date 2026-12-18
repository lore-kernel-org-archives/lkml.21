Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624919;
	b=yf/IqSvbjSefNfKBgh5S7FbBefhcdnjYw0B4LpOw94wHp2i/zlzWQpd7zv8wQP4bEoCY
	 rRF2sk6cJQZXL2iI9u8HC74dOKM2DvK4EdJFeiI8CNb+16VfZmrxId//isquMJZil8CWR
	 o6dmDMLAlk6klHQh18h1b4pEbeZ56FQPPAl06aYNh/lRn4HHsvGF/wspXcwE3L39z4vw3
	 +129n7SElsCICxIuPgR834bj4NTFqWkdVOgoQfEvASE0C80iFDfGRZ/6euKxWMOKOh9i0
	 9pYlKLIafXl4aSZMK9JsxUEYZX6oCTbba576tAy1J+iSEkSWlTZDiWbOn4BFWWv8i9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624919;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cXAkjVZ2XvzkbBU6YaichmrSUnhUosH5vy8U0WZoXLA=;
	b=YPhlKAjtFr4Tz5vkGLX3+pEnKQtc0aw7Y4wq4rLUc/RFEHUMK5ldv1jzKcm3hkJ50A+6
	 Tc4V+7I0QTVzsXWZ7jC90idaeX45cPR7XRgkpTiaBKCMMM6qPU8VABL8OaZ4GVdti58t7
	 Afa85d4YScgiuaWLnHFB4NydFuIzNF10NfCGGG4wYsMRSrlna0amskZ+auNTLlAum/XzT
	 X+2LICZzoUsflqiWYHlq1KzvqaEIMsyu+ibWj2Ssv6+AewdcgkkZIXVLB+lYDaR3dtnf3
	 Klm9KELSjzP0oX2Bo2PPR6FpEpJdduO6l4X07WdSAd7+eRueDxJxERFpSCQZ6qsSRQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVt0iZjY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B953606A32F;
	Fri, 18 Dec 2026 20:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVt0iZjY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57C371F000DA;
	Fri, 18 Dec 2026 20:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624918;
	bh=cXAkjVZ2XvzkbBU6YaichmrSUnhUosH5vy8U0WZoXLA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eVt0iZjYTXmAW/hxu4wcPxw1pQ9eVkCaaJesUvnKeZztvUZKAGVGxnriBATwricqF
	 pQtBi5Eegv7Rzb/dNVgnyaKxbohLiAZabNltDSRaoTQeg56/uf/5OMPOrHYFZWJjaM
	 BQYdIaEPqGr10Xr/cWAR+zYZWZ9nSzsl2a5hP3JQM7759Oq8E1AlbLFSFfPi1YDudd
	 YDpdRR9C9SqD6/g0h6PZvFOyHacJj8glwLPdu1BunY4phL2+vhqqRKG7GD9sAtaCTQ
	 NSUkW+y+TgFkthaSR3+0T6El2AVThYApswO0K//cVn+WPPz01oeqB3R9bs2N5iJRl8
	 fqkApJkhgtqcQ==
Date: Fri, 18 Dec 2026 12:15:17 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Jacky Chou <jacky_chou@aspeedtech.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Po-Yu Chuang <ratbert@faraday-tech.com>, Eric
 Dumazet <edumazet@kernel.org>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, <netdev@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Conor
 Dooley" <conor.dooley@microchip.com>, Andrew Lunn <andrew@lunn.ch>
Subject: Re: [net-next PATCH RESEND v7 0/7] net: ftgmac100: Add AST2700
 support
Message-ID: <20261218121517.325ffff0@kernel.org>
In-Reply-To: <20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com>
References: <20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 8 Dec 2026 09:57:43 +0800 Jacky Chou wrote:
> Add the pieces needed for the FTGMAC100 driver to run on Aspeed AST2700
> systems.

You need to respond / explain away all Sashiko findings >=Medium
-- 
pw-bot: cr
