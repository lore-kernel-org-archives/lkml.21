Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798327814;
	b=ZRDyNmjv/Tsh3vOMwmDFFhcSk+3M67WUQP2hZoXzqzHmSCYESoufRRXfZAYRbWxco36M
	 bGHWQ/3CL7KB1vMIlN+mJIR0WlWX1tEnb3UB3eu+o3uk03Pu6mFKNvPTDmmwwLuXIc3fp
	 Vp3Mc284R4kfkibAsYqXeBitZ9Pr5+lkbk0xxpO4Cre9GqVjvwNcH/cUs5ESGi08TrqT4
	 jJkEhTLUXtjc6x2ouohYMi9/svuieEcSYY8HEVwll9Vphpz2nJ/NJtt7fYPQOYz2eyQze
	 IiXDBO0ATXqZRp/HG/HwTVGCfid/qlWvUCxINuFE60v/VCkKmgZ2fjac3/W1Z183w0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327814;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=K4hvQKNTsHTisKd2/0YhgSJHP2tYjxqZ4OhLUCTn9CE=;
	b=VxO4QYDhOPA6L0gJ0ibmo56y89SWsC/zkZfknGmWCC8l+HBmuqyFaCMFyjBF0WSnU4c9
	 16X8wJbr+mj1PKYV0BqmwT/mZr6otQgUlFSv56qOIIvsVIGwlF/cqaEwqe7JJI/vvZPfm
	 rveKwmjx3OIAfGEnfhMHLFR2Y3bbzkt7pSUTgobALMymACM05YntGeCEuTAyqJQuecMvm
	 kr/S6vJ7njmzBhFyZfi8YfJ3ax8vB1E8A6fS3uztOwB7ZFCZyXAQRqUjhUCw4YzOUyBP0
	 mmcSm3QzvFad+eAFejj5kr1WkBY3dv/UEC3FArh0fijudJ1R0khEUTWZgMK7YhP98pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5pMMHTa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0BD606A326;
	Sat, 26 Dec 2026 23:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5pMMHTa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 091251F000DA;
	Sat, 26 Dec 2026 23:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798327814;
	bh=K4hvQKNTsHTisKd2/0YhgSJHP2tYjxqZ4OhLUCTn9CE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=a5pMMHTaWjXonoMn/i8O3JH5vs8NFBHE544RzLhKQjvezKSna4AXeOxvDFhfysc1M
	 cW4Fa21U+lx0bmMLpg/S/bwTeuNKlTDTAQ8+CiePjRkZeS5rAJMH3bnhwwbmNQ7+DU
	 VdrtIcUJs1LpVDZRRAeEJFZLvaYGyzGZYaedtJ8ZAE+mtaX47MArofDmAxVk3jjjoK
	 tC5S+ezEvu59ZDg8AQLZk1jfd9qtPlHYCCfYRBb1qWerMaV3yRIoYLz583xP65hd2z
	 MLr7ghgwwwqFIl4aSjCwkHEkuurd+ppe8Wqaa3hfRrW5wazpknP0GACLeyFA+yMqmj
	 H9F8dUaU6S7/g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D29392653D;
	Sat, 26 Dec 2026 23:30:13 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] ptp: Annotate lockless max_vclocks reads and
 updates with READ_ONCE()/WRITE_ONCE()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832781253.1075103.1060056856081657953.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:30:12 +0000
References: <20261219101955.1945-1-kerem300yt@gmail.com>
In-Reply-To: <20261219101955.1945-1-kerem300yt@gmail.com>
To: Kerem KIRMACI <kerem300yt@gmail.com>
Cc: richardcochran@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 vadim.fedorenko@linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 13:19:54 +0300 you wrote:
> ptp->max_vclocks is updated under ptp->n_vclocks_mux in
> max_vclocks_store(), while max_vclocks_show() and the early check in
> max_vclocks_store() read ptp->max_vclocks locklessly.
> 
> Annotate the lockless reads with READ_ONCE() and the update in
> max_vclocks_store() with WRITE_ONCE() so concurrent sysfs accesses do
> not cause KCSAN data races or load/store tearing, without taking a
> sleeping mutex in max_vclocks_show().
> 
> [...]

Here is the summary with links:
  - [net-next,v2] ptp: Annotate lockless max_vclocks reads and updates with READ_ONCE()/WRITE_ONCE()
    https://git.kernel.org/netdev/net/c/963f19e64c4a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


