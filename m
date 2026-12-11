Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973616;
	b=A43HfnKvJKE/C0uYPkWbgL4LsGD33jC6wDJAaR4QkIqf86CwRRlnjHA7oXF1iQUQZB6o
	 xx6tN/2rPGTHhjcBDsBG6PIpGVjIVGmXIXqn4O9s/IpajiHQVycj/SFyTw9cyVAKM94Ko
	 xGi9pxfzkQkYNgS2Jnu+PaOFu7Glrt+87y5/4qUuwsAbnLcsGmtHUeAy9CDM4Llzva3dJ
	 EE4JlVYPTZQAinS6a4WUwGN7vy5dkk5mQa/Y+yzPwkwZwR/k4s4oipxlLVG0ZVSFiHioU
	 y515Cp9rgn2dvqoohb044ClEozsneO9mMxrm7j+qHxJit3bFS0WFHEV5u87BLeAciPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973616;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=luPSkKA7cRE+XlJuVrYxvqp42VHAQdTFgaajkpVYJq0=;
	b=uZ3ZKiLZ4V87jLzrmXfkwoIvgar/IB4mSsZTGbM8tyjiGyKn+kbRNnaPZuzzKoIpkq5K
	 FN8mNLThRLJqpoQbvdzFk6KYjq+8ehxCfl9bY7x/fJxDZgi4VwQVp8e9e9Qez6kMGvCEq
	 aZTzPsTlFpDWVZX498F3aOL9rEEJoDnUy6We978tPamdJ6aapLsh+jD7toyXt3fTAzJ/C
	 TOch/p/2EFP2Lj8cvs63KvyF2FjCvKL3gE+8mEc4c4BRnabridrqFjXYm74yMifkIVZYK
	 CVdMuIA9UPilQqEV7sr3TepCkk3tMdATUq5BguhzLTn+48qcyS9xdnNpWWKMagPkhEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOPCccUs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D31606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOPCccUs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC281F0093B;
	Fri, 11 Dec 2026 07:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973615;
	bh=luPSkKA7cRE+XlJuVrYxvqp42VHAQdTFgaajkpVYJq0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SOPCccUskovomNfNmSVmc5VlgNecRk06g9qL4hmNiX3lqMet6jxgltDdZKrQP1jTt
	 I+6xfZ1I0w95jJ1CMrwqQqDBKfD0VOTHTzhKWAte0RUpSx4+Mvlj31g8L5BfUh+2xn
	 b5qVrtPqruqDlRQFPJcPy5z0AXzbG0lDZhPUcuQjBh6uRiulPUT7PTCts4gVn7cq/T
	 xaMfKoZbbPL0Nk0OLxqrCDGBmaMdokdFcfx9VTsZLpqekSGWE783Puo0IpL7Q9zS/t
	 Kq2u2AmSkNYvjw+m3vQjX5KqkjUrZcFBP/LXWT8YhXkKNYAcsPBDJ+EF9BDtxXHUk4
	 6olq+mQQi6PXQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BAD380044D;
	Fri, 11 Dec 2026 07:20:15 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH v3 0/3] f2fs: require write permission for
 ioctls
 that change per-file state
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697361439.4142832.11992676393947102187.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:14 +0000
References: <20261207235233.26615-1-dennylin0707@gmail.com>
In-Reply-To: <20261207235233.26615-1-dennylin0707@gmail.com>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, linux-kernel@vger.kernel.org,
 daehojeong@google.com, linux-f2fs-devel@lists.sourceforge.net

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Mon,  7 Dec 2026 23:52:30 +0000 you wrote:
> F2FS_IOC_SET_PIN_FILE, F2FS_IOC_RELEASE_COMPRESS_BLOCKS and
> F2FS_IOC_RESERVE_COMPRESS_BLOCKS change the state of the inode behind
> the file descriptor without checking who the caller is, so any user who
> can open a file read-only can change that state. Each patch requires
> write permission on the inode in one of these ioctls.
> 
> inode_permission() does not depend on how the file was opened, so
> f2fs_io can keep using read-only file descriptors and does not need to
> change. It does refuse write access to immutable files, so these ioctls
> now fail on immutable files as well.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v3,1/3] f2fs: require write permission for F2FS_IOC_SET_PIN_FILE
    https://git.kernel.org/jaegeuk/f2fs/c/8a89cf1fe259
  - [f2fs-dev,v3,2/3] f2fs: require write permission for F2FS_IOC_RELEASE_COMPRESS_BLOCKS
    https://git.kernel.org/jaegeuk/f2fs/c/8e5d8df5c6bc
  - [f2fs-dev,v3,3/3] f2fs: require write permission for F2FS_IOC_RESERVE_COMPRESS_BLOCKS
    https://git.kernel.org/jaegeuk/f2fs/c/8e5d8df5c6bc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


