Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973632;
	b=vu8su7xDylrYHhdbjMaVy1StJUeey9NlyV33uA9yF82T2MWQEYuYZpd9z4iQ9lfRHLUV
	 rxp4TO0rlPYmEpnL6xuGr/yPJx2gwYlFfJ3bXVq0odVa+uuvBwwLLgDFgAYcuEb1wYPFD
	 8V2BpmSUhiHWHxrzAqo1qLyljfGkpEaY/aGerFN5B5ywSzdIRRgi/n9winRsGdWl9pRvm
	 U4j2KMbA4viuVfcISNBor4NZTqN4+2eHSQsmRnQ1F30CLZ0n+r11jltpGzVDIIDUbBn8L
	 uV0+9C7M3x/ZUHlB3Erf6zf/JOjN6QKHViAYfBrbycnTHo3m242RlCEXacrxRA0oEzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973632;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+lbGVkaZ9iKjYACXbxSchLllQgd+LjAiQF8ymZaGtGg=;
	b=gbffGEJ+kObBguQbOjeyHj6O5BAqzUJ2BOlSFZ4NsYLVIP9RS/6wP6uWe38LwutFlBYY
	 5fugLDDSQMGet6ZWqGr17QX6hWBlvNB7TV0TRXlV4hNsHAOe1GGP1zoGBdbSRIXa3Tjdd
	 LERB1Z0M2JxfpAcmhzXaUMN9iZa8QCVXKBrk567PwB+5pojm3ewtw8qSIJGvFKxnob6yH
	 Q7mdlithNPQZ5u9UK2pah0sAuJWh4O9IKmP6zncshZP7UdVwbS7YJ4+q4wWp5mxfAcRWZ
	 QsEQUcW6nlCGytdWoZWEVQehmhT9uWh7wxpmd5ZnkAgkojhHCF0YY7dmanWq+cMVDNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QblOmDcO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95026606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QblOmDcO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62BA11F00A14;
	Fri, 11 Dec 2026 07:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973632;
	bh=+lbGVkaZ9iKjYACXbxSchLllQgd+LjAiQF8ymZaGtGg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QblOmDcO1ky0pP5kcFMQpsYkO+F7t6mfMm6cOU/Ioz5iRLdrMJ3VQ1HxnhWe3BM+N
	 4oJKEw2z9GY45hl5YG29RhinDKKlyH26g0aOv7uPNKsXpPHlaPFIZXV2MvOY3L4zBz
	 TJmO++rWpGlT9RhJGd6nU8lIjV9JZBQiteFqOVxiYGsEZ5EEkltmCJx8Ofao9HawTq
	 6irfQcMi5luHhG0QeqmOgHtenvQCmGQFh/U5xPgLpm4VwO9oOQSpBe4d9Jf7x3nxq7
	 RpIfuXoW1iyADPY1r6fpiN06NdYvPFd3gGSUMS18KcsEo5AnVUncLy3Y/6/q/n2sx9
	 qN8yZgCrYt6aw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A14380044D;
	Fri, 11 Dec 2026 07:20:32 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: let f2fs_write_cache_pages() flush a
 partially written folio
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697363089.4142832.1101299935419855619.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:30 +0000
References: <20261119204229.3895622-1-daeho43@gmail.com>
In-Reply-To: <20261119204229.3895622-1-daeho43@gmail.com>
To: Daeho Jeong <daeho43@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 kernel-team@android.com, daehojeong@google.com

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Thu, 19 Nov 2026 12:42:29 -0800 you wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> f2fs_write_single_data_page() writes a multi-block folio block by block,
> so it can fail after it put some of the blocks into the merged bio. It
> does not report them on an error, and f2fs_write_raw_pages() does not
> count a folio that failed, so f2fs_write_cache_pages() may not flush the
> bio at the end and the folio stays under writeback. For that reason
> f2fs_write_single_data_page() flushes the bio by itself on an error.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: let f2fs_write_cache_pages() flush a partially written folio
    https://git.kernel.org/jaegeuk/f2fs/c/32e1f6bfb518

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


