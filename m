Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027012;
	b=F+LndnsRP+or8xa8laz5nXbYyEqQ8AIsMKDm8E+/afDyAlcvq+GnMMZnh//5yenAxVyr
	 N+9nJKSFfoAumsipmnon+ivDoL33knF7xTiSIGQY8XviIzax1Xhc4fBNGzh9pDaaOGgez
	 xAHHZZrigTpdufYPWaEp4DiEF8PDdqu+G0MRgQNBI1ZBgwm3Z3OhAq+n0vaQcb58v+OMx
	 GjpZPq4WC4/9h2mLfLxguweFW1Y7DFJA4OsOXTLpE42e4PovXh8lKOnpfEPsGFycqhIzo
	 yR5xSdvYh/HXTeEP+nBvVl85QN6kYF2OyLTKAEsfDglF1Mf4OZsf+VyHEL6aUCjqfZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027012;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=YWNVKWVPftU1jfIhEiCk4pWqCHU2oXKkC7/6GbdhNJo=;
	b=kStbxfdXxDzAX+Hj0xs9SN1K2NJ8eVWsgeKfKBjR+1Nxkjb7/wj/j7wd3xLcnpfb48CP
	 DbL73enjysSXE0x05VP4xLIR4F1apA8JUkSJfVJvIQW90M3BK7HXZkV/fkuLmo529xebh
	 L/EagIjiM5eEvKmhyD+79CW4BnQX5Ybx4GXnoIpnk/2gEPs548Q4qEV9TlYNZBCoz3TQu
	 DILlR8l9ki4AecbJYwbK0PjS+YrohDlEVoiw1XK7nVb31P6JD2O46oupVrqZvZ5Bj7EP2
	 fvRl8OtJWhSavxT4LrpoD7Y/yidkGAutWkTg9OJX08NEyjxyzkW7NPVLg132aldu6NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icpC89cQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64334606A31A;
	Fri, 11 Dec 2026 22:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icpC89cQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0F471F01567;
	Fri, 11 Dec 2026 22:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027012;
	bh=YWNVKWVPftU1jfIhEiCk4pWqCHU2oXKkC7/6GbdhNJo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=icpC89cQRqtEwdogS2nPJ/yRbTsxLnt3oeBXEGNU7kVZYX4J8UVwyk7TmRvzkOKVt
	 NGZQzDVSnIGxnkktZ3WZty0j3J2lYnpWcKfrYBCSJpNi/I/qGiNiCLdhmhV9WDNErP
	 4dtYfQwkSC/K+gq4ddYnUD3ckKEtfsdV/wnETfWsCL3VWVPJOrj8bcae1mL0IgCF/3
	 IoPwBFvX8xBvdSZ0u+VsyhSmhdQbDpEJZAHJlesBdmZWDjQANgSmvuYQJscTqr8/8D
	 SDJkAzSWwTns633ZYsvbKwB3W8IxTfaaS6+8f6mXCUX9/nxUfP9TBDqk0xeZxBKbeB
	 OLl4I7HtQLxug==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C503808236;
	Fri, 11 Dec 2026 22:10:11 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: mctp: Reject duplicate wildcard-peer binds
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702701041.976783.9731452638032932143.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:10:10 +0000
References: <20261204184302.70865-1-bugs@stellman-greene.com>
In-Reply-To: <20261204184302.70865-1-bugs@stellman-greene.com>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 13:43:02 -0500 you wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> mctp_sk_hash() hashes an unconnected socket and one connected to
> MCTP_ADDR_ANY into the same bucket, and mctp_lookup_bind_details()
> matches both against any source EID. The duplicate check treats them
> as different peers, so a second bind() with the same net, local EID
> and type succeeds when only one socket is connected to ANY.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: mctp: Reject duplicate wildcard-peer binds
    https://git.kernel.org/netdev/net-next/c/c10eb8383b63

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


