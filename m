Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745412;
	b=xzQc/+7Ba2vBe6Hw3hYAQHMmi5UiyWFI7Drxnu2dAkmcRjQ1wgiziP8pTRt69BPNGJTZ
	 5DR5DobUVgBi0RtHsbN7Hy4iPahtFbzNN8qbhTSe2J0EZsaoO2C9Ehl5myFRyGIiDHA1N
	 va+G+GhjCMOmJSGcTZweIkx1eyaAwP7I6McLbvpfQXo8cjN64wfMWB1rzgYHPpxF8yZNe
	 /ksVjsRsGNXsbCqyBv82JRaXwQgKi3ceFVKisOdZJIS1sWvh263nwPdAKN3k2GzsafD6a
	 vAo79vQER8hbk5Zn00mowaXQK1X3KFZ18AIWUXBlwhpHYW7JGADG+ZIbeO/CYd6t0Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745412;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=g3HIsGMEBBzwuIL4yUukSQN6TfXFnoc5b4QABGdR2J8=;
	b=L2R9WUtr+dlRW1GWpmLciQthvZevFqAisbwAm3pv2FpN+CvyhQFF77bCH2UhX04gW+9p
	 OmGVfzdg/5+/BQroQaYIih4sj4yoarluVGfnXdIrb4Z+ms6Ahh6YwU4ccXmGwwEaWffXa
	 ebz8fqJEzO5OY42HNoUh9ivAB+ZQMxczal3ibzsP4zSB9tsX0B4ypbR/YURiFAPapYTLN
	 lh+Gvxa5sbwtITE050oxi0WZUUnXpz/p73spO+IqFd7gaRrBg25htd3h493cgJ+ioxkPT
	 0gY/Pwoh9PlmbrCdR5r+hR19iZT5lEwS+4YL3aTWDTHATpbi/o6FP5bfcqPHdtQ5Y6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUn0RVry;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25119606A683;
	Thu, 31 Dec 2026 19:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUn0RVry
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC3011F000CA;
	Thu, 31 Dec 2026 19:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745411;
	bh=g3HIsGMEBBzwuIL4yUukSQN6TfXFnoc5b4QABGdR2J8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oUn0RVryyVYQ8ffCU8eJnYqxSLCQEsdW55mfXFpfUQDVsJKwa63d45JvcjRi+LNs0
	 ZmfnMC9WLaG5stVU6l2g5v+AjojtXhcOkz8L+t4AC3AjR0DZMgBiXpmzlxwvh7ikm0
	 w5MwzsUm2VuXDO8Sz8rHl92VqbWOVfOsPXohbb1mSUVGvuw2hAP9NUkStkFJ8K9GHZ
	 JBS2k2WklE3Rh7hJLuIWTQzPcD/o1QpQ9pepl/VM8ULAJNIZbVWvbfwpju3iFFLSYX
	 dD7vpJgJ1NR5yeyFCV7AgPTT4jVKB5M1cR+IX8DQZ5IMRoVU5TWcpKHSTf1/h0ej29
	 GkfjXh2paUhkQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6D36380820F;
	Thu, 31 Dec 2026 19:30:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next v02 0/3] net: hinic3: Fix resource leak on close
 and
 port state locking
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179874541027.4157065.15499866171670211597.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:30:10 +0000
References: <cover.1798280541.git.gongfan1@huawei.com>
In-Reply-To: <cover.1798280541.git.gongfan1@huawei.com>
To: Fan Gong <gongfan1@huawei.com>
Cc: wudi234@huawei.com, tengpeisen@huawei.com, kangmingfa1@huawei.com,
 netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 ioana.ciornei@nxp.com, maxime.chevallier@bootlin.com, mohsin.bashr@gmail.com,
 dimitri.daskalakis1@gmail.com, hramamurthy@google.com,
 larysa.zaremba@intel.com, vadim.fedorenko@linux.dev,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 zhoushuai28@huawei.com, wulike1@huawei.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 26 Dec 2026 18:15:17 +0800 you wrote:
> hinic3_open() allocates the NIC I/O resources through
> hinic3_init_nicio_res() and hinic3_setup_num_qps(): the CI table, the
> SQ/RQ doorbell addresses and the per-queue MSI-X entry array.
> hinic3_close() only releases the channel resources, so every open/close
> cycle leaks these allocations and the per-queue MSI-X vectors are never
> returned to the per-function vector pool.
> 
> [...]

Here is the summary with links:
  - [net-next,v02,1/3] hinic3: Fix resource leak on close
    https://git.kernel.org/netdev/net/c/becbe7b246ef
  - [net-next,v02,2/3] hinic3: Protect vport up/down with port_state_mutex
    https://git.kernel.org/netdev/net/c/c52b99513fe5
  - [net-next,v02,3/3] hinic3: Fix txrxqs allocation failure message
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


