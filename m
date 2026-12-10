Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863809;
	b=qe16PnrJPDri+jNIzoarAgjQOzXbZTsAXgG7jTarZ/dV1BtE6I7lriH/oxoFE4RmB4e1
	 moRTubYCG+fnM4icHCUSnRZsG+3FbX4LI/Yb3SUJ/biS1IC07Dil6XhrArZn+bTfUYIbQ
	 OXT5QcxJj0nbBk43rmoRZVV56sO0IWqiMJJYqMd1aMr+GZwT5ON/62El6CwYANYqTgNpD
	 geA80gQbb2ibPyor79hpDhJJUtfNHqNbob9yXgRFrT5zskT18E/fdKLA4t9cFnJpfKYnw
	 BK8gh7qkLToWCaaSqheUDDbc+EGJX9Ki7KI8XptWQfYuno2R7cus8uA4o4dJNwUgZEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ivuNkWxgj5ktOGkqLd8PnVojP/3jHKIdYyJWrV2/wvk=;
	b=XXekUUd+ZyHND3DptRYE/M9r1GqWUPYIdbhU4TOQmgDbr6DWVoDNNavoEUYjbaabQr4d
	 lT9Oo3WQX9NGhPF4Vg6Xkn02XcuyO/u2/SII2oBCnwT6GMDz2mn04Bu2y08Skdcw1RIT/
	 Z5yr0T73BJKqejCBHBmtDdUtQ3XSWROb/A6NRipjfP0ila5Oldh+d6DXCRpCKcz6Ia8EP
	 cW/zBdiY7oDWm+2pbPULmK477tcQm1z6N7aNOt51lXmyzGyioumRQOtF8ndTReECDziWM
	 eo6WkMiezW5EdxsN6G6vel9Inaw0TLEp+noWz8XLWppBMS78xQRAnJip24RMAqepcbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKwjrEtK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA717606A31A;
	Thu, 10 Dec 2026 00:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKwjrEtK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639441F00936;
	Thu, 10 Dec 2026 00:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796863809;
	bh=ivuNkWxgj5ktOGkqLd8PnVojP/3jHKIdYyJWrV2/wvk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bKwjrEtKSOO2cATiI6XQevjMpZfkW/J1DcGHxrtmVyc8rUZsb7tYcPl/57Dq2OAGB
	 RlkE0GlUx7TgYth7t9oRcd9/Wpkohlr7v3oSxykjh6jRBonqc3383QBITdK/Qlawm/
	 c0KWLIXGz+aaDlmxhoNijTc2UGrd6o3Zym8jceOpLLHZZB18AcZIKYcBS3nPKKBdID
	 UfDE9FAZUUNIcUyqCiaRx77JJXMp2L1EonsasSxFmH5LbBk+CUIrDeBRHXRxT2qzfD
	 O1lw42FMmglwgipYTBCIckRHjKqXGdcnjtJHG6q3uBJXtSzQqvWmAtgGV0HJlQB13b
	 thFlaOm8KN+iQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B2E380AA52;
	Thu, 10 Dec 2026 00:50:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v11 0/8] net: bcmgenet: support larger MTUs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686380815.2730711.17089795791102788092.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 00:50:08 +0000
References: <20261205-nb-genet-mtu-nn-v2-v11-0-57ae833f16fa@tipi-net.de>
In-Reply-To: <20261205-nb-genet-mtu-nn-v2-v11-0-57ae833f16fa@tipi-net.de>
To: Nicolai Buchwitz <nb@tipi-net.de>
Cc: opendmb@gmail.com, florian.fainelli@broadcom.com,
 bcm-kernel-feedback-list@broadcom.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 f.fainelli@gmail.com, willemb@google.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, pierremarinleclercq88@gmail.com,
 dave.stevenson@raspberrypi.com, justin.chen@broadcom.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 05 Dec 2026 13:08:42 +0100 you wrote:
> This is v11 of my genet series which adds larger MTU / jumbo packet support.
> 
> Larger MTU aka. jumbo frames are requested often by Raspberry Pi users, but
> the hardware has its quirks with larger frames. Dave Stevenson's PoC [1] had
> the receive side working, and thanks to Justin, who checked the RTL for what
> the hardware does with long frames, I could add the missing puzzle pieces.
> 
> [...]

Here is the summary with links:
  - [net-next,v11,1/8] net: bcmgenet: let the caller decide whether to start the PHY
    https://git.kernel.org/netdev/net-next/c/14e51781d47f
  - [net-next,v11,2/8] net: bcmgenet: allow a continuation descriptor without the alignment pad
    https://git.kernel.org/netdev/net-next/c/03886a55c812
  - [net-next,v11,3/8] net: bcmgenet: rename ENET_MAX_MTU_SIZE to ENET_MAX_FRAME_LEN
    https://git.kernel.org/netdev/net-next/c/d9a47b3f452d
  - [net-next,v11,4/8] net: bcmgenet: derive the receive buffer length from the MTU
    https://git.kernel.org/netdev/net-next/c/3116e49ba3ed
  - [net-next,v11,5/8] net: bcmgenet: split transmit frames at the packet ready threshold
    https://git.kernel.org/netdev/net-next/c/aa4b29ea0a3d
  - [net-next,v11,6/8] net: bcmgenet: build the DMA rings before giving up the running ones
    https://git.kernel.org/netdev/net-next/c/f1785ef087d9
  - [net-next,v11,7/8] net: bcmgenet: allow the MTU to be changed
    https://git.kernel.org/netdev/net-next/c/68859f49c599
  - [net-next,v11,8/8] net: bcmgenet: reassemble jumbo frames from status block fragments
    https://git.kernel.org/netdev/net-next/c/fee347c3d229

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


