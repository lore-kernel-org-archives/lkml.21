Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973619;
	b=WymJ8cQJZ79Xqf+dfK0vsz6PmMQSOgSPjeetKzMuOc06AkUEck7qfdKtnMpxEwgx4dIv
	 9AmZy4TraGCMImZQpSKnJew4LLbG640ZEGlckMBQipLRsHnnSIA7dAAJeSV8pcGMk3GAQ
	 CFemEZXQFpOZ5x1vkfuiF15W8Pv0AhX526UqHAPboiLwd2VqolwhyWbR9zGqFMUX0iUTw
	 2lB+2MgiKL6HUSaMaXN2HIPaR+60xH8eHvgGYe7S3vmVxTf12lugOHZbcpbUlF+orCIEr
	 XZO/XEkvZqRf5XYiwnxLtKw84qrCxgczJBlbiu++UPvYXiQJOmvCYrza076b4P2PmOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973619;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7tDELBrESoIxKxRYs+Up7wPhJczw/OrXgtHYYS3CU7U=;
	b=xXgQ+qIEFAN+1RfriyQk/6dy8WFlN8+uOAPLqnVzahvHuD/2VN63jMlhkIQqrvmhuZE/
	 ZP0DMTi5VpVUUFSLWpCgXQqdr2j7EtMDarXQakR8cyD/9vdygGCwP8rRP4ORc+HgBztrm
	 zL3Ya+nqdsXsYUfZ4iwkCEcEoyzdsRIaZd4pe84erwLODE9+h7VpApEm+/5ECWJbiWIJ1
	 Te17PblDbPJ1nJPRYoar+xHNorj/ItqwVlPTBrVFFXL12eQAwj5lJCiB8gynArywiLd2X
	 ZUs7EzjvVpgzm5a4/sImKxmBgGjUWSVOul7I1b8+x7qYySA3derZwDEzta1VhHoYIqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZ3vooyk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C370606A6A2
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZ3vooyk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD5DD1F0093B;
	Fri, 11 Dec 2026 07:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973618;
	bh=7tDELBrESoIxKxRYs+Up7wPhJczw/OrXgtHYYS3CU7U=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SZ3vooykc+ImAzMmxnEAWlt5FQeR7Jd8H9KvOIOw80jwpMdIlzaehNH3jZ3EF5iTc
	 7wlhe3Rb/rktKtF1tilSp4CtLclyghp8Lgnm4FdPhtG0J1kKCrtT8lur1pPBjSn+Oa
	 WfdkIEnJ+jgE7sRrYKcSCzEmxazpTM1atE2lFRHL4CBVCKxuwEDiFz+wiKsyQSxnoc
	 SqiOBCEN5cgQo+xqgL2YV3qyTaGzI1quFHXr7E6hy2eSUHCTEAR7i8KMp0fNAsFBxf
	 zU0GoxvlpnpCNa5q74PV5Xpzkp9andNsM++VgbYpA7lG3Cq1KiIFhLItSW+1s5HXg4
	 PxjFE2qvbB1MA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B8E380044D;
	Fri, 11 Dec 2026 07:20:18 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject a user area smaller than one
 segment
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697361739.4142832.11282927282963617259.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:17 +0000
References: <179621422451.2666571.12437649974941883500@skku.edu>
In-Reply-To: <179621422451.2666571.12437649974941883500@skku.edu>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: jaegeuk@kernel.org, chao@kernel.org, yuchao0@huawei.com,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Fri,  4 Dec 2026 01:49:38 +0900 you wrote:
> Checkpoint validation accepts any nonzero user_block_count. The debugfs
> status code converts this count to whole segments and uses the result as a
> divisor, so a crafted checkpoint with fewer than one segment causes a
> divide by zero.
> 
> Require the user area to contain at least one complete segment before the
> checkpoint is accepted.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: reject a user area smaller than one segment
    https://git.kernel.org/jaegeuk/f2fs/c/da0ebebe2b70

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


