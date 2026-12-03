Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321813;
	b=yFjOPrgT7uefg5sBX+u31FODwJ1BBSU1eLZVz39C/2zgb3k0Cuy8IV7rOrRDJjK+Cc6B
	 3a0/dmAMhHTjGKKl38inHG64gekM5jTzNpZGRt+qDRKzdGiaLFAEBQyZVgdPfvXrejE3M
	 Av3zP9l6y8XmeWXuMbkuHEuC3WyD89xQit/+7uDA+56evrzKsny3zqR/INamzEhrDdBcX
	 gkgaxUacLXiPFLBijwEw9CrFPoAApNofZ10iKLu07tjkH5VE1Cop+gVajteuNUAU/coIU
	 6LSzcKZPe+xgL8AqAFBM/9qfPuGVEgAAQlwA4GsxJwTZo28fvhlX9Pm4eV3/wdjzQAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321813;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=wEQoT7UdUhGxDN4HB8uto/jOvFuX18ETHmc9HAC8FeY=;
	b=eEDUlFC8Gu5vrofVIxhWbiu51GIEFVpqNNv2roo41z8VQGHZaSO5UBXIKcvdeJhMBDDZ
	 vHJm/FbhL5XG8enf+Jbzu8uatvOVlvJ94iycF90ieFfkvBoekHB5kWNQ7iYtSiQFT77im
	 oveZxbkGnavh7nQEMNfsz/wtmKwaBtJ73JLT7dzhSIAx9MIuQglHBU2X8tM15F8gsn5Nz
	 N5cAXaRu98egG5KtZXLPREPb2szRf/J8ydlH6AAvspEvGv5BF8WSraIfKYK8Ht4OQ1l9l
	 lXJDdfKLY8w0gpKvHIUuqj4pK84cpE/8o09CqRNhnZ0ORB0BiNbJyW1wuboxfCxaFqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUEIIMrG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58091606A322;
	Thu,  3 Dec 2026 18:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUEIIMrG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B3821F0093A;
	Thu,  3 Dec 2026 18:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321813;
	bh=wEQoT7UdUhGxDN4HB8uto/jOvFuX18ETHmc9HAC8FeY=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=UUEIIMrGoX9upBZB6gul2Ra+62GJsgwUXV1RCxrWkbhBZ/eI6aGGY8w3ZdG3Rle4S
	 eIsrXUCWcKZWEbjSzn/7TMBLLw5wy9XGcHBL4suWHXb4TXEnWeub0wug9FtjG9SP5s
	 2ytEQU4xNji1JlAqat8BkyE5B5at/t13M1gElgjM+lbnCFM1hxQANguzEd2FRJMrCA
	 rxd4X+8aS/x3rq/0Ixaggx0WZhEbEeYv32NQk90tav8aeqaB4pMpWy0jjiPHf0awwP
	 9DwcSFhbsVK0EiePhmsy4EZ1qCYUiFEtqmR72XL52ON3vtWIALB6dP/fIs9Cf9YJs3
	 CHswr8jX7nWbg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 0F9A9380DBFD;
	Thu,  3 Dec 2026 18:16:53 +0000 (UTC)
Subject: Re: [GIT PULL] Networking for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261203154853.335038-1-pabeni@redhat.com>
References: <20261203154853.335038-1-pabeni@redhat.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261203154853.335038-1-pabeni@redhat.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git net-7.4-rc6
X-PR-Tracked-Commit-Id: 90ae4042bd9f35a9098d14b1a12a43df9b326e2b
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 007722b8211f7b34fdf21b1e6a9c32497633ea29
Message-Id: <179632181189.109876.12390967395383821354.pr-tracker-bot@kernel.org>
Date: Thu, 03 Dec 2026 18:16:51 +0000
To: Paolo Abeni <pabeni@redhat.com>
Cc: torvalds@linux-foundation.org, kuba@kernel.org, davem@davemloft.net, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu,  3 Dec 2026 16:48:53 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git net-7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/007722b8211f7b34fdf21b1e6a9c32497633ea29

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
