Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973211;
	b=M/UqFKeSjuuf2UROPAequZhM7enoI24sthXnv9Q5ZHrSBa8UXdsLyR289MVTBGIUABQh
	 DmW63Rjg0hmSRXVGR+5D8on6G2GvPosAXhBo6u4/GVPiyW4EwCketlKZcMvkCAVU31NOG
	 DytBh/uX7mxBwvk3lmNhP70vEdATyFiIBzeB8/4VXJDsYj44yEzXIRZZLpXCQI46c6LAr
	 uvAgDGF0T6+gXopPcxLLAm4kAQsl+df61lPmOvPFvN0mnenWLMD1qehVyXdN2FTmTL7XJ
	 BftuXA3hP8baHzVkCtYLOyNiXBRAPZJhLnqn8nrNVwbmRbxKOTCq0Ec1QpBXhdq304g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973211;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=GcCHXKUcZIUeNGGkKJGxgLjLQZudQvtHJXbaIeWp+5g=;
	b=xnHD/h5JdIiUUdNxBjAO7KQR7DkPe02RasrFWEYRIMPs/CnKgKv0c6o2bb46FYevE4iL
	 i6ntXOe9MWBRbLHOdq5n/x3DSTKvKJsWGnjcrZRs2dXALNyFHjCSOuuqfT7NdEuogjOwE
	 A6qeooUgHgHJYrchHlDpk9xzDwAyELilkPFfE3MwkobulKMZRXouP8w9AWhnJesRGbL2K
	 1xjfW6nVi7qJF4nZyxoE4OsXPlbUcb3Hzn+K7wRinwWsh75+iw7sYccrKMZEeNxgRnI9I
	 GfVWLtYrPGMOO0FvwS5UI6pHlc9IpfbYWHy2EEXJpBYmfJx+ZZO/EJkiJirlxUV0CMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfsXP56m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CB4606A6A1;
	Tue, 22 Dec 2026 21:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfsXP56m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98D681F000DD;
	Tue, 22 Dec 2026 21:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973211;
	bh=GcCHXKUcZIUeNGGkKJGxgLjLQZudQvtHJXbaIeWp+5g=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=jfsXP56mbi2sklAoEKofZ/AiEe5XaHXxJ43VlHknuUSxWrZuHOiGdN1JJ4PYNmSCT
	 VicWRGYg8SoeotGW3OsKhorXUWnqNkJL4KFwpDuoHXVTue8Tc7lQY3/Kiz1XodkOn9
	 WwGWh+AOsFpKY1mb4rNglwgK25BzPmYFgiAyaAcQ4I4TeZt5DbvGoLQ+UlT5OJHbgn
	 9ZU/l0hKti8BayoNouGVXrm1v2xonGrK6kAmYAoAlzNMe9g1k/MXgEofSEy6qQwdOd
	 uM81gUUzmV/+CGp2z/mZZW+OVRZjSqXrPlbmyvS5CZy4BQZlrVA4npbMljnT1iidz9
	 g9NqFmUW4DDMA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 8DA7F380823D;
	Tue, 22 Dec 2026 21:00:11 +0000 (UTC)
Subject: Re: [GIT PULL] liveupdate: updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220-liveupdate-v7.5-rc1-80d52f3874f2@rppt>
References: <20261220-liveupdate-v7.5-rc1-80d52f3874f2@rppt>
X-PR-Tracked-List-Id: <linux-mm.kvack.org>
X-PR-Tracked-Message-Id: <20261220-liveupdate-v7.5-rc1-80d52f3874f2@rppt>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/liveupdate-v7.5-rc1
X-PR-Tracked-Commit-Id: d9ff51319ccb94098dc7a48ba04c1e4213e3922c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 204d9a62039b78714199e4e77b03d07618af1f3e
Message-Id: <179797321034.1264424.16491855944259996244.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 21:00:10 +0000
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

The pull request you sent on Sun, 20 Dec 2026 11:59:52 +0200:

> https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/liveupdate-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/204d9a62039b78714199e4e77b03d07618af1f3e

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
