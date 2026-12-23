Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064246;
	b=af0Z1mH3bJIYx7WvjgIrGS16wYF3P8Yh4FkHjjkCrWdyxvEUzc/8ah0tforg3HKViCmd
	 2ZdNkTE+CuGf8hNa/+bmXkqWczuNpC4cN6jTb6SEkKGhQcETfaQLGavXHQ8FWEHt3ILYr
	 0tkklNHGRGe6Vyc6e/3MavieDgUyyCmOYizP8Lyg8/Xs81jtWBulqOGQWIKGyoZyV9Ob0
	 ZVCiC2HajTCXPneTPXDPfle1qrHaJwabj/jkoZ5dMjyuAz+aHOrrKZPzTH8CIbEe0I+K1
	 qNc9ZA3F7LkY6QitmCTJOny81Ab0E5A9K0MJbc+nhkuhJTxrvW1lNIild1iJHkRhHTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064246;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=LYJM1uBgnhzOmzusNp1js+fJi/VcXo1AXRWYnvKheXU=;
	b=KZPvD9jVqBmaU3uF5l/SnLa/yIyFNBdSteDBRONxwvQAzKMNahVSN40fgKhRqavKQkRW
	 jijb0bQuEA0pc5cvVA5dGSm6JPlvTp0GwdmMSN7UlHzv/1ls4+KpWg8nZYAzZoBxGWarx
	 i0kI1TUCwI9sgMaA2JazZCDWDFn6WbBnEyjSTQA/417onyzDo9qfjbSv9rFQyHIcin4AR
	 PCsu17YK3jYG+oG9ZQREoZBr6QZAfmeGMWGuW4Jw7iibOFy2YCDkw+XK4ETeWx0nvzg4p
	 Dvh+QfH77fmYCM09z6V18boo6IBTRNo8ywL22WrOEYUnpQuJy5YayO2TUsM/mdgo6DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dYi/c5P4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0910F606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYi/c5P4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D80601F000DB;
	Wed, 23 Dec 2026 22:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064245;
	bh=LYJM1uBgnhzOmzusNp1js+fJi/VcXo1AXRWYnvKheXU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=dYi/c5P42eHuO58FIyKs1nydYiKq0Db6KM+fGA9AxjYqIO3T9vmfmRBCx5kd1YL2e
	 AEu23uXD+swnJ2vlJYBaORa62kLop6lWvTEicYjMv8NlmcwyWhXVJJBpD6Af2lhHa7
	 gU3UoztKBAidMgfk7tRrK1UcZmPZJMOumKYDmc58MZIGmOWXDu+5OZ+qqPK+v86aUL
	 iCOoGFW3+Aq27DyLtn8hUn5v1rXZgZJugir3k9lPUnyao1JrduksGGfy2tGtTys5Eb
	 PIlH52+vjT8nehBJAVpxEKMeDf0uK31OquNZ0BSVCmNTdjc/asuLyQyQABbOuziSWY
	 saA8KY945+6Kw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AF3BF3808236;
	Wed, 23 Dec 2026 22:17:25 +0000 (UTC)
Subject: Re: [GIT PULL] tracing tools RTLA: Updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221094419.10b28231@gandalf.local.home>
References: <20261221094419.10b28231@gandalf.local.home>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221094419.10b28231@gandalf.local.home>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-tools-v7.5
X-PR-Tracked-Commit-Id: a3b0ecd75b4be7f21b68b1f87a8a856a361b701c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 26e7742df67e7d5c777550f32ce64010f15d602f
Message-Id: <179806424428.2001529.17526767811815282281.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 22:17:24 +0000
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, Tomas Glozar <tglozar@redhat.com>, John Kacur <jkacur@redhat.com>, Chaosheng Qu <chaosheng.qu.linux@gmail.com>, Daniel Wagner <wagi@monom.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 09:44:19 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-tools-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/26e7742df67e7d5c777550f32ce64010f15d602f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
