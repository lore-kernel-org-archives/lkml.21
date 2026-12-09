Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793637;
	b=VCKq+AY+1hTG7FWHnuynTInifhqnsQtqu1ZgoFlD24HJwiTCDRWoVrugF6VLDBw/5ZpW
	 +O/axbE1jIg9UGf0czByS6X47GWbhbRziBwBSACkNEx3bevcIXCarQeuy/kOzogmGyQDa
	 m6rLoq9AyL+at2IljZs3PL5VvvhXd6wz8vAxD/SVs5ln2XS50mU3afkndQpAuz2I5zneD
	 EOpnv9lbE6HUAilGCqKbLvJOhkFTv57buddMhJMmRwUW9CWOPj4ytR6XZDs+bpN7tflxM
	 EaHKeAwSwzl3fWJYROYIefbMCzOGnYzuM4qPnc/bqBzAcMWG/v86h11zcoL2xP6yogg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793637;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=xNuLd5USMsBycA2XBzYTh3rObrue2oMxh73baT0I5os=;
	b=QG1Bvq7DRrK1RqmX9CcX1KUgzHhZElcLvDdLVOe8TNY/ePMFVxqX9olArfIUca9fjW9L
	 I/mvwBLe9NlpXlmgglhbJ0loOa9tuf5tcXAiwLsdInexUssltP36L3OXCwgcQpAOPc0pN
	 WFVyO8rtlbKdsVI+Ed9QR+mpkoqWLdgyTiDiAGeW1uDDCcvjGMdKqlTY7n0Htd9qIcDYn
	 L9AmjEfdKFUVnIKLwEuQqECF2Z7CdZ8Z9Ne/jN3wF4kTD7MjepK0iQgJsSz2/hz2ac/jm
	 OC6Y0pJTFzhcZKLjeVLXUC7tRO78D4ioh5B+9VWtQBFwdkjgGuz5y+SUgb4fhvQyoag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hjdp9/cn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A342F606A31D;
	Wed,  9 Dec 2026 05:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjdp9/cn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65C641F0092B;
	Wed,  9 Dec 2026 05:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793637;
	bh=xNuLd5USMsBycA2XBzYTh3rObrue2oMxh73baT0I5os=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hjdp9/cnGiOFyULG7p38u1L9tbQLYR4zJ50oOkp5V8MhwxV76vXlseMe7+NGThT8e
	 2wUtjSTwoXrXmPjrFjOmEG/lk5OlzKL86VoNbRYlpazRBexUN0ILDfof0oEj6Ps/zX
	 J6WoHrXqL4MrSMb+HaFjJrLHFnkzrVz31Fwo9Vk29xDNOCBgjZvHPd7pu0/mWglyB8
	 1QSBcuTJPmsS0rwalWPgUf/klqWlpFTV5aK3LdX68Xb73eavyyTjfQIhT1gYILkKEE
	 aZ5fn8mngt4lhzrbA/wf479zTbEvleHb+W3WVtTw6Tg4kEJTKdjp97Ln7SrVdFH81f
	 3Zcn5Z7BMLRBA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A163808236;
	Wed,  9 Dec 2026 05:20:37 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] bonding: roll back fail_over_mac if enslave
 fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679363589.1636849.5301367438590514860.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:35 +0000
References: <20261203-bond_fail_over_mac-v2-1-6d6c32ca65e6@kylinos.cn>
In-Reply-To: <20261203-bond_fail_over_mac-v2-1-6d6c32ca65e6@kylinos.cn>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 03 Dec 2026 14:04:04 +0800 you wrote:
> From: Hangbin Liu <liuhangbin@kylinos.cn>
> 
> bond_enslave() can change bond->params.fail_over_mac as a side
> effect: when the first slave cannot set its own MAC address and the
> bond is in active-backup mode, fail_over_mac is forced to "active" so
> bonding never writes the slave MAC. If enslave fails later, the
> forced value stays behind, silently changing a user-configured
> option after a failed operation and affecting subsequent failover
> behaviour.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] bonding: roll back fail_over_mac if enslave fails
    https://git.kernel.org/netdev/net-next/c/27384b7d3df6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


