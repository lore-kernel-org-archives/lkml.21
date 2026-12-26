Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314615;
	b=llzYrrYf4ysg+szNjZaoonpWkCiSgodDDGhuFgjU1py24xlAiKC4cCQqdBJqlN+foP1r
	 ao/EiWKQJ3Yp4C0ZXPkjCpmyabekRNNGYu8BN7+sCzVEeJ5Sjwb59PvnGO0Z3hSF5w3sQ
	 hN+gNnYuodvYwn03D0vZwQWKzUn63i437xDjCqdc0BkMElmFdK7K9W7pcoRSO7cqdGFnE
	 vKf8mZ5GbCCSWzbIh7vsPbfUBmYDu0UX/ZIWE3rQPOUc+IGD8YAsOThHBO4awTNWaePpe
	 UowT4Q1UTTX5+QkfoOlc7uvspZKQTCCvnDf0UEF49KWUJPWxdFUiVP5yu+D62+fG+hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314615;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=eJSxJEpoz0+iB6gvadmQDWQ9tp9HtjjZbaZe+HKiE6Y=;
	b=Flzj0Uo5JVmjANf/QghnCDErXaYjW44loNoUudooouuv8HASAPbQ5fquFUL1HfDfn68P
	 5yQlyt95RGdoM2+t/+9mKsFQBjGuepQHBXjRhxp9ZJyTtV1RBMrKmJ0Na7cLp6MMHLJnx
	 LcG3Iudr3+QmA/oTAP9X7olqeRZpswxH/GkXPdQdRLBwPeHtgHtKX5YfOYJRbchSnBzZ+
	 69ejhYyNUismEInBABfO3Abnu0xScwvuIBsKu0DfRq1sxUH0A86Npotub6u/bncy6juK8
	 72Z0CmUi1ANSpZNgEmpEA6Qcn60W9gjN+lgs3QbYPoI7BNbxOFCdPtWCFqYgiXHG/Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxgX9t7x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAA5606A69D;
	Sat, 26 Dec 2026 19:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxgX9t7x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF5DB1F000DC;
	Sat, 26 Dec 2026 19:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798314614;
	bh=eJSxJEpoz0+iB6gvadmQDWQ9tp9HtjjZbaZe+HKiE6Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=CxgX9t7xO5W7DbymX75t77H1JDcB3OdBc+wO5jmtEm7CTDI60NvQeM1HV6ZW9nr87
	 mlh+wfkkTWwJo2rLkg1li+ol9dCv27HQk0PI5nIQG4XIAjF1iI2/Co8cxzFZyK96tQ
	 MNG+p9yG++fLz+iX3WOo4KfKXF2Imka73MWh69cTzrDQS84coUyVQmhPPUnduz6AE4
	 hZ0I9y0R19P/jjjeMIvz+46z5cle4MiPhqSvtyU0+S5VoHk1JD7f1s7s3uagaAAUvd
	 +4AjFWwHdZz1AM7uJPdXWkVwhWizlUCA7ZYweYXaO8fQO7cof/fGP+EB+5oCu7NUyT
	 A8s90o+DDhk7A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6D0D39253DF;
	Sat, 26 Dec 2026 19:50:14 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] ipv6: fix entries missing from ioam6 and seg6
 dumps
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179831461328.1012555.13952533006147118199.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 19:50:13 +0000
References: <20261224103316.1996102-1-luciano@lucianonery.dev>
In-Reply-To: <20261224103316.1996102-1-luciano@lucianonery.dev>
To: Luciano Nery <luciano@lucianonery.dev>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, justin.iurman@gmail.com, andrea.mayer@uniroma2.it,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 24 Dec 2026 10:33:14 +0000 you wrote:
> The generic netlink dumps of IOAM6 namespaces, IOAM6 schemas and SRv6
> HMAC keys advance their hash table walk before they know whether the
> entry fits in the skb, so each skb boundary loses one entry. Both patches
> make the same change: peek at the entry, and advance once it is in the
> skb.
> 
> Both bugs were found with the help of an AI coding assistant, which also
> helped write the fixes. More exactly, I used an Opus 5.6 orchestrator
> with Mythos 5.2 subagents.
> 
> [...]

Here is the summary with links:
  - [net,1/2] ipv6: ioam6: fix entries missing from namespace and schema dumps
    https://git.kernel.org/netdev/net/c/f99a0fdebf80
  - [net,2/2] ipv6: sr: fix entries missing from HMAC dumps
    https://git.kernel.org/netdev/net/c/b604b62125f3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


