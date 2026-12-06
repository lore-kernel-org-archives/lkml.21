Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524654;
	b=VseX0Df9oXSGQ1Bue87YKtfDLqrsmF725TU6h8xLIVUIdSMY/DIYzn4DWRQqZHGYAg95
	 nYQmxrq/PWgSxaYLu0IvPgVCq53OiU9S4CAeIrrSKejVznHLP6pepQiGCJXw80maU0Sgu
	 mooymCcXnLrI5O3GSqSelvCakGcbQpIUbeK2Qawv+FNicoiJCr0kK7kY8hYuOZ3J5cyi6
	 cZ4DTLIFVXAjBeDEWNhpfT4KkDLtXuiS/3ycFhMqWFQ1Fa94NB1kFE5ihJ5LWWEoKjvV+
	 rlsN2nbfj53//nq85QTzNThfzFJD6sdX8eA7sBkyW3pvVZCira+D6Kpnf/zFfC8NmKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524654;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=bEsVnAysUzflWVBKEhFcq+Ubx4wjG7r1sRqU9UrjlD0=;
	b=JutYF3N6zNr2jCjbWUo7FfChfmzKhcyfHhwVDjJp+XtVNBFy5pSje7VRnsvO4tMdFYcS
	 fAEGvN7itne77JTQdq3XzwUvGmV6qDz/FXquGWVB9ei05jHYXFNl7cFLp2JoWJyKQ1FZh
	 aEYAGqaYNldZ+gi5HT7PrOQsK58ZRmz3/MFIMZunthjWxrsa9P9+hA8RkDebiV9AmN8P1
	 qDoa+AP7SWYkYGj6HXr45u3gQgnKweUFpTv56SJ8rbBEvniMXJ5t2bwJ7RjhP4us/od2M
	 IiKEeLjCM7jv5LhXB3k8t1h2DUlhqtnP+7/dA3zY2FVzIj4UpYXy8r9MYL0EmJS0B8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akyOEGBG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C95606A338
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akyOEGBG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61E381F0093B;
	Sun,  6 Dec 2026 02:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796524654;
	bh=bEsVnAysUzflWVBKEhFcq+Ubx4wjG7r1sRqU9UrjlD0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=akyOEGBG6vxbRwFuT8tCzSQLPl0E4RNmjpFET/RuqXv8YjP5talVtDayFTZLfP/3i
	 ye87vEwM1sOEB7QG/sbn4542VnDuhmtOCzS+DznDU83akSuOVILDLHAsFSk0+OE0Os
	 AG6YRFCdkwLb2nvfIyQGaiHSZbB2YAUBSHElP/ySMjEdLQqT4VNIOwUOCaAgx+ribC
	 Xaq7idSzeuNEr50W0aVK5k0WzOeTufwhsvMwLf9OP2qmOXK+MqCJaO6Q2GioUpeX1V
	 m9Pif77yl2s4jcZAQBdk2RCfd7GlpiL7rFstHxr+3BAugAyvCCKPTePk9h/YgDn/C1
	 DhAMMIUiYi4aQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BC63808236;
	Sun,  6 Dec 2026 02:37:34 +0000 (UTC)
Subject: Re: [GIT PULL] firewire fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261206015837.GA122439@sakamocchi.jp>
References: <20261206015837.GA122439@sakamocchi.jp>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261206015837.GA122439@sakamocchi.jp>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git tags/firewire-fixes-7.4-rc6
X-PR-Tracked-Commit-Id: dc6e8c0b700a8ffc7b1fd5731c8fe8e6727ebc0e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
Message-Id: <179652465289.2447158.14155942606815774563.pr-tracker-bot@kernel.org>
Date: Sun, 06 Dec 2026 02:37:32 +0000
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: torvalds@linux-foundation.org, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, zihengw03@163.com, kaloz@kernel.org, sprystaiko@gmail.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 6 Dec 2026 10:58:37 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git tags/firewire-fixes-7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d14d00a5fea1ee2540be6a2238314b7ba1e41f86

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
