Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796616006;
	b=YfWEQuKxolwPLcndHkA93Xwcc0ay0fpLoX5FaRV6bwgij2auVey5YH03B9CA2mu3STIG
	 w5gRbk+1T3a/Nna6AGblSSnyE4va4wrIhv5hdNNJD/YBhhxwoS/rAB5axlA26RahdIs2L
	 vXgiR6jvwsCWlJsUlErCtCJLojEM/08HOqGdTDh9bYF2/miSzmKc6S3yLrfrhEnR/JX/5
	 KlOQDzhCdJ1rhfE5oI834d0DdCRNbZOY+L0c6i+IFcsP//UDpNn4tfN4y+vyYlbQc8kd9
	 L8g+50f96MWcsnmBmXfcljTrAb7daqO0ZSGi5yfGFJtJWg0WnovYtVIc58//4XsZoEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Bzm7LjQiMs9pmjV2bt0rpWsJBZXXPV9UhX4vmS9ZbxA=;
	b=cbJB0XWukHzeqI0/+FjYgToAk621IqSOH1CXKzwQZExsGkGR6jt4oZfV5IK+rJmDc6nu
	 t8E4HdWECgaq9D6Yd/kjXVTtNEtMsqAe6Za8lTFRNurHqwf5Szoligc67yZPWxwZyMid2
	 J5CcrECKuD8AFbx3P1jaZUdgXSGUuYtoRND/7h2YefTkL1eKZcTNu3rwguQMZ7/1BxpRJ
	 4Pnqa5IL4+wcOBUioAiG252/tyUW3Nzs+8f9jaME1JAQZRQ2+Kg09oZQGw4eWqIJCyEp3
	 pQgSPW85fOL9ZObRYmu9ev7zTO5Qeb8ph2hLnigD67/M4slSWGp/CzO6olgq92ef+hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIvANntj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBD5606A31D;
	Mon,  7 Dec 2026 04:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIvANntj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6CF81F00A1A;
	Mon,  7 Dec 2026 04:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796616006;
	bh=Bzm7LjQiMs9pmjV2bt0rpWsJBZXXPV9UhX4vmS9ZbxA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eIvANntjDQcjNS+S35THwrZfwI02siEWFnGjQdaDHN3Lke8kRdRtdUSX1VbjCxhGx
	 QIhYQbikZdopF6+zpcB5QACDNkpdPUaozRlAEhN4nF62Xkry0eSwS7vpeAl52y4P/b
	 BF03rrOE48wjKQ/BZcz2e97eK9T00+NZKfh9TY50eJz2cmVTnKhDI86ldpqiDtQ9Fy
	 Kqs94ogK0LRZy5Q5ClDJqlhGH6IHHoc0gEehav8oyYgfVFvv3cTWA6zZHLZrlp2DKG
	 ovJqiCdkWRCyyvnlshU3syfSqzxq8ffD1aVsXb6dGCQ3kjrduGY6rVhaAk9/JZqEsr
	 qqE4YX6uXud2g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A183808236;
	Mon,  7 Dec 2026 04:00:06 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 1/2] net: phy: motorcomm: add
 led_brightness_set
 for YT8521
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179661600519.3378009.14793482435600853194.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 04:00:05 +0000
References: <20261130100001.3346131-1-amadeus@jmu.edu.cn>
In-Reply-To: <20261130100001.3346131-1-amadeus@jmu.edu.cn>
To: Chukun Pan <amadeus@jmu.edu.cn>
Cc: Frank.Sae@motor-comm.com, andrew@lunn.ch, pabeni@redhat.com,
 kuba@kernel.org, edumazet@kernel.org, davem@davemloft.net,
 hkallweit1@gmail.com, linux-kernel@vger.kernel.org, netdev@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 18:00:00 +0800 you wrote:
> Add support for manual brightness setting on YT8521/YT8531 PHY.
> Switching to the netdev trigger will disable led forced mode.
> Testing with netdev and heartbeat on the Radxa E20C (YT8531).
> 
> Signed-off-by: Chukun Pan <amadeus@jmu.edu.cn>
> ---
> Changes in v3:
>   Use GENMASK() to describe the FORCE_MODE field
> Changes in v2:
>   Fix macro definition location
>   Add missing checks for using ytphy_read_ext()
>   Clear force led status in led_hw_control_set()
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/2] net: phy: motorcomm: add led_brightness_set for YT8521
    https://git.kernel.org/netdev/net-next/c/6c90507b3daa
  - [net-next,v3,2/2] net: phy: motorcomm: add missing trigger link for YT8521
    https://git.kernel.org/netdev/net-next/c/fc7d78507804

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


