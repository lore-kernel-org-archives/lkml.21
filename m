Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738097;
	b=Qq+XbbdpdJc55cuqGvWN/sgoZGqRVQlMKLiGnucHO3o44laSl+dViY2TU/Xjgz+0KhYk
	 zsuM24m83unA4EM8l6Pev7P62fN4RMKP5m3y/CJdkoAQ7vqo46+WmHKUvVO3UzQiJR1Te
	 b3oRbttjTyMWbXqbtl9U46gd7SIVCz84vfCVtlo805Fhe1cYjTJBWWoJNW0ICWiS3pbU+
	 emFZ54fUD+0ulU1KQx/9y1Uxu8NoBcgfloJJQ2q38XjsI4Ss1h5RS3Z/lTV1t5L2szMMM
	 vf8B6jiWgXEg4Hta07vItLGg3yHGYyiF8eViSbOPf6aM5hMnyGQUswJUiPJzYFbpaKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738097;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h8j5EpTcGM+mOIiaoc65jxf1rS/GRZTJzSO5qdn7sKo=;
	b=ZKI9Eu40ZGrsUXc2o792lJTiuQeJ+RuItyM64VbtOdYQPkwjhpHn3WIhu5HuFD/UEpfJ
	 IZh0Da+U5FW+rjxHMZqo9xr/zvvAOvbS0WDKnjaJ1PYh2BaRqvqaPOhKY9y8MvOOxwHrF
	 9/mwBcBwc9K7ivzgPXbmuMflxA4SbxRGnK2yHrJ91vp+4CUa6HBSlJ+mkH2FYFVVxZpaO
	 6xEUTm4D01V4Y6djwmToKtRJCMhw3m9d4NlP8KVKTEBT8Ghs333uAWZ3BOe305MCE48xt
	 j9wQj5k3H+RgDF8q5c9d6rg1flC9gtdqIgt6+RkIRHoHyN977rg9+xY9rBlocbVMViQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeeZqXGN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4071606A32D;
	Tue,  8 Dec 2026 13:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeeZqXGN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67E591F00936;
	Tue,  8 Dec 2026 13:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738097;
	bh=h8j5EpTcGM+mOIiaoc65jxf1rS/GRZTJzSO5qdn7sKo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LeeZqXGN37SCrnIRONn8Fnfw873efmkuUmDn1TDqL2O++gzX1B7ecCB2tAx1mgW9r
	 SAJJiWWqyXbNWf3X6aklD0HehA30Quv47o0hvPOi58SkwtF2eoWvccC7J10bYHjTVJ
	 BQjLcOKahsjg9kKQlrSqGpyNkj5lXHnJDoU46E1g7ApceW5eFY4gzEnRd7gpcDdFhY
	 M1XUdFn5uyAoQP8Gcz0hq2IWRDBhyoKpmqbO5h+KXSFdYt+3Z1S7WkeAwEirpbIasM
	 U8xPhQZnDpkxdh6J4wl+wk5lbz7Z4lNMn/hIvl/5k/5xjgNkAxN8+gpjUHYZfWqj9f
	 qvTjQ7XfYPAUA==
Date: Tue, 8 Dec 2026 07:54:55 -0600
From: Rob Herring <robh@kernel.org>
To: Jacky Chou <jacky_chou@aspeedtech.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Po-Yu Chuang <ratbert@faraday-tech.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH RESEND net-next v7 1/7] dt-bindings: net: ftgmac100: Make
 Aspeed compatibles standalone
Message-ID: <20261208135455.GA3751271-robh@kernel.org>
References: <20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com>
 <20261208-support_ast2700-v7-1-02c08cf464e5@aspeedtech.com>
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
In-Reply-To: <20261208-support_ast2700-v7-1-02c08cf464e5@aspeedtech.com>

On Tue, Dec 08, 2026 at 09:57:44AM +0800, Jacky Chou wrote:
> The aspeed,ast2400-mac, aspeed,ast2500-mac, and aspeed,ast2600-mac
> compatibles are currently only valid when paired with the generic
> "faraday,ftgmac100" fallback: if a node ever bound through the
> generic entry alone, ftgmac100_probe() would set
> rxdes0_edorr_mask/txdes0_edotr_mask to BIT(15) instead of the Aspeed
> BIT(30), skip Aspeed clock setup, and leave the DMA mask too narrow.
> 
> Make each of them a standalone compatible instead, so none of the
> Aspeed compatibles require the generic fallback alongside them.
> 
> Now that the Aspeed compatibles no longer need the generic fallback,
> also constrain the clocks and clock-names properties per compatible
> instead of leaving them generically optional: aspeed,ast2400-mac takes
> exactly one clock, aspeed,ast2500-mac and aspeed,ast2600-mac take one
> or two, and the plain faraday,ftgmac100 compatible takes none. Require
> clock-names whenever two clocks are listed.
> 
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: Jacky Chou <jacky_chou@aspeedtech.com>
> ---
> ftgmac100_of_match[] has had dedicated entries for AST2400, AST2500,
> and AST2600 since commit 03a2aba50b2c ("net: ftgmac100: List all
> compatibles"), so there is no known kernel + devicetree combination
> where a node has actually bound through the generic entry and gotten
> the wrong EDORR bit. This part is a binding correctness fix, not a fix
> for an observed failure.
> 
> Note that arch/arm/boot/dts/aspeed/aspeed-g4.dtsi, aspeed-g5.dtsi, and
> aspeed-g6.dtsi still declare their MAC nodes with the two-string
> "aspeed,astXXXX-mac", "faraday,ftgmac100" compatible, so this will make
> dtbs_check warn against those files until the redundant fallback
> compatible is dropped there as well. That .dtsi change will be sent as
> a separate series through the Aspeed/arm-soc tree, since dt-bindings
> changes don't go through that tree.

For something like this, this binding change *should* go with the .dts 
changes. But since it is arm32 and there's still a gazillon warnings, it 
doesn't matter. Just make sure both land the same cycle.

Rob
