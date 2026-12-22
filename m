Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966904;
	b=RqmS8ZOzCFgERrLR/n7ROd5hlosjEqMnt2E4Xokk8L1bUrXqq+PoObHP6f7G94+KV6xn
	 MpfZ8zi1LiBuUQudqQskiZaunQuCjlYDMgdnivpaaF8/M8g+z6VeYm73xvaDjtYYiD6Fu
	 Raz1X2PGG2rEWHxaXrrLrNIRYmnQT/Q66Vx4eNLpozEbJi9M6SQQ+Nhy+aC0t/JRVPqd0
	 P42IwsU70htuBy+R77Mqx4LHEnIjksZyyrEIg56te8ZgGMtbPvRX/vWLEyALmpMfkZwVJ
	 OFWhpCljK1dnm9R08pQMsSaqBbJnuu/ZQkfYDTHB273AzHifYTg1kCDEAfZ85sGTmvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966904;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=pIKu61oajxDR4rarwXkcUB339LT/ioDOaS8InOQx1Qg=;
	b=PydLETHF2loaDlMn6Ps0QTjKJKP10k3P0uO4KRmwC2oFEi/xbbrvJJIv8pAMLAtcMwE+
	 joAHqF1vYYi82Zy80mBCjd+ZqfXJdz0wgKWJnvMpdEsT31JJ1T4f7sl+UtGW8sTT2izZ/
	 /OkUr+nsF4fT7VT8bqEBa2wHfYDtiMM426sVd1SIuGPVbf6ki6lDu8sgP0YdFmbgp/OWt
	 31Xo+0AxfKpCcZvbkMcH5AtCUcVJsGIRoR/R51nHmL161B/4GevPeKpSdc3HZYYL3wz3s
	 oY2EYFdNy4sEt7LsHrxkIRkjLuv/jXE/Gb9hSQRBB6xdmSSzpk1gDCY4jyTOPS3f7pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+AMRx9s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320C7606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+AMRx9s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 094D61F00AEB;
	Tue, 22 Dec 2026 19:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966904;
	bh=pIKu61oajxDR4rarwXkcUB339LT/ioDOaS8InOQx1Qg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Z+AMRx9sBu2kKpi75fv0j2M0qWOLkYeXTKxww7Px7P3KxTuqkHbx10fvno+eYX7FQ
	 IUksDBz+CxeTN3/kErtZNFDd2Fv9QsIvlOTPi6oQQIRuiLp7OKUK+9etKp5TOoRzZH
	 i8aPovJNxQiADOKhbpeknoLop7VPIZFgtZNBAzf/CXc9dr9OuxsiPcyCOfmnMJqTwm
	 WkXO+2eLXZCqns1TL9ESBonzXn+9oNVfnYIehTj/q6RRxwsV8sTUUNOwPSf2JhHuap
	 sGGPjkg9dWFTxh5p09ltutenWqdwGp+ZM3G0zeJCxiwxBCSFpp5Fql7KF+8hk5dWCr
	 Qs0aqW+D8Zstw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9F893808236;
	Tue, 22 Dec 2026 19:15:03 +0000 (UTC)
Subject: Re: [GIT PULL] x86/entry for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261222163732.3466419-1-dave.hansen@linux.intel.com>
References: <20261222163732.3466419-1-dave.hansen@linux.intel.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261222163732.3466419-1-dave.hansen@linux.intel.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_entry_for_7.5-rc1
X-PR-Tracked-Commit-Id: 135dbd0519cf7f72af120801ec7dbb79275a362d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f2fa17b80b4b1034cc040504a6779e1fe420819f
Message-Id: <179796690241.1112317.13257689685021234389.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:15:02 +0000
To: Dave Hansen <dave.hansen@linux.intel.com>
Cc: torvalds@linux-foundation.org, x86@kernel.org, linux-kernel@vger.kernel.org, Dave Hansen <dave.hansen@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 22 Dec 2026 08:37:32 -0800:

> https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_entry_for_7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f2fa17b80b4b1034cc040504a6779e1fe420819f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
