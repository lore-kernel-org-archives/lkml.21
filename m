Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646374;
	b=zTAZzMFdXtgu2GhHXgzDyZhvvnYyZwixbvLwyQXDm5b/5kCqWOlL7K61msD5EcJd8k3i
	 UZyCN/CC5WbsW5WaqQekdh3QGnkvgPBWZ+44zTLjDM9JXoLdZjdCqOyJJofHFcne7gIWc
	 Mzq0ZvxqvS9FEseFgkSYF2IDQQWeXIfcDDVgHgXqxcxjc5uTUnAZ22z8dX2UQdcOYqrpb
	 pwOSU462c68oUpR0t0S7gd4o+SNClAzsX0dD+GLxBM+Su6k0/FRYqhH/ay4+a+4fm7+OD
	 RmY/dmk7sT1/BsPVp1ju/lGAGnK6SPUTzk+9sG88Qey+2PxPklLw1d4aaAKKUMY+JcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646374;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=8HMSqqbILij9PlcSNqbG//BSydeZJpxoVeGsY+mRz9Y=;
	b=2FvU8Y8MHTwLPLHiZssxYxMI7UOklg6aKKarGw0i/jlhnupHqDS56ookn6MUIEQO4Pd2
	 loVd9L8tIt2vS7xrGo1vAVV2QBcSl0ZTFo0M+xU2+O94aAEnybwH9EDigQJJ6kN8wzFO/
	 6/bZJDTEaNwOHMapL+FL81fHbxxsP0+4nTWl9pKhsHCXvWHv0OXeGwZyXbXv0ACgnJAeV
	 3GnHk8stSSx6CbSOKkKcuCvm4p93xrdtvv/ru6QnVRRqItHXccWxMK2vVNCoPkbcBExh4
	 spc0OlzKNzU7vFaArydb5v8F+F/fRHGLW31tb//cWvg49TfB4eVzxAk1Vwv7THA5BGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6UtSXXA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E06E606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6UtSXXA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4D01F000DB;
	Sat, 19 Dec 2026 02:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797646374;
	bh=8HMSqqbILij9PlcSNqbG//BSydeZJpxoVeGsY+mRz9Y=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=F6UtSXXATmHWfYeA27gb0NAHF/RP7MCcb9wZlT5VQjmVtmQJRgQRBPh7J8f+Zi8kk
	 9LlgI7L+B0LbWDw7bDzAFZTMWqwoExPHPyx1alo0RdPel5gyxVmepjIDR4rj5RqxKy
	 VlnONF0cNMB1svJMu8wCssKCayeaM3A9puWZ+uK3ypci+rUaZgqOgzF3USstY4QdMU
	 RAiAqhIl0DulQ1OucNpPOXsPG6TWTODDW3lYwEkI/iP6AgRt0JYYqYoyEL2N3KH19d
	 Z+bD5FRdmxcVHc5YGNZxXTNSTVrfFZJbUmUbwB+YDJQ0B/MX+hZbJgy69QVwK6SNkI
	 akfsbfa5ijoqw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBD53930210;
	Sat, 19 Dec 2026 02:12:54 +0000 (UTC)
Subject: Re: [git pull] drm fixes for 7.4 final
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9twxf0V3OjM+j6-3gougY0iLcvfUDrKRDnPSquUoxMVgTA@mail.gmail.com>
References: <CAPM=9twxf0V3OjM+j6-3gougY0iLcvfUDrKRDnPSquUoxMVgTA@mail.gmail.com>
X-PR-Tracked-List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
X-PR-Tracked-Message-Id: <CAPM=9twxf0V3OjM+j6-3gougY0iLcvfUDrKRDnPSquUoxMVgTA@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-19
X-PR-Tracked-Commit-Id: ae0542ad5667fc4714d3ccb02556e741411656e1
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f6f7e492a5adfe3b17e20a2baf178e4472de3cb6
Message-Id: <179764637312.2087866.9214910866198512709.pr-tracker-bot@kernel.org>
Date: Sat, 19 Dec 2026 02:12:53 +0000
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

The pull request you sent on Sat, 19 Dec 2026 07:16:43 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-19

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f6f7e492a5adfe3b17e20a2baf178e4472de3cb6

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
