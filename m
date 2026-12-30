Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659015;
	b=vqAtsBKNpwRfToKniIClxJWxe9VNBku6W1cofo8YbBG0DywHTK9f3MEuPidLX9WBzqQD
	 ti0HAK5GIT8L+v7/XNA/ySsMWzFRz8+OBLdRBPCvBR2MlNuGFdYO3+fbmFPEAxB96RlNY
	 K9EHxLb+ekvmNgA8w8253OpOLssyKnIdp0kJz1jFDzgK0js5PNK2GTiajoiDWR5XtFmJ+
	 lnxW75rheawVNl97HLiqi3lCc5nLI87zXfpNLNSvGswZ8/CaSeUnkBpG+bhXfe8K1xQYY
	 rAlMpR+1mVuE42usjiopcPjPPObMjhNdsUv9BfYFQg+hDLyLcy+sfOqVNZcma5LDg3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659015;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=AMvWEwGzZLhWab+8eW8WUSNHaA4m4xFM/aDtI6UU6bE=;
	b=Aq9igXU3568R9NFBfzlCzARjN9V/dg6k05XgHd8M+4yRmP3XN1awf2FwLESWrcOKK9Zd
	 KySxYZ9j9RM/5VSCRDU1lPXnjBRlkLiUipG3V3xMVGXoKqANBMjeZ3m07yauhTmu7Phz+
	 jobUNbMMC7ReIMUhO/BhILWnKF8/yxSDACsdFAWYVvPzZydWR404vRe9zWWYEDToQGDHf
	 +DUWcOcGCJigJ81QL5Wm7wrMvaxVbgqzUUrGy8qqBfnhORqfpSy18yvKXAz63XzNt8oDV
	 8vpeJFKXci7G2gpZ/BuX5Ua5kCKNLkWNoLOpc71aiKiRLetJ3H4o+16ss58hQb1H5uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cLsALi/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F21606A684;
	Wed, 30 Dec 2026 19:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLsALi/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7771F000E7;
	Wed, 30 Dec 2026 19:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659014;
	bh=AMvWEwGzZLhWab+8eW8WUSNHaA4m4xFM/aDtI6UU6bE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cLsALi/veDS7xDY09ARh2B7XzwTAShNjW/j3BC1cQVcpZSAK1LSZhLkLrOvKmyEAU
	 vRTS0EP5k96kf1YPcjUD6h9UMGwD5OndLqcUSdby1upYNV4w8yQf+nX1g7aMzQgRCa
	 RZIrqnDJR8heVMPPOrt6LsatPTosDCWskxmwyscGpu7zbQJQ5ydBmiRBxoKAkbWKFn
	 wRXy3Ko+CVWHNrdRQuDA5+r/m/8ibbAG82nq0TaK3aSMRIM2pzwEnXO5xdbkNXVJz9
	 hqmtIJCgunrYmCc5XhgGml6Wlf8U7z0/uUVDVmhuRgOlR2jBLcdfqO4aLjfq6DvGqI
	 LjK7i9F7LydUA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C88380820F;
	Wed, 30 Dec 2026 19:30:14 +0000 (UTC)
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
Subject: Re: [PATCH net] net: ethernet: mtk_eth_soc: look up offloaded flows
 under RCU
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865901328.3646847.8454592563497058398.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:30:13 +0000
References: <20261225-mt7620-rcu-net-1225-v1-1-a97796ac6030@gmail.com>
In-Reply-To: <20261225-mt7620-rcu-net-1225-v1-1-a97796ac6030@gmail.com>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 pablo@netfilter.org, ilya.lipnitskiy@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 25 Dec 2026 17:39:19 +0000 you wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
> 
> mtk_flow_offload_replace(), mtk_flow_offload_destroy() and
> mtk_flow_offload_stats() call rhashtable_lookup() without holding the
> RCU read lock. With PROVE_RCU the first offloaded flow reports:
> 
>   WARNING: suspicious RCU usage
>   include/linux/rhashtable.h:638 suspicious rcu_dereference_check() usage!
>    lockdep_rcu_suspicious
>    mtk_flow_offload_replace
>    mtk_flow_offload_cmd
> 
> [...]

Here is the summary with links:
  - [net] net: ethernet: mtk_eth_soc: look up offloaded flows under RCU
    https://git.kernel.org/netdev/net/c/8d65f0e52a8f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


