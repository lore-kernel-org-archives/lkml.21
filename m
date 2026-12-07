Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640007;
	b=RyeTBfkXYneY12E4bbKey2LV5JcqUsJrPNfgVvEep0P4/NS9slN/lB3W1EColj/dsz9g
	 pYZIkt8kRd3QIavB3mV0JUGEMXIorg2+GqWwEX8PDdDFSISlfybrJ5J7QsP/lbunpeIYe
	 74zp1l1amdCrl4NKD0o0Z8FF9evt6MWgJxwN4uGLKyh7vbT8jrKjSwnaSuHDEG0uOgXQZ
	 sQkfQfRx4pCosI7N1iTVY5bvdx3oC4SkIwu2kwyc62vkgZcQJcHBF2IY9DJfTykIMp12M
	 YWskWkQVTdq9Pb7njRYOWhsRb+sJVQjtWNDz3vOnCa5t1fvV9SFEVvT97Ho1scgam1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jNfY7VmFUT1KVbPVr7mbaajaERQ3rZmVJ9xjh5UOcvQ=;
	b=HIfyfiAMbUG5Aiz7RbsomhTAPWyBntIKYxNk2lQJrNXoaLDIQTwUchHwVjjQ5d1QPNPs
	 ZC74QRAqYcxEAX1gcWneR+GfgtQeuXDlVBDLPP3szNnNmillA7muaO5MeUyCKxT13sFNp
	 pd5yI/QEBG2reXrvT79dH6O28VAQ5vHs2Pcn/wbcf2f5CW9rs2V7gna9qquf9/+J9LbBq
	 CKw5skv5vTBg84XPhLOT0h1K+EvgwcNShgQrNHyIQ+53EsZPe/AhIu8WEHt20SytB++ou
	 be9nroPLvP2UgeFbJ3epFCSB3hIV614eFLzGWfcDtma4cRQLqz5fXB2p4xd+dKO1heQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTb0l5pF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8FD606A335;
	Mon,  7 Dec 2026 10:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTb0l5pF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633FE1F00A07;
	Mon,  7 Dec 2026 10:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640007;
	bh=jNfY7VmFUT1KVbPVr7mbaajaERQ3rZmVJ9xjh5UOcvQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bTb0l5pF9KgF2dkPlTzSrE5HU4XiluGmuW7O/FnPoi46wnIL+8GFFQ3rlJRuJPZYL
	 xhorBEjCqogZ5qQBP1+aOj8jpZD4f1FQBXYF3K1MJmrpgZqTMoFOjPejqSxso4SG1W
	 c9rbZ5wnHkQGIy3eW1dhK1Nz7s46BQzYTNNihm/0KOEPrOEQwxRsqZZzO/MH5YTWf/
	 HjLGfA+gYVwONgGuj4Fhzu/y1fdweFaRNY7muTVcaDIWAz5rNJz+H3EMAY3VQ9pP+n
	 OvXAn6LJfO1xC2c/4O9pp2tdUY8ym3evHZ+/q42JBmR50++XIwXNqaSxeSTZ0s74Vf
	 eVDxs6X9A2lEQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A993808236;
	Mon,  7 Dec 2026 10:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net-next 0/5] net: ethernet: ti: am65-cpsw: Add
 10GBASE-R/XFI support for J784S4
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179664000615.3564770.4703499822737357825.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 10:40:06 +0000
References: 
 <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
In-Reply-To: 
 <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
To: Leonardo Costa <leoreis.costa@gmail.com>
Cc: vkoul@kernel.org, rogerq@kernel.org, neil.armstrong@linaro.org,
 mani@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk, c-vankar@ti.com, s-vadapalli@ti.com,
 nora.schiffer@ew.tq-group.com, matheus.barbosa@toradex.com,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, leonardo.costa@toradex.com

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 30 Nov 2026 08:02:42 -0300 you wrote:
> This patch series adds support for the 10GBASE-R network protocol over
> XFI for the TI J784S4 SoC family. The J784S4 has a CPSW9G with support
> for USXGMII/XFI on ports 1 and 2.
> 
> The patches introduce the following changes:
> 
>  - Patch 1: Make phy-gmii-sel accept 10GBASE-R using the shared
>    USXGMII/XFI encoding, and enable it for J784S4.
> 
> [...]

Here is the summary with links:
  - [net-next,1/5] phy: ti: gmii-sel: Add 10GBASE-R mode for J784S4
    https://git.kernel.org/netdev/net-next/c/1182ca9352bf
  - [net-next,2/5] net: ethernet: ti: am65-cpsw: advertise asymmetric pause support
    https://git.kernel.org/netdev/net-next/c/b2f020d7d7b9
  - [net-next,3/5] net: ethernet: ti: am65-cpsw: Add 10GBASE-R support
    https://git.kernel.org/netdev/net-next/c/cf21641edfa8
  - [net-next,4/5] net: ethernet: ti: am65-cpsw: Add PCS for 10GBASE-R ports
    https://git.kernel.org/netdev/net-next/c/ce4a0fb3b210
  - [net-next,5/5] net: ethernet: ti: am65-cpsw: Enable 10GBASE-R/XFI mode for J784S4 CPSW9G
    https://git.kernel.org/netdev/net-next/c/f1960285c9f7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


