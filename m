Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700809;
	b=oKiTb0VgV90PuuW/oCnWjmipMUxT6AbuzjPYfjvnJ5dOb4PROZSjYf+YXLuHfG187Oqy
	 shZwJgLO9aXlhVI5AEH4HBDkkgwvRk/jRRfbl6eDG8s6aOHpAFdCDpHP+hX+E1d4Dopkr
	 xY9veXsUwTovMRiifD4GYVOCt6eJ60+HAwh5QnxpsRXAIB3c9Ndj8Tm/Nr7i+QmtoRgU3
	 RvxdCBX6nLPmdR5rQa1z5k36SIYwD7QadicPuMCnp8D8tCmkntvjvyCs1rGcz9BY4EtZw
	 kVxKAuIaqHCnRl6gZQHyiEpvqvBxxv9PwvIoVOfK2jFa6Xg4PI2CXpIhKOq72eRu8lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vYToM3gWsBOOguTKPGCZCs9rFPcUsRq2KGHClAUy854=;
	b=JILgqAcl96lC3iW5qPJgOBwHaHwhWoi80y/ny+c0DQ2m556XyqFNgHYLhg7a5sCahT5P
	 Zqhg1adUE6+nCVZTV9SasXNxQm+FuYftLKumqdtvjQUhV1fwLyRj7SWlJFGTp1cIKJph9
	 1I9GYePBm8ZwX5v9gWsKGyXYjzx16MCbWr6VXwodoDGbn1mpSPXGbLrvHFjHhHdbzhqV1
	 2c904So93zIcuGXzeeiLaIpL3/RSDn31rxi3XpLjPHZRvlLPJ7PXNdTe5t2bldl8ORM2v
	 V17CWm4toUMp3ROPrSbzWn4B733WhRQ6AKjL6kw8wZkBv2weCv5wigKC9T0+AIsLSOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hIM/1qi+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686BC606A33E;
	Sat, 19 Dec 2026 17:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIM/1qi+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F24261F000D9;
	Sat, 19 Dec 2026 17:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700809;
	bh=vYToM3gWsBOOguTKPGCZCs9rFPcUsRq2KGHClAUy854=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hIM/1qi+QVHz0zAt39GxMnksHx5bL9DxowC3VGjV/dRQgn5T1PaT3kOeKy+4D4paO
	 OfB+OFC9tkkkf78gaZ6eu8a2iGrquNe6tzfzlmHTs3ngjYO2oCwq8gfcEj21Cakyzc
	 8H+gv+w7zWftJq0pTbXXbpk/6R8EAXH6W918v+pQd4wLY11B7472HnlzDPoxdIcioF
	 0XCGzlOQZ5ICRIigj6svhhgCbN3Q1cC8WEPzOX3yM4BPfOIEsxXpSn4+ejIDVk/i9A
	 Zss98KUlzShQ7kvjYIKx0p32g8UE1zEtm45UHG+C31w0WC7B5mRgafsy7ig6kghlBF
	 kU7s0vMs84wVA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E0839D0C2F;
	Sat, 19 Dec 2026 17:20:08 +0000 (UTC)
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
Subject: Re: [PATCH net] net: usb: lan78xx: Start statistics monitoring when
 link
 up
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770080749.2405585.11462601011267745333.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 17:20:07 +0000
References: <20261211025117.12812-1-Tristram.Ha@microchip.com>
In-Reply-To: <20261211025117.12812-1-Tristram.Ha@microchip.com>
To:  <Tristram.Ha@microchip.com>
Cc: Thangaraj.S@microchip.com, o.rempel@pengutronix.de, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, tristram.ha@microchip.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 10 Dec 2026 18:51:17 -0800 you wrote:
> From: Tristram Ha <tristram.ha@microchip.com>
> 
> Before the move to phylink model the lan78xx_link_reset() will start
> the monitoring when link is up and stop it when link is down.  After
> the new code this task is never started.
> 
> Fixes: e110bc825897 ("net: usb: lan78xx: Convert to PHYLINK for improved PHY and MAC management")
> Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
> 
> [...]

Here is the summary with links:
  - [net] net: usb: lan78xx: Start statistics monitoring when link up
    https://git.kernel.org/netdev/net/c/3a45af2378af

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


