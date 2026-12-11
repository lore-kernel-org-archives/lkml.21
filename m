Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973631;
	b=X5X3SqcFKt2vcwIOJfbvwESb8gw8ST0o8EoGg4Tla3WhpvSk1DKsefWHOYCSefrJdrWc
	 oOV00go75h510yPmZ5ovMPkMpIac1ipzTp1G8pQRuU9r0BMue6vtiKufdGC+A3bQi2E16
	 w4vPKZp1xaQA2Zv9lNPvM5syln+22vnfd8jFvy07esi2q16b2hQRer4QJ8KMwh065Z+9e
	 P/YneMB/8YtfNDnrzfw7JnT4GAub2NjjsfRSpqlE/frjgGa2T2LEQbfGDbYy2LorUd+96
	 ClDH0SbgvX6iV85fyMgkqxcOvEpSFLzWpcKrBwX6DhXRc8nzG5kYmqkJTjFpEg0sClQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973631;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=G288Y/xkJVL4xfSbUR3yeodfM6uAmL0uOX7eBNtfdpE=;
	b=VMgphV9CNs0hgKtGPzPzeo8f8rRJ6j3Yf2t9ezWRTGPk2CaiVYjkdeS10WYwJL0VUWhV
	 e7rt0nPg0V7KAbIsj2cXhCp4YNWZ0WGJ4ufyUXHZ4iBsk3QSIKfql9e1HQHXDgaEH64GH
	 d+io/Zj3ydL6ZTX8RSQ16JXdMDSEXWn2YjbiigyoQxecDZAzDwQN5Kkq1ncKD3Nj0Atjj
	 PeCfJI7w/0ASdvGL0yI1m2OQBMXKDBEdjqM2vDhPbOglDnDmfnX77PHjFKCsyxmCz3jxF
	 nu8jCJnE4pG60jyMB24SaJPzY8CTWh1duR5tJHOjpSNpeiZFI5l0tEuI9xR/VZBXT+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLkzbAlM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31849606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLkzbAlM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD50B1F00A1C;
	Fri, 11 Dec 2026 07:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973630;
	bh=G288Y/xkJVL4xfSbUR3yeodfM6uAmL0uOX7eBNtfdpE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BLkzbAlMQtG82PniHbIvpJQVrglazQD6zyiPUiYjs4L6J5VvHm+vEksx3c6BAOT4/
	 89WRA1IARdGXWanHCKXocer6K2iN2hx3DKdMG5ARFqH2KuKc9qj/3436vbPF5UqxXG
	 0dJNgCYx8t4GHEyFRMuXfkF2mA/WabWVIOF0wwqzxWMVRrIRWHtkwOoe+I5oUI1365
	 rQDdRF3izcRZuDIwXxx2kUQa5N3qGB5trpoyCzLVfZNTPdrxjYmQbwDsAUzqeicKFn
	 NoJcHhQKg2gmwl/0mjhEAO15lHuHa+W2l7HBH6NfF3Tn4d/DZv98y5z0iU02AYqeG5
	 WqrIkTvtyJo1Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B48380044D;
	Fri, 11 Dec 2026 07:20:30 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: avoid false corruption report for stale
 file handles
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697362939.4142832.15564354915716089701.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:29 +0000
References: <20261024114316.1604043-1-luojiahao.fs@bytedance.com>
In-Reply-To: <20261024114316.1604043-1-luojiahao.fs@bytedance.com>
To: Jiahao Luo <luojiahao.fs@bytedance.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sat, 24 Oct 2026 19:43:16 +0800 you wrote:
> File handles do not pin inodes. Once an unlinked inode loses its last
> reference, F2FS may free its nid and later allocate that nid as a
> non-inode node belonging to another file.
> 
> f2fs_nfs_get_inode() currently uses f2fs_iget(), which requests an inode
> node before it can compare i_generation. If a stale handle's nid now
> identifies a non-inode node, footer validation reports an inconsistent
> node, sets SBI_NEED_FSCK, and records a filesystem error even though the
> filesystem is consistent.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: avoid false corruption report for stale file handles
    https://git.kernel.org/jaegeuk/f2fs/c/1b1833b8f797

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


