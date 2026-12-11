Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980224;
	b=sVjDeIaibCODj1AWHhREbT2IYvPxxDC2IL0N14eyLVmTQfXZCO7m5m9AoApAAO2J9evH
	 tv0JsJsnSrT6mWpMoMYGbh/q97Eu2QO4L7gtdB9PL/yYojfb2EoBL5HEK8ymBetBnMhWq
	 KyggutqFg0dwfwnjKim6wb+7PxeFU/6f2oW2KtmFTpxesQYYNcSf4h4dNOqlrUw9/I0wp
	 XjtKJl0tu92ZxK34XqT+K01vwNI1nxfCeug4DckTVmyB6xXoWzKkl9626fb7F5tLoH1AM
	 kxWtf518XR/lvFA6L0SOoEHW00X2HLvh0r8DMHsOlVP3NL4FDi8yODhWmgWZTKqEK4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980224;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=q6zUfpaZ7bGUZdSqIFYHm4eM2J3HnH6eaYBFdyvyyH0=;
	b=sqS7IGufFnQfd3TZBPjFD7glrIXC0HoIIH6XD7ocuxHGQMeAdzgTj8aIVqMib3lrfI2t
	 ARISP1Ld09U9VaBT7Rwt0Vi/8z2t0oqqlkhE1RQ5lEoNG4pEHV+JSXtzNRARCrvXk1VDc
	 S1ZywPZgbNDVjTOsv2amvyHDVSFDBzsT8flQQkdrLTM6LbFyjsl4KVgOCYEUDu3EO4tG8
	 ij+EWwUEYFOiDp1qw28aOg7ZnYAPqSZ3lgFNaadQN7h7oLfkzMT/aXG6FrFa0jUHvB8/X
	 OT2PEJvPWY9DN22bHQJ59UZK1nKj3TQ+BX3dAR6UIgySYpRSu0xSHIcfpTPGCv4+MUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=oNUy1S8r;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F61606A31A;
	Fri, 11 Dec 2026 09:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6F61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=oNUy1S8r
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jm3gv3yPjzKnwF;
	Fri, 11 Dec 2026 10:10:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796980219;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=q6zUfpaZ7bGUZdSqIFYHm4eM2J3HnH6eaYBFdyvyyH0=;
	b=oNUy1S8rRLVtI/lwgKUDBmb0skPLdHNBAq2Ov53l9KAwO/6qppruUOSDwbqsNyIL9LqkBT
	ZvXWBQS7Q8W2PAoMFHiDxk2Q+TX/WRbFddvXZ1mN5kI0K2KCDb9rQtM2MJ7cxI6H4U23Jc
	py5V8YZGfw3t8OLQkPSEJr9JIe2wbhNfvzCPoIhZrQlM8YazwArbTgmd4v56Jj0Bvlz+Vl
	Ru8pB2S5Z2gDQucn8FEpyTN4WESTl8NQxXQqQ7qOsJtMPLHfAXaMKrn3IOTRRGFKrpoJuT
	2fDJMxA/+ih1HpTJ1OGqrNiVMqeI4ULRiZCpMS0ih51mIB5sBMIsrmwBGnRj8Q==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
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
Subject: Re: [PATCH net-next v2 2/4] ipv6: check nexthop-object dsts under RCU and require their route
Date: Fri, 11 Dec 2026 10:10:09 +0100
Message-ID: <20261211091009.138589-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179691919360.3148.4257237181846587782@kernel.org>
References: <7130199338cdd4966b7493378147a2bf86f68c6e.1796746099.git.ralf@mandelbit.com> <179691919360.3148.4257237181846587782@kernel.org>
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
X-Rspamd-Queue-Id: 4jm3gv3yPjzKnwF

On Thu, 10 Dec 2026 16:13:13 +0000, netdev-bot+sashiko@kernel.org wrote:
> Should this patch have a Fixes: tag? Both the early return before

No. As Ido put it [1], Fixes tags on net-next patches are for problems
that only exist in net-next, and the review bot's requests for them on
net-next patches should be ignored [2]. That holds for every patch in
this series, so I won't reply to the Fixes tag findings on it any
further. The v3 cover letter states this once for the series, although I
don't think Sashiko reads covers.

[1] https://lore.kernel.org/netdev/20261202160249.GA2795090@shredder/
[2] https://lore.kernel.org/netdev/32654b3f-76ba-4830-b351-1bfcf93cf740@redhat.com/

> ip6_dst_check() now rejects a sernum dst whose from is NULL. Does the
> lookup side keep handing that same dst back?
[...]
> One option is to also evict a sernum pcpu_rt with a NULL from in
> rt6_get_pcpu_route(). Another is to move the from check into
> rt6_is_valid() so both callers apply the same rule. Would either of these
> work here?

Yes, I'm going with the second suggestion (check rt->from in
rt6_is_valid) in v3.

-- 
Ralf Lici
Mandelbit Srl
