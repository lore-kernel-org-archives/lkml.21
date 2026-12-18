Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582010;
	b=Va0UgkAM+7oKgj92HyBBgEbcmb9v6/34dC6iQEV2CQBxQNTP81PLtIlO/U8H7qmtzbjQ
	 j9pr6GBM99vBQ/pTpalZM66fCxbvWwAogZ76sqGiIafqwZLm46tSNxoL3l7ac7yPOAo41
	 EpvvO8Y0kVpnSadCWrjL3SKP+zf5io2wQGdMSAx9ebcbVG5YLb7OG00QUYsezDSPdtLVk
	 CVsEI48l77J007huLX4Cb+LQbJZhN+c6bBM8X8j3PmgKA+SOLvygcdVpPiLnxFG4SJ1ov
	 rF6+FyP27VUf/qjymAOvz2KLZ5Ewtq3ME01GQHG6CLWJHCTcpH5aanOhsOXnTiL4rcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=SqBfzchp6wzv0xaxuwCQPsbYUs4oUuEaPplSYM+njb0=;
	b=XldDp7IZQc+rdT+8KZ3ZoLewkDYUohFKjYc9x/sRgzAmbi5zbRNZbcKaP7lWpbsw7iJF
	 9ewAa1qLCkgdlK6RtVMrvI/pIiAfBsutln3Cw3aEhuc6owhSWkhYDy+tX90S3EtvTcDuq
	 1uUck8gu0qdIDy1+pd47MyJt5WY0ljxCUgCi8WETtcxEuXjuHrUsBgZDHRrtXY/SYB4X1
	 Z+TAIoFethOex3cdDGouTajSWkz68t6AVsISZHgQv7E52pmjgjYeh1QCgYEaq45b3qpSd
	 4G7yHMevR6xu6Rz//Pk28QQcJgJ+dBAJhxNKASnmn3U582/q71K54x9CY+KApLa+L/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ai2Zpelb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E844606A336;
	Fri, 18 Dec 2026 08:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ai2Zpelb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CF521F000DA;
	Fri, 18 Dec 2026 08:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582010;
	bh=SqBfzchp6wzv0xaxuwCQPsbYUs4oUuEaPplSYM+njb0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ai2ZpelbkTG4H55csIbGMxLNQXD8J74qx3OxC6gTgkKxLvB94TrOTjZAk0tTnd14W
	 o0pWTXhl1RDtiUdChejsjrCMXW7UA5dpYmAD09TgODBVYj4a29D0aFBc9xMRh1njg7
	 7yEghWR7SeaTl694CbFkE19BgabB3cDxmAndkdD8MkN7zTNEKqbbYrIFq8gRzQtUTS
	 zrYyTdWBoOuDYKZC5gRv3cURnStfeyKRCP4wBFzSSvadZJac7CSv2LBEStFgdvPLLj
	 VxIxA044Ue2sN5Jjy6sSTh9WRj5U8pk6fLvFYey8xjb+q1Cy34uUm4wKGFaXABvDxb
	 5QKvsVKMPMD/g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32C33380823D;
	Fri, 18 Dec 2026 08:20:10 +0000 (UTC)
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
Subject: Re: [PATCH ipsec v2] xfrm: policy: avoid an undefined shift when
 testing
 the auth algorithm
From: patchwork-bot+ipsec@kernel.org
Message-Id: 
 <179758200875.993820.2946436553213134598.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 08:20:08 +0000
References: <d1012b09-c24e-4cbe-ae1f-754185cca905@mid.andrii.net>
In-Reply-To: <d1012b09-c24e-4cbe-ae1f-754185cca905@mid.andrii.net>
To: Andrii Tereshchenko <opensource@andrii.net>
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kernel@vger.kernel.org,
 syzkaller@googlegroups.com

Hello:

This patch was applied to klassert/ipsec.git (master)
by Steffen Klassert <steffen.klassert@secunet.com>:

On Mon,  7 Dec 2026 15:12:55 -0700 you wrote:
> xfrm_state_ok() tests the template's 32-bit aalgos mask with
> 1 << x->props.aalgo, but digest_null's ID, SADB_X_AALG_NULL, is 251.
> A digest_null SA checked against a template that does not allow all
> algorithms then triggers a UBSAN shift-out-of-bounds report.
> 
> Fix this by treating an ID that does not fit in the mask as not set,
> as aalg_tmpl_set() in af_key.c does.
> 
> [...]

Here is the summary with links:
  - [v2] xfrm: policy: avoid an undefined shift when testing the auth algorithm
    https://git.kernel.org/klassert/ipsec/c/ee8e332fa9ab

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


