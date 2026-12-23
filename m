Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064248;
	b=hH7iXczXXhJrs7D24Q2LdBjZJP97K5JTJ752bhh8y5F+NpMkoAvm8adkbff4JARa9YRf
	 2Dd5h37Pt96XzmzTfHiWn++TWaCKW1HUoT/WbJ68PFOveYlPRdZi0pHHiPcoNfauJii7O
	 kwWQOY+BKVwoXkQy/3oL5x2XODX4ii38In5uAx9G06C81E8ylBr3G/vJvZTnS+s4etRYd
	 aO9oyoSGhmIvjiGCdn22LB9bL1HL4wizN64+BCK4ODFnz/kQ41QTpgK7g+L/OEaiRRPUk
	 r1H0wv/9hxEbfTHlNxEBvqWe+jSgfybXVnlq3bU0aCnIXmCp+6hbersgy8Qkv3d4CNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064248;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ny3+WeXr3apG0j3tbKVgTqv45yr+sFa78Vwq45hmTjA=;
	b=4BIN96SZOiGadD5Zyx9C6IJR96EFjWg01eQyfBuZlYFv8uQZONT9xUJWKGyAD/3kmlee
	 jZ1GtLofKv2MTtEwGOo3ojwkOwdiNMY2egKfqkyvopQTWYby5+qx81PC1hcM2HeH6Psxc
	 Mmfu9PvUgNuMebt6IBPM1THc8HuAOsQQ3R+19BRJZXdn8yJ68aaTyGKoSRetJToggMcck
	 HhtOrNzt+A4QX5yCndJDFcMH+QQ112s+M7IBcL06ljfGR+Ua939tXHslrp7Q7jU30rfX0
	 9sgoqDPmoJ7WVn7XQzqehZITRB4jeog/GLtMeXToBUnzQZvn1igUhAxbs05GqS/aOgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GREKs5Dd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D37606A684
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GREKs5Dd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7967B1F000E4;
	Wed, 23 Dec 2026 22:17:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064248;
	bh=ny3+WeXr3apG0j3tbKVgTqv45yr+sFa78Vwq45hmTjA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=GREKs5Ddcxq54t58Hhc5aKaKUZZqN8u4vGJTu1JZ2ylZVhSrva8pryc8jvxQ6+ZmP
	 eC4lguvUEjm/WTTg6Chkw8BjhvH/N33uShwGPyAJNJ4Yv2vn6hqBX7t2VT8uwgZi9C
	 YbC29gXLhQV35QjVCMN3Ccx1D4yHlf4XquA5A1BLwYy5XUHJ41lQa4lZYkd0nKzDCV
	 WuRoWRoOQx1rq5XN5TaUbYRqjIcPRbzNsIgIV+ZftyQFba8qaxJv+xhG86w0u2Jwb3
	 XcJ/ahkaqcWD7nlEzRfLOfkrpFqoWbhCGfdHzjYdeFRLK5TsQjFzmzimfL4rCoJbcq
	 K8aXz5p+Lvqsg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC6C3808236;
	Wed, 23 Dec 2026 22:17:28 +0000 (UTC)
Subject: Re: [GIT PULL] rv: Updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221095006.08214d72@gandalf.local.home>
References: <20261221095006.08214d72@gandalf.local.home>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221095006.08214d72@gandalf.local.home>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-rv-v7.5
X-PR-Tracked-Commit-Id: 11d406533d439a176c38ac64714b06e3d8c8939f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 3fc2757da5b5b408ea257b3208b060008242a150
Message-Id: <179806424713.2001529.4400940903576448348.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 22:17:27 +0000
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, Gabriele Monaco <gmonaco@redhat.com>, Nam Cao <namcao@linutronix.de>, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?= <thomas.weissschuh@linutronix.de>, Avi Weiss <thnkslprpt@gmail.com>, Chaosheng Qu <chaosheng.qu.linux@gmail.com>, Heath Sanchez <heath@mathgraph.org>, Karl Mehltretter <kmehltretter@gmail.com>, Tobias Schaffner <tobias.schaffner@siemens.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 09:50:06 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-rv-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/3fc2757da5b5b408ea257b3208b060008242a150

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
