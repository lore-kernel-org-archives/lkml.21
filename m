Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597469;
	b=u2CBn4VMPTivZBv/Y8FVawWlfhBwPE7KArfI6vTp+TNsSghuhiayBwR24hxY/ZZucTEg
	 bcZy7uK6pL9IM5zpGHlmNWQlWhMg7CoSJqzIK8wlEBYjqsFlHPQqVWDlLJQtG7TnLRrAh
	 xswko+9HfXGSrKwa9a/xYO3+juQlWUhcsIXZDhiMW4m5Oj5XgB4oWvZs0s8d/IUJboQGI
	 0rEoMN9ZLJSpj1J4YToKdeyPyPAQO5/jWAUWjF+Nr7eqjmWOXFd/KcjlKtFqMlGj4Wq2b
	 yULvJHmiXr5Zk4quTubgflL5ZSSJP8k5/O335r+OTSZkhf12a7WWQagR2+Oi7rWIOzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597469;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=MEMGcXXjDw/LZOuSHCSXl6IxxU0f5Rci4BJB928aUgA=;
	b=T07BUM1ShRF+2bptiR0zA+UbhnKySpySEORnSN3Epcgx/bZLVayec+GeE0+c5ydKm4oZ
	 0Yz94B90f9wuqAj6k0nrc5v91YYRmueofODROymR+NnG3IINv4sdvg5u1IWxCEW1a/FjN
	 nJG5tHDZoq2jpYc1Ad8iXJE3nOjqnDkkmRgFNRhmAfl+91pBUYCQ1N6M4s/vGYRuEgNCy
	 UUZWl+rnePQCXZXaVrBwvF5B/7FFtvlS//rrYLTyZHgZ4aW+uNBCSpfJYN0FXv7vADdOO
	 O1S+q+m4vOzPIIh0L54iIjasrpVckM9z64EBspfQNSzv3hDfii7YkHgA9h1Ik65kmoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZk250G4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14A5606A32F;
	Sun,  6 Dec 2026 22:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZk250G4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EDD71F0092B;
	Sun,  6 Dec 2026 22:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597469;
	bh=MEMGcXXjDw/LZOuSHCSXl6IxxU0f5Rci4BJB928aUgA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JZk250G4KgOjJZxm2LpMgU0pihTHLj7Tl9MEGcfqOJqUYfplbS5nx+8gxrgtN9ofQ
	 u3WjIRGVq/8UneugJp+n5JVxFRR3Yz8vGrFoHrqrDe9B253wk8nDp9xYiIh9ogOabl
	 dpPU+zmcBpTtCIAuGK+qjpZ2V7kyw4sMsTxsJyDRWBperz/0zRJXLVFeqbh/o7yjm6
	 MG7CwpEQlMT56IjFd/u8UpB1T26TVyRGnm1Gj63TYSpFwkjmYXNMkwPA5Y4H+q+pIg
	 /y9MQEAA7aIoYaag6K/ft9zPUX+lzEAcvwt805Idk7rQl/GBReDwJ+ZJfWOr900mho
	 cgXOdF6raLlfg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AA83808236;
	Sun,  6 Dec 2026 22:51:09 +0000 (UTC)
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
Subject: Re: [GIT PULL] Networking for v7.4-rc6
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179659746815.2792667.10896650780388069389.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 22:51:08 +0000
References: <20261203154853.335038-1-pabeni@redhat.com>
In-Reply-To: <20261203154853.335038-1-pabeni@redhat.com>
To: Paolo Abeni <pabeni@redhat.com>
Cc: torvalds@linux-foundation.org, kuba@kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This pull request was applied to bpf/bpf.git (master)
by Linus Torvalds <torvalds@linux-foundation.org>:

On Thu,  3 Dec 2026 16:48:53 +0100 you wrote:
> Hi Linus!
> 
> This is larger than I was looking for, despite moving a lot of changes
> to next, because it includes several PRs from subsystems that are still
> getting hammered by significant LLM-driven findings.
> 
> There is a very significant pending patch backlog, but I'm not aware
> of any urgent fires.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Networking for v7.4-rc6
    https://git.kernel.org/bpf/bpf/c/007722b8211f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


