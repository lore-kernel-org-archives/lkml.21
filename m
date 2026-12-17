Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543287;
	b=nw3Zb+kqgasmcri03XABr8Sul4lcHsKpjpm7rDRuYj57ZsoeDm4JHZ0U0T31MfveUlau
	 UTEZYwCuY1hZxIzmJw/nEkl0r3x/86RYXh+SLeVPKW6JH2Gi8lxRjr+QDAB7PbAkKUlZJ
	 cNZIU/lJM/MldtUnJbKMVFuxJsOV5qVj8fsXnzwM2m2/1hF5+Fs+hXSPnf5zVe9NBiRQB
	 o1/EdAtdt38C8OR/pVyXwAN4umVG9+yeBL+DGdthwHXlfv0NJqJR+njJn3ZAzitvt9V+Y
	 nHPimQ5svIZ0J2G5pfc++MYI+DwFJYfPldgONk61rqiqvowwuOTH05rCjGcR7rPLpUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543287;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=OMMO0lsAyEZ2SWliVxD47TT1+vYjbQBFzm0UmoWPauI=;
	b=Dt/IqYC7/9WegHZ5e/EfPpcQvWClo4RU26dT+P6Ok1AKG1usXu0aowJAsmo17iRe1aum
	 CkFb+VuZ9k3gE7VGedLzEZQHWN/66MmkBhFr1zWFDI8gZBtjelublqlj+ja18DWpD59qB
	 IwjjYTWp5xM+WGAPNqh+p/KxceRxmmLGzCd+XqY/bEMf3g0qhHrrJx8YpxXlLQqwJpUkI
	 plxk6SBDnX3/KBKHjd18jFUJqB4VZebF/cPXz7fyyiF62AvOQLgZ7S9DBkY3tx3SxglTn
	 ftXxxoC5QSCET/hgwh1FjoLtuuNsmt1efmAwgqaC6ENF/73H/0GDSvaXZLQTDR+c3Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvkZ0X+O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E3F606A31D;
	Thu, 17 Dec 2026 21:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvkZ0X+O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B3451F000D9;
	Thu, 17 Dec 2026 21:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543286;
	bh=OMMO0lsAyEZ2SWliVxD47TT1+vYjbQBFzm0UmoWPauI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=FvkZ0X+O5hci9jwWah06lOReKTF93Y89qDSrx+ZNnv4olyq46keKyWuea9bbD4JmF
	 ESuvfEE9PGa+jux/o4ZrnIxaMYPX+TzAkTzg0yX0s4yKA05ykI+7hXm9vIs2xBmIFf
	 nfypAyDIhudX0PMLlBAsYlBD90lPW2/1BkYDRteDEDF4JBXfYEzyAvWkcd+1qf+1ET
	 aasfp2+cVsQq1CH2s9mrjDK1eqPm2EpJAm1HATPoWHvtrxXeaFGo7x3ncjjI8+mGQa
	 fwEr3KVHVVyBi9QNlP9MeQZicIzEq7l0kBJRK7h71yd9rG/LNtm24xpl4LG5bQImaq
	 1d3J3j+BjL/pQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FE11380823D;
	Thu, 17 Dec 2026 21:34:46 +0000 (UTC)
Subject: Re: [GIT PULL] Networking for v7.4-rc8 / final
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261217210443.2497224-1-kuba@kernel.org>
References: <20261217210443.2497224-1-kuba@kernel.org>
X-PR-Tracked-List-Id: <netdev.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261217210443.2497224-1-kuba@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git tags/net-7.4-rc8
X-PR-Tracked-Commit-Id: f1dc90163e7e78033f1b37a8a331f4c98a42c829
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f6d1bb828be5f391126146200bc99f4b4ad0fee3
Message-Id: <179754328488.725221.252600510255414001.pr-tracker-bot@kernel.org>
Date: Thu, 17 Dec 2026 21:34:44 +0000
To: Jakub Kicinski <kuba@kernel.org>
Cc: torvalds@linux-foundation.org, kuba@kernel.org, davem@davemloft.net, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pabeni@redhat.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 17 Dec 2026 13:04:43 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git tags/net-7.4-rc8

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f6d1bb828be5f391126146200bc99f4b4ad0fee3

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
