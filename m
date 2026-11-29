Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974013;
	b=LPqOreOQI7oqTnlTF2Mh/nn+NImmaH2lMjEX5qNo6Xmz/l4d3tbFXGGfVWHk5by2k4LQ
	 OsCZijj0aVWkpb/QxTNV7Umkj14elhS0kez45M0jD47/WeikDosBqvdBhRvZxTTRz8zG1
	 C8tzDgKYYzQwZo09dNXnUgWh3UVuAHsYpoC3/VokSYPBFfifSSt5jqMP1Yc0TYdpU5y8I
	 9tGHmJo/FvqEjv3lzBU9nTG1b2iUXJIG7V+/XCLdv0ao8IYlNE8vFb2S2xD+qSX7ryMQe
	 wLjWY1yX010jpDGXeuxhoGEuClGDblOScyLR4S2bqP0dkbFWRkMh5dkEAyn+UQ8qBZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974013;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=CgLdydDS4he//JrCUn1vKQsgcKXOlK7VVcrbIr+yzs8=;
	b=bS8GkklfLbMpDpSppvMDXlWabu5d3nbJp7xqxdORjoU+fhJzsG+mHo1vZe3F3SI/vlAG
	 l42+8MiA8X7ehNHB6RjDCVvMfZ3TxtprG6WGMJsIfrDrZ06G6+a8K6TighsbjPyyz42B4
	 6E4gtTmnOUhaCWyu/mVMBqSxO7TIzdfop4YwGDYAFGnW/6BH+Jxx7h4rCJ4ar1oTK46un
	 M2dZEt08lP8P/wzZe39WVBwLGUVILzx0GToJkVaOAGo19udIBdZuL6Y496eqbd63Wyvzl
	 T5JnoMOCX2qpk/zzAFFZ6OKxcfaNVDxCcK6lFKKZI+ubkzU51e7r3jCxNruYcnCbqdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyVIv1BV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60E1606A31C;
	Sun, 29 Nov 2026 17:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyVIv1BV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B7941F00933;
	Sun, 29 Nov 2026 17:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795974012;
	bh=CgLdydDS4he//JrCUn1vKQsgcKXOlK7VVcrbIr+yzs8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XyVIv1BVnMoIxiYpOBWwWuFr27LxWMw1QEcNdQaD0ylpWP3M2eswNRT/kkV8UPUNl
	 pIDzpTQWxCR0VYqO//Uw3rODkRoEaC/R8D4Hay3b83qlF2hvVFV4mFRl5bSbcrcPeg
	 PgE1uS5egOXnvjQnB/GxHmjDMYMstRkY6KWdRDf0ksXsbTP+6VmgeaHwFbFjWLcJiN
	 Q3ueTZqel2SJnwe970Aedw/Gkc9FN+k35DPaFNMD9hgrDQluvSa8VnNyzNe7cLOHLp
	 JeDIEbd12I5xXynBFCZjx0mMrB36meGjnN1Hv5t9uofOnkWn7ZezaX4AcCeQjSwFCD
	 EqJRaGH6Nxk9w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 71853392B1FE;
	Sun, 29 Nov 2026 17:40:12 +0000 (UTC)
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
Subject: Re: [PATCH net-next v5 0/2] net: stmmac: Add RK3572 support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179597401099.2373400.6081340083448116083.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 17:40:10 +0000
References: <20261123-add-board-ok3572-c-net-v5-0-8ec9012b578f@qq.com>
In-Reply-To: <20261123-add-board-ok3572-c-net-v5-0-8ec9012b578f@qq.com>
To: Cunhao Lu <1579567540@qq.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, heiko@sntech.de, david.wu@rock-chips.com,
 alexandre.torgue@foss.st.com, peppe.cavallaro@st.com, joabreu@synopsys.com,
 maxime.chevallier@bootlin.com, mcoquelin.stm32@gmail.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 andrew@lunn.ch

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 11:07:26 +0800 you wrote:
> This is one of the subsystem submissions for RK3572 support.
> 
> This series adds the RK3572 GMAC bindings and support for both Ethernet
> controllers in the Rockchip stmmac glue driver. It provides RGMII and
> RMII mode and clock control, with MAC RGMII delays disabled.
> 
> The RK3572 SoC has eight CPU cores: two Cortex-A73 cores and six
> Cortex-A53 cores. It also integrates an Arm Mali-G310V2 MC1 GPU.
> The OK3572-C board provides two Gigabit Ethernet ports, three USB3 Type-A
> ports, a Type-C dual-role port, eMMC, microSD, and UART.
> 
> [...]

Here is the summary with links:
  - [net-next,v5,1/2] dt-bindings: net: rockchip-dwmac: Add RK3572
    https://git.kernel.org/netdev/net-next/c/1c901175bc48
  - [net-next,v5,2/2] net: stmmac: dwmac-rk: Add RK3572 support
    https://git.kernel.org/netdev/net-next/c/026158755435

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


