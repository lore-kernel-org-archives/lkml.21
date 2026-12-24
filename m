Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080238;
	b=mHSPNNGtecBv4vPYLAoA3nSftav+mJ6pessmnxt4WCmNQa6eF8muFMCPIsdqSQkpCMDa
	 IyXPFR/wapJ4KVYR9C+gxlVwNp42vUYWUQAQ+zKLGvgu8xojlz51ebq7mGd04gk+o7etr
	 Lscc1aeO4fuc4mY+/yCCsBoDiusY28JusFp9fupWOmxa8NzlqNbjSUDb41bekjE9oDzbh
	 LP+rc1ZaSh/090k/sa9QThKStycdQKxC6/cioAiPVoMD4tynjSOmBualsWDhiScE09uHH
	 n5Yu7PT3k4EK6VmeLq7foauTjDa82ev0W20mGy7+1aa8RDARAKo6QSeloDISLitmtGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080238;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=7rY4/e5aDV95ssMsQaVlq4pTmIrZtG5ykVgB7lPe2MQ=;
	b=IIKcynXgKj231Yrn7CC7jNOsGd4Wb2+g6IuTDOIkDFobfOhsSrhatceYLx97huO3eaZn
	 v7DTPpCxRbG0Fzl3yHTaGSB9jNQ4C/+vUKInryKjQarT8vlFjVRpovBo3PQySunotl+GO
	 ZyLjiRJxvD03d7stJcTH6mTuOPzIhRNguN8PZUcZDOAijxVdSn85StlwBYumEjvu/Vq4x
	 AVFGp6UDoOoxXl43jv7Pp7A/bPUBEl/0DtfBI97XgX93OL7DKo46xj/RIlf5Os1g7pBxb
	 TV+yZYMSYh0bLRsrBvsdcIriHG78eEKVWXVzAI3vZ8TI9EggPtZEAusITHMJRyQ9HYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPXVlRtE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A203C606A336
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPXVlRtE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C6571F00AEB;
	Thu, 24 Dec 2026 02:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080238;
	bh=7rY4/e5aDV95ssMsQaVlq4pTmIrZtG5ykVgB7lPe2MQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=aPXVlRtEB12rDM6RlcEQoJufZrnJI/NWZE67gngwWN/qKnx3bo+pLLB3XNLkQR2aJ
	 IknEjbg6JN+oWF6+oCsHAvT1I/Z/mQHzoBPokcVBFsZw4C2IrywXRGZGBVJte7GLqL
	 fNhy9vMzGl+INJ/TTsrm85HvOcAWKaXcC3eQacm1/ukUN+u1EaikuGmMelYx6mClqW
	 T0dIE0sAa0wdg7eTrrn8vHHqcrkT5WgZEwfOvFo06+KQEeK+3Dp9nE5CRXCY2GpEOb
	 rZngYZ8TOG1kWjfUijBIIwOtxljR4bbWPc9PDHhJNZOhA6iTDvh83NG3Kt+PefdhxS
	 tcOc6VTQF05nQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FA953808236;
	Thu, 24 Dec 2026 02:43:58 +0000 (UTC)
Subject: Re: [GIT pull] timers/core for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <179806758818.2122741.15175534029716636639.tglx@fw13>
References: <179806758089.2122741.8623621352650262847.tglx@fw13> <179806758818.2122741.15175534029716636639.tglx@fw13>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <179806758818.2122741.15175534029716636639.tglx@fw13>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers-core-2026-12-23
X-PR-Tracked-Commit-Id: 136b61adb9b8993564ae4bc40a8229459080214d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 92d0bdc2a407ff027f88b164da9cfff971310b88
Message-Id: <179808023700.2115321.471518185088177648.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 02:43:57 +0000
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

The pull request you sent on Thu, 24 Dec 2026 00:14:04 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers-core-2026-12-23

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/92d0bdc2a407ff027f88b164da9cfff971310b88

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
