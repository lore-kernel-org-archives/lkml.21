Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981730;
	b=nJlU+eeE8lJMata7/ayxjUpsfZtGQhSPYfWfsqRFfA7+3QqcPtCf/S9vYt3NISbbz1zn
	 0OHP5H1kl4E43uh1LiIWHI4EhQLviY8hNEq18lymFkl4qKjBHWGpWxgEfD0ZPhUgLF+8c
	 TeQ1oIanBIZ3eAHDI/aA8ZlUPmV9KeL8mQyRQ+Rn/AtZBG0DVjVI0JD5a+n4PXSZ+zjfw
	 fzPPjbmFi7mU8x7Qg4VLT0d8EqE10MaKq78tpgwq+RmuL2HEJnwsqClbdtztXkGKphXuN
	 6Sh+W9TlRjEFFxRXyOSqWtE07p2/e6YAt04mnyt9vGRnpY290CTt5xNkCVWTgQ8XhDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981730;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=KHMCaX2apM0lT0r5E3T8ljLWxgpB7y+4Ehyze9a+kFk=;
	b=vgtnBmoKi3rs0FznuEANq6jr45Eq/2QJCLkCMduDw5r3aCIOqJQKIQeG6jST17csrWtD
	 YG4dMkkKaIEibVeeet+UGpNEUT2wXVTtkBd97Ry/YTIjR7ExVn1j5xesp1o9an0Z0Hiuk
	 emwI7vM9Wf7yQXirg1ef72gJcKZv+9Lmk28Mt0kYf2q1GGJTSsadGKvCYAXx9TkmaljEn
	 S/WwFv4WZJRQiSVUYoVEir5Dv9DZ7g7ASlILPyqkQZC1Yhm+CLEKmB5exwiq1nWTajIYN
	 6KsqBzRXGhvUxPJEkkbFM7pnuu/vQY9ADkuglT9Ek4fCrGGpxrq8dckAs8tFsCh14QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=pgyMcGz9;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AB5606A33E;
	Fri, 11 Dec 2026 09:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AB5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=pgyMcGz9
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jm4Dt3R44zNlc8;
	Fri, 11 Dec 2026 10:35:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796981726;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KHMCaX2apM0lT0r5E3T8ljLWxgpB7y+4Ehyze9a+kFk=;
	b=pgyMcGz9nvAcVZvvxwQDxQuQq4ngH8TebIT3iBJ9OTVgvwAo/CT3e/LCyIO99GZrdqzwtI
	FpxkB64htkw3svqGgYErmNaM/5EkGObzoRifx8KJw/j8SOKqRZ9lZ+JH4w7jDAemwvFHaL
	KPOs41pwO//WPIBmQX33CQUlUk5Qz4V/xk34+WR0CynbluzArw1lfu6Dy4ax+w/uaqibdA
	cd+0EZzcUBIbWR4I5WvcAIc0n4QqAAtWK+p8v8E/ezav7+jWQUM0WKB7lYO/gvqo1Yz4O1
	PQ8jSTWtryBgoJTKdFMrHIr2fjc8oQDAabltpEBRHid5tE1RAFMhJZpHCnTRhA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	antonio@mandelbit.com,
	dahern@nvidia.com,
	andrea.mayer@uniroma2.it
Subject: Re: [PATCH net-next v2 4/4] ipv6: keep a superseded pcpu dst working until its holders notice
Date: Fri, 11 Dec 2026 10:35:15 +0100
Message-ID: <20261211093516.172210-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179691919641.3148.3309695598190021286@kernel.org>
References: <4798d3d7c1c63a045ca2e36514367aa1a03bf31b.1796746099.git.ralf@mandelbit.com> <179691919641.3148.3309695598190021286@kernel.org>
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
X-Rspamd-Queue-Id: 4jm4Dt3R44zNlc8

On Thu, 10 Dec 2026 16:13:16 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Since this patch reworks how a stale pcpu dst is retired here, should
> it also retire one whose from has been cleared?
[...]
> Could rt6_get_pcpu_route() also treat a NULL pcpu_rt->from as stale,
> so the dst goes to the uncached list and a new one is made for the live
> route? Or should rt6_is_valid() check from itself?

Same as the High finding on 2/4, fixed in v3 by checking rt->from in
rt6_is_valid.

> [Severity: Medium]
> Can rt6_get_pcpu_route() put a dst that is still valid on the uncached
> list?
[...]
> Would it be safer to retire only the dst that was actually found stale,
> for example with cmpxchg(p, pcpu_rt, NULL), and leave the slot alone if
> it has changed in the meantime?

Agreed, v3 uses try_cmpxchg to only retire a stale dst.

> [Severity: Medium]
> This changes rt6_get_pcpu_route(). Does the nexthop group replace path
> still blackhole the pcpu dsts in the old way?

Valid, but it is not a regression from this series, and moving these
dsts to the uncached list also involves the exceptions flushed on that
path, while the teardown caller of the same function has to keep
detaching them. I'd leave it for a follow-up, as the v3 cover letter
says.

> [Severity: Low]
> Does the superseded dst now hold its rt->from reference to the fib6_info
> longer than before?

Agreed, v3 releases rt->from when the dst is retired, as dst_dev_put
did.

pw-bot: cr

-- 
Ralf Lici
Mandelbit Srl
