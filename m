Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588806;
	b=5OLDjE8nhSiBMdP0AvXtNlY7tJb1tUcEfuFfcSIC1KCyamwZsqy0TNwj3rmrFgNxjqUO
	 wXupaZesIJCTtakGoGfYcZQ+RajX0iZ9RfbJXYMxdRcoi7RNSXPrM+mK2AkEbcO7plJ4M
	 035d0FmwIQbuZQCFF1QoeBb5mGbAr/SwoDCegCo5q60zBFj+AJlzaMH+kK9hnh+LkhjEx
	 RjJE8mUwxtYU4FuULCkNa+eoN/sCTuYTh39EX4c51WalhS03JaV3NGj/Fgr+YdffkRgfS
	 YFJWVV/zpltRR9FfKY/D4NGoPktTCxJGggjLxb5DwvPARkkeCXGoAEv3qO2z45XqzmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jbpmzgo3rB3704qDOSKtVG/Qyy1bYDKWzbvC9dl7/PY=;
	b=U67Ehld6UK5l2aBYPzMgdnlsxJMtndHPtnvZ43ErBpZm5uv88+Bua2P8xKAo8oEJ2492
	 6iDlLVmwWjO5JIstQoLNB6UjO7SNsYXlF40mcGHVL2ysZcNyrtrbjjEH7eV49uYdUwfGV
	 TLpmrdIPO0oMXTyTTICLWBS9By7f5Ie89qxfp3MGjH3/iKvx9EpO7nNDe5+LW9pKCor4B
	 hjFsPkcjFGJK7uqAT9eLICbQIAUk7Jjj4B7lH/tTs8pJbFV4rRkfAfWQc5q23wbQUyhqq
	 7ZbE/bG4W9DjqagNO1nRjDlMlkTfVbQ1Smc9zMNLChvQ1yhVIpuUZi9aMh26RXLkYbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Puf+4+IE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04CF606A31F;
	Wed, 30 Dec 2026 00:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Puf+4+IE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52EB81F000DA;
	Wed, 30 Dec 2026 00:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588806;
	bh=jbpmzgo3rB3704qDOSKtVG/Qyy1bYDKWzbvC9dl7/PY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Puf+4+IEaUYqaYELJA/LaqC1LfyBJekhZ8WtK0TiTzIWfQqNV9o0sLX6JukneL4q9
	 t0PK7LOWs0rZjoDDwdZ1kYC23q93Qj7PIlyCPrsmbXP7k3vOwukk0qvVxureT97lv+
	 XQ2PYsSNLGa6NSuq9+SXJ83kXwxOv2tgUwWqhyzvpGJtnCqtwBX/jzZacnZUSvqGic
	 8EDZCvxCRlZIXMpPVqauQGjCeBba7Idn/sKRlO6H9+71S1CzYoL7u/Nb07Q25c+WUQ
	 BfDFsipdCMCYLzlZNicMnGK8gwcZd6FGvFYBPGPrs0pKXGWY7WCZe64EQ8m9bpEzMN
	 y+2B3f1eXpIKQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3E5ED380820F;
	Wed, 30 Dec 2026 00:00:06 +0000 (UTC)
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
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated
 pause
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179858880479.3119586.18398048236598304679.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 00:00:04 +0000
References: <20261220104733.891104-1-william@wkennington.com>
In-Reply-To: <20261220104733.891104-1-william@wkennington.com>
To: William A. Kennington III <william@wkennington.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 joel@jms.id.au, andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 20 Dec 2026 10:47:33 +0000 you wrote:
> ftgmac100_adjust_link() derives rx_pause and tx_pause solely from
> phydev->pause and phydev->asym_pause, ignoring the local pause
> advertisement. That violates IEEE 802.3 Table 28B-3 in 10 of the 16
> local/partner combinations (for example, when both ends advertise
> Pause + Asym_Pause, tx_pause is cleared instead of enabling symmetric
> TX+RX pause; when local advertises neither and partner advertises
> Pause, both TX and RX pause are enabled).
> 
> [...]

Here is the summary with links:
  - [net] net: ftgmac100: Use phy_get_pause() to resolve negotiated pause
    https://git.kernel.org/netdev/net/c/9ccf17aca1b3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


