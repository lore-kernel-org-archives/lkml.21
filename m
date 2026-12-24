Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080233;
	b=Rf3oi0oV351a1JP9TvEbPYjqxrFHIq3FLMKYRdM88lO/W8CVK+zIl0R1LtCyy8I11k68
	 j1ferlfXjqJTGvot9s2xm4CvfDAoFOQSp/waKR9kpbYcTIv0YVK8RETYjMZ8+EJJeHg/y
	 HLX65gpiUQX/8libxDVJyItzhDjfGJXyOu7EM5Sxf5Qif+pxgwG1745AB0vQuUncS1agP
	 j1hU6ush5J7Of7nrrK/BYiLsgWdRWYVQfJ5Ey/vY254drrcRavMbMC9gFqybLGkauYQVa
	 HJjKOX4PVXVXzu9rtS9w1ZkA0wqtm2FPzTCstJneC9ULXGmffOq8l/jMeQQdDZZkSTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080233;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=/+Tta0OEhilsCl9m4MBDXMmFwT2lmsIOwNYm9gg2sr8=;
	b=P9+oV4RKfJ4uwwgVG1ahREFWDFTbL2PM6QG5OkH0utlM/R6/tCmUuIQemTEhBQ6hJ/rK
	 YEAfwbdWbHjvb6ri84yBqIyCV9DdFaZFlExkOYb+VjKtsjv+ucuW+wmaqIa4B8M605wI0
	 k1TAVe20C0fpeHY5zI5exULJLRafWmJmbCr+Jby52K9UtYOFpGaJvB/1G+y2RHgL8KK83
	 UIWYhnI4lEjwF/H/VXzX3IZ338dZk33UlTrrFuojuvKyrkCsERUzwuhsScdNKiGD+ic4R
	 oKpAALZvOy2NOW+bVTWc5U+Esxp6gPb3IoUmIOaF//c+vvUNTr7C8e+dsojQMGD1MKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyVDwG+6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239B9606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyVDwG+6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 000421F000DA;
	Thu, 24 Dec 2026 02:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080233;
	bh=/+Tta0OEhilsCl9m4MBDXMmFwT2lmsIOwNYm9gg2sr8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=YyVDwG+6wHqOG9R4dcfzLrsr3jhjPGZC8zFU1rW8DLqZHZFedQbsYUVuItSK5gywH
	 9QOiE0MowPtKTDfuhcRBDHqa2hH0GzsT1FMujq6zujKmsjBKc5d0TbqSyDlLaO5vIL
	 I8Sb1MxwfG23ORdcZT3wCyrPXwjQ39DFkPNrATAwb6pkTX6sAFE5v8Q4LGutSTImkh
	 pvT2Rt746Bra9OIymBdz+TDnOh0u0ZQuV210rsAfg1XkMZ0/jbD6kd+DSlhppjDJKI
	 rqDhl9OCyU4aqDaz/4pfdUiv0q8PVaPfz45PDQUFMDl7YEvHnvSWIRyJEChnggQ+yg
	 /4cWvW/NVqngw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D2A3808236;
	Thu, 24 Dec 2026 02:43:52 +0000 (UTC)
Subject: Re: [GIT pull] locking/futex for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <179806758575.2122741.7558195792455683911.tglx@fw13>
References: <179806758089.2122741.8623621352650262847.tglx@fw13> <179806758575.2122741.7558195792455683911.tglx@fw13>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <179806758575.2122741.7558195792455683911.tglx@fw13>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-futex-2026-12-23
X-PR-Tracked-Commit-Id: 7e7e9aa97c2347afa08a5e92eecb8a9a77bca2de
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0fbfb202ce2fab71ba0cc269f6fb1e8b88fcee1f
Message-Id: <179808023168.2115321.4930756071356349150.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 02:43:51 +0000
To: Thomas Gleixner <tglx@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, x86@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 24 Dec 2026 00:13:55 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-futex-2026-12-23

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0fbfb202ce2fab71ba0cc269f6fb1e8b88fcee1f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
