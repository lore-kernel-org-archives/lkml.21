Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729610;
	b=aONf+Dke/9RgVTH+8W6ZuyDWx9x9Zf0eFoDupY8gVzUEOuu58dYB2ghqCWdvpRFLFurI
	 xVZUahf5lmFOtg+FUs01FgPmL9jkRbyd6z/aNIS2XDx/E1LeJh6cHywW2gCUGDlWQNcq4
	 N+s7ISac9SVtpyjtv3mpzQkHj4BMGSmDNZkgqoHIE7WIsf6khlCK2LSIc07OGHUh25oQm
	 xrCJbblPuAEN63s17NdvZVA+vWtZdpIO8p9tq27SB7mNKSlA50RP6LK67AppjnrcxMW7L
	 a2iqzOOXeKfKaC+1KSSQkcfbCAiRuXTbXgplnLe6dctnxM3ADv1H4GMUfJ9A3X/W6FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729610;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wZ4DC38O9s+inAqW3sEFpphnGiv2krvz8CwtN0v/3SU=;
	b=xZcaUI3TxI23AISB27MCiTHZlpmCmIuP4BbHbU2fPB/GnuiRvx5zqvDbrCxvtXdS4iTw
	 oiAi4N60AtO1giceK5oNxi8QGN2GFMB3F6yEqOmuZwwqQPZ7eowXvmyGeFDqSCOx3zUwS
	 0CLhRIuOAKGUw/21TpCagasqCDHVQqQj/LjdDdsRLZ7c0cs3N0r1vaCEb0/1WLN/CMvGW
	 PgyXRu0KEBcNdfUtSqiVK874rRadMGM3Pkib6zVl+0kfT/v9AruQjYVb6caAcjkeFt9sW
	 VWLUO3Nfo6Ej3Z335wBmJgV8gk6JpAb2j63sKZC64l5zNwJo9wQpWqIbSnedXnxFf9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Afydx338;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E49606A32F;
	Sun, 20 Dec 2026 01:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Afydx338
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DB471F000D9;
	Sun, 20 Dec 2026 01:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729610;
	bh=wZ4DC38O9s+inAqW3sEFpphnGiv2krvz8CwtN0v/3SU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Afydx338bEyvd1sWzjT3qLztu3+edurrH6ezfmAYqprO0FQYylus5WEp5tGEoXGSg
	 hD2/50SajjzbUNXYWplLGmu8n5JDQzZOxaYB53o19tofn7Z5Oh0PMaSAfWcZjkoS6i
	 cyVaT2jKT/uVpbTDJyPpbzk40onEHph4exC0RasZrvZvK+R5tkTgV23QGYkSQdbwDl
	 /Tj6jWpwFkMgJ1Q0w98A3c2ROG9/bbNASk8K8a7/whcQdbzKvVl+V/jwWUad1aOlMf
	 d6P9Wx+wvR85tZ/ysPIeeNV8yJ1SFX2oA99mFSRw6EL4wl8kalj+7odZ8IXqs7j7VT
	 jN1Ps+DyOOLOA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32BFC39D5FDB;
	Sun, 20 Dec 2026 01:20:10 +0000 (UTC)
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
Subject: Re: [PATCH net-next v5] net: dsa: b53: mirror CPU-bound frames to
 port
 5 when port 8 is unused
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179772960868.2558470.14529921062460985458.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 01:20:08 +0000
References: <20261216-b53-bpdu-mirror-v5-1-16f673c331fa@telaak.dev>
In-Reply-To: <20261216-b53-bpdu-mirror-v5-1-16f673c331fa@telaak.dev>
To: Joseph Telaak <joseph@telaak.dev>
Cc: florian.fainelli@broadcom.com, jonas.gorski@gmail.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, f.fainelli@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 02:21:58 -0500 you wrote:
> With port 5 as the CPU port and Broadcom tags, b53_brcm_hdr_setup() puts
> the switch in dual-IMP mode, in which frames for the CPU from the user
> ports still go to port 8: BPDUs, the IGMP/MLD copies
> b53_enable_mcast_snooping() enables, and most traffic of standalone
> ports. On an external switch whose port 8 is not connected these are
> lost, so STP never sees its peers and a loop between two user ports
> takes the host off the network.
> 
> [...]

Here is the summary with links:
  - [net-next,v5] net: dsa: b53: mirror CPU-bound frames to port 5 when port 8 is unused
    https://git.kernel.org/netdev/net-next/c/88c9578b625e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


