Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207406;
	b=mB7TgcZ1vPp+1WaK5TP4C6VKwS0vsOQCCsuXJMEJRZSy/beDVgvfrjAw02OcjLjP+2XH
	 k56dJCNrA0f3Xuzp8sXpOJefwptNqmE+K0fcMEztdIeg2lVU9vF7/XGQ6HMfZhW7WNrYp
	 0vGW7WUsmyYydvBpLnh9fCXKeVWSrF12scRBC92Z9ELQHtHhivaZ38QD80c9NmK+T3A3+
	 kQ1lZm8tFnF4HcSsBhumYW4I5I/gFnl1mbXUzaWGUmuOmllZtEg7NKHMzFEcpWIYKrbpZ
	 52i3f0vjb8c204CcnxQ7IRUUtUyAS+z/gdGG3UYUD34g3HKtSO4q59jmUzK4WR/WlnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=4iTL7wDrQLdU2Xbu0Vsd74w50wDDqGt/7b3nmWe4dGU=;
	b=lKJw3r34VvMVvRvZxpUHau0ok3vz3taykWAXLorfrxHNdAy7giPQMVhevEFRqr1CziwE
	 ZsxUbqIkJTKSI/Q0evGBxPd9djzCj3SvtNx66Tz7bBbp+ZOUBYkmHaviAxLNsrrwRSyK1
	 z+v7QJuCf/wHut6j2/ygUSl35hGzpFiTGQCRgv+l6UxKJWn6Hra2n8qVsoQuWV6wopwQq
	 2ip3PiUvHEE7pECcGx202DWzIHkIApPfGbGyozno80lU65uMlS82Hzsqx1whUIQlDlSTz
	 YmlUBFnnN5xeSOmDvs2qcnRnG863Yjwk9dr+GxIFmcCI54AlQvgXOpA4yar9yhI8JYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jeHtjxs0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F92606A32F;
	Wed,  2 Dec 2026 10:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jeHtjxs0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3F541F00896;
	Wed,  2 Dec 2026 10:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796207406;
	bh=4iTL7wDrQLdU2Xbu0Vsd74w50wDDqGt/7b3nmWe4dGU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jeHtjxs0IHPyyeZQyaFbeNrHfdn1qNmhmA5sO8vyBqW07WJk7PejoIRD/x179Dh5d
	 YVq/aHDpDBieT5vaPSJDU2I4juRA9O9T8NE7GljluxfZxtZq47i7mGA22UGuA2TTrL
	 sY/aW6OZ+XeMct4p/sKdSdvKsUMT2gv1Rl24qQ9nWpq1Ck1WHvo77VaAqt+nhUty4N
	 Xf0e4ieluZQbt7cy7jInw1XfoYuqdCU54f4DmuKAJKCRFzdLoN5Kv8oeOdmC+ZyT+6
	 6KtEmfssDEyvha7gvVyXIlFvTIYo/+/hebM/y/CRzP7+hjO9whKEbuuhNXED412kQo
	 8OeoKIcIO1rcA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB9103808235;
	Wed,  2 Dec 2026 10:30:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: dst: avoid false sharing between
 tclassid
 and __rcuref
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179620740475.1357200.11750723852242620651.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 10:30:04 +0000
References: <20261120061604.3676605-1-jiebin.sun@intel.com>
In-Reply-To: <20261120061604.3676605-1-jiebin.sun@intel.com>
To: Jiebin Sun <jiebin.sun@intel.com>
Cc: netdev@vger.kernel.org, edumazet@kernel.org, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux-kernel@vger.kernel.org, tim.c.chen@linux.intel.com,
 tianyou.li@intel.com, wangyang.guo@intel.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>:

On Fri, 20 Nov 2026 14:16:04 +0800 you wrote:
> On x86-64 with CONFIG_IP_ROUTE_CLASSID=y, ip_rcv_finish_core() reads
> dst_entry::tclassid from the cache line containing __rcuref. Concurrent
> reference updates cause false sharing with this load.
> 
> Swap expires with {error, __pad, tclassid} to move tclassid and error
> into the first cache line without growing dst_entry. The structures
> that embed it, including rtable, rt6_info, and metadata_dst, keep
> their sizes.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: dst: avoid false sharing between tclassid and __rcuref
    https://git.kernel.org/netdev/net-next/c/24f23927ee6d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


