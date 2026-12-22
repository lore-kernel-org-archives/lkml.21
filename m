Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904532;
	b=QZ6Vu4yR3WiYrTx2X/y3GQNA0IzANmGRdq0vzD8Z1fb6Z4TclKCD6IP3PNBJib4V9hjq
	 tRqLFjIJRsIYo8gDKGjsbOyz+2JzLO0lPTGgaCahAEZua17c9OqoEYSSADPAch+08Bbje
	 8EP0s0SLEYFwgUE1sRiZqzlaV4yng9iBkLJKG5g1AXtF96jM6kEtVZcvlZs0PM4j3O5Wu
	 dtyO4LndJJMZZR7R8vpjezt/pgv8JSXaOwrHiDUFm2dM6EDYC5G+QKHzUrZkb+edj0G7g
	 egQ1YkyjtEcHiJLdB+NvuAHJkiVCfWxqqzNuIwmmYlbQrbC/L6LEl66T9+toa8KuDXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904532;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=JjwqsTf6UX+4nLbP8W29FcgagYOnoQRHOX6BxrToGmA=;
	b=rRnExKQ4cLTuuyKrC97O5tkrBIpW3ebeuOhdB8z+8u57UGkSUH9GM22uve0MsgpojrEo
	 +hb6X1zvG01lG/OPdkaPkolw0dSPRgm4PKUaW5qXvTgRGKpbiFpo1QbC3nNobyFmmH00u
	 NMaLAFxKAamwDXG/4/4R0KVV80T7U5Z39beb2MGWuHyy4UQ1jJ9/Qu+P0mit4DN1QIf7r
	 LuhVOOMiy8cC4MOyVhWTMBZA71dKLu4mA/ZYNuPWnH7W86D+7nHocbvUEI+70+3j0Y1hH
	 q0rlv3wi1mZGN79kOL1yFez2nHNWeLJ9v2s6ZQcIyMkoY29PprThXE9CBEhp5QxCt7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8HyrmgO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DBE606A33D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8HyrmgO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3C971F000DB;
	Tue, 22 Dec 2026 01:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904532;
	bh=JjwqsTf6UX+4nLbP8W29FcgagYOnoQRHOX6BxrToGmA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=J8HyrmgOEREnhXKAsznq7wH0XHCPfvqPZuuyEf67BMq78QIKkyInQKHDZm6b2WIQF
	 QejnIREHFp63j0QgfHeErvmkfn0WVWKW88gtKP/+6+rAbdGfK4MCBUwvD/Sq1AplkW
	 Aqq+S6byaujrvRj72c0WQQ1TdqnxyFange+oJPylpPDjzyIv+3lItozCtp11GE+1sz
	 GRUOFSW8HKWCgGfcmru+dkZ9eu3psgoCFcpC9R4+Anhn5etldqnH4xZt0WtoCJeaen
	 ZrmGLACcC8PI7T84bfmpaWzH7RIELdTUrTYtU9q2QJ2Sk+W/4iEBGmzRLBc0B6TdwH
	 mg5G8OA1OshMw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9BEC3808236;
	Tue, 22 Dec 2026 01:55:31 +0000 (UTC)
Subject: Re: [GIT PULL] HID subsystem queue for 7.5 merge window
From: pr-tracker-bot@kernel.org
In-Reply-To: <53480053-o374-21s9-28sp-096r7r1nr40q@xreary.bet>
References: <53480053-o374-21s9-28sp-096r7r1nr40q@xreary.bet>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <53480053-o374-21s9-28sp-096r7r1nr40q@xreary.bet>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/hid/hid.git tags/hid-for-linus-2026122101
X-PR-Tracked-Commit-Id: fa2996fe594cf6724cb2a72a425dfbb9f6cff248
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
Message-Id: <179790453063.532978.5545377659015892011.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:55:30 +0000
To: Jiri Kosina <jikos@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 13:02:46 +0100 (CET):

> git://git.kernel.org/pub/scm/linux/kernel/git/hid/hid.git tags/hid-for-linus-2026122101

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
