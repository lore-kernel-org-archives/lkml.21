Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315334;
	b=sj5j1OKhPzun04AQAaqFve5w4sRh1iTrKEt3WyNtezfRSBBhezjTXBUHbFWZxcvcohUI
	 Gzcs7F6TgG3dEHJ+/D0nL4a7VL2JYWcsU8VQ8yGWOjOs9ViWBiBR2WcS6ItwUfhMX7r68
	 Jke++su2kk2ozVT1ph9xWKpvhRIjFyOb3fV1LiOKBk1Lik5a1jMzRXxWa6PF51597J9QG
	 OWqjOa1XRUING+d5yRul9QQdC8hZZSfflDtAGH4GzhZReUFISszZU8qWdwbHsy+HQ3s5l
	 ZFMW6HtEBM+b337WQSiu+E6wH07fqZiH/DeFAqeHzJsQKF9viU+G4e6ZWJ6zPcGUmcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315334;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NK5kGz0mTLWHxRH3A1HkFmPtXZ9/l8STCRe27DUse4g=;
	b=P2uVEo9/0U607GQTh3kab3MgPt21vGTxDQ+js4Sblli86NRf6IzAp6vl0uz4AsO+BNOv
	 gyJdfuoTkfUHNsvEXNZYjIjruQfGk4UkDDmUsQOFgu0s5Tg1yuNjMubnKRDvwoe+Sa09E
	 9szE1TG4NubXgW881T3HAuVCsoy6ng3cQ2uBL8Wpyc9VPFnbj8GPBj1FCcaaQwUDdjEGR
	 FGL+u6oaZGFRS4rTP+Sszev/aC8EZczG5mzI5ksJEIpb9I2OJUBRqu9f5U46kAf8uRaEG
	 UaYngTsrHA6I/c22+Rj4wW8toejmTWDgiS96/xE6fOt6rZqmhScgPUL6S+wA/HiVwUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJPi8sMe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E87606A322;
	Thu,  3 Dec 2026 16:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJPi8sMe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EBF91F00896;
	Thu,  3 Dec 2026 16:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796315333;
	bh=NK5kGz0mTLWHxRH3A1HkFmPtXZ9/l8STCRe27DUse4g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WJPi8sMeDPiXfHVysc9IZqgo7bWTkJNU/em92hjd7o3sPZKxf4H79gQZs0eLshzfH
	 OITXUW67/jnI5JKfsxJwJXzeJmfhb/J4fGp+GzRYJ7Q6H98sm+Zrrhq30fqU/k7hZr
	 nRvnHxFO00S7mCsTf/OXH1vinwLJdVvlRrV5lFLtPoCtPX4vnTv70swTtjD2INFO4q
	 JjGCkzP01QJM90jTxVMPucxWm8ldHJsncNLPKRMujcXI7l2t7bQCksTbn7vLYusySf
	 rtNSEDY7D/Yaf4oFV0DGzjTAUQcIO3FnHY6QchxEfvLHGTkVorlD6XwIad3j3hUYeP
	 q4akvpNGa/c9w==
Date: Thu, 3 Dec 2026 10:28:51 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Hans Ulli Kroll <ulli.kroll@googlemail.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Russell King <linux@armlinux.org.uk>,
	Linus Walleij <linusw@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next v7 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
Message-ID: <179631533038.3298179.5428639229760093522.robh@kernel.org>
References: <20261203-b4-cs7542-ethernet-v7-0-5d9a6ff7bc96@gmail.com>
 <20261203-b4-cs7542-ethernet-v7-1-5d9a6ff7bc96@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-b4-cs7542-ethernet-v7-1-5d9a6ff7bc96@gmail.com>


On Thu, 03 Dec 2026 02:55:53 +0300, Fil Dunsky wrote:
> Describe the CS7542 network engine register windows, interrupts, GMACs
> and reserved queue-manager memory. Require exclusive ownership of the
> seven NI/FE/TM/SCH/QM/DMA/NI-XRAM reset controls from the global provider.
> The shared DMA line includes both LSO and SSP. Use rgmii-id for the
> example switch peer which inserts RX and TX clock delays.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/net/cortina,cs7542-ethernet.yaml      | 162 +++++++++++++++++++++
>  1 file changed, 162 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

