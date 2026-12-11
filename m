Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973620;
	b=5Zhq9RV2l4Bghaep102v4sX80A52B6Erk4SGZdtdj39te2if1Z4opkVtx8NWhJbm+C3r
	 D0bz0MD3RNpxZL/zezOa0OV57nKEfxKGSQRSWnoC4Jki7Qv4ute9RBCtnjIC1tNMY5YbK
	 TCeHeMmiCA8EmsUXPexo8McXBm2LhFqB+DFNdnALUyKKi3vZNQTEvcu7GfaWk6DwdYyo9
	 jGj9KgHOOEiZS2gw9mc9T9oEC6l/UeXowK8UDPYagFSXH6ImbdEGwWVGh0HfPv0v0N/eT
	 Q1SOaYkIfq7qVAKqehEc9mDbPTwBZXGnlZlGKbObfklxNXZU3o9MUyL00e1rrV3bjAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973620;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=A1+OPX7S636mEAK8KE9BF1Dx/mEEgp61g7fjovlDMKM=;
	b=Wp0HdeaE8VWNNnX1xfN+MJ2gvBETIXRAiPIwgCxBaA8HYSVod2m41dqeiwqRys/DoxmZ
	 wCFERzwOFkBvwkvF0jtnFhLinPVawl7hhT8x2ZYjUIYC+cRH7+dvZ5Vigns6/WpvYQtGM
	 Ez6at9J/uJV2BMHLfse+oosFBBj9dFNj9M11f6OhdVVe+svFPBoFz7FuyABFwS6wdgMQp
	 Eewc21ij96p8sqNrEXmBwjdBklEqPUCys+Fo42DexySJQKDTAT0u/K1VSEYo1x498lQ8i
	 B/DmN4WCPKhG9oZFQTWSfHOKLcMkwwoR9PB3YE69wKoQhpTbcSoAM62Q3oX9S9jnzcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsWm7gM5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE71606A69A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsWm7gM5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63A641F00A13;
	Fri, 11 Dec 2026 07:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973620;
	bh=A1+OPX7S636mEAK8KE9BF1Dx/mEEgp61g7fjovlDMKM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=OsWm7gM5+rm5TQgJD26TJevlo0AVVPJBcFPEv+fdNXhFyk3IGpMh01NnSSwl5Zucq
	 LMGM7zAPqCmQmOTypMP6y8fO7BjBhH6rCculyGl0tLsQr8iERREQ0SfeFwUDlq5fYs
	 iij02rPucQnrHplQKt0k+Kl4iYOGab/LkilIMwTO2elXqvZyvOMyIwKhaiaMBZRvJW
	 ZANjV/2ODsNs8DHgZVt1hriB5DXrJsTXwHaKo1Ld4kK4JMiUq6/W2gZ1jejcFJuazc
	 QGxTcDq8jzeG/HhADka3l1keMNbOKVr9AgTJgwoIH4eyHTtlA3jw6JtXZZjaIAE4bX
	 UJAivT5uXwqbA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59961380044D;
	Fri, 11 Dec 2026 07:20:20 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject immutable and append-only files
 in
 atomic replace
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697361889.4142832.5085740737456755331.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:18 +0000
References: <20261120083857.40170-1-dennylin0707@gmail.com>
In-Reply-To: <20261120083857.40170-1-dennylin0707@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, linux-kernel@vger.kernel.org,
 daehojeong@google.com, linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Fri, 20 Nov 2026 08:38:57 +0000 you wrote:
> F2FS_IOC_START_ATOMIC_REPLACE truncates the file when the atomic write
> starts, and the commit drops the old blocks. It only checks that the
> file is open for writing and that the caller owns it. It does not look
> at the inode flags.
> 
> An append-only file can be opened for writing with O_APPEND, so the
> owner of such a file can remove the data that is already there, which
> ftruncate() and open() with O_TRUNC do not allow. For an immutable file
> the same works through a file descriptor that was opened for writing
> before the flag was set, although f2fs_write_checks() refuses writes
> through it.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: reject immutable and append-only files in atomic replace
    https://git.kernel.org/jaegeuk/f2fs/c/e39691585001

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


