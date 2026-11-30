Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010618;
	b=cynnG2BmAT4QblzG4WjYF9cOoRB1idUrFoDwH7dj347khbf5Og4eh6CojNiHRAOhzrn7
	 DQRX993z1gWOt3DevQJSSjnvKYCr5r8uYZHn9LHAnuUcZ8yIaJLvn0kIZBcMOW0mR4Qj9
	 J0feSbLZIt8oAwTg8lhpXgXPkWr/2HkqK6o72Z5gRjrO9x3Znw41Kou/qiFe5FGbbJcVH
	 c8TWjIgaOluBWxLpvR/UnKLgyJ1Qelfa2SZZjFKQ54dnRtSrFH7zyTPsWIa7iAnZEbfXz
	 WjvI9voYuEUwL5e0TgRfokAcH69gMkX+KwpkgFMqdAaszYX+4gGnN2g/6RdQnl7w7aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010618;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=AIbiRjeSNjm2oeEhpDKTx0JfGi4h3C97MgbqRAgkQkI=;
	b=eghlosnO1YGIMNLzrTlWq0vXZViUE1z7JYoAatXwl/EX+2I3eWlSgBxSvJCFEtX3EGh9
	 fkxDfAjrR4tjfiX5XQ6MdZQHz8sjaSPuke6h241ye5tt4CajYAsR1OQEDbAg7PZSNHFSu
	 f0YyahgmRyXNGEHj/KZoBd8g90cBCD26rVmwfEOPvkO2lOBks2CgyeRS+Uqy/iLySEARi
	 pMO8I/8XW4X60EtYzSo7VzQXUAtu9p0uE5amV9lKEKJir+BaXyl7ZNhM/ryKwAvQ4V3LA
	 E6S44ipNb+i4NyVRQ+a61HneOPc2DEfcqVahvaq40jjnAANBwBQ+UjvSiRZEYb/OO3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bh5OzGbD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE467606A680;
	Mon, 30 Nov 2026 03:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bh5OzGbD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC571F00898;
	Mon, 30 Nov 2026 03:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010618;
	bh=AIbiRjeSNjm2oeEhpDKTx0JfGi4h3C97MgbqRAgkQkI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Bh5OzGbDuDEqOCmxTRYHdZ1TlVpFQD+O81vy0BZoeP4z1xlsO56eCzPk5Fh8efUr3
	 c86XW9Rfh9ZFU3iPhkCzWKuzbnTjTiX1rJnTJQdrAUM7PG1b30QdDO5bfkUnyrVodW
	 Zm5xdnsqA0ZyXTcNX6FIJuwbvgdqiIyR3Kghs7gEeTHPwRUp6uMLRSwXAdsi8pVzJu
	 y23d5uEOhmdrhS0IGp7TQD2BYWODwMzBnjhmj0zeUgFhz8hcJeILqUgeiVLBAuwpm1
	 kPRC4dE9mTHoRCf0rCSzaQ1fckyGKVAvvdRfS/BOlbQzJF8LqAi43Izevxc2qFopKN
	 QArSYYWqX1Erg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 345FE392EA7F;
	Mon, 30 Nov 2026 03:50:18 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] net: stmmac: fix uninitialized axi_blen array
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601061674.3033121.1069362771615195273.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:16 +0000
References: <20261124150144.7505-1-jszhang@kernel.org>
In-Reply-To: <20261124150144.7505-1-jszhang@kernel.org>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 rmk+kernel@armlinux.org.uk, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 23:01:44 +0800 you wrote:
> If platform doesn't provide "snps,blen" property, the axi_blen[] array
> will contain random value from stack, then the array will be converted
> to mask which will be written to DMA_AXI_BUS_MODE reg later. Fix it by
> initializing the array.
> 
> Fixes: efd3c8cc52bb ("net: stmmac: remove axi_blen array")
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> 
> [...]

Here is the summary with links:
  - [net,v2] net: stmmac: fix uninitialized axi_blen array
    https://git.kernel.org/netdev/net/c/771beab0f220

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


