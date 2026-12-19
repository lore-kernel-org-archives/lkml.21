Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639613;
	b=3PL5EdZDsKVp7Hf5mgW8ZhA+jv4r2gsMhnRAXhpbf4DX8f9sECqOw+twFVBxDquOq7Op
	 oUO6zR7xjVILbXwJFweZ7PG0Ri1kpeoEQwaErn/jipd8Mh8WpHsxSfSLvaarjpcI/goH9
	 iCHxCuiBPqUXayB/ZXOfErQ+LRkluPsaIXwq/Y4Jv3uaq/gbmVM/4SPL8PrkDP6C6GgQJ
	 R+6CHjOu/dPeLODXJ3X0OIM+ELTjv9dHI95qBWQaw0pUsybAAJQakDnN+vxErn6GR8ZUN
	 ce32am6E+Lh60Ef1QaIRxJt3OZUhv9fkIr/fTGM02C1J2ysh+s7PRhLBc4D+hg/ir+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639613;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=QsglfPttZ+iSJ58R/sGPZHkVOvflnuSUBs3UWJWwG4I=;
	b=I2suIUcFXuERQiHPAj6CHc5xmomiV63pPsoOAdFYq7WYPNSus8bcO7PsH5zs+DisC7f+
	 p3UdbKCudGTnaUrBSJKqC/e0xwyqWgSaFSxA2Pyvc+iBLHMo2zQqfzycswHOeqEf73GO1
	 Wqc3CiVaVoDm5Q5ZoaInYo2VJ6aTeieVABRFmE9cKcj432pDrJ/5UlDs3QdWc47cQrwMD
	 JrWctn/xTKVNIFk2C4nxz5QCDMmIf8emUowfqLLW+w32/mFzpN5fdXppDxkIvj3nlNjkH
	 e25Nnv8SB20TsT/i2vXYUr4vj1reIjFdCw3L4jevbpdHrg57xciNY6qAfCNpNE6N4CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN04bHnz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DBB606A33B;
	Sat, 19 Dec 2026 00:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN04bHnz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 779AA1F000DB;
	Sat, 19 Dec 2026 00:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797639612;
	bh=QsglfPttZ+iSJ58R/sGPZHkVOvflnuSUBs3UWJWwG4I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BN04bHnzB+X9SlMnBF4oUngIU7WwyPkXeTUynmlxz42HVDmLAquKVlWdkVDQM3h7M
	 AdiBry2hxpm1PC/YlS27S3NKBKDmPpBbqHvzsf5oyBrUBF+cSFxDv0+So/V2hdejwU
	 WQvzK1kFU/1LV7rMfCz909DdTZOpfXet8ulmaNPjE4CpGxwT/0ZXtDxAOgLghGZTrl
	 HGHn1J8+GmD91AaSnakV8WWiUVtO3UWK5Umb5LQ2RbHyqS/KoxK/bI3UgTO9NIsyyc
	 DZoZqokpt5wCkhtOs+3D1wZ5gI+bIm5gUN8R9GRYm/H6IlyMPoLXvtATL0iUojfYTR
	 7qAyyBSzqQ8LQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB1F39301A8;
	Sat, 19 Dec 2026 00:20:12 +0000 (UTC)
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
Subject: Re: [PATCH net] cxgb: cancel MAC statistics delayed work
 synchronously
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763961099.2052940.5871001995675399059.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 00:20:10 +0000
References: <20261210080415.5032-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261210080415.5032-1-yuanfuxie@stu.pku.edu.cn>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, christoph@graphe.net, sbardone@chelsio.com,
 akpm@osdl.org, tinay@chelsio.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 10 Dec 2026 16:04:14 +0800 you wrote:
> mac_stats_task() calls p->mac->ops->statistics_update() and reads
> adapter->regs while running outside adapter->work_lock; it only takes
> work_lock afterwards to decide whether to reschedule itself.
> cxgb_close() clears open_device_map, locks and immediately unlocks
> work_lock "to sync with update task", and then calls
> cancel_mac_stats_update(), which uses the non-synchronous
> cancel_delayed_work(). Neither the brief lock nor the non-synchronous
> cancel waits for a mac_stats_task() that is already running.
> 
> [...]

Here is the summary with links:
  - [net] cxgb: cancel MAC statistics delayed work synchronously
    https://git.kernel.org/netdev/net-next/c/e6a217149073

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


