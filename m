Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027016;
	b=vxn01j72pUjYVyK+Jp8NIe8Lzf467GSwiezk201Mk0SjiCsjIuUTmawP5bqHXqOoAmwD
	 dfycpbk5RKm7qL4MdIIYjgDyVqx/+kf14Cx0j4rgxpX0is/AAtrYDna3rbvn8UqXYJx8B
	 oQn4mlwD9nyZUkfCtOq55MYDWbCd2XPQRIdxgHXURbBNPFptRR6fNu+VYHYPc3AailFcH
	 08gi7FPIOLXs1XWC2v2kXwGDaaQfAeoJPu1UTVWu+RU6MCmG3zQxXnmw436Y36V7eSaf2
	 0QAjOCYcIk2oHk5y0ZxMDt9IKcfCEhrvl0jIciWwn0wVNm4+Mfnt2hJRjDfiAKt8kTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027016;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=zZ0ZExTO+GqZBPAmd5tDvdhBgZxHdyfGlEgdJ2gP6/c=;
	b=pAxvX9WSePAQbH5pWV5x3O2Fv9AVvZGW33sOlNHrKr8LCA8ct1QWVXW9HTxgUB1PJv2T
	 luaTJ4ItZca1MsemIfeCGJxIQhWHannllout5J2OIiCvjL4NXyDYFhoI25YG1FS8t2UtC
	 IMWsz/hfRvOH62uTKsv5Rl0HYOwKXZXMLX0aD1yYhNBIpEdmUPJ+NT9cu5McG4qxqT9kk
	 LTfS7fArLVwC6Ar8rBGhgxk6fI/KKN6T7piXdMXS8guFqbWOyjWdwawxw9NECZB5ijefz
	 oLNEfwVzkZQx9njoiJX2Br+7veV7GRYfD7Tl+uQc3SkP6AuKwzP5laR8T67m3ztIDlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghK6ZyUn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A740606A338;
	Fri, 11 Dec 2026 22:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghK6ZyUn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643A81F01564;
	Fri, 11 Dec 2026 22:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027016;
	bh=zZ0ZExTO+GqZBPAmd5tDvdhBgZxHdyfGlEgdJ2gP6/c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ghK6ZyUne1hTs4NFdr2bLt/io/mCZ15PHDVWyY9aMwmCKD0hltSZ0KNxcdqhIwGHy
	 qQsFNllEmlX3klETD3lCNK+HHdhDPXkCIaS30iUjMmcr3Vha9TDFYVOC/N8NI5Fln3
	 rZ4+Wj4KWxv6JG34/d+tWQd9OcJpMw8bVYna+YbnRBjPzbWCaWJGH+J1YIXZmAvDl/
	 qALiyTrdP3kFwH+rv8J5HYEE4uoHW6ccQ4ZjJsSzy9uGGtSwdO3cZ2aZ8ARlxuiKQ0
	 GGY7xSPejnkIHvsJ33Ltdm36P0Ofiaq89aFWy4Uz7gSZPyuQrJs8rlp8kUQ87zZJSQ
	 IFRm9YM2h2bLg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B523808236;
	Fri, 11 Dec 2026 22:10:16 +0000 (UTC)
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
Subject: Re: [PATCH net] net: smsc9420: init spinlocks before
 register_netdev()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702701491.976783.17124686769109721185.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:10:14 +0000
References: <3E0DE29C-0BDD-4170-8860-6D993EA99AAD@stu.pku.edu.cn>
In-Reply-To: <3E0DE29C-0BDD-4170-8860-6D993EA99AAD@stu.pku.edu.cn>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: steve.glendinning@shawell.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 8 Dec 2026 03:01:43 +0800 you wrote:
> smsc9420_probe() calls register_netdev() before it initializes
> pd->int_lock and pd->phy_lock.  register_netdev() releases RTNL
> before it returns, so at that point the interface is visible to user
> space and smsc9420_open() can run on another CPU while probe() has not
> reached the two spin_lock_init() calls yet.  smsc9420_open() takes
> pd->int_lock right away, so it then takes a lock that is still all
> zeroes.
> 
> [...]

Here is the summary with links:
  - [net] net: smsc9420: init spinlocks before register_netdev()
    https://git.kernel.org/netdev/net-next/c/2b591642db43

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


