Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969408;
	b=pco0oRVFv7yE2rpB1NpJ5qXo0VbAOyvGpfoM835/QJvKDFrwG2kqjPsa5fxj0TK/7pWh
	 o7Z+t/EeoYexA3ImzfFFRM3Y9l748tBfqZeapawADsOFUbfOll4f17yGCXLuXCpc7t6Ku
	 bIQYzLi/X7RNXFNVT0Di4GB73CwK9zWz+xpUGSUQ+dV+duVs1zyhfDsNzhmAE486knI4r
	 WsnSibS0C0O09XwUD6b8UVM/If/HKL7XLAp9TuyyX8O83XGCFXk1upRpNCMKvpihF/1g8
	 nskdFGbNY4iG4flLmDwU15uxJoo30cBc0J9O0l3M29F6madvPeeU5elxauyUjiwTfUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969408;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=vmzflXGMOOKeXFdO2scKRPtl+wM2JJC59j9LcdPy3uY=;
	b=2keNT/WW28Rq+gllGAAH7J0N5Hk4DBiP9q0nMvTwu5sBY9D0F1dmyKIUb1LZmaYNiN/I
	 Ly78InLjayuuD2LNmrg7xy76j44iypgt2fBtx0BG66ZbW112muZnTWSpL0lSUiyBONFPe
	 cZJnltn9iJGFtZZC4UXWvqtBZnOTZTheq/f7FjJvpvL/h69nFxP3k9Pd/rVmlrn+TeBPt
	 1dOz6FGivJLeiwBW1nFiSl0gTPxBJZvAk+4bxWl8Ald9DBKqR/ZW21iYLTtzR4EIRRcSZ
	 Tme8hj8nS51DoDhTXX0sjeA8XBoPsSuY8qi6e4uD3DlaxMlDw/+Fm3YtAx8yj9O13sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4TyYN5S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22571606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4TyYN5S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2D0A1F000D9;
	Tue, 22 Dec 2026 19:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969408;
	bh=vmzflXGMOOKeXFdO2scKRPtl+wM2JJC59j9LcdPy3uY=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=l4TyYN5Sjbx8/ttOdAACTLMsHkN+f0w5t4Y+OYOsy4EevxkVdmf/TT51YqC4MI6vw
	 +dkEC4e5sNClSWqqRUUVvuZ5flH5Ra8lNof7wJiUtGs2LhL8ce15gXO4a8rW/nfQHI
	 O39iWITeudhf9sII9idty2E7rRC9SG2nZJlv4erKPEJY5f48godNz89FdvnXjx0NvQ
	 0aSLeJF/Uk3aBC2uAOxEeVXXdEJx0/DWTW6HtP64zftemP3aQ5vkicDopaE9AN2QuN
	 36pOFuj7H80ptt6iZDjhIOaZjQbm5lTI1cLT8QwtPg5q/AxsOk3ISIKBoN23v+whyE
	 eBxL5dZ8zT/kA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D293808236;
	Tue, 22 Dec 2026 19:56:47 +0000 (UTC)
Subject: Re: [git pull] drm for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9tz5gUxMhmjQe5s0OuBg1zk1BrEBvjRjGZQ9e77NLVJvoQ@mail.gmail.com>
References: <CAPM=9tz5gUxMhmjQe5s0OuBg1zk1BrEBvjRjGZQ9e77NLVJvoQ@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAPM=9tz5gUxMhmjQe5s0OuBg1zk1BrEBvjRjGZQ9e77NLVJvoQ@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git tags/drm-next-2026-12-21
X-PR-Tracked-Commit-Id: d38fec6627e2e412506457d1c17f38a68e9bce38
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 361e242db296dd387eda145115d146b65919e665
Message-Id: <179796940672.1166485.7443399342518679701.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:56:46 +0000
To: Dave Airlie <airlied@gmail.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>, dri-devel <dri-devel@lists.freedesktop.org>, LKML <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 16:12:20 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-next-2026-12-21

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/361e242db296dd387eda145115d146b65919e665

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
