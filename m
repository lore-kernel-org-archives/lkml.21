Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969807;
	b=b0Ybm7fmt5hmsTpbOhgueHSeck63kzqYGKnfNYDXEUqQSTpfZ+MzyFOy8UP6IGx695Sn
	 cqz3bPzl5WRGtY+hQKIWFGzqdPSMkyoqu5xYlwNgvYgDbkClAAiz3IUiaLrRQVNIt72n9
	 aKxwO/LidpRkrvp/R/3L6HtX76LprwI6Hnbix34uuQsdQsX0PvVdEu6/w5s4bjaAML058
	 nWh/5xwtlo9MjfWWT4Lqpgc5DT9xTSsEScl2VGYNAVrnVmya4IxbXza/uktxT2wjYFrjF
	 N7YdlF2puM+pe3ftDqA3YuWod46HsuMfoadEOuViPKm5ok16NhUK0MQcdN4AJWVOyDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=TXW+1q+s0jDTSHjHwvbKVm5yRwuvhYTeKdtXfyibwHQ=;
	b=HqlT+hmN1JZ4UU5kkMCB9lf2Dd7fitLL31EOegnGrbwSv+J5aQVwpFrH+FGOj8pAoCkX
	 yVNJST3fU469jkW+e9+A35ErFJgSx9z9OeTC480qqTPrVMtPJRlt9lVJ+B8KHoH/+komK
	 4JQSyV9/o/BABpktB04yP0v6N9KrnJQ/IP7AtcI4548RrnbSOC0SA4qEqnwsRmh+yhWZW
	 tivFRufUqwq2IXxuHM+Pq8R6bts/dnYFMd5MiOrWg3j7Snv7v7HvGXIHnDp429g37PbQS
	 juTfxi6K8Aiiz++JDKokfOJvfmO0o5Qb0NbxCrl8X0SzJoeyaov8Duits51dwdZvq/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQAtWEuk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF03606A329;
	Sun, 29 Nov 2026 16:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQAtWEuk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B769C1F008A0;
	Sun, 29 Nov 2026 16:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795969806;
	bh=TXW+1q+s0jDTSHjHwvbKVm5yRwuvhYTeKdtXfyibwHQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VQAtWEukL5thyVBYQFFxCxIZwyuyT+a5GOhIESiJgGGV497f7eITbR45k7DuKitJM
	 vYLaWMgAVRE4qAahxnTVY5WcsRKUl4cJy5qdrExR5KetktAQ645j8oBFUisnBeONoY
	 KgHmhkWnTi7oe+NpiJ8gq2o+byA4+FNmL9dNjZJNkQ4BQ2dO7rLR0QqVBOcBZyNlm3
	 Nmd/oVBOTd76XBMtcaVtbxIByR5+0lHOXPV09hj4AMfH0t0aW+kdjV5PeSLLC0Kaju
	 6DxuUqcI9IGIzXZUNPuZqsZAYeCcMfypqhIRaesym/lXBgp4/whTucmK4qxW48Bfh7
	 hrGOdnkp2lGLA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE821392B1FD;
	Sun, 29 Nov 2026 16:30:06 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] vxlan: always report local address
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179596980524.2352772.17007431282327377628.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 16:30:05 +0000
References: <20261123-vxlan_preserve_local-v2-1-72d89179a98d@proxmox.com>
In-Reply-To: <20261123-vxlan_preserve_local-v2-1-72d89179a98d@proxmox.com>
To: Gabriel Goller <g.goller@proxmox.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, idosch@nvidia.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 16:10:06 +0100 you wrote:
> When a VXLAN device has no local address, link dumps and notifications
> contain neither IFLA_VXLAN_LOCAL nor IFLA_VXLAN_LOCAL6. If the device
> also has no remote or group address, userspace can't tell whether it is
> an IPv4 or IPv6 device, even though the kernel stores the family. FRR
> runs into this when it finds existing VXLAN devices after a restart.
> 
> Report the local address even when it is unset, as IFLA_VXLAN_LOCAL
> 0.0.0.0 or IFLA_VXLAN_LOCAL6 ::, so the attribute type shows the
> family.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] vxlan: always report local address
    https://git.kernel.org/netdev/net-next/c/7a3382d909ec

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


