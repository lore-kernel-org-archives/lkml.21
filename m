Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543616;
	b=UF9spREC5XGfaSpXL8CCh7DO6m7PeubLM1gdrjbsRzcnvc18eZxWK17aD3IqrWS5m+oF
	 MAKr5O08Yh2EDG+ylDL36oGi6byMyqbcBV8N4CUncrPnoIwGHXtqugte8YKcYmP075G/z
	 1neclyT16sd6szjViAmI8pOsHj0FYbl5958Ye4zy8bqsuKBiXQUgaiuT7doeK3x1DB2BJ
	 P1p6hOCJwvxHVYP3lu+m4g2ix/APZ45As5eCW2vCCCOpa7l3LJ/up1LWcWELa1yQihKWl
	 7urafsE/oaAnjwv2bYc9e4qB2vjeInGou0qRmFmMEC+EIyNqSkhpxWthOZ+agxqN+gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543616;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0jYsNOc4MKqt/O8onL4rmUc+sdDs8BmoPc+Vi+25lAM=;
	b=ci6t+Pb6OZcw09/9lfzlcFOH4nl8QOf87MfD9K//Wy7ry43a0jxrxlgtCJoxtHr3YuzL
	 efGz+RQGL4N1hmvuO0oeFok88YNMd6TMcNFn98opgr7VhOFd+bnBuKb7vImiw8/NGidTZ
	 5o2tGUKvdgMmwgqp48yQaS6y8h8ucPKjBENMcpeoLKANlHNoF/E9ngjD3yVCRc5Q7jKnr
	 gHVAfKWWlVZPh00GDd+g9KDNvfE9w9ZN402rWD3shCDQl9ltKcTj/lOWGY3cv+WlQa8KM
	 xNSGfuY1aUVPEtKkPl/HdnnFHC+d7F67kmnmdvrv2q78RkUK/edt0yQkOdqEpkQgFog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L81UtuSP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F24E606A6A2;
	Thu, 17 Dec 2026 21:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L81UtuSP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008141F000DA;
	Thu, 17 Dec 2026 21:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543616;
	bh=0jYsNOc4MKqt/O8onL4rmUc+sdDs8BmoPc+Vi+25lAM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=L81UtuSPo53NfJehsKi9M+7NAEBMu8j0K2KIMFsycXVvgsCuJ36WjN+3N/kBF6xg5
	 3jG8tr6/sXR+8ySG0O/bqBavItO82YGx/bWZlWMIYvdyd1klYtfR2HqgUEwBhbAOCi
	 3H4QaPVZNFyKZ5YuWHL0U7jSAZioHQKbw+Bp9zwZmu4rhPIw4dCAgCncApPPmKcEfr
	 WDYhMtWsfzTIZ8nG58u3DYtLzExasCOSAxz7j+aT4OHdBQJP2PiXckIbRUqaL1rM9n
	 fdwK3oWJ8JPj7zaS5af3sbKVjCwgHvOVH8qqL9dGFyGz19zhu2jAxI3+slpwc1c005
	 7WLFaYeJlTGHQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C74380823D;
	Thu, 17 Dec 2026 21:40:15 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dsa: microchip: Correct the text encoding of the
 apostrophe
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179754361448.728182.1962652712480012967.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 21:40:14 +0000
References: <20261211025027.12754-1-Tristram.Ha@microchip.com>
In-Reply-To: <20261211025027.12754-1-Tristram.Ha@microchip.com>
To:  <Tristram.Ha@microchip.com>
Cc: woojung.huh@microchip.com, o.rempel@pengutronix.de, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, tristram.ha@microchip.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 18:50:27 -0800 you wrote:
> From: Tristram Ha <tristram.ha@microchip.com>
> 
> This is a cosmetic change.  The apostrophe is not encoded in regular
> ASCII code and so sometimes a warning is given about the type of file.
> 
> Fixes: 9afaf0eec2ab ("net: dsa: microchip: Refactor MDIO handling for side MDIO access")
> Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: microchip: Correct the text encoding of the apostrophe
    https://git.kernel.org/netdev/net-next/c/228431f2cdc8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


