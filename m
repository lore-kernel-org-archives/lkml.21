Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973209;
	b=rYW9H5TvMz5tOW3CCmjIo/c0duSZaq+2hnckVjDy8Ifk4a+DUcKbGUXxdjpY0i+1ZLA5
	 bxePVhmdwg1I/x7RoBZlxDQT7U0QpgluxUJJORZIBtsaexGFo82Vr+NoSyF/8b0cI5Yq6
	 e8BnYYMbZv9ZbdBmmHTYyb5fLoq9gLoTky6mYTfDMjHF9Buc/itdVSZYSLyMoCy8EkirQ
	 yISynjtDUeEV7qJdYsVmcTbZdeq9BG3mIWOnl0uE1xBXNSBxOMdfiPwkB2yy7ojBt1Ceq
	 cIICwF2/BJtVYxFacN7AgOURnQkcNuRos/0KlqWyke+p149Ve62+p/n0+/z4NtZCE+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973209;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=WRNPDpuz1QAP14mWI9bKC+etRABltEmSXJoLWFgjADI=;
	b=DhUWvA7cr3LlspYaoevjTIo8RlY4r0PeGyV8JPZeMNvas3TPnI96cbRuoVkyeuCCQmHh
	 ADxRtFEhBlTlk/7RBKhsA/nHRxVEOBfhPkkUX5/TjLDqm2Rwsyp9M7XxstLiyhKElXh+n
	 iH4YR1vYKy+DoQjyWduIwZvCrV7NO80pHJfKtzlPEIeXu7S1qyoWYQN7eGRcKjxPZQY5R
	 8t7nP3p7olS28g9TuXWr5v9ZGl0I5lmkUdQKfpVjYoTYJ5HZ17Hm3NwHjS3RLWvqYXLrj
	 rkRchN8XYG+i0hcBXfoDxTO1urOoUHgbmYcPIZ/ha9E0JHaUGhEKXAS39TY8AoRkOZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRbJm1im;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB66606A684;
	Tue, 22 Dec 2026 21:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRbJm1im
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F13891F000DC;
	Tue, 22 Dec 2026 21:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973209;
	bh=WRNPDpuz1QAP14mWI9bKC+etRABltEmSXJoLWFgjADI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=IRbJm1imjm03qwikAEiEShWYsCFxeRS2+zZV2HCnJgBVRlFPxIz8XWr230ZXEEpgj
	 c6dB+ParQI4Z/lxTmETs9P6FQLu0Omii2h7QBxDxhSqTEy7Q5Zo1kEfOeCqAV3wW9+
	 4Iei63nieJGzp/0fJZVOsb25an7Zy+kfLf+/Lbq6amPgxjE9jnuZaUWOBFjsEO7n3p
	 I4NyMeH8FpDnvZhIK/+ZO+jKH/8JM3Re7SZ7UaxX3g/cQ8/LPlcyE3TMPiM3vBnMnL
	 1ze68zy+mz04Pw/EM9r67UxWbnG9DQI03fZJq0EBvOyER6iuhuKrDBVulWzN3LFF+n
	 rSXvSEz5F1bDQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E1A96380823D;
	Tue, 22 Dec 2026 21:00:08 +0000 (UTC)
Subject: Re: [GIT PULL] kexec: updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220-kexec-v7.5-rc1-d80ef28c529a@rppt>
References: <20261220-kexec-v7.5-rc1-d80ef28c529a@rppt>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261220-kexec-v7.5-rc1-d80ef28c529a@rppt>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/kexec-v7.5-rc1
X-PR-Tracked-Commit-Id: f37797b0fc77d9813bf935495bd5d9c025f54b9f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 6bec19c7f0da5a9f432e8730ce9f41c64e9b4feb
Message-Id: <179797320755.1264424.16692675329544117831.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 21:00:07 +0000
To: Mike Rapoport <rppt@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 20 Dec 2026 11:59:30 +0200:

> https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/kexec-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/6bec19c7f0da5a9f432e8730ce9f41c64e9b4feb

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
