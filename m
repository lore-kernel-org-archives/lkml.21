Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760460;
	b=jWzYA/vyygucTiJEsz8VVyRcOfe6nQBTY4gIm1lOld9uM6KDtIKfk7oBBHC1bSiJWhth
	 RVoCh3WY/Dmq+JnrR10W9jP28568dNlDVGR23pmeKCOoZn8c2IxTSarLZH4ZrM3cN7kpw
	 UPjCLTYx2v1jPzS12F1pAJ4fjnINTNZjZIz2cDl8sxxUns8T5/ko1WltcL72Jn+JYrJxt
	 JuFsHXWTq916TjagzCyBUm0eloZZKezSjVo96qOvh6RCRLJ5zEjWUbRA6alfPZZRtDUSV
	 dnGFEGHwhyB1DwM20qAZoiFf4nLKA53I+yHwkIUpP93YXCDZKiey+ck4dkBDSxzYYvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760460;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ZcOHWlXNi00LBfUXWoiNZey+JvUhTRLNSBMVqhnBIac=;
	b=SQom28jRYZhMxOkt7/JNxvad4K0nCsnHIQGKjYt1va9kv/seE7OzF1A6hoHLM/GVptTD
	 ala2RQOjUuPFavRh5jYDaUEP/9DfBe1b0j6dy50/acxvxzSC8z+VADbiHBERFE9pgHjfF
	 7MEYwDRCoReXzXa5K/hDlwzJP3Qd5lzLm3GnO2wrWPiLyFMA5/brJZAw6J/jJeSz1JqUa
	 RlohsxY3/K2LNVind/jBZ2SZQoqgBax7f/2eUk7TS9jlagRPAmtxpx1cPWmFPSVqBokFr
	 /sBeMppcTyCm5ILGkdgIaRQ/SFnqkoK9ZXEHVdEzmgb3+XehnkLY8VjATBSyBesLtXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSy5xwIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67658606A687
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSy5xwIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43DBA1F000C4;
	Thu, 31 Dec 2026 23:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798760460;
	bh=ZcOHWlXNi00LBfUXWoiNZey+JvUhTRLNSBMVqhnBIac=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=lSy5xwIt4podDpppi5eTRLuHMkd8KlumlxRXnro77xPEcQmxv1cgK+5+PHBu4c/Mf
	 xOKBIRATVQesJDepOWoAxtH0sWxMtqlFI7xQixx4Y6vGQphelwMiTaui9yEk5H0AuU
	 BX/sVuq18nkyeUKZPkzy/+p3++r1PkVp6bDyosfUOUz3U+LkuUrsJ+gm91ybM9xKFC
	 HQsum9ZSQU+x05xBOhDIO4fduZJ4K4W4ZtTME5yuPPcorYQz40vH3lADl7twJZhDF9
	 xuSnBDDLtSslJQQTkyWGMuRlrwJlGXU39GfbAnU7rm7GyfD6rgIfAgogt2na/YPvoe
	 7hN8+1ulviYaw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CB82380820F;
	Thu, 31 Dec 2026 23:41:00 +0000 (UTC)
Subject: Re: [git pull] drm fixes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9tw16ka9eCQxqXx7_8ZFZJudd3DcBV18WHi=U91c6ka_Wg@mail.gmail.com>
References: <CAPM=9tw16ka9eCQxqXx7_8ZFZJudd3DcBV18WHi=U91c6ka_Wg@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAPM=9tw16ka9eCQxqXx7_8ZFZJudd3DcBV18WHi=U91c6ka_Wg@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2027-01-01-1
X-PR-Tracked-Commit-Id: 37f23d0c103e4c7baf8f1667e5e66150bbad4e5f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
Message-Id: <179876045895.40458.347333417568085262.pr-tracker-bot@kernel.org>
Date: Thu, 31 Dec 2026 23:40:58 +0000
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

The pull request you sent on Fri, 1 Jan 2027 08:51:59 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2027-01-01-1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/4282ca8931bb8199f569bb2bb46752b22b6b31f4

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
