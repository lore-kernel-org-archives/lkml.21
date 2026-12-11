Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973613;
	b=ltK009iDiusMVHBAUGKBIAOrZwEj0hmetlYPYwKnCB9Ee3sBkiYi1PG8KGt9I/YAx7HZ
	 Id6gdue9qHr4Vhpwwiqvt7QxTnLGD8Ns3MF74A2xi5GYi0yyof5n/qV05NW/BnjiCAzXR
	 zWg0aVZ+D2swy11ZYo3k2ASV+EW4tdgtxB3S6ngnlOY6H70J8zMQB/8fzplTsAnY172H/
	 uf/QqiUIAOk+gc3ESID6eaZDmAZqX1dV6jGoMVG+z/xCD6gf+socRa/4e1olb93E8oJqp
	 gZ4+J+O5AK6Ie4ekjg8eUL2Wo6UjMDHx+s/SxFM/Y36Op6hOqMqHU5cit/gUDTs/8Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973613;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=21jmt2EGGgrbD96aBC7uzMSMkKsf9zcponXukWuE/lI=;
	b=zYWfNK7Hy4wHQ59Bsv6Fde0sOsALqcw2lty6ajTyjhnhHmgiJh8c1LQzSr9RulXwvVYu
	 J39JIrloIhRGRjNUlTlHggg7d8Uy+GDRUJRmoPykU511Dc0ulXJ4qapfaQi7YBhFpsfVq
	 V5BxpKQPgYcmvLEZvQhAI9+tThsMUkyYN2ZtuzWU4Jh7nFFgC0sF8cS5Xr0C0y67RFj1x
	 tUvLfpPpbqSK0kYaIb6FCziGBj3quTDYbxng0qVTXMF1rFFqcetylsPzWrTq4RcbVQblO
	 t4sdGQl4LaSpo5EtD7ExM/rBVIWbim9YGKwEQzjp9AWBHKYDoPEuIqE86ggaXMWNEYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VU+bGtWb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4188E606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VU+bGtWb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC9E1F0092B;
	Fri, 11 Dec 2026 07:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973612;
	bh=21jmt2EGGgrbD96aBC7uzMSMkKsf9zcponXukWuE/lI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VU+bGtWb52cJI+MJLo59XEV6cuZMLP5o5mgAveCRusg+SwTdbPq1+VgeosR7uHZ2s
	 HKRp3zUmqQBvZAJDgmqRYHrWRDZ7wSirSZw2H6X4W5BGP0JNMXBvyZBi0N5Wl/J06P
	 qPSXsVhVY7SkK6gHKwzl1EixQz0CtCjez9jiM+5iEPR3dPyq5FKJ6jrjcQqhX+ZH4/
	 72VNHV59plblrFNToRRN/gQEpwUFckC6u+WqDl6H2rANYVN419L/Cj0mNuy1O44C7f
	 UCbkOHT4vOEg0V8DsbGb+hlxmHrXJsJXz5hHbGWQOk4LE3bnoUqZ98fc/ARNfholMh
	 +oja1ymqSe1RA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3D1B380044D;
	Fri, 11 Dec 2026 07:20:12 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: reference F2FS_IOC_SHUTDOWN in the
 going-down flags comment
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697361139.4142832.1683541352478336254.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:11 +0000
References: <20261129014106.57296-1-ndokutovich@gmail.com>
In-Reply-To: <20261129014106.57296-1-ndokutovich@gmail.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sun, 29 Nov 2026 04:41:06 +0300 you wrote:
> The comment above the F2FS_GOING_DOWN_* flags claims they are used by
> FS_IOC_GOINGDOWN.  There is no such ioctl: the flags are consumed by
> F2FS_IOC_SHUTDOWN, which shares the _IOR('X', 125, __u32) encoding with
> the generic FS_IOC_SHUTDOWN, while XFS_IOC_GOINGDOWN is the XFS ioctl
> the line above refers to.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: reference F2FS_IOC_SHUTDOWN in the going-down flags comment
    https://git.kernel.org/jaegeuk/f2fs/c/5975ec589dad

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


