Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507606;
	b=my8RYsHVNGC1hrT3zFG2QELjcwP9VmTgr9m0g8KmUPqpQlmO0udNuweOxRfCxiXOnIO7
	 sozRAHkHmm0c7tE01zAx97SD+y+zYxdg5Wls2lAqFMIGAyI1jCZKNwGPXyGsTO2crP9HZ
	 Sh5IDZM4O+ETY47psKIokTWgphw0MSqxFoTS/d5PKhq+pQbzl6sSKoJ2aaGYSjxQjAXAI
	 bhbDnZC4DiKNrgNn0iWzxU1jJePl/zJoIsFzczBLjSKo3p6xMyjfvVdgmz/HCgEwFTLlS
	 MxtVP1DBEpjL/8IPfB0OO/hgEH1tpAm4mI9CxBzoyr8MVUikzBKihaoG4nxW5n00UbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=VFL2DajZx0//sUZj7Zm//+5EYfFTSLdCtBiLHYwGGRM=;
	b=QiCdWTX1WyVsJP1QfIXyqPJItxpd6s430VcyEaMSrbFk8qdakUM322K1CCMfsuBFbk6p
	 XnQPyD35jvS0VfJlUYL4KQjmJ/LMtxwCJ+UkUEQ89ZAjzcPDd8CMgw8//RdVcSUTxTxUO
	 /96iKEdmQY80AhP+2oh9QfBXck1keZ0dixo+6vk47afYJxNNxd9q3mHD5cbntnKpyedZd
	 xCQIbZPTUnjUTmrAIf7mn9s0OsLLoS1pYq4ZuqPxk7iwH6xcjt0j7wPmO6rQUTWlywvkP
	 HHI+Dm+wCpPg34Sl5BTzXsc33v855/WU+7HImbtoE+mCuszGxLfLTEOtgcSbglJIhXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7mxeN4N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED2D9606A31D;
	Thu, 17 Dec 2026 11:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7mxeN4N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4571F01565;
	Thu, 17 Dec 2026 11:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507605;
	bh=VFL2DajZx0//sUZj7Zm//+5EYfFTSLdCtBiLHYwGGRM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=g7mxeN4Nj5N2RcheN6jiSo/neFWb4KlOHVao71ryLNMpqospYTFdpDSRZFeBfo8in
	 Jyscio3/K3hmSPgsXsFIED/cTVkooBtkzgb4TlOoAQbQTV3Fsi1QoLOpxpG9nm1IkR
	 D9uSPRNYfJEz/LVTPzUmNoGemvOHN1lSo7qr26RohvNPhNwY9BhguWP5P44rRj7qBh
	 uWYREwqIlyz6gZJXYkDBbW4svAtgs8CBG82FL0LTipq8a9lPJvrvf1pWxoYteT5f4i
	 XcIvRRh2v4F1KpHPCMsQXc5xvdheazIv15I97Xf4dBVpyIHHMxZcDufQrDvu90vCIb
	 /SUAgQnqmAhrA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7DEB5380A97D;
	Thu, 17 Dec 2026 11:40:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179750760411.2339117.14851385347463605250.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 11:40:04 +0000
References: <179696477524.2232737.1081229942572447236@gmail.com>
In-Reply-To: <179696477524.2232737.1081229942572447236@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 daniel@makrotopia.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri, 11 Dec 2026 04:52:55 +0000 you wrote:
> mtk_add_mac() allocates a net_device and returns -EPROBE_DEFER from
> of_get_ethdev_address() without freeing it, unlike its other error exits,
> which go through the free_netdev label. In addition, mtk_probe() jumps to
> err_deinit_hw when mtk_add_mac() fails, which is below err_free_dev, so
> the net_devices of MACs added by earlier loop iterations are never freed.
> This happens on every probe deferral, for example when the nvmem cell
> with the MAC address is not ready yet.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: ethernet: mtk_eth_soc: Free netdevs when mtk_add_mac() fails
    https://git.kernel.org/netdev/net-next/c/4b307e743f96

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


