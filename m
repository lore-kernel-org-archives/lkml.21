Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229607;
	b=T//OHvVJvaYoOW8JU7s8pYJVqhRRZ34pNUBrve4JgMI3EBoDHbLVYNQCSOljR1PTZYH7
	 wA/KoybkD3sWusFFaYldA6NwnhFFY6E12+WFS6+YzhfB4mBfuCBexLwt9fhl6oaDmQYEA
	 5NTy+KXjvCpRQzJEeoBcue0pnyahf+iuhPmeYbClShn6iuULim91gPBsBEPb0iBacudUt
	 GepDlm6DOIjUAfPYVpV/h8uRFPDLjEbH7WfqVsZXQUkJcD992EGQlCo5UbfDKXkAvfC5L
	 iuzcDI/Y3JsxlgdAIkcrahyBVyc8Y4CdqjdAAvGq+Dd+1aUj905C1pCduPIjtChgw7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=CreXSvsfVmxxbqVhU81dipk7EpM3zbICdxcPQL1nY/M=;
	b=Kqn4TXGaM0UGT7adhOkbWX1dBHPEcFRYCE9XB5m2NgRc/jU2fDR9/2DNrXaG/pw63XT2
	 mdbxZCMwczuCX1YwRP9qxsLj4ryc4JN+cKOa/xQ8Yv5EanRk0IdMmYzrotQNORXwVM/lH
	 4T1+SK28jhU9UCRxslF4A/Lz3/dFD/ajF3EXMoqKtrGf+HbaGljqsrm8VSxdBvDMxfm6Y
	 /xXnb789k/De2Zhc6OENd69AdObR6Z/8OYNnSiYHpXDFkfMN8qGWTTD7dYOiZ2hTe3tlZ
	 CWlEtwuE9ePjko8bmLxj6oOFtD0nnC6Q+Ryx7iTOP5vwFHjywYw/rLlmilvtZaovf8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqBfnsfu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A34606A31A;
	Wed,  2 Dec 2026 16:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqBfnsfu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B70631F000C1;
	Wed,  2 Dec 2026 16:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229606;
	bh=CreXSvsfVmxxbqVhU81dipk7EpM3zbICdxcPQL1nY/M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gqBfnsfuClqtaiXprh4I9A20wJz9frMRK7xRa2CaktRgVXd8b+DW/0rnoWrY/xzWi
	 B2IGpjR8r6MrRWRrQUUbpf12FAxlCamAoUquPCiBP5pTq4U4DJsBwYCkCXTLbZ4DWq
	 MuMbBaW2VszDPQwvEnIsKMLod1SRnTYN+gH94brxIo4Gvn5TS0FcgMp/q4U3pZNnSD
	 A3TIk0DLBqCLqtamHvvupASB6Jd0R/N2c/t4HReEtf0tw4bA48wpuICBS/cUXO0Awj
	 qGqZHCJecHdevY6rWa/8sO1Ua+R+hz8fp/KPabRxkcnGG1+/fCL0Uc3JX73sC2jbam
	 KjtevzsjwG3YA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE8583808236;
	Wed,  2 Dec 2026 16:40:06 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: don't leave napi->timer queued when deleting
 a
 napi
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179622960526.2048714.6653213215698199453.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 16:40:05 +0000
References: <20261123-napi-timer-cancel-v2-1-00e6fc1be30f@columbia.edu>
In-Reply-To: <20261123-napi-timer-cancel-v2-1-00e6fc1be30f@columbia.edu>
To: Mani Tofigh <mt4022@columbia.edu>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 mkarsten@uwaterloo.ca, joe@dama.to, dtatulea@nvidia.com, kuniyu@google.com,
 sdf.kernel@gmail.com, sridhar.samudrala@intel.com, cratiu@nvidia.com,
 tariqt@nvidia.com, wang.zhan@smartx.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, tz2294@columbia.edu

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 23 Nov 2026 15:44:37 -0500 you wrote:
> From: Mani Tofigh <mt4022@columbia.edu>
> 
> A napi can be freed with its timer still queued.  napi_disable()
> cancels napi->timer, but napi_complete_done(), busy_poll_stop() and
> napi_suspend_irqs() start it without owning the napi and can do so
> right after the cancel.  netif_napi_del() only waits for that start to
> finish:
> 
> [...]

Here is the summary with links:
  - [net,v2] net: don't leave napi->timer queued when deleting a napi
    https://git.kernel.org/netdev/net/c/c1c39137dcc3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


