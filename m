Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624660;
	b=xaKKIdgG/oseo2muk9rzwQdPLaV4R+1CTLWo6ompe3w17gGoSoOBZlLLlY54kE3Ru7ju
	 n7aLIYjsU8Eme4DkqAbt7sdw1FbKoqM5xuJojZLQQmdqH1fyFXraTzfPnjmKA8H79PGof
	 x97Zr9SF5ycwFlJtzEz5XXXVBn6SORld08xZiLBPVHidp5ZsSNBQb6II8DRLrLXIw8lPo
	 MzkK3Yr5nJLdUEjKE3+WQaA1xi1AkfswfUAMgeARfmn6Fs10K8e2kWF3ipyZxnbxkcGoJ
	 PbPLVKrCZMcmd96nOlXn2G6WPChe7fy/4IXb3xWzewnvcjQbulNGHM0HzSWWh5B9ZGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624660;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t857qDT9VEK479GX/RfzEZyDg6ewfNNyLEXcK9kY9R4=;
	b=D4MXp3Lq0nwVQwyDPsjTULXl7dqFG65bOvMBrBO2p96ieRCPBx/aZpPlAcCmPoc9tqdR
	 +Q1oDgSj07pL1AQtc/5KGcLkMBS1Q3WqnKhzd3oL3XBfmwk486I8DwOux0zqDveIWj7Fl
	 gWh4yGCo8WmiugiWDerQXNn0Sc/O10DJVnhNyIWBDil2/KcxIAPhutZciRSizpBg/MYLq
	 4DNTitCly5xY7TjdaLGlAmYQdCW4FR4XetQ2CQHKZEnLZUbQTFu/DvPCFDj0nV0OdwRso
	 5RkBvt2NI8KgiqTOAhLbyJ5sMZ2w4zesiXTAk5Ozz8wICbirO7xB66syzBfJcAayWFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laSO3zEn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC705606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laSO3zEn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AF0E1F000D9;
	Fri, 18 Dec 2026 20:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624660;
	bh=t857qDT9VEK479GX/RfzEZyDg6ewfNNyLEXcK9kY9R4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=laSO3zEnWfoHyWwgOuUz+/m6WIJ41ZzPJ2NtdmR2u3QjQooiKoCjjM+3Qw9HH25Xs
	 lUyFqt2DP/YMfSS1LoZix3asXJmbZRfQbnm+AHUaBL1S13rzXEzkm0QqeDRrjTg5Ay
	 FQNFavj8gCHu4GgwRFbm6xOuh9tBZqLu/IrEWVA07T9FdY5/jgYhGM4YTKJSNy0SiQ
	 ZtAARQQKHH1aXt4A14+rtTPRCbaMB0Lf7aPLfYPYAxQUlLhY+IbSI14SBC6xMqY8Mb
	 /+1/sfNyVFgtusGgn7ek+pzrKxLirxRAXlfMSgyYm4miT0IS8q4wX651ma7AZNGt4V
	 Z9u5O6dVjrKeQ==
Date: Fri, 18 Dec 2026 12:10:59 -0800
From: Kees Cook <kees@kernel.org>
To: Guopeng Zhang <guopeng.zhang@linux.dev>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Tommaso Cucinotta <tommaso.cucinotta@gmail.com>,
	linux-kernel@vger.kernel.org,
	Guopeng Zhang <zhangguopeng@kylinos.cn>
Subject: Re: [PATCH] sched/deadline: Lock the task's runqueue for dynamic
 sched_getattr()
Message-ID: <1797493571.0c52613bec0baf71@kernel.org>
References: <20260718094847.1239114-1-guopeng.zhang@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260718094847.1239114-1-guopeng.zhang@linux.dev>

On Sat, Jul 18, 2026 at 05:48:47PM +0800, Guopeng Zhang wrote:
> Directly locking rq->__lock also bypasses the rq lock
> indirection used by core scheduling.

This is still needed in v7.4-rc7, and it still applies there. With core
scheduling enabled, the lock of a sibling's runqueue is its core's, so
update_curr_dl() runs here without it.

Peter, Juri, can you pick this up, please?

-Kees

-- 
Kees Cook
