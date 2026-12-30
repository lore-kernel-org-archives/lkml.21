Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671605;
	b=okb6Lb3mmYr2euQkXvxjb2JrB2fPzoaeo09gpmKIOCtKFpSN+5+xhmoCpWIpLAvzfRlw
	 R3g2kB0vFqMAAP/fdb/wet4RUhoLOiPdZ7hPY1K1On0Xxr6crkhL2JNdJ1HlIdK5R5bk9
	 yKtoJgiOnCICAc5dPwsE7s4rgYruwwfhpAUjv/csyhDp/CTpghrfLWgbHUOO1KFnXVuFT
	 44Hl4GJdME6nfZwWKdFIxq7b2oJP1Qj29NIQqkCAwGRO2tnc+vlgEShXsG+MgSYXSbLlS
	 7tmd4NkkuiG3iTAWpLSJcDgR2QZF43eL+k0n58QchoKOP7/KYoixWVW2+RQPZTXAvEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671605;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GEijxrl5MRLe2eMwcEQEzXcjSvuSRiifThLxwNwaHhI=;
	b=U0qy823jOA3s8m1oudb/SE0j0GqgmIT0ZMkATtfVcEVxoy1mmoRSl754dg4Pw49DsjSk
	 tN78F0XBWEraxzuKdp231+A1z94LXE9ho0Ln4GKNn3ash3sPJ9m2x2ufO5oA3rZlyKuVd
	 4zye/peDVfwAOheP3u5Mdxms5CYh5spipMjHwTJ0bZOPkRHuQ0bXrogadjJz/wwPxdyLN
	 6J8uOl/C6SgjcOtwqxfwcu59ish1G3D85QRiBfiLcoFckpQvkPHx7TcdLT1z6+xhmzsDc
	 +b/3eHM3ext5u2qYaVfLcOdeUb1vrmaa1EsLxCYNv2uyermn7ouQy0vKnFw27lr1nZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuibSIh4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BAC606A684;
	Wed, 30 Dec 2026 23:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuibSIh4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80B501F000DB;
	Wed, 30 Dec 2026 23:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798671605;
	bh=GEijxrl5MRLe2eMwcEQEzXcjSvuSRiifThLxwNwaHhI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EuibSIh4Mrn8+c+i2k8zrRc+ISd1YDuC8x85P1Jkk9ZPixNsfth3Lnmy9mdS9163q
	 RNG/hmZXdVVK+cNx274R4rrHTRBeLr4WHZPhpqQ5ss/lfUiYy8xthSNfljGJGcdJ37
	 L6/vc/f6gotZ2GrcMtNMOTmEg3DJzZ5K/54QTxUZWkHTp9LVWSi27eKNwP2jwPnu06
	 ds+bYkf4dm5knrThqxwF0k8cLqFVtc3Otqsz2YKBXouCUF42wRqIF0dmdLdTTq8qZP
	 ygtvGjlrSPujSGZrBZg0pkkqEO4UUVxrbioJE7KI7+l/QdtV7SYZqm8Vb7thXYqmpD
	 zjQP1Pj3MACZw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79BEB380820F;
	Wed, 30 Dec 2026 23:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net] atm: copy device type name in __alloc_atm_dev()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179867160429.3726138.4312578306873235393.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 23:00:04 +0000
References: <179836415049.27068.6011191152364476713@gmail.com>
In-Reply-To: <179836415049.27068.6011191152364476713@gmail.com>
To: =?utf-8?b?5LiB5rOw5qOLIDx5aW5zaGliYWkxMTRAZ21haWwuY29tPg==?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: 3chas3@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-atm-general@lists.sourceforge.net, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+3e1326ade397154a22f2@syzkaller.appspotmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 27 Dec 2026 17:35:50 +0800 you wrote:
> __alloc_atm_dev() stores the caller-provided type pointer directly into
> dev->type without copying it. However, usbatm_atm_init() passes
> instance->driver_name, which is embedded inside the heap-allocated
> struct usbatm_data.
> 
> When instance->driver->atm_start() fails, usbatm_atm_init() calls
> atm_dev_deregister() and returns an error. If a concurrent
> atm_dev_ioctl() caller already obtained a reference via
> atm_dev_lookup(), atm_dev_deregister() drops only the registration
> reference and returns while struct atm_dev is still alive.
> usbatm_usb_probe() then frees instance, leaving dev->type dangling.
> A subsequent ATM_GETTYPE ioctl reads the freed buffer in strlen(),
> triggering a KASAN slab-use-after-free.
> 
> [...]

Here is the summary with links:
  - [net] atm: copy device type name in __alloc_atm_dev()
    https://git.kernel.org/netdev/net/c/73b746b4fce5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


