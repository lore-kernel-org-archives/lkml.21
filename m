Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793610;
	b=JElIrFmWm3+fM1GYf7AyAEuP8+d62qgoU5KTYnouELmyAr6z73i2mEis9tkUl1cxNJNj
	 yah1/W+GHRFHrlHVNY/G9jecBjbgUmlK0PnEUefnqAun7d/3QDnD3J4ss3BZg2hbxynTt
	 x+pKTEM3lLt3PxSV/M630Hfhq/An3k10PbkEPsCJ6PinFld7PzPyDoAzMsCevRhTMEpw1
	 zwVLL3ehTU3yQ5G8cSCYgPjMNGPjIi8BLbFAT9HP5fA4rhBrkWO535Rn+QZ5QsBjaSkEA
	 HdfBRhMPQjKT7ZLui9wC94iI7arI7PjV9UyygXJ+GuyOME6ktG3+gd95ZGw6bj8z1RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793610;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hIbnK1Zh4oHuW4LI0itMKE+taE+h3LS9cbLIl42wnlE=;
	b=F7IHzthjkjSq0gUP7noqJMpU9FAOtfx/jSrbUVEdeeCC2Czym3XhnXtw8BrZmOo05WwR
	 qmMpZshdJxnrgSMv8Iq3E2wgdvLAi8L9QwjG4DOFBqk0DCCY7HszWfBm2PwCLGUiiCIle
	 oe0+nhAnRhVUPwFsMMlUfhURTXw+kn0zcnc6j+6gb6ItIiQVbAE3z1r74uuIK6PaYSaXK
	 NxsQfHlouyH7s11W2+kfbSbQSCGxwBfFTtX8ozdD/QJI0wbmq6t4LzGFTblZt4fheOkEp
	 pbwoa6LbFztuPjcYtqXMeF5m6cxAIPIoAwlHdDvdMyRmA2zKFdYczOuPCYOX5f4OgSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gB+fVMAq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB42F606A335;
	Wed,  9 Dec 2026 05:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gB+fVMAq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 626691F0092B;
	Wed,  9 Dec 2026 05:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793610;
	bh=hIbnK1Zh4oHuW4LI0itMKE+taE+h3LS9cbLIl42wnlE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gB+fVMAqGpp3u87XqtxkqFy5uv7sRIxk81257mC0gb7P4ZbHKppqyJXup+v2yMuS5
	 aQqkBQ67We+CSgF+JWPabmrkhi7yJ6zaj+LC6f1aSYjLCPuujp7vZWPFiH3FsrDnu8
	 8fWLxc0HvKH3dH3/n+8BKOGJ49IaWOCZm/YNerY/TzlHHB8Y4XgIxef2ohUFVS4KQF
	 iJBbj4Zp/kI4QaLqXJOtGL8qwXYTeAiXo5fZekuBKo5OTqGq8uIieOeQCv0WAOIlje
	 WKdTQscIU1WW22bllIcEZkBM3pd9zRJVFnF4Y3RRHtZ8fJyHzPl2a5t7D/KKqaDpbN
	 4iU/HypdoKNcA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A6F3808236;
	Wed,  9 Dec 2026 05:20:10 +0000 (UTC)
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
Subject: Re: [PATCH net] ipv4: do not trust ICMP-locked PMTU while forwarding
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679360901.1636849.2380630770498525625.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:09 +0000
References: 
 <20261203-ipv4-fwd-icmp-locked-pmtu-v1-1-e5f48573bbf0@jamessawyer.co.uk>
In-Reply-To: 
 <20261203-ipv4-fwd-icmp-locked-pmtu-v1-1-e5f48573bbf0@jamessawyer.co.uk>
To: James Sawyer <james@jamessawyer.co.uk>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 sbrivio@redhat.com, sd@queasysnail.net, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 03 Dec 2026 11:59:01 +0000 you wrote:
> From: James Sawyer <james@jamessawyer.co.uk>
> 
> Commit f87c10a8aa1e ("ipv4: introduce ip_dst_mtu_maybe_forward and
> protect forwarding path against pmtu spoofing") made the forwarding
> path ignore path MTUs learned from ICMP, because they can be forged,
> and only honour an MTU the administrator locked on the route.
> 
> [...]

Here is the summary with links:
  - [net] ipv4: do not trust ICMP-locked PMTU while forwarding
    https://git.kernel.org/netdev/net/c/f3d14cc756d5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


