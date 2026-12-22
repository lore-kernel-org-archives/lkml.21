Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979209;
	b=bZJQNx4Px7RquZ1M3n9pdmoLYwOTPoz9PB002+TolVzNXDiLKdqnAgsyBGK/3I6nFfOe
	 3+TItUP/zwRXcA+LZCJMxQdAPLGU7W7uCRxVl5n4pG1gAwrU7s6cRwmo84rDb6beH2YM8
	 NA6oODH797HIwUKtWmDcPUEdrfKL8at1LHAW2pdtbveyPzwFtcSUcLx/ya5YZcRn2YFJ+
	 2wSzYCCM9dXb0eotSAEVslo7pj07pWPvPtFD7KxEKptQHTM9Orbz5AEn2P9zvUwH7Sr6Z
	 OLh1F+FaNF2yzQlqt+6wnj/V7yLW+AW1l/KFX/Uy7o2OeFAUJEo++WPA3Ho2GWlkVsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Nk02FnzGaTFFf0EUwknUALynOv9wp2Nex0mNMovpsVw=;
	b=F51ItBjh+6eFACDuIlZTq+2QZPEtTVfOf1cjTiQLD81xsIKHjtKNnjqOdeG0f2xz5yFw
	 4b0BfJCCRdqeG2CrePC87RtPvXcSmmIsuW664Fouo+l+Lddijl7ZMdXfJYOYsSQOp1s/k
	 buKutc78PDxC2ZzxGC9JFDC/7aE1VtfRhS6g3yR0A542AOd6y5F55E2l00hD6cupX1lx9
	 VSmoIvFVrkMjzzau2Y5Fce6pBTpmJ4/rHzA3MKnkNKSmpIgJoerUGAohjLWDIOh2DQnWR
	 izpIxw84kaEsh+IhkP+R4BcWGBZjo8bVvwza7zJfed2m4k2mqsYkMc2dveDzG+VIjQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZthlXzRm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238FA606A689;
	Tue, 22 Dec 2026 22:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZthlXzRm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25EA1F000D9;
	Tue, 22 Dec 2026 22:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797979209;
	bh=Nk02FnzGaTFFf0EUwknUALynOv9wp2Nex0mNMovpsVw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZthlXzRmcum7IBn548fCJLHRJEkB5EvTzjALxWpmIxfmb1mHlGgX4tlmkfPyteO/R
	 iCsJdkzOLkM+X8MUH95HJ1rA5vzvCi971aXh8bDRrxGSb8TZPz3+DNDAgApTPw9unb
	 8umkHH/X1EMe6tgGFjvzRTHcdi926VixjoXCzXAi5nh1SSaqfFo3j1u3V5P6bexdJk
	 OkkVFKXyqfvrSjyseK9UNZMCw4Mz/Zr+nAuEA+oVFOslMkQkTk0FyH/odiSqv9vBH+
	 rHz97z1CONbzegBYw/X7byM1PuVx01PM/eDBDOiD4jk920o6OFuiodJWTDCnDRLBDX
	 jToK44v9wB6Ew==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D5F3808236;
	Tue, 22 Dec 2026 22:40:08 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dsa: mt7530: refresh port isolation when joining
 a bridge
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797920750.1323545.8970761003699350866.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 22:40:07 +0000
References: <20261215-mt7530-isolation-v1-1-d7a116ad41fc@gmail.com>
In-Reply-To: <20261215-mt7530-isolation-v1-1-d7a116ad41fc@gmail.com>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: chester.a.unal@arinc9.com, daniel@makrotopia.org, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, arinc.unal@arinc9.com,
 wojciech.drewek@intel.com, mschiffer@universe-factory.net,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 15 Dec 2026 13:20:57 +0000 you wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
> 
> After two isolated ports leave a bridge, their cached isolation
> flags survive. Enslaving them again with default bridge port flags
> still leaves each peer out of the other's forwarding matrix. DSA
> does not include BR_ISOLATED in the flags it inherits or clears.
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: mt7530: refresh port isolation when joining a bridge
    https://git.kernel.org/netdev/net/c/533fe0736cb2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


