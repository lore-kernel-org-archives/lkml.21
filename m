Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354020;
	b=oM25fnm1VfsG4b3/QPWcuVF0NTv4IsGWdzvuBAW2DUUShclxJnsAGB802CbqiV/dfamd
	 h9gJEzJDYfXds7s67U55mOK/njwTG4yckA+MYjg6iBSHyLn5C5Zyd1WkMYsYyvUv8+8K9
	 0cNHnpt8nGkru8oD8nb4crTM/swVH3Ekh78yz+Jrk8X2gQjLtHmaiMy8B2tzyh+BXkh7O
	 PPOvQmC7FpwocYHLTstekiItZynHfvBEHuOz5buA9CGAqnvUOh2gEvF3W5a0v1NclE5QK
	 SCSwXdAOprVq/VLs0+5apn+IWT+mE69I1Kf7Ha/GTYN0mibqCSFeLGJFvWjJqatFKMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354020;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=9ja/dbi+AGhwZkLrkAtV4vp6PxkRsih3YtzsNDgR2cM=;
	b=pdk5RBSNUTI1DVq9YCLF3WZFPIjnv9M0ogYAyuGGMTvrJBiFcbiOGU4oIw5Znw6afT1h
	 uq6SjeeORmWKUQPlpkBOVNGuEz/3sSK/hTajvIPZ0By8yxBk5E9vQSPeTxXqJRmwpHesQ
	 nflFQReeY3bvmNltrSlBgzzChC0iJ7+z5qcs6t1trJxDT+kdC1JAFRPXJfa3L6iv3BbCU
	 lK4mF5oXAnfh503R1RRyHVFd+pMrkFM12F1OzJ7jPRAdumVj9NptEC6QXYl3J3QJWx1sq
	 7MamWr4anuSCXzb8wN1KD1f5UX8/sa2doXZTf51/edaw9RUY7gfjxsZdGTZlX+hOK3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWkoRbr8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDEA606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWkoRbr8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2D11F0156B;
	Tue, 15 Dec 2026 17:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354019;
	bh=9ja/dbi+AGhwZkLrkAtV4vp6PxkRsih3YtzsNDgR2cM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IWkoRbr8nMFjFBuQ2SYdHdvipVSLLOP2WdgWGhfqzX1lV6IaMT0DiVKSFHgVSU0n5
	 RU/t8z+AFAx7JQdOnMQq+dtqM58GXT16REmdtJkBv/y5Yb24OvSQ/rndBKQF42AsJW
	 aQd0Ih4Z42/rsXo/j9r9qGTrpmJcElHpuenMo2+OKASjqdmcRG/fWPQHnGusvQQ+L7
	 6p0wCcqJ1wwN3x9GWbQ6nmqfAqfmD40dirJlhNEFUqH+6YxfL2sSnziaaLzSvZiyFZ
	 sVP83gT1eSbHVjWZbPSlAulokdQxPZXMQWLHh7ANzpFQx0dw0+e1NaJLQlTAiH94HR
	 CTu0uNYMVlyDg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B47392ED01;
	Tue, 15 Dec 2026 17:00:19 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH 1/2] f2fs: fix swapped arguments in
 __get_secs_required()
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179735401839.545658.7875161341182944245.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:18 +0000
References: <20261215041936.1504826-1-jaegeuk@kernel.org>
In-Reply-To: <20261215041936.1504826-1-jaegeuk@kernel.org>
To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Tue, 15 Dec 2026 04:19:35 +0000 you wrote:
> get_additional_blocks_required() takes (sbi, total_node_blocks,
> total_data_blocks, total_dent_blocks, separate_dent), but
> __get_secs_required() passed &total_dent_blocks and &total_data_blocks
> in reverse order.
> 
> When active_logs != 4 (including the default active_logs=6),
> separate_dent is false, so min_free_dent_blocks stays initialized to
> CAP_BLKS_PER_SEC(sbi) and is subtracted from the caller's
> total_data_blocks instead of total_dent_blocks, underestimating the
> required free sections by up to one full section. When active_logs == 4,
> the remaining space in the dentry and data current segments is applied
> to the wrong block totals.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,1/2] f2fs: fix swapped arguments in __get_secs_required()
    https://git.kernel.org/jaegeuk/f2fs/c/656d5f08484b
  - [f2fs-dev,2/2] f2fs: flush dirty nodes on FG_GC -ENODATA when free sections are low
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


