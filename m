Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550210;
	b=3Xq3zMedtx7P8EuHsBCrwabIgTkh6CsrIlAIullzjrhrlkMf5YAQztRWp3fyrWMNbq5e
	 kwc0avT/m3rYjEG4NygKyuRpCbBk5s4FcOP8wN2+wjvg3w5jDID0LvlYod7E0qzViplkE
	 7B++2fcx4jwHWG7wXp5gcQeimV57QjWIxMAChZiV6rZbIJ4Wvz+MGaJFmgdrZKaf6PQdg
	 hVIH6Xyz5Ig9ys0sO59p5aNXCxwgMpM4jr1i3lhkr1CYMB0TGBjBquRnlnytlXhoPsDms
	 xZAqitZgTzqFQ7+djHtWtz0PtatEETZ3jcIsrRcRY1TDon9iWLKkiguEBgZUYcNHOiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=79uF+N88jvJjka6a5F1RhTw7s38t5P8S45wIr+ZHepQ=;
	b=AYU3fHDBEm+Pz9ND02q4PylFugKUlH/A2MJZm0RbUvzVpSOqxxkYuNoB6cxLVgVAU9cd
	 aJ8udjkIipKANMSvJPRlXmMVOopkBlG41y1vWkZnaWeZXPiwph4DpfSdJEq7Rkks5t8mq
	 FrUHqT9iAlH6ZrtiE7Yhz7zAJySUzmqeIxQCd4TnMP5g2ruTzPC7YHFzTH5HRp9J9wVQR
	 zkcjxqiKFlcSjfigdaeiMsIYy3Hoc4FhuzQ8tbl7q0WGeatGxr4ZANuVQ5NM7Z+nB5H02
	 eDs/d/CrfjQqNksGt35Fmeq/GtVcDiTVyqFFJafo7v9jq8KAY5xAWeplZ+A+aqXDGZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nc2zC3k4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA57E606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nc2zC3k4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CE711F000D9;
	Thu, 17 Dec 2026 23:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550210;
	bh=79uF+N88jvJjka6a5F1RhTw7s38t5P8S45wIr+ZHepQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Nc2zC3k4YPGcaFqOaB5Y2Va6JllsmFks7b1ybL0S8cTcYHllcQ32FmweaiNVotvT2
	 geo/IavxLVP8t7EsvMPC22c6iHe3pTuLY+AY7eICOgZXw9lRb662SxWVMIAoUA6WFQ
	 5hfcZsOlH7Bc8HB9WUXxBzQw4uvL15D0e44Ee7ctS+fi7cuFzRaRX2+QmRAbCVIGTf
	 s/y6bqIsI7hujbbWpMzUJNFUN0Zex8cNnP5epz2GDOgM+MmZFsB9A47FfGQMqJiRLA
	 IBgP5Q6lntsGLqDJtKwd/3FeLcHgHpsqFKE5c3mEO9l3G0enPe2Cxr2iRwzsnN5Oiz
	 bmWyTsP/++oBw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B3F380823D;
	Thu, 17 Dec 2026 23:30:10 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] mailmap: update entry for Chao Yu
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179755020874.775786.8428994958141932921.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 23:30:08 +0000
References: <20261217112427.3621260-2-chao@kernel.org>
In-Reply-To: <20261217112427.3621260-2-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Thu, 17 Dec 2026 11:24:28 +0000 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> Update my last two email addresses in mailmap, it helps to let people
> find me w/ different email addresses signed-off in commits.
> 
> Signed-off-by: Chao Yu <chao@kernel.org>
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] mailmap: update entry for Chao Yu
    https://git.kernel.org/jaegeuk/f2fs/c/0c901720d28d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


