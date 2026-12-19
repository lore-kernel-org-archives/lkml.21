Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712286;
	b=QP8dzPQtSeMSoUwRqzsz7XKqmE0TacNHbtxKHMlFbZzRjMM/o08eRGtOBDw4xHCMMdzb
	 2OIqdZdSz0LNYs83KvxadxL2NFppzB+oQcF2KBd1DAYgWU8J/lYcRPJRX6imvsDNCvk90
	 Q/XI4hKd+l9uZzyVPyA/CuspC8y2MZ9IZ8JDshlMC9LCgwYTECx+Y4Ese0L1mrQPC0hXh
	 v44s4KX23EWvWhhFfK7KWrzjAW7qEDwGMIrI9nULUbJ4amB7yiR+0ASLG1NLXobMoqyU8
	 RXVZublANUSMnD+qO23Au9nqwd/nFjLIjBBrJB/W6noZ0EMvsurrbjUeKudQ8NGaW6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712286;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=AkOQxlEajGh8q7GDHGonnjGUT5LSYWWH2xP5Xa+6hWo=;
	b=hOwPjCDzEklj1EX1OOIyXRDW+GEmjjAdnEwedp+WLFNCqVK6wi71EciafMzJtGCT+R2a
	 BUdkLpGpnnNPFHJuobdCNzk3J6ZePlhudDTz+a48TWKymUs4Ohbt8KSGYssirxzYPWWXv
	 jpKku3/51g+0HKuElUyrYy2e8M/80ZnPn7XMxlUaqbHjvFOmeH+MgQjtKO/ulLyVGABTD
	 Z1JPWY/6t2aOFmMXH7SlL6m9cVH388dL5g6wLzX3InfJJP8uvHbCzWRJS0fVdkyE9gq11
	 WjNZTDUMSQyGlt9069bD3jKBlBUHOr13Q0QpaHo3Oij+OVCVdc49vYaNYydWmFcq+Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uw1o1blz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E7F606A32F;
	Sat, 19 Dec 2026 20:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uw1o1blz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2AD11F000D9;
	Sat, 19 Dec 2026 20:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712286;
	bh=AkOQxlEajGh8q7GDHGonnjGUT5LSYWWH2xP5Xa+6hWo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Uw1o1blzUv05vvjZa2O3JaplKXP74QpU1crnk9tUjFbcpwa70ZTgyq7BiPFdBfQO0
	 QIuTcNllkZVXbpfQaQRfyrb19Vl9ze1j6iCscUIsynmCcQAoXxebmqWCOr1E0Go6+g
	 Ot4LaHfj3NBkhL7xavRhvix1IhaqunjnfO7HhRpTd+kxZ+WSz1f8ysY7KoVVpfz8o7
	 Z3RgmTR2LQBeorRUjU5LG5czdMEPTn8LkBQoHsZd6P4CRKcpbfVMcSdzYaMblMO6Q8
	 Lrz1Y6qNi5KMYS6ks9m887WVZ48YQASHPM+wEA3SrF3cjKT9wA5smglHbUUOyk0nZA
	 RsFOQT8/nMEpQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C4839D0C9C;
	Sat, 19 Dec 2026 20:31:25 +0000 (UTC)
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
Subject: Re: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU handling
 during format changes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179771228476.2465126.12057064625900058671.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 20:31:24 +0000
References: 
 <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>
In-Reply-To: 
 <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>
To: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
Cc: sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org,
 willemb@google.com

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 11 Dec 2026 22:32:13 -0800 you wrote:
> This patch series addresses the code review comments raised by Sashiko
> as part of the rmnet coalescing series. Changes were tested on QEMU only
> and not on real hardware.
> 
> rmnet derives the MTU of its devices from the real device MTU minus the
> headroom needed by the egress data format. Several problems exist in how
> this is handled when the data format is set or changed, which can leave
> a rmnet device with an MTU larger than the real device can carry, fail
> creation of the first device, or leave a failed request half applied.
> 
> [...]

Here is the summary with links:
  - [net-next,v7,1/5] net: qualcomm: rmnet: Account for V5 checksum header in headroom
    https://git.kernel.org/netdev/net-next/c/d63589ff730e
  - [net-next,v7,2/5] net: qualcomm: rmnet: Size the first device from the requested data format
    https://git.kernel.org/netdev/net-next/c/24a1f8998cd9
  - [net-next,v7,3/5] net: qualcomm: rmnet: Fix MTU underflow and clamp to the maximum packet size
    https://git.kernel.org/netdev/net-next/c/1d70e71a265a
  - [net-next,v7,4/5] net: qualcomm: rmnet: Publish data format and mux_id only after the MTU update
    https://git.kernel.org/netdev/net-next/c/37473799a191
  - [net-next,v7,5/5] net: qualcomm: rmnet: Resize endpoints with dev_set_mtu() and restore on failure
    https://git.kernel.org/netdev/net-next/c/869e90da2138

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


