Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973634;
	b=ZWhnU3WKfGXjDS70YbHbsbw3Pwqh6ftI6+zO8RT1A64EEVzeLL18RNKO2vmAsN15lRCN
	 Dbw3x5x8YPieTRsDwb971BfgzV/DyqmvaMQ8GnLM+dpA+IVkk+3+YMyoADrg72OH72zxa
	 V0IJeGiGpzp5zPURc0B07ZUNfecNSFGmMuxC04Fe41419Z/qPKTjVTswaAV6ND8louP5p
	 cYWiNY0pXeargmMgZphtxoRNbYGBFlRxSfwby0g2CHmxvTZvmuhjSvxYIP6p/gzeOFZQx
	 rnW1P7S1sn8xcDBTgSFJspdmm/Ebbdv6KREG3f2e6y9G/b87c7UIN4KIzhWrsk+oQOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973634;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=5xDtrY/85UWBgSjRpO2jOTnoZ0vM58AkMf3xl2E6LUA=;
	b=HGauKL7tG4PvxrNNOuHpIwFTACJFAPl3EafJYqV/lBtoS0prInGn3zNTV6ZoOGLZWeQc
	 mrtUna1fKVX0698HLkTdd4yGnWRiSlsYccL5H13bQh+XeS8qVkG8HvEUG9q2Tb2K4A+i3
	 vy7ZX+nuIJj3UpuS4piofcHQRJ5YkZWen2akNcpe2qUZYDnzM2MVVu4SYSsWBFPJJp/Z9
	 OavrvujKMfNf2JgyaWm5fwzA4ImVME/O+7b3fd+oqCLOWycgaAO8LUDXdysi5HPGgWFpL
	 tNnG1lvwHzO3YUL7S7FiPb5qK01L2bH4u1Z9AENClmG23mdjc6p+QT/XgGdPzGE5VYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNsgwMm5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC0F606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNsgwMm5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9B21F00A18;
	Fri, 11 Dec 2026 07:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973633;
	bh=5xDtrY/85UWBgSjRpO2jOTnoZ0vM58AkMf3xl2E6LUA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GNsgwMm5pzXDxGN7uCFnYUVjKlBZMw0aUJ9uXczzFWOVbULoO6YKzf9dfavjC126f
	 jKM7P0aS9VPED5q/gD1tQXTIIDSbrmWD865hIBMv37EpQZtXACbKLXHelLyY3RHIWx
	 yub856xRsgpqGI0lr40gEfuZj95ErxyUfV/YBqa1YttJWF3UafFkF2MIu1C2sES+pm
	 bUNIjoKQdkn7ZgQ9uTicepKBJcQBgPnz6/xwV6y+o5aDw6ze6MottMLD+KQF47Q5Cz
	 4n2NfUYast/oPsouK20NzIs0k8xAyE74AOX5UNIZ3acSAaEmGBbufP0RoXs5/jxfYD
	 NcmSFfC4+HJCg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3AE1380044D;
	Fri, 11 Dec 2026 07:20:33 +0000 (UTC)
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
 move range
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697363239.4142832.10175766570689013115.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:32 +0000
References: <20261117173757.15066-1-dennylin0707@gmail.com>
In-Reply-To: <20261117173757.15066-1-dennylin0707@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Tue, 17 Nov 2026 17:37:57 +0000 you wrote:
> F2FS_IOC_MOVE_RANGE only checks that both files are open for writing. It
> does not look at the inode flags, so it replaces blocks of the
> destination file and punches blocks out of the source file even if the
> file is append-only or immutable.
> 
> An append-only file can be opened for writing with O_APPEND, so a user
> with write permission on such a file can overwrite or remove the data
> that is already there, which ftruncate() and fallocate() do not allow.
> For an immutable file the same works through a file descriptor that was
> opened for writing before the flag was set, although f2fs_write_checks()
> refuses writes through it.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: reject immutable and append-only files in move range
    https://git.kernel.org/jaegeuk/f2fs/c/4f470b0d686b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


