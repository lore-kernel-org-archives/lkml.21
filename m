Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332616;
	b=qjdq2mo1bEz5iFjHpMW02jiQzrARrQgHlxZmozvOxPpiYwzPr1br7yDIyM7VhJSqGjjB
	 czzhnfxqCObonZksKXcBFxWX3FQ1Md0eq3YHpzVL1oU8eq9ZBffnQmu6X4CH7GQW6CvqW
	 /7WDdXmGzShvy2bW0qXw0Ok0FYIxwioEYhEG/DXJhC4Vcg4mXEJjFWn70Og1fzLXfw6wp
	 XJJXgqWewhHKZwXSUtzYZL6Q0rZ40Gkl36i7+pkPWrcFuPGSl7mZdr9ruPl7CqcWhkriD
	 WPH+cWj1yvPbJyYcAyIuel5iZRX24o1VADbX+K5lBA2xXP5lg3WXhianF2sJewDR4oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332616;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=ctnmlic3vRH4lHyb9+QZSfx1+hCXB+PK4S3qRnxm9V4=;
	b=idK3WIXVVYirOIkXBmMs5yrLTcs7z8eoHtVugAon9dqZyc+0wMAZk0kXryugZQYlC1uX
	 KgXmDvDitt2AiAC9UWJCuG4iv+rp/8ZuwcLoxu8u9HsWWUTuxlFLGjpMpyX8shNBmjm5K
	 VZQ5KCINH4Hv0wN5X545kfQWh+BqgJAv9fdGrDAjCg2Uo5HzKq5wVEmDrX08RvWRD4NOr
	 9lqDMuVPyLHk1DvhlIRwa6QAHJbWyNHr9KnMZjBzxXMumgCpDehk/rTaFV181MaRkK+g2
	 9JOUKS9fFFNflvnsVnoK6kI3e4vbFdIjhiTGuXqFLoUOR6V+lpO8cCDO5ptoC1EAjbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="FbedpLE/";
	arc=none smtp.remote-ip=195.10.208.52
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org [195.10.208.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA885606A322;
	Tue, 15 Dec 2026 11:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA885606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=FbedpLE/
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA512)
	(No client certificate requested)
	by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jpZ0Y38TszLm4m;
	Tue, 15 Dec 2026 12:03:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797332605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ctnmlic3vRH4lHyb9+QZSfx1+hCXB+PK4S3qRnxm9V4=;
	b=FbedpLE//kDXFLmPoez/BDyskakNW3f/g9COl4HBB4KsEowdRmda3EDhxD5nZD6wEoxCr2
	BXb1ekQj0CjV4GHR5CgHR166LSSklA/tIHAoo6dkJ2C3F2KX8GMBQI5ci8OBFx1RXFAuXi
	/fY0eLilBdQa92MxQf6xCt/ZMA4Ob7ELHsdm5qw1RKG7C6aeCpfF6Z0SnbHwKZJr03aWWS
	ki2KZOA3GXeLNR1xYAshd7NBbqPlPfYm+1BdWndXbh+Tpg2uAkBUkamqzlFpvB/5whDC02
	zmgvtGkZjhOdgXkaxBzdYwi1gqWgxVprNc2TcEXqDZIzlOeKfu1ndZN9GiWr0w==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev-bot+sashiko@kernel.org,
	netdev@vger.kernel.org,
	dsahern@kernel.org,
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
Subject: Re: [PATCH net-next v3 2/4] ipv6: check nexthop-object dsts under RCU and require their route
Date: Tue, 15 Dec 2026 12:03:12 +0100
Message-ID: <20261215110312.489148-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215085143.GA1449774@shredder>
References: <369e06d51f803dcc77718bd6c298ab4edc1a0c7c.1796977900.git.ralf@mandelbit.com> <179732189987.3136.11351427959124798865@kernel.org> <20261215085143.GA1449774@shredder>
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
X-Rspamd-Queue-Id: 4jpZ0Y38TszLm4m

On Tue, 15 Dec 2026 10:51:43 +0200, Ido Schimmel <idosch@nvidia.com> wrote:
> Ralf, please look into submitting something like the below as a
> follow-up:
>
> diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
> index 7a13e813ea44..9215faf5f8c8 100644
> --- a/net/ipv6/ip6_fib.c
> +++ b/net/ipv6/ip6_fib.c
> @@ -2079,6 +2079,9 @@ static void fib6_del_route(struct fib6_table *table, struct fib6_node *fn,
>  		fn = fib6_repair_tree(net, table, fn);
>  	}
>  
> +	if (rt->nh)
> +		fib6_new_sernum(net);
> +
>  	fib6_purge_rt(rt, fn, net);
>  
>  	if (!info->skip_notify_kernel) {
>
>

Will do, and thanks for answering the bot, you beat me to it. I'll send
it once this series is merged, together with the comment updates you and
Sashiko pointed out, and with Sashiko's suggestion to take the netns
from dst->ops in rt6_is_valid, so that it no longer depends on dst->dev
while the dst is moved to blackhole_netdev.

-- 
Ralf Lici
Mandelbit Srl
