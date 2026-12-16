Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435453;
	b=IXI4ennJzJZJ7GyFgD0L2cSUhFvRDeNbZAroEYo6kbVfoRO6WmsrW+Pnz0CWt7vu3DAp
	 hkn8MoxVxIwDWD2ACffjJsQBaKLoZV2Vk7CT608F3ryvwyS5qPGoyFqn5zUA7aHvF4Nby
	 FtPeBp1N1h+VqA3g27ncqU65KUDivaWKw262OfTl2PE2sOhIF4kkcljf2yTLGWj8GfpY1
	 5K1qCGOWUUx+3gjGuUGeettGVPAvH7qDI3m45moC7pi/0cmkHntbOli2qNDYlOStQ0Ut7
	 RNch5fJdyL0E1t6IsWrDCiZ8sJOUIBTx53bsJw77s9Yk3v1CJ46ba/PYzPJGH5WrFQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435453;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=H/UDiSPMbR0CgjXILWEEX+aSziKGFjEU3mh/rBz5dTY=;
	b=a8snXf+JQ+E2xpcZra0J847NnZOb1FKJXHrzCzbwJEOLn+Y4RDWX9EI99M+zZGk7Lq/5
	 8R4d2WhCS203KJznWOQ/liUU30VJ0KuSA5cH/RoE+nSLpf1TJHDCkp1tGm8DyawdL6qK5
	 +D7dN2pJqM1BTX8ZhFH5RSaUQ79AJmbxeNt9TP61QkS9Jyl5+OBjWD3vPA9oNC6zRkTVL
	 uvi/K2sJ/J02si0/sb3ZlY5o2tfJHADqLrJFyJ8OgGjiEvi1SNi1/Iw9Ka3Xt2AV5AQCY
	 QykWrHhjJhDyUu3fLwT8+HA2L4k/52835HdzfT1+7UNZsrbU6MFTSMVwErUQiNAk/IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltt9yl9t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937C2606A322;
	Wed, 16 Dec 2026 15:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltt9yl9t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95DE21F01562;
	Wed, 16 Dec 2026 15:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435453;
	bh=H/UDiSPMbR0CgjXILWEEX+aSziKGFjEU3mh/rBz5dTY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ltt9yl9trjw2MfRQZCdq/USwGgVQhN/PzT/KGEyZJXhyERt0UILs7ZgHdWPizzkT4
	 TSSqzxjEOGx/eabZXWvbo1J4TsQW6zCbRyKC5Q4rlFksPMn4PTo3MIhbEM9K+R22su
	 vzaID5F70klZkmvBh0NaryzLyorPTdEE/sar2mLoTuNA/p9L87ciAfM8xIhArbOvOd
	 l07BVT+X+Pg2wDdQlcBYuLxvXoFe+xH2luZC96YIkTJ4KS06ZHz7s/X8+/1X1OvawJ
	 LpQMmzlLuZko9JArCSDADHBBOVLUZHZHhU0UuvOLHTW8rjnYqmWCRKad0iCdDiWejO
	 QnR5ZTUasl+GA==
Date: Wed, 16 Dec 2026 15:37:29 +0000
From: Simon Horman <horms@kernel.org>
To: Bin Luo <luob87709@gmail.com>
Cc: James Chapman <jchapman@katalix.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] l2tp: hold module reference for session and netlink
 ops
Message-ID: <20261216153729.GJ192805@horms.kernel.org>
References: <20261210074911.501-1-luob87709@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210074911.501-1-luob87709@gmail.com>

On Thu, Dec 10, 2026 at 03:49:11PM +0800, Bin Luo wrote:
> From: Bin Luo <luob87709@gmail.com>
> 
> Pseudowire modules (l2tp_ppp, l2tp_eth) register callbacks in struct
> l2tp_session (recv_skb, session_close, show) and in l2tp_nl_cmd_ops, but
> their module lifetime is not properly pinned:
> 
> 1. l2tp_ppp takes no module reference at all for sessions created via
>    netlink (pppol2tp_session_create()) or during asynchronous
>    l2tp_session_del_work() after a PPPoL2TP socket closes. Unloading
>    l2tp_ppp while an L2TPv3 PPP session exists succeeds immediately; the
>    next tunnel teardown, debugfs read, or received packet then jumps into
>    unloaded module code and panics the kernel:
> 
>      Workqueue: l2tp l2tp_session_del_work [l2tp_core]
>      RIP: 0010:0xffffffffc002b611
>      Code: cc cc cc ... <cc> cc cc ...
>      Modules linked in: l2tp_netlink l2tp_core [last unloaded: l2tp_ppp]
> 
> 2. l2tp_eth_create() calls __module_get(THIS_MODULE) after rtnl_unlock()
>    and after l2tp_session_register(), while l2tp_eth_delete() calls
>    module_put(THIS_MODULE) from inside l2tp_eth itself. A concurrent
>    tunnel close can run l2tp_eth_delete() and module_put() before
>    __module_get() executes, underflowing the module refcount. Furthermore,
>    l2tp_netlink invokes ops->session_create() without holding a module
>    reference on the pseudowire module, so a concurrent rmmod l2tp_eth can
>    transition the module to MODULE_STATE_GOING, block in l2tp_eth_exit()
>    on genl_lock(), and unload l2tp_eth after l2tp_eth_create() calls
>    __module_get() on the dying module, leaving a live session and
>    net_device pointing into freed module text.
> 
> Fix both issues by tracking the owning pseudowire module directly:
> 
> - Add struct module *owner to struct l2tp_session, acquired via
>   try_module_get(owner) in l2tp_session_create() and released via
>   module_put(owner) in l2tp_session_free() (in l2tp_core) after
>   session_close() and all session references have completed. Remove the
>   racy __module_get()/module_put() calls from l2tp_eth.
> - Add struct module *owner to struct l2tp_nl_cmd_ops and guard
>   ops->session_create() and ops->session_delete() in l2tp_netlink with
>   try_module_get()/module_put().
> 
> Fixes: fd558d186df2 ("l2tp: Split pppol2tp patch into separate l2tp and ppp parts")
> Fixes: d9e31d17ceba ("l2tp: Add L2TP ethernet pseudowire support")
> Fixes: 309795f4bec2 ("l2tp: Add netlink control API for L2TP")
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Reviewed-by: Simon Horman <horms@kernel.org>

