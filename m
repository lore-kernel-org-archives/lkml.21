Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795991312;
	b=xKi1Q5kiHfaowCwXEU2rbJEr2TMdWi4HrRHyQBsvQzw8bhIAtVjnmjmQzVjIbzs/C0UU
	 juytpsN8KaN+1LRLwvFWAmCLdPFyPMQrNW4QiDuJ6jQ83ssUDyEC+SFoZ78W/2xSgXFUc
	 5pkvRDqXJ4AqaI+Bbzw0xMEHh+NB/lgDRccFEaMRrKSdPRLZC6+N0IfV60ZRFe8qzzsId
	 L79lWU4ZtAVSNucCvcr6LxEUeOOzKlgUFoO+/T842xV8pSRNd6XrvMvip7+IaFCIfcSlz
	 B+8d8VniTDhFzqtu4t6Vlnd1tBVkW/VmrfKeXilKIh4ypdKPvHRUoK7NwCAWBKicbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991312;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=5N9hPQvqhfzvkAKoHL0kRunIRKnkHSyfP5vd5EGHRwQ=;
	b=Nwd6iZzcEH51eUq0ngyeXJBwLA0TqfMcOWMMswr5DhmG0IJk4Y668jcNXQvEGdjQAOTr
	 FNkLorHerHX5G9WGyNplZyTz0CsFFQw7iLyzMgJsj/4+nypaEFIShSg8b9CBj3egtjkQG
	 Yy0y7bjbT0U+ZmuULkAYiqDD5i/L1FgWo01fJEfOgY8KL7w57iGvutSEn1k4T4kRdEf9g
	 6hlBhxIMt3D9IcBgWFZ5jy7CAqDZ93SiRRJUy1Yn7ulEIXCdpsDyQ+H+ULbODlavV7bB5
	 kjW12avjDp60gI66oO1bYvpBEqLDJxAfGl+juPB4DK7E3cKXB+dj+DwZbLcqJEULeFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXLE0Mrl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BBE606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXLE0Mrl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B83FF1F00896;
	Sun, 29 Nov 2026 22:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795991311;
	bh=5N9hPQvqhfzvkAKoHL0kRunIRKnkHSyfP5vd5EGHRwQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=AXLE0MrlAi17FhehzFfEFXIKRlBbYqr03gjq36cKwKTNGbXfXAac6mHBjWUmze+S1
	 kfbIoD5ypb+FvjqlplcRPDWOlvvxrZHQOGv0tt+EPdQBt20XfxmNXmyITXOLIM5yDM
	 pzowQi7bx/kCjwT715VDabaEMUyJvnewWW3JhCzq+ncDMsjzwWKMSUs2myaw2nnPHy
	 vvH+A2rIaTA56T+3CaZ5RRbZpPFAB1FSIxok3Xx9cOu6/KQyZ6notyq7nYhLfBuvk1
	 AE4PwQI7teyvRUJ82T/CGW9sMP7OG455IQQyTYqmoujuhmf+qlit8nuIV8PlV01W7g
	 wX4rkk9ewm72Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AEA1B392E9ED;
	Sun, 29 Nov 2026 22:28:31 +0000 (UTC)
Subject: Re: [GIT PULL] x86 fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <awwxKdMGhr2vALcy@gmail.com>
References: <awwxKdMGhr2vALcy@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <awwxKdMGhr2vALcy@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86-urgent-2026-11-29
X-PR-Tracked-Commit-Id: d430c96a291a9c2e7f9a279e8bf9ec252d18c4a9
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2b51da20dc62934a4add515a59043002f2d31d96
Message-Id: <179599131022.2457256.5247847811716332997.pr-tracker-bot@kernel.org>
Date: Sun, 29 Nov 2026 22:28:30 +0000
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, the arch/x86 maintainers <x86@kernel.org>, Peter Zijlstra <peterz@infradead.org>, "H. Peter Anvin" <hpa@zytor.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 29 Nov 2026 15:05:29 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86-urgent-2026-11-29

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2b51da20dc62934a4add515a59043002f2d31d96

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
