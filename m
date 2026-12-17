Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472208;
	b=kA5iDsPVxIDRUGCQj2l+oQSBPRG3MkdU6bPSKcVLTQjG9bAssjE386kuUz0uk3tmK7Zk
	 MQUtjUNDR8GqtT/1ScxpesL09ktWJMmt4pkELxVzBpnKsEIfcOh8fagNsfF0atS1hxk8z
	 kSCcwrYuOK8INRwvscHOsciMUcJ8XTsl/fUMnr8TVMNxUrXsLie8akVESKxLwZgyzJJWP
	 IIkoTM8OWP9id4asQRSUIq6NzoLIcwy160fBrVV5/0Gh8/w12JNOjk4ZG1oWIEJS9vSYo
	 TsvT0+D/NstbBmcUrf6+NYtfLMBIuul6dh8x4/+OCRbFb5+hZDZqyL/6FML/oFgs9sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=VX+nqSkkFY73ZX9VODmAIld8t7HP3J6lVRNMRlAWZJE=;
	b=Yvoll8kByPCgZRE1VPY0lqaReg8cNzAiKLWBKdGOlWkwiqqyF/INBwnXlFdN7ZZiwP9w
	 +qpJAFyQn4+shcS+9IJQq6vwGCJ3Xcw0LYalXZJg/YliSdCxaU1Ky+ONqXdijECaS6AtM
	 gRCOb2GrP+5rb5+zRLWitQ7ZFCc7YKwkhdO1cZqI8fXjxx40eZWkED+n5q+9SyDCC4MaZ
	 iyhGY/g3QO0h/lH1znw4b/qyrUaLU0UZU/ceXwRHmROkyYYc6+wJmyFHqmmpqR1uOnqpi
	 2ZU3ZCuVhQD2PelsTMU6XDnrKJzgWPaJcjBTP1/0TswrYXfOoFQdmETZyptPBMWWFzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEvbI6a8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDB4606A329;
	Thu, 17 Dec 2026 01:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEvbI6a8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A18711F01564;
	Thu, 17 Dec 2026 01:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472208;
	bh=VX+nqSkkFY73ZX9VODmAIld8t7HP3J6lVRNMRlAWZJE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SEvbI6a863S3r7aNZxMUnTAsiN27OYYJIdoMqqg5CfYceeS9AFqm7Qs5vmkJrInmX
	 z+eqFcJZuIta6vjSM/UXqVJROWUXzgWcamFZTnx0cKK4s9uIKrNuEtEgDFapx//lxK
	 EQHZyWXPAGT94DP4gLZvWnNposEqbezGt5/j6aG3ej+uR/mhyr6yhYIDG59rNQkyS7
	 ECnZ/ZqGlIguKQVfyFfxcjXEK8c5zSgIn2kROAQE8SqB9QXePzlVN5BsuJfVAdOEpd
	 Z7veZ8qYA8QkffcmgFOVBSEU1ASxJZVRWxdn7metjTtvrtL78K3nQ2zr6FiiYY1BDH
	 HZCBqRIdO6xEg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A3B3808236;
	Thu, 17 Dec 2026 01:50:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next 00/13] net: ethernet: mtk_eth_soc: add support
 for
 RT3883 and related SoCs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747220714.2053709.18144025672235692283.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 01:50:07 +0000
References: <20261205172152.3142989-1-hjf3108@gmail.com>
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun,  6 Dec 2026 01:21:39 +0800 you wrote:
> Adds support for RT3883 and related families to mtk_eth_soc. It is
> similar enough to MT7628 that it can be added alongside the branches for
> MT7628.
> 
> Tested on ASUS RT-N56U, RT3662F, an RT3883 family chip.
> 
> Not tested on the other chips added in the patch series, those patches
> are RFT. If there are no testers for this,
> I will remove it in later revisions.
> 
> [...]

Here is the summary with links:
  - [net-next,01/13] net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring setup
    https://git.kernel.org/netdev/net-next/c/cbfa75455e9b
  - [net-next,02/13] net: ethernet: mtk_eth_soc: move PDMA TX ring registers to the register map
    (no matching commit)
  - [net-next,03/13] net: ethernet: mtk_eth_soc: add a per-SoC TX done interrupt mask
    (no matching commit)
  - [net-next,04/13] net: ethernet: mtk_eth_soc: complete PDMA TX on the right MAC
    (no matching commit)
  - [net-next,05/13] dt-bindings: net: mediatek,net: fix the ralink,rt5350-eth constraints
    (no matching commit)
  - [net-next,06/13] dt-bindings: net: mediatek,net: add ralink,rt3883-eth
    (no matching commit)
  - [net-next,07/13] net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks
    (no matching commit)
  - [net-next,08/13] net: ethernet: mtk_eth_soc: add RT3883 support
    (no matching commit)
  - [net-next,09/13] net: ethernet: mtk_eth_soc: allow building for RT5350
    (no matching commit)
  - [net-next,10/13] dt-bindings: net: mediatek,net: add ralink,rt2880-eth
    (no matching commit)
  - [net-next,11/13] net: ethernet: mtk_eth_soc: add RT2880 support
    (no matching commit)
  - [net-next,12/13] dt-bindings: net: mediatek,net: add ralink,rt3050-eth
    (no matching commit)
  - [net-next,13/13] net: ethernet: mtk_eth_soc: add RT305x support
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


