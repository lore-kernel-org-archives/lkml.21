Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742923;
	b=L7CLtsupbTUTXl+5/4Bcr6jZe+4k6cIrFbJ1ayUvIUC+dQkdR46Av92IoENdrufz99Fv
	 qCnkkxY1PRAheps2S0fAgburKO8qBsUg9Z9PS7zikiQV2QIeBw0+eu/O3xjUAFRH5BUxN
	 LpCboTMPBjLN3bcJugOxM1SYeaeE1O1DkB0HUftaM/upJtmtP/mnicEED5OVIZEReWAMy
	 BHVTtTsWJspcLjTxyA/6ZeV1V63aV8+bETvaSK71HOQRNVHoeMoQF1aMM19uHeQlXkzxw
	 /KhlyVTRBo9e84yUYF0sFj+1GwEmPeo0CYZZUWy02LCP+4zTSy7tgHViXti9eX2YO/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742923;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ROaoghjXROVVhtyaePAWQEhWsB3JNzAlXDQMH9iuP1U=;
	b=OoGA4hvnhmYnBzdFnuAYP2tNpaN8Uh0sU2+UD3dIhJf4E/aRlOACXZiBDNelvwm3R9I2
	 MJIqfTTY0B5J+4smnr0PlRzvYpgqJXXV2/icthlf+XilwHs90CG2wY+C0rbvXD8krGl2F
	 LQWANRWJxH49BNUfy9VQG3RHJT7NApIseX800XvyFAORV+GpwoIncPH0K4UIkGMilcNqM
	 vtuoL2OnK4Qv/8Xu2FykreVULfsZkjsTiFhYTq/ZDNAdNh8PaRS3W3E9huCbohLkt/sgg
	 DSm+rVYXtKM9xCEr/colGTKM7430rrVo7Uq+Os5yb58m4hK1w8EK8P9oSIOVUrxOcrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcnDqYKB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7532F606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcnDqYKB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF551F0092B;
	Tue,  8 Dec 2026 15:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742923;
	bh=ROaoghjXROVVhtyaePAWQEhWsB3JNzAlXDQMH9iuP1U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YcnDqYKB9e65058+eQwKsSY2KOEZmn6ib+F+p/xSo7V7ajoqIm5Da4S6Lq4r7SpdD
	 czLY48+zizkHaxpRNY0yPYGMP5AS/GATsQ5VN3/EjiuHkomMu432dPiI4R09q/tKGm
	 tXxQQH2LtAAwlaLamYJwP13XTC+y+gB3EBcmeZ1FeEMHocxzYvNdLd6rXMUItduxGe
	 f/BaZ7nLfNvTYm8pTtNsPU0GowJZbgnC/IEQ+hBcOqp4xm35H2UNh56RBExkOjxfnE
	 H3w9iuvuFu0QnkfxPGZVUQJKDITU+VTOTASa4VHvSBSE+G209GZNaaXWAzrdXlqqoV
	 jCwgaiDGK8FtA==
Date: Tue, 8 Dec 2026 15:15:21 +0000
From: Harry Yoo <harry@kernel.org>
To: Kanishka Solanki <kanishkasolanki456s@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/page_owner: use per-CPU buffer for saving stack traces
Message-ID: <axgcEs7KZ0QZhwve@thinkstation>
References: <20261207175806.82385-1-kanishkasolanki456s@gmail.com>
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
In-Reply-To: <20261207175806.82385-1-kanishkasolanki456s@gmail.com>

On Mon, Dec 07, 2026 at 11:28:06PM +0530, Kanishka Solanki wrote:
> Currently, save_stack() allocates an entries[PAGE_OWNER_STACK_DEPTH]
> array (128 bytes) on the kernel stack on every page allocation and
> free when page_owner is enabled, increasing stack pressure in deep
> allocation paths.

I'm not sure it's worth the complexity.

with the fallback it doesn't reduce stack usage in the worst case
anyway?

> Allocate a per-CPU struct page_owner_stack buffer via alloc_percpu()
> during init_page_owner() and synchronize access with an atomic in_use
> flag. When page_owner_stack is not yet initialized or the current
> CPU's buffer is already in use (such as when a task holding it was
> preempted), fall back to a stack-allocated array via
> save_stack_fallback() and adjust skipnr so captured stack frames
> remain aligned.
> 
> Signed-off-by: Kanishka Solanki  <kanishkasolanki456s@gmail.com>
> ---

-- 
Cheers,
Harry / Hyeonggon
