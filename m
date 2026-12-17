Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472207;
	b=5UTk48U9955A21f5sGi9FTfKe1M6sycUS2haeZ9+nojQrqLjHeF6KwPTqfOhO8956TZP
	 uZp1//nDJylQ0tCG37iEPvIe7LS5nlicaKaDarsvTY3MqzgUWR8Vm1GyTbiPnvmOPUKGD
	 qmnx2/J4w7Mb40mxLIDKvxb7BiU0ZfmWtEMLCSSn8O4/k6XE+mdxiajcikK0xqcCv8rZ5
	 LMvn/Yvmzrgw6GT3A+QL2o8XmOzNLaeHhV/TUBBSV9oxPXqSpId2I/+wamCUk5fW4NImd
	 b3ux/1QhAXc1oaJ9zu4YeLK+FE1KY0oj7RUatfZdhXmMxuvqdtcFPVlY+DM9+Bl8CvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dcVs/CiyeqQT59o85UmrpqZBfsNH3sw0BdkszcGYxn0=;
	b=t4nVsLRp1N+cJaWjGTQ6bd9Yd1g/5oRi0berUJG9a3yuRaQRTnnubK9Of2pxYqk2O3wD
	 GkZOKQDmqhzbORVD0SPVSipd3njQI3o1Nkhnj26NLU7W89x4QGaX2/W7o9GKqUc7QCYzt
	 QnS/61Dy6YMjpl6Z4ZAaOwIgQZydIii8ap9xNKjzV1X4X5Ljw3ixIlt+Z+WuuL7GNtV/+
	 4AY5vRheBw9OwB5OA/MkLtX8A2b1fjLMeQEpie2fPS9injjjDOBcqdLGZ1L+ECe81qEMQ
	 yYxx0vRMvFIX8MI+nhTRC1bS7teWqCmzrZEikW56TtEYKPAAbpNHj5NdaAFFHjJE8yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOFwm9SF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A702C606A31D;
	Thu, 17 Dec 2026 01:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOFwm9SF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B041F00936;
	Thu, 17 Dec 2026 01:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472207;
	bh=dcVs/CiyeqQT59o85UmrpqZBfsNH3sw0BdkszcGYxn0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JOFwm9SFM1LUPavD9NWaNgsVNsTtJhwfyXKyWL66hNiBkYxrofQPv6WCPpdImaAqy
	 gF42MUpCWdviN/wtAoFHxc5Kcla21JC/vC9yWmlcM3LYf94i/SEkwEPIlLnFh3i36F
	 Jy73A5DDUIc4uxEQdu2KAI1NpWSLK0efVOZ6jzNSiCyDNsnZBEImWLnnn3uzBiubju
	 e+lwJukR4WZeW0vtejX1rSeeI3OvZTyd8I+PTeC9haFB1xp+dnPapMqN/H9YvAX8So
	 5UPeFCjk0OVWr0Z1Ey7dg2SnjTuj7ZfYku6h6yK1X/CK0ya36AoU967aZZ9xE8ad5P
	 /+pREWl/TzcBA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA4A3808236;
	Thu, 17 Dec 2026 01:50:07 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/3] net: ethernet: mtk_eth_soc: fix PDMA transmit
 DMA bookkeeping
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747220590.2053709.9737703938156724603.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 01:50:05 +0000
References: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
In-Reply-To: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: netdev@vger.kernel.org, nbd@nbd.name, lorenzo@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, sr@denx.de,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, hjf3108@gmail.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 09 Dec 2026 15:31:29 +0000 you wrote:
> PDMA packs two buffers in one TX descriptor and completes descriptors
> one at a time. Keep the skb until its last descriptor completes, match
> each unmap with its original mapping and clear the saved lengths on
> completion. The mapping-error unwind in the first patch is shared with
> QDMA.
> 
> The third patch resets the software TX completion index when allocating
> a PDMA ring. This lets the poll loop reclaim buffers from slot zero
> after the interface is reopened.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/3] net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
    https://git.kernel.org/netdev/net-next/c/26141876f3e1
  - [net,v2,2/3] net: ethernet: mtk_eth_soc: do not unmap completed PDMA TX buffers twice
    https://git.kernel.org/netdev/net-next/c/7da4b10260b8
  - [net,v2,3/3] net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring setup
    https://git.kernel.org/netdev/net-next/c/cbfa75455e9b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


