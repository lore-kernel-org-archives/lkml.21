Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301219;
	b=QnGv2J8D1ozZZEhBqY53JBFaDOxPDPxMWmU2OJ8Uk4wW5M3zwg6jTymDU6Ybr0u+Bgcl
	 FD4ErbhQQzLwOBmVQSPylY0ACpAKtyUUNlmLsOhU4CohXz/8n5dnPtnWmtejG09WjZKuY
	 6wJ/6X1eu5GINs3HyyAhhFv1qbHkGuKr4e6vbVfa9rz7FpHSGu045RyIHAgqsF5ERF7uZ
	 43O/LYOUzLAr2pq546ZNiY6J+qLmboV8nZBTbF+wuJdGBOxJ0gablBRvm+79Unw4XuOfI
	 vZpFLWpQbKGpyMYe+GM+aT3hPsd1ZridOTDVwxhtGfbuQ7rkgjd5XzAIWyOtYt/1X5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301219;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=oiA5ujMqnhcb2FBPu7stALh8xy8/QLnczFUHnXyxQ3s=;
	b=YvysraE5nB+ppa6acAnlyfTwxMgVwahN4Wyj1DiENoWKka2LnJBobvz++9nTbFBPKV1u
	 c3yrOcqF5z3FnlEKycvg0TUDGX+867f8/TUA806Pp7xn2ztyCgfR8l6E4F/2GVZ0w8/1f
	 AEN9BXW3xG/qFxUsM9JYeKL194KdTtElOJ2nIBQa16eNibkp7GYG703Fe0YTdPC93NaHv
	 dklRmL5dvbuBIubU3nZ+9iE35CJqIIu8Byf5UUsEB7CsVyGcmV0hIaTxGBx9eB0UP5/mX
	 p9GzWPiPOaaIaVekUTv9/hCUN2x8rgzbsvZWKOCx9rCyyID1Kd17RyBhuRJQh0qkzHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6ocv6pQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB23606A33D;
	Tue, 15 Dec 2026 02:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6ocv6pQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEF721F01566;
	Tue, 15 Dec 2026 02:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797301218;
	bh=oiA5ujMqnhcb2FBPu7stALh8xy8/QLnczFUHnXyxQ3s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=K6ocv6pQqjyt0Rkdqw0z3dwAtXO6HGovTbmT57bP9DWXCJLyhzfgYWKsPSkycnH+Q
	 GQm3LP4F+98DramQvGKEJ7nb2enuVeSMD6nWwT0Lvn5Wl0eOSwTnIlTbpeNYDQ08D2
	 xXsndNsG2KGEMdXzwbV+p5KoE52GcDj4aC8bLugy3iVgykHP1P/97QWzhttJChLPAN
	 VN1693CIft4+5yAffHoM90x5xHgFXiul+NGkl9POcRt8/K2Pv2bkZNNErwThcfD4ma
	 0z+yxceoYIE2FDMYQjE9mWrXws1VPs51dtcLCGSxH9NTiYxm0UW51lk5aERMHZ9VwP
	 vGqV3O6fS13cA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B9D3805DAD;
	Tue, 15 Dec 2026 02:20:18 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/2] net: sfp: fix work and hwmon teardown
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730121739.3801267.822246878286548389.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 02:20:17 +0000
References: <20261208163229.47942-1-enderaoelyther@gmail.com>
In-Reply-To: <20261208163229.47942-1-enderaoelyther@gmail.com>
To: Zhao Li <enderaoelyther@gmail.com>
Cc: linux@armlinux.org.uk, andrew@lunn.ch, hkallweit1@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 f.fainelli@gmail.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 00:32:27 +0800 you wrote:
> Stop SFP work before releasing GPIOs on unbind or returning from
> shutdown. On probe failure, stop the work and unregister hwmon before
> freeing struct sfp.
> 
> Tested in QEMU on net and net-next. The mock SFP had no GPIOs, so
> the unbind ordering was checked by inspection.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/2] net: sfp: disable state-machine work before releasing GPIOs
    https://git.kernel.org/netdev/net-next/c/b7d8088fbc87
  - [net-next,v2,2/2] net: sfp: remove hwmon device during SFP teardown
    https://git.kernel.org/netdev/net-next/c/906d10f76c81

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


