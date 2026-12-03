Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340015;
	b=x5S/nk0P3d64Z8KldE9W7T8NzQGdJEi5wcqyK8WorBUl+q+qgbbUaQ6f7diShVkybCul
	 ZCAtYRGd+vwPQsR0LOd1aPp9Y5RJ0xYwF78VGaIWEYGS/7wBr0dEvNdDVzAD/f+wHR2mX
	 YdGhUUcO3KVYuBPOAkAzPhjF3sHtvNKOfOGFjq+tsQoSs68KzEZtGqAdY4g7Sbxp2V82W
	 C8Ztsp7J2PujtUeGFT8xpLkefo/U1pryIVdLdmMDZJTS+w3gunZuINHbMEBZeSVG14jJM
	 yjBH3UXlLHLebir5c3dvGS/+BwdPukl0VKx0ZlxkZIKyswgjBRShj9AzoWW6abXUu3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340015;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=SWZdKEzZZXYhMbR/yKsU4wotHtOYNTZL0H16FCbxL4k=;
	b=ATkLUjUi777OZALrMVECndWolOXNoVagZ5Dnr8FLJOrPkTfsTM0mmVw9N/F2woioSZRg
	 3wCfRlOhdlYRdyXxl5EBTlXa7TnqQIsGuV7pjJ9HU3K6S0VicU/1f7H80rmUAkRP/ET3k
	 se/Cxv1jMsYJ+h7YR/8pzjxt10d3Zt0f/7M+ezXydewydPRGOzMN62bESFgQhIeZPhDph
	 SgxmgWgg65csxNihRqQ82cOPDd/ehvjmNv1IJY7ywBBRxX4U+lboRbIvUHKEyR9hRwWFZ
	 sRHKlv303lFGQo+LDrvHeXdICn2NKm7UZi51a0g4XLf4N9UYdHAcfgTtKguBPmBDWiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooCFUpQR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3FB606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooCFUpQR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F1CF1F000C2;
	Thu,  3 Dec 2026 23:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796340014;
	bh=SWZdKEzZZXYhMbR/yKsU4wotHtOYNTZL0H16FCbxL4k=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ooCFUpQRzcPRtf9EYJBUM8gWv1ijaeCuk/x2zVtkBL9dyz7RzRjSWkkQQvxiOWa74
	 /sfn3Tw2C0MhRnxjqeVtAoaCYIpUcaT9KCeS6hmAtfbprsbosh1ndAtmbTywYVi0Tn
	 7nP/278D+QHe1kW7XsEhhqOTLqkSaDjwE1z6aOy0JWpA1OOP+6JlnF+pZu0LEPpguL
	 7XXFZWGf5NCrTDX1d6gAmsPb5y7N3p1BNKxzi14hwSyC1xKvDX3MPQH1VmE6gWF+Q3
	 LI0lH0c50589XW5N5MUkbQb9nhBO6gAuKD5U0M6wRJbC5w/s8gNVxOqIbzv9WCVzw/
	 Y0WIfuW0VtpSQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A05391B141;
	Thu,  3 Dec 2026 23:20:14 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [f2fs-dev] [PATCH] f2fs: expose subpage_block feature via sysfs
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179634001314.710291.2529725512823788076.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:13 +0000
References: <20261202214535.972456-1-daeho43@gmail.com>
In-Reply-To: <20261202214535.972456-1-daeho43@gmail.com>
To: Daeho Jeong <daeho43@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 kernel-team@android.com, daehojeong@google.com

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Wed,  2 Dec 2026 13:45:35 -0800 you wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> f2fs can mount a filesystem whose block size is smaller than the page
> size, down to 4KB. A kernel without this support rejects such a
> filesystem at mount time, and userspace has no way to tell the two
> apart. A tool that formats a device needs to know it before picking the
> block size, e.g. to choose between 4KB and 16KB blocks on a 16KB page
> kernel.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: expose subpage_block feature via sysfs
    https://git.kernel.org/jaegeuk/f2fs/c/da17865fca96

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


