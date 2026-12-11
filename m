Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973622;
	b=JQFLTpA9OU+TSdc27MQpaM8yYPjKfcLLUVwfuQTbjK8bTX3SMZED3+m9ziVgrV+8LqPm
	 EwPOgbjRAUZl51mYNOiUQgIH4xWhl8AuZFjklo+/AWFGBUNqisc2ZLxSGjX4Xfx/mE0bo
	 ZmdSzrroxdftmVZRBKbdFb+2ymDTOz63o08uWeKoiDESHJKTltYUe9FWxlx5/DehVXB2y
	 dnJu8DOna8YfEqAYcH9xOrClBSc7zgDO2U9EEo4tTQGi2JUHlFJ2lEVQjMlfpg8HCeTE9
	 zLniPaq4hqpE8+8KQUS0k84BVWEBZdR9iAUKRxM94rs+3olSQghV56j8mQbENyCPSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973622;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=w68SCLsGGATTfW/qxj7eYhtHa88C7+Hf9cqJZiobUes=;
	b=HOKvCnzUMrD8F1tKyf+HqTcxdDBOz/JLlUrnXyTH5CTXSnA13dloIHZ5PwsHkUKzPhyF
	 HTIe9IQo7eppv8DsEPPPmOpWuGvNUW+UHshTXm4ilSMeUifPXc5FxbJTQq3efI7NB1d4Z
	 zNNzl+7SNKwUITVcte+EIAeIYiM5KYm4NjS+jVq3lZTqaVxeD/qi2tfi/gZ1PXl/K0Hzy
	 bmLzPv0ZEBhG2mb2+e0AS6M9Nnmdd+hTFcl8AdKWEm8QWumFwAKNrw46B0MNsXaXfIEVs
	 No8Hp4LuNQwRphDsDjNbc/WE/CnsZ3yAhtk02+A+N61EIpzv6DwBn1O1WobhLI/2NIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPjpVka1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1018A606A6B9
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPjpVka1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD4C41F0093B;
	Fri, 11 Dec 2026 07:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973621;
	bh=w68SCLsGGATTfW/qxj7eYhtHa88C7+Hf9cqJZiobUes=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KPjpVka1AsuB+q0i/wif8FHGzXYXkH1EK8OQL2VBluS1rIvdSZ7gV1erhfiQMTNPA
	 aisiuV0gfUQSZYIteeqS5rMMOWHVSf6TGb/J1pcq28Ry4wWA3Fk5vZxxX9iN4IrpZ0
	 mJhgxdZ7mu3c0DEhpxw+7UruaQvPXGc/8ee7inhJxXnmLPAZZCJ122IhX+DUWur4cQ
	 5a6StQIGMk0AIQBSQ2haIK1gm5PdHXEKCIVgNKDlPPg9Hu4yBOl4TMbkpyaPrGGFsh
	 Wl9597ueX08hbtmYjouTb5v83Qmk/Pad08WqeTsWbQg8APdQrzJhxrcioB2j8U4OYs
	 OK0JpiXQSoF+A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BF0380044D;
	Fri, 11 Dec 2026 07:20:21 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH v3] f2fs: add checkpoint step timing statistics
 to debugfs
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697362039.4142832.1670734099256607503.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:20 +0000
References: <20261117070016.3457670-1-huangzheng9869@gmail.com>
In-Reply-To: <20261117070016.3457670-1-huangzheng9869@gmail.com>
To: huang zheng <huangzheng9869@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, huangzheng1@xiaomi.com,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Tue, 17 Nov 2026 15:00:16 +0800 you wrote:
> From: Huang Zheng <huangzheng9869@gmail.com>
> 
> This patch adds detailed timing statistics for each checkpoint step
> to the debugfs stat_show interface. It displays the time taken by
> each phase of the checkpoint process, including:
> 
> - lock acquisition
> - block operations
> - flushing data/node/meta pages
> - flushing NAT/SIT
> - syncing metadata
> - waiting for dirty meta/checkpoint data
> - device flushing
> - waiting for last checkpoint
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v3] f2fs: add checkpoint step timing statistics to debugfs
    https://git.kernel.org/jaegeuk/f2fs/c/b5ad8681f42c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


