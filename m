Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543611;
	b=mZr7UGFYAfgd8hIim2+GZZd4S73e4IXV4HzFPyMWVA4nzCnY0nt1srr59C4iqHVcYOMz
	 /TZmT8v01s80QPIf9ipFxZTQFeX9thRr0CMDQPFk/khT6srcq57QaPegWktMMNOhjCpUq
	 SQPvG6C8PAAohxXyBjzNgsRwtNRcDil6yKhHFMotJR8TiGen2DUzO+NRAAPZq8lkAk/J0
	 aWp2I8k+CkYSnxW6UuJlkjAyy8mxCWGl3QAmZT8kDtO7sYzfwxCUGwziVIDcRUOxz4INy
	 dAJ+TPyU7ipPJm2A5aZ+bxRGP26UaVK1FFS+SDUPY6KL9S6eT7iL5kvM4d7yEOgkaEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543611;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mCtR+hM6+eHgLLLO95t3+dN/W80lDgTdvLOYVKWxJoQ=;
	b=eKKKcnqXY9jR7VmFaeCt0XLal+zdi2gUBCcJKaK9sr9A6F8u+EiQgNTPuYc+0AVslsFb
	 o8JntU8AQXwXD49ZD+S3xmVqklgkWx/qQYr4qjEB7MCzusI/1Krc0AYy30KUA383jghEo
	 HrCwhRiRe5TCzOFcXcQrVVu8uXdykzmO+rlxZvCsfBC27+L99VaG9K9fUps9VBHwX3kSj
	 Mk1GH2GpHq2I2VBcIC19nyVF/zvCy6ErZ8INtmsciFK/205fHuINkmeaBXp7IvQWhmP08
	 OTk/z2757n8Ii89Hx2jE8OCD6IvpUDloksGUBMwU7F2ne7xHnN/mRZjZkSopvZ6AeqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDdFSBrs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0755606A687;
	Thu, 17 Dec 2026 21:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDdFSBrs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B7AB1F000DB;
	Thu, 17 Dec 2026 21:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543611;
	bh=mCtR+hM6+eHgLLLO95t3+dN/W80lDgTdvLOYVKWxJoQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lDdFSBrsiW4Y6TgAok/sAzvwkDYM80OU5Tj+dEVJKHGwFVdQzTXxuV0Z+iYlOx7le
	 /UgevI0JIt0fahPz4ypTaDOtTQk/6EHykAuiMtDs72sCSz+YicUR7gJApm8rXpFhQe
	 HXTsGQjogJydaLtCipvr4oyGRss5O3R6T1ebIzk/41oWqMXyk0CL76g+vgDYIAjSwn
	 Dl45McsCxby73B+9FZaA9NVNmEBzPb+YZ256YNxmHH3ZH577o5dFBb0QYwk1OqjARa
	 fPs/11r2qe4vcrWuHvVRspTunmRvn05pAX3fvmRl4LOn9myBUTt4CDL03q/yyP8b/O
	 YQKPsHUQDgBjA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FE70380823D;
	Thu, 17 Dec 2026 21:40:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/3] bnge: Add ethtool register dump support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179754360998.728182.9655393419136788282.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 21:40:09 +0000
References: <20261211043201.170957-1-ramakrishna.koduri@broadcom.com>
In-Reply-To: <20261211043201.170957-1-ramakrishna.koduri@broadcom.com>
To: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 vsrama-krishna.nemani@broadcom.com, vikas.gupta@broadcom.com,
 bhargava.marreddy@broadcom.com, ajit.khaparde@broadcom.com, mkubecek@suse.cz

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 22:31:58 -0600 you wrote:
> Hi,
> 
> This patch series adds ethtool register dump support (`ethtool -d`) for
> the Broadcom BNGE Ethernet driver by implementing the `.get_regs` and
> `.get_regs_len` ethtool callbacks.
> 
> Patch 1 adds the HSI definitions. Patch 2 dumps the PXP registers and
> the extended PCIe statistics. Patch 3 adds the adaptive QoS RX/TX MBUF
> counters.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/3] bnge: Add HSI definitions for register dump
    https://git.kernel.org/netdev/net-next/c/81d54486a4de
  - [net-next,v2,2/3] bnge: Register dump support for extended PCIe statistics
    https://git.kernel.org/netdev/net-next/c/754197183182
  - [net-next,v2,3/3] bnge: Register dump support for adaptive QoS TX/RX MBUF counters
    https://git.kernel.org/netdev/net-next/c/7e908f5c32fd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


