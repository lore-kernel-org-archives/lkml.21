Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492463;
	b=NRjXuMlqUXJlW/2510mvhEkRAUmYP8u4EJoMYvg+OvTNIP0N0z46zeXBSntfF3dXY6lm
	 cK7FW+dEVNTQZ2VVs5G2sltHl4pIpk8XWBPoO+sy9hgJKKzIXBmaW0gT26EG7VYaonaSi
	 xgXP5ul+L+NSGkNRJX5Oinu1hFF4HfNG5Rddue0L3E89faqcoEMWloB2Ud8VqUXGzWHPG
	 e1weBMYINyn4X16nYar/Xh7T4s7PvY/SM/eWUNYbblpRz5Xo93I0qrBcVOsZ4sEpyfOyy
	 IA1+h40YO+xbLj5bAyH5eUShanyx2I2TCrjPTNyoohOJyux+WtTZLKDP9BNkYfR4iiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492463;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=CWKrW519CC1E8WGyMLmYHxiDcW9DZcud5q63hn4pRF0=;
	b=pcNUKyL0UsXwnr7QpmGoNUBGa3xGHDOrKdm0twsHSUFMplB5rDAP/nXwE7kVTKeEDr+g
	 wKnp64jfzbt0tu2RdVGneRbwKkuUu+URUrPMXw/BwBl5+dWtQqHVIEQk+AF04Dn4qKCrC
	 +wNGOY05XXxMYEhn2eWNfvCsN8+H7b89E36ILE9cXTreNKZA6bQQUQ0hc5GlRZZd9V721
	 PR/tv4vYfc2X4DlwsVpN8T3u4zdf0PPDqmA6viL0/QZH0zbL5b3WvWhoYkmyzKcECrK5K
	 /sXu3WwY0UD2EgmEzvgcbzlKR8Dd5ga9TuL8JG+HLqX5eeypz9BNCb9gRxoEnq2FzJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMoveEdF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A808606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMoveEdF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6615F1F00936;
	Sat,  5 Dec 2026 17:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492463;
	bh=CWKrW519CC1E8WGyMLmYHxiDcW9DZcud5q63hn4pRF0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=JMoveEdF8zcRGa5qB/egYr4a2wp7VCJHAOrcdtDZTDINTQyktFb/UWBh2ngWEMfgs
	 VuWnW/bjFlaviOMleA5AGCj4uR4MUYb7gE20HAXQJmuv56oOL/P0T3NiYAQR5jEEwF
	 bahNiYphCjjr+5tvbYQI4dMp1Ej7b6Tl8062DPSU09jp4VO1ddXOtPP/s1n5NBqJ5R
	 DvfYKiuuxN4XDQgJyWbZ43vbuK/M07qKswp1l9io+Fu6VBaaFTDhnQ/et0hbiVwGGS
	 FGPiXi4GMtPwtxa+tbj8L/4NBFW2GWFndQdJWrblFaesT0NyChqgeg1sOf/RzMs2Mm
	 +gaE9Pfr8/JeQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C683808236;
	Sat,  5 Dec 2026 17:41:03 +0000 (UTC)
Subject: Re: [GIT PULL] liveupdate: fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261205-fixes-2026-12-05-5c13201dc2e0@rppt>
References: <20261205-fixes-2026-12-05-5c13201dc2e0@rppt>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261205-fixes-2026-12-05-5c13201dc2e0@rppt>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-12-05
X-PR-Tracked-Commit-Id: 5b8a3f8fc1e81bf5ae4c77e8b644a5e6883466a0
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 8e5ca834ee396006ec90fb3b9e404bdb5e3357d7
Message-Id: <179649246187.2292506.15477838065584955466.pr-tracker-bot@kernel.org>
Date: Sat, 05 Dec 2026 17:41:01 +0000
To: Mike Rapoport <rppt@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat,  5 Dec 2026 11:05:30 +0200:

> https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-12-05

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/8e5ca834ee396006ec90fb3b9e404bdb5e3357d7

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
