Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111007;
	b=VdQ2465uxrgcwc3m7nKZc1CZzdzcZjEGhnFso5FumQPV33Iu5c5QMSmnR0gBjrf6EYcr
	 dnEsVbDFrzkjk4yhhtXVTq2oxarTXQjva74092hs6kBGz7mceV00b60IcN9+fCGeiZeHo
	 FXxI2ck+6gGDpGPVip6V6RR2Sji0Q+qRXBC50+m5cKe7TjOsJrY6hOvDW4/BH17rzRN3y
	 GwmEVhmmTKPMI4BrQKs/scCzzMesxVDOaGCX29KPh4QXjqsR1XoyGRI/q1/VBwSuEaq/W
	 RK8YLta4FkUDrrqmHPEyVxX5B5Q7Kjx1iMcw5WM6atnwD00NV71zoO4XV4OoASSoycg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=4os/J7hh/NmCEbirKA1Rwjiaj+Iv7zXSPixbbdN5Ibg=;
	b=dosFEzV5CDduMXBJo1LyS97HOmK7Y84OH3txLf++NJImNpIqMk4W3ainAN9zEEIcoJLg
	 m+v+O0CP2I3F3bSvr1rj/JX65ZOF8/e2DMxHdAzCj8TWAW9S7gY/GlL5U3xB6L4tiCGCE
	 rDPtqxcLW9PIgFj74X4KTNicZocoN149MBprEI8/12ReB+BiN34CsHSOKD8vexIf8+kiB
	 jB2bRjJzHxwjDDp6ai6+C+6jIMfVaUsMG0GxAknmWqA4icrBS/97YMoE32Esu/Z18MvuF
	 DUie52azHkIo61mjbC2eLaXMOyqKY9kpC4qbfnCiLcbVXqZWtGOtdHXco55kJ+oTCMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kFcd4/he";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F3D606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFcd4/he
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65D351F01565;
	Sat, 12 Dec 2026 21:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111006;
	bh=4os/J7hh/NmCEbirKA1Rwjiaj+Iv7zXSPixbbdN5Ibg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kFcd4/he9pBVYKRoIW2xkKUNs2aJvWE81UP+OGvZQbiHUlC9JtZF4WzJPPYOfyEgG
	 47JkbUOLfCG/YGVYfFJdrPjsI0b050qBtqM8dGsNerCUS/g3+ZrD/mD7NUpS0zVB7V
	 UW3F2ycgt3iBrebzF9VP7w0SDLOry80ntf54mQteyM+vXDS59aPpH0D9Ce6R5iXkq+
	 9zqnO/4jGwOQjy/UsoWeGtSh9IlKOLVODHMSk7MTx5ABcU391FLz2sEUowCV9TDxwM
	 L0doEej83WGTnmWBUPQOqAde4Vr9iDvZmtmI+Qd3KxdB6FBbcZmG85LcyBFzTbQlEe
	 E3CNK79tTv3BQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B4E3808236;
	Sat, 12 Dec 2026 21:30:06 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH RESEND 0/9] f2fs: fix stale data exposure on
 failed O_DIRECT writes
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179711100515.1495101.2907182916693619227.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 21:30:05 +0000
References: <20261112143355.2923939-1-jprusakowski@google.com>
In-Reply-To: <20261112143355.2923939-1-jprusakowski@google.com>
To: Jan Prusakowski <jprusakowski@google.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, ebiggers@google.com,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Thu, 12 Nov 2026 14:33:46 +0000 you wrote:
> Resending to include Jaegeuk Kim and the mailing lists
> (linux-f2fs-devel and linux-kernel), which were accidentally omitted
> from the initial submission. No changes to the patches.
> 
> When an O_DIRECT write fails with an I/O error, f2fs can leave the file
> pointing to blocks that were never written, so reads return whatever the
> disk contained before, possibly data of a deleted file. xfstests
> generic/250 and generic/252 check this for direct writes to fallocated
> blocks under dm-error, and both fail on f2fs. This series fixes them,
> along with several error handling issues found on the way.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,RESEND,1/9] f2fs: compress: avoid sleeping in atomic context in f2fs_decompress_cluster()
    https://git.kernel.org/jaegeuk/f2fs/c/9b55d6a0e60d
  - [f2fs-dev,RESEND,2/9] f2fs: compress: abort on read error in prepare_compress_overwrite()
    (no matching commit)
  - [f2fs-dev,RESEND,3/9] f2fs: keep old block address when out-of-place write fails to allocate
    (no matching commit)
  - [f2fs-dev,RESEND,4/9] f2fs: propagate errors from buffered fallback of O_DIRECT writes
    (no matching commit)
  - [f2fs-dev,RESEND,5/9] f2fs: truncate blocks allocated past EOF by a failed direct write
    (no matching commit)
  - [f2fs-dev,RESEND,6/9] f2fs: roll back failed block updates of O_DIRECT buffered fallback
    (no matching commit)
  - [f2fs-dev,RESEND,7/9] f2fs: roll back failed block updates of direct writes
    (no matching commit)
  - [f2fs-dev,RESEND,8/9] f2fs: compress: fix cleanup when a cluster write fails to be submitted
    (no matching commit)
  - [f2fs-dev,RESEND,9/9] f2fs: compress: roll back failed cluster writes of O_DIRECT buffered fallback
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


