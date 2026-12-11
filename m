Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965215;
	b=kthcCaf6xui70FqWqjvxW1xLT4UeRxgc5var3gqhVcMqbr/sA4fS4ZFtzTkbQ7imGhM8
	 hQRfA7Zfql8uOizofBwKbSMSWZLgPOgBA9JbUru8jRSAodwc/F95mxEu8ZHRrtE+NVrE6
	 lKgGiuo2vJ5ggySKq5LOQooZHEGJAco3lIgayn9aEyj5QsfUVI7G04t9ZDjKnAfw/JbA3
	 fIE9Ne1jFVCg7iG2YPmWk7oyp70wDAWNPV3aIzm1A8g7VipsVXps36h+aGzj32UjLINQK
	 r6+7wmWrl0agOBKB12QUyH06pTub/kSklY455Hfzh0yOHpMdUxyAfsd8BknfqDpHz5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965215;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LcavG6nBDpGhpf4KIAR/nn9jSw2NJHBM4/LOoM5Szos=;
	b=xxREYVqWCnJXtbgX8rJR4HteSJswAstxQHZ81p87fo/CucFtvsQL3+nvb5t8B8miTgtj
	 hngDQ3vM5hhrDpbbZV2rmEI77Ihi7sqxFsvQBu9l9IbNM3VbIytGI4U0FxK+Hq8pPqGz3
	 txbt8cP/+oTTnBNjXWbIXkfdgVVaYvpY1f2x4VT22Gqs2u+7re+UAjL03NU+1yhGyIw1f
	 VAj5pY3tzNoElxazp6nfNQq4K+CM6Euh3Z9AVGP9NQ4JbQFndJKlVxloRIpMzbhiJGOL2
	 W0N1CMACWFc76w0Yadxsq78ZnHcukumQSl8Pyo42F+eeCpUHqiUIhH8eCGTlGGS5J3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BsmLvuKm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB29606A6B4;
	Fri, 11 Dec 2026 05:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BsmLvuKm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C221F00A06;
	Fri, 11 Dec 2026 05:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965215;
	bh=LcavG6nBDpGhpf4KIAR/nn9jSw2NJHBM4/LOoM5Szos=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BsmLvuKmzuhzdEnWvEsxPqW+K+MAXXa1toVF15e11fLvbdtd2qs+k9mV5xyTiBicc
	 MEQ9EzonYyx99gQEqnP3E4R6+B+7+zo9UWjrd12XSgVC5qor0txrhH3d59fbstobtn
	 Hy8KD9zHzcvJnlerMNixx/KzgZEIOpBmRJZ5p/L+jKkRhyK1M7rTruCU7mZSTQ9uGC
	 0LJUFCZSgYlk/iSkGBRI+4ns1XeloOFptujMqDQ652uS5QAp9lOiLQIhRlGrSPxvbo
	 CPeGDQo6ZzpTeeIvMy/KwTmm80Wa9jqmdB6zB73BRUfE3D1dzY305ipA7YsfwcyrPF
	 w6615xUDiBAkA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 2DAE53800449;
	Fri, 11 Dec 2026 05:00:15 +0000 (UTC)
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
Subject: Re: [PATCH net] netdevsim: allow reload_down when current netns is
 exiting
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696521389.4077431.15467875798879738008.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 05:00:13 +0000
References: <20261204141619.1630-1-thanhnguyentuan2007@gmail.com>
In-Reply-To: <20261204141619.1630-1-thanhnguyentuan2007@gmail.com>
To: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
Cc: kuba@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, pabeni@redhat.com, jiri@nvidia.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzbot+a104228f8a378b00e6ad@syzkaller.appspotmail.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 09:16:19 -0500 you wrote:
> When a network namespace containing a netdevsim instance is destroyed,
> devlink_pernet_pre_exit() reloads the devlink instance back into
> init_net. If debugfs dont_allow_reload is set, nsim_dev_reload_down()
> returns -EOPNOTSUPP without tearing down netdevsim's per-netns
> notifiers (hwstats netdevice_nb, fib_nb, nexthop_nb), yet
> devlink_pernet_pre_exit() still moves devlink_net(devlink) to
> init_net.
> 
> [...]

Here is the summary with links:
  - [net] netdevsim: allow reload_down when current netns is exiting
    https://git.kernel.org/netdev/net-next/c/bca66007272c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


