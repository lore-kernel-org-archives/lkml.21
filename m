Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979248;
	b=zw6LaVYgsA0VlktD3yprMRlwFfeOJnoAtx+pzqxFDrKcE4otaSiCmB+DEZSW0ypKL8SJ
	 e3OI+5dZN9WBot+7jt+czHk0V83MLfwLJwtP22kEtCNj8slkzssK/xWdqdSx3OF1ty18J
	 Fa2obup26pZ55NIG/BooRN71gu5ZVuNguVSzG7QO3Bml/shKl88uf2zvprGN299+JA5SX
	 QXUscnlmGbIFn9KX+9GDKyDJ2pfZWOnoYs6Gk6JcezPZ9sy2xNYbilAG48NN5plWTjl3w
	 uwV/uFdz1XdLCL+nY462hDqM8f+04NKBwZKtLS+ppyxt+OULoiG7ovLzwEJGgo8Tpvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979248;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=0x5vLZ8zGwlXg9pu/9Yfny3TF2bAzzB0wXQljNklASE=;
	b=S9tcLnwLuryoR5OKNs5XMmTmTtZGq3Sk0Rl6A3AfDSK7R2AFwMLm2W503r+yAXeGbfTq
	 pSflfpwXU1DgnQOYQP6jg83mgc0WFVWLWYxjieWMRnFBZ7XCdp+do8AtzqTbo0OX1X1ix
	 7FNXO+lVoxftn5CUcWufaKmfuo9pIt/tu+gUklKpx+NDhqnLq7SEJwi2X3faXHeMpYHvt
	 dY4FSgCoblUjQQRXUPcPnZy00adSqrWy1/BTy5MsIYFDDhWdRtoZqeTKfMdu1HqPaKC3s
	 HxJuCDCpCtJ2JEfTEV+fydXDqN95olToOHp+WiawQ5sRCAgM2G5Hr5NORm4a8ir7Rpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=wc+Ciu6x;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAB6606A688;
	Fri, 11 Dec 2026 08:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBAB6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=wc+Ciu6x
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jm3K70wDwzKnXw;
	Fri, 11 Dec 2026 09:54:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796979243;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0x5vLZ8zGwlXg9pu/9Yfny3TF2bAzzB0wXQljNklASE=;
	b=wc+Ciu6xcvZCA8H8vw4ymYLtrV8dtCOL+RSyUbf1Ohr5H1mv7Ec/e41+18WbfADqwtoyBD
	eZ5qYzEhquvpnwQbSSTNY5Gcvzrs3Q52dWVl4gFEvNapz6Djt/ebx8VeWdTYf3YnSs5EN4
	W5I05I1UfpUpdgZW7Eo0ku1Lvxd1ri4OcVC38cOQn7jvW5B5pavStALAtprOj9gOx3M5e8
	7VPDTNPgGA91g0tvuj/2i+027mjpgUoyh+hbYyXYCIOH/Yg7Wm4njKHgXQ1XEPYWl1r2Bb
	Egi9U9vw2425r0jTwSm+ujporXHgWtFElKKo1u+IeANNFT4AKZkuA7xOx+gnxg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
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
Subject: Re: [PATCH net-next v2 1/4] ipv6: base dst ownership on RT6_LOOKUP_F_DST_NOREF only
Date: Fri, 11 Dec 2026 09:53:54 +0100
Message-ID: <20261211085355.115456-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179691919222.3148.10692538791575960972@kernel.org>
References: <d3946f136dbadcee6b24ca93e085f26353110fb3.1796746099.git.ralf@mandelbit.com> <179691919222.3148.10692538791575960972@kernel.org>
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
X-Rspamd-Queue-Id: 4jm3K70wDwzKnXw

On Thu, 10 Dec 2026 16:13:12 +0000, netdev-bot+sashiko@kernel.org wrote:
> With this change the final reference is only dropped from
> rt6_dst_release_rcu(). Every clone now stays counted for at least a
> full grace period, whether the caller took its own reference
> (ip6_route_output_flags()) or not (seg6_lookup_any_nexthop()).
[...]
> Would it make sense to allocate the uncached KNOWN_NH clones with
> DST_NOCOUNT, the way ip6_rt_pcpu_alloc() does for per-CPU routes, while
> leaving the PMTU/redirect exception clones counted? Or is there a
> reason they need to be counted against gc_thresh?

Agreed, v3 allocates the uncached FLOWI_FLAG_KNOWN_NH clones with
DST_NOCOUNT, as per-CPU dsts are, and keeps the PMTU and redirect
exception clones counted.

-- 
Ralf Lici
Mandelbit Srl
