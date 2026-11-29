Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985516;
	b=hFTXNddrnHs/RlvljSVQ/+00eFSYkqMDlRHISwsqqqvDU77a7rzw6uZnm/Bloaytt11f
	 hnS0tc9GmMkuMrLlPAhzrZ/NjxmVv/gWc6t+7WNB36mXQ0nqb4SLkX/rxnjIEwGmSsKa2
	 wI/l4c+I99FX2VpCm3/i5m7TRAQ7s1P5Ccb/lsoDltzuCKm1g88NfkaceLwf4bILbDzEJ
	 Y6M6s68a5jFw7z8gqMOQdWk2RO/0JfAT8usM28vr+nHlJ1ijyMDWAkN8MgZ2bXGkbrFK8
	 QtXVgYyshZdugK7ikbEoEiCXy7Ce0EbEblP/zBiVS8Yu/umicVJ6S6KhBhYglWehSqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985516;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=RQUrWS4WaEF1ax4muW6IrRZ8JVYJD25fGYW1LfvrTkU=;
	b=XTMnAYg4yDt50O6jGLCDY/9O+UH2DUcSvmJzghZkmuTuxb15c/kpsZ3u1MfU61DHYkA7
	 yqLhcs64mVK4o3Zb9CZ/E+fvZqRsTHEvx7KW2fbcxTqrCRmXQ3qi+bJtVJpHTuV1DddQM
	 ydTcWjQDC2YZY5eJl4sg4G9G43e1rX4C1ob7LnsUMJzuC5HkbAaY+Wsl64oCnRac0WnyB
	 iwgg9HM+HdR7KwR3cdPorriYIAg1i/HvWnvYynxBD/L0IPQNHI0G/lJFFAqKR8Ct4xaxe
	 tBzn38nUj0Jd7imJsgU63zf61PB0H5WDnxJZKPz87alxaw0D1sQvBaywFBOnLwg/NCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aUlJ/GBF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F963606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUlJ/GBF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AAE31F000C1;
	Sun, 29 Nov 2026 20:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795985516;
	bh=RQUrWS4WaEF1ax4muW6IrRZ8JVYJD25fGYW1LfvrTkU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=aUlJ/GBFUvAEfw4jb2ahjeFmICmT1TiRO1QDQmBGX+RF0Ub63nlONDEATyQ2rzbWY
	 HdoG/+GW/Ea2T3PxYly+GH29JrsbyBuByq3b/M8gGBBY6AOwrMpitWAg5d5/bfT5h5
	 EpwCIysyGJob8E499zILsTP9h5dIcvXoFrY96tmLGrN8O2xc4eLULXBKVKyGDuw2wn
	 Ee6taSBF7eM0Soa38Yh2Xj/ddCztXsibtIgbB03+Cb2ht6fbukd75g2UB7TNSqoac/
	 3OT66fBfS788kLZ2NpxSxnlvttVBG4Q+Q67hbGtq0V6JsXrXxae0UG8ZeVUBRTwFk/
	 SF3CWtapLBhJA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7183E392E9E6;
	Sun, 29 Nov 2026 20:51:56 +0000 (UTC)
Subject: Re: [GIT PULL] liveupdate: a fix for 7.4-rc5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261129084308.610545-1-rppt@kernel.org>
References: <20261129084308.610545-1-rppt@kernel.org>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261129084308.610545-1-rppt@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-11-29
X-PR-Tracked-Commit-Id: fa1c0f103fd68558613d3df76e222463c6e4fc37
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d89b56aeb013309b75f18c505f989fd966eda80f
Message-Id: <179598551496.2429923.18228626262138658713.pr-tracker-bot@kernel.org>
Date: Sun, 29 Nov 2026 20:51:54 +0000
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

The pull request you sent on Sun, 29 Nov 2026 10:43:08 +0200:

> https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/fixes-2026-11-29

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d89b56aeb013309b75f18c505f989fd966eda80f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
